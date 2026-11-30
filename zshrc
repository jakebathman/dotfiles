

# Record the initial start time ($EPOCHREALTIME is a zsh builtin, so this
# doesn't cost a gdate process on every shell start)
zmodload zsh/datetime
start_time=$EPOCHREALTIME

# Function to calculate, print elapsed time with a custom message, and reset start time.
# To profile startup, call it between sections: print_elapsed_time "after oh-my-zsh"
print_elapsed_time() {
    local message=$1
    printf '%s: %.3fs\n' "$message" $(( EPOCHREALTIME - start_time ))
    start_time=$EPOCHREALTIME  # Reset the start time
}


# FIRST: load aliases to get aliases (prompt and other stuff might be overridden below)
source ~/.aliases
source ~/.path

# Path to your oh-my-zsh installation.
ZSH_DISABLE_COMPFIX=true
export ZSH=/Users/jakebathman/.oh-my-zsh

# Set name of the theme to load. Optionally, if you set this to "random"
# it'll load a random theme each time that oh-my-zsh is loaded.
# See https://github.com/robbyrussell/oh-my-zsh/wiki/Themes
#ZSH_THEME="robbyrussell"
#ZSH_THEME="agnoster"
#ZSH_THEME="gianu"
# ZSH_THEME="spaceship"

# Set list of themes to load
# Setting this variable when ZSH_THEME=random
# cause zsh load theme from this variable instead of
# looking in ~/.oh-my-zsh/themes/
# An empty array have no effect
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion. Case
# sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment the following line to disable bi-weekly auto-update checks.
DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to change how often to auto-update (in days).
# export UPDATE_ZSH_DAYS=13

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# The optional three formats: "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load? (plugins can be found in ~/.oh-my-zsh/plugins/*)
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
    git
    autojump
    brew
    catimg
    jsontools
    npm
    redis-cli
    sudo
    supervisor
    systemd
)

# Homebrew's completions (including autojump's _j) have to be on fpath before
# oh-my-zsh runs compinit. Otherwise they need a second compinit later, which
# costs another ~30ms per shell.
typeset -U fpath
BREW_PREFIX="${HOMEBREW_PREFIX:-/opt/homebrew}" # saves autojump.zsh a `brew --prefix` call
[[ -d "$BREW_PREFIX/share/zsh/site-functions" ]] && fpath=("$BREW_PREFIX/share/zsh/site-functions" $fpath)

source $ZSH/oh-my-zsh.sh

# User configuration

# You may need to manually set your language environment
export LANG=en_US.UTF-8

# ssh
export SSH_KEY_PATH="~/.ssh/rsa_id"

# Set Pure as prompt
# fpath+=($HOME/.oh-my-zsh/plugins/pure) # Add Pure to fpath
# autoload -U promptinit; promptinit
# prompt pure

# Set Spaceship ZSH as a prompt
fpath=( "$HOME/.zfunctions" $fpath )
autoload -U promptinit; promptinit
# prompt spaceship

#############
# START Spaceship prompt settings

# SPACESHIP_PROMPT_ORDER=(
#     time          # Time stampts section
#     user          # Username section
#     dir           # Current directory section
#     host          # Hostname section
#     git           # Git section (git_branch + git_status)
#     package       # Package version
#     node          # Node.js section
#     xcode         # Xcode section
#     swift         # Swift section
#     golang        # Go section
#     php           # PHP section
#     docker        # Docker section
#     exec_time     # Execution time
#     line_sep      # Line break
#     exit_code     # Exit code section
#     char          # Prompt character
# )

# SPACESHIP_PROMPT_SEPARATE_LINE=false
# SPACESHIP_USER_SHOW=needed
# SPACESHIP_PACKAGE_SHOW=false
# SPACESHIP_NODE_SHOW=false
# SPACESHIP_PHP_SHOW=false
# SPACESHIP_RUBY_SHOW=false
# SPACESHIP_DIR_PREFIX=""

# SPACESHIP_GIT_BRANCH_COLOR="081" # blue
# SPACESHIP_DIR_COLOR="208" # orange

# Fix for git directory issue: https://github.com/denysdovhan/spaceship-prompt/issues/343
# SPACESHIP_DIR_TRUNC_REPO=false

# END Spaceship prompt settings
#############

ARTISAN_OPEN_ON_MAKE_EDITOR=code

test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"

## Change the EOL character when no EOL is used (defaults to inverse %)
PROMPT_EOL_MARK=""

# autojump (j) autocomplete used to need a second `compinit` here
# (https://github.com/wting/autojump/issues/353). That's now handled by putting
# Homebrew's site-functions on fpath before oh-my-zsh loads, above.

clear;

export PATH="$HOME/.yarn/bin:$HOME/.config/yarn/global/node_modules/.bin:/usr/local/sbin:$PATH"
# export PATH="/usr/local/opt/php@8.1/bin:$PATH"
# export PATH="/usr/local/opt/php@7.4/sbin:$PATH"
# export PATH="/usr/local/opt/php@8.0/bin:$PATH"

# nvm.sh takes ~500ms to source, so it is never loaded during shell startup or
# on cd. Node versions are switched by putting the right
# $NVM_DIR/versions/node/<version>/bin directory on PATH, which is the part of
# `nvm use` that matters here. nvm.sh itself is only sourced the first time the
# `nvm` command is run.
export NVM_DIR="$HOME/.nvm"

nvm() {
    unset -f nvm
    # --no-use: keep the node version that's already on PATH
    [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh" --no-use
    nvm "$@"
}

# Resolve a version the way nvm does ("24", "v20.19", "lts/iron", "default")
# to the newest matching installed version, e.g. v24.22.3. Sets REPLY and
# returns 0, or returns 1 if nothing installed matches.
_nvm_resolve_version() {
    local spec="$1" pattern
    local -a matches
    REPLY=

    # Follow alias files: default -> 24, lts/* -> lts/krypton -> v24.11.1
    repeat 5; do
        [[ -n "$spec" && -f "$NVM_DIR/alias/$spec" ]] || break
        read -r spec < "$NVM_DIR/alias/$spec"
    done

    [[ "$spec" == v[0-9]* ]] && spec="${spec#v}"
    case "$spec" in
        node|stable) pattern='v*' ;;
        ''|*[^0-9.]*) return 1 ;;
        *) pattern="v${spec}(|.*)" ;;
    esac

    # n sorts numerically (v22.23 above v22.9), On puts the newest first
    matches=( "$NVM_DIR"/versions/node/${~pattern}(N/nOn) )
    (( $#matches )) || return 1
    REPLY="${matches[1]:t}"
}

# Put an installed version's bin directory on PATH. If another nvm-managed
# version is already there it is swapped in place, as `nvm use` does, so the
# order of PATH never changes on cd. Otherwise it goes first.
_nvm_use_version() {
    local dir="$NVM_DIR/versions/node/$1"
    local i=$path[(i)$NVM_DIR/versions/node/*/bin]
    if (( i <= $#path )); then
        path[i]="$dir/bin"
    else
        path=( "$dir/bin" $path )
    fi
    export NVM_BIN="$dir/bin" NVM_INC="$dir/include/node"
}

# When cd-ing into a directory, set node version based on .nvmrc file if it exists
autoload -U add-zsh-hook

load-nvmrc() {
    local dir="$PWD" spec

    # Nearest .nvmrc in this directory or a parent
    while [[ ! -f "$dir/.nvmrc" && "$dir" != / ]]; do
        dir="${dir:h}"
    done

    if [[ -f "$dir/.nvmrc" ]]; then
        read -r spec < "$dir/.nvmrc"
        spec="${spec%$'\r'}"
        if _nvm_resolve_version "$spec"; then
            _nvm_use_version "$REPLY"
        else
            # Not resolvable from disk (not installed, "system", an unknown
            # alias): hand it to the real nvm, which is slow but handles it
            nvm use --silent
        fi
        echo $Pink"node.js   $BPink${${NVM_BIN:h:t}:-none} $Pink(.nvmrc)"$NC
    elif [[ -f package.json ]]; then
        # No .nvmrc: check package.json for an "engines" field specifying a
        # node version. jq only runs if the file mentions "engines" at all.
        if [[ "$(<package.json)" == *'"engines"'* ]]; then
            spec="$(jq -r '.engines.node // empty' package.json 2>/dev/null)"
        fi
        if [[ -n "$spec" ]]; then
            # Only a plain version can be switched to. A range like ">=18"
            # leaves the current version alone, same as `nvm use ">=18"` did.
            _nvm_resolve_version "$spec" && _nvm_use_version "$REPLY"
            echo $Pink"node.js   $BPink${${NVM_BIN:h:t}:-none} $Pink(package.json engine is $spec, no .nvmrc found)"$NC
        else
            # If no "engines" field is found, use the default version
            _nvm_resolve_version default && _nvm_use_version "$REPLY"
            echo $Pink"node.js   $BPink${${NVM_BIN:h:t}:-none} $Pink(nvm default)"$NC
        fi
    fi
}

add-zsh-hook chpwd load-nvmrc

# A new shell starts on the nvm default, unless it inherited a node version
# from its parent shell (same rule nvm.sh applies when it loads)
if (( ! $path[(I)$NVM_DIR/versions/node/*/bin] )); then
    _nvm_resolve_version default && _nvm_use_version "$REPLY"
fi
load-nvmrc

# When cd-ing into a directory with a composer.json (Laravel repo, close
# enough), switch Herd's CLI PHP version to match.
#
# This used to run `herd which-php` and `herd use` on every cd. Each `herd`
# call starts bash plus three PHP processes, and `herd use` then scripts the
# Herd app, so a cd took 1-2 seconds. The lookup below reads the same files
# `herd which-php` reads, and `herd use` only runs when the version actually
# has to change.
HERD_HOME="$HOME/Library/Application Support/Herd"

# Sets REPLY to the nearest directory at or above $PWD that has a composer.json
_find_composer_root() {
    local dir="$PWD"
    REPLY=
    while [ "$dir" != "/" ]; do
        if [ -f "$dir/composer.json" ]; then
            REPLY="$dir"
            return 0
        fi
        dir="${dir:h}"
    done
    return 1
}

# Sets REPLY to the PHP version Herd has pinned for the site in directory $1
# (e.g. "8.3"), from `herd isolate` or a .valetphprc/.valetrc file. Returns 1
# if the site isn't pinned, which means it runs on Herd's global version.
_herd_site_php() {
    local root="${1:A}" site="${1:t}" tld=test link line digits
    REPLY=

    # A linked site can be served under a different name than its directory
    for link in "$HERD_HOME"/config/valet/Sites/*(N@); do
        if [[ "${link:A}" == "$root" ]]; then
            site="${link:t}"
            break
        fi
    done

    if [[ "$(<$HERD_HOME/config/valet/config.json)" =~ '"tld"[[:space:]]*:[[:space:]]*"([^"]+)"' ]]; then
        tld="$match[1]"
    fi

    # `herd isolate` records the version on the first line of the site's nginx config
    if [[ -f "$HERD_HOME/config/valet/Nginx/$site.$tld" ]]; then
        read -r line < "$HERD_HOME/config/valet/Nginx/$site.$tld"
        [[ "$line" == '# ISOLATED_PHP_VERSION'* ]] && digits="${line//[^0-9]/}"
    fi

    if [[ -z "$digits" && -f "$root/.valetphprc" ]]; then
        read -r line < "$root/.valetphprc"
        digits="${line//[^0-9]/}"
    fi

    if [[ -z "$digits" && -f "$root/.valetrc" ]]; then
        while read -r line || [[ -n "$line" ]]; do
            [[ "${line:l}" == php=* ]] && digits="${line//[^0-9]/}"
        done < "$root/.valetrc"
    fi

    # Herd ignores a pinned version that isn't installed
    [[ -n "$digits" && -x "$HERD_HOME/bin/php$digits" ]] || return 1
    REPLY="${digits[1]}.${digits[2,-1]}"
}

load-herd-php() {
    _find_composer_root || return
    local project_root="$REPLY"

    # Herd's global version is whatever its `php` symlink points at (bin/php85)
    local php_link="$HERD_HOME/bin/php"
    local version="${${php_link:A:t}#php}"
    [[ "$version" == <-> ]] || return
    version="${version[1]}.${version[2,-1]}"

    if _herd_site_php "$project_root" && [[ "$REPLY" != "$version" ]]; then
        version="$REPLY"
        herd use "$version" >/dev/null 2>&1
    fi
    echo $Pink"Herd PHP  $BPink${version}$NC"

    local required
    required="$(jq -r '.require.php // empty' "$project_root/composer.json" 2>/dev/null)"
    if [[ "$required" =~ '[0-9]+\.[0-9]+' && "$MATCH" != "$version" ]]; then
        echo $BYellow"Warning: composer.json requires PHP $MATCH, Herd is using $version$NC"
    fi
}

add-zsh-hook chpwd load-herd-php
load-herd-php

# Prefer the project's vendor/bin/duster (the version CI uses) over the
# global composer install, which can drift out of date and lint differently.
duster() {
    if _find_composer_root && [ -x "$REPLY/vendor/bin/duster" ]; then
        "$REPLY/vendor/bin/duster" "$@"
    else
        command duster "$@"
    fi
}

##### Easily switch between PHP versions just by using the version number as an alias
##### Source: https://localheinz.com/articles/2020/05/05/switching-php-versions-when-using-homebrew/

# determine versions of PHP installed with HomeBrew
# installedPhpVersions=($(brew ls --versions | ggrep -E 'php(@.*)?\s' | ggrep -oP '(?<=\s)\d\.\d' | uniq | sort))

# create alias for every version of PHP installed with HomeBrew
# e.g. 8.0 // 8.1 // 8.2 will swap to that version on the command line
_makePhpVersionAliases() {
    for phpVersion in ${installedPhpVersions[*]}; do
        value="{"
        
        for otherPhpVersion in ${installedPhpVersions[*]}; do
            if [ "${otherPhpVersion}" = "${phpVersion}" ]; then
                continue;
            fi
            
            value="${value} brew unlink php@${otherPhpVersion};"
        done
        
        value="${value} brew link php@${phpVersion} --force --overwrite; } &> /dev/null && php -v"
        # echo "Creating alias for PHP ${phpVersion} with value: ${value}\n"
        alias "${phpVersion}"="${value}"
    done
}
# _makePhpVersionAliases

# Make mysql available on the command line
# Also do other stuff: https://crobert.dev/articles/accessing-laravel-herds-mysql-service-or-any-other-service-from-your-cli
#   - Add mysql to the PATH
#   - Add user/password/socket path to ~/.my.cnf
export PATH="/Users/Shared/Herd/services/mysql/8.0.36/bin:$PATH"

# Herd injected PHP 8.2 configuration.
export HERD_PHP_82_INI_SCAN_DIR="/Users/jakebathman/Library/Application Support/Herd/config/php/82/"


# Herd injected PHP 8.1 configuration.
export HERD_PHP_81_INI_SCAN_DIR="/Users/jakebathman/Library/Application Support/Herd/config/php/81/"


# Herd injected PHP 8.0 configuration.
export HERD_PHP_80_INI_SCAN_DIR="/Users/jakebathman/Library/Application Support/Herd/config/php/80/"


# Herd injected PHP binary.
export PATH="/Users/jakebathman/Library/Application Support/Herd/bin/":$PATH


# Herd injected PHP 8.3 configuration.
export HERD_PHP_83_INI_SCAN_DIR="/Users/jakebathman/Library/Application Support/Herd/config/php/83/"


# Herd injected PHP 7.4 configuration.
export HERD_PHP_74_INI_SCAN_DIR="/Users/jakebathman/Library/Application Support/Herd/config/php/74/"


# Herd injected PHP 8.4 configuration.
export HERD_PHP_84_INI_SCAN_DIR="/Users/jakebathman/Library/Application Support/Herd/config/php/84/"

# Created by `pipx` on 2025-05-06 16:29:30
export PATH="$PATH:/Users/jakebathman/.local/bin"

# Herd injected PHP 8.5 configuration.
export HERD_PHP_85_INI_SCAN_DIR="/Users/jakebathman/Library/Application Support/Herd/config/php/85/"


# Herd injected PHP 8.6 configuration.
export HERD_PHP_86_INI_SCAN_DIR="/Users/jakebathman/Library/Application Support/Herd/config/php/86"

compdef _cf cf

# zsh completion for cf -*- shell-script -*-

__cf_debug() {
    local file="$BASH_COMP_DEBUG_FILE"
    if [[ -n ${file} ]]; then
        echo "$*" >> "${file}"
    fi
}

_cf() {
    local shellCompDirectiveError=1
    local shellCompDirectiveNoSpace=2
    local shellCompDirectiveNoFileComp=4
    local shellCompDirectiveFilterFileExt=8
    local shellCompDirectiveFilterDirs=16
    local shellCompDirectiveKeepOrder=32

    local lastParam lastChar flagPrefix requestComp out directive comp lastComp noSpace keepOrder
    local -a completions

    __cf_debug "\n========= starting completion logic =========="
    __cf_debug "CURRENT: ${CURRENT}, words[*]: ${words[*]}"

    # The user could have moved the cursor backwards on the command-line.
    # We need to trigger completion from the $CURRENT location, so we need
    # to truncate the command-line ($words) up to the $CURRENT location.
    # (We cannot use $CURSOR as its value does not work when a command is an alias.)
    words=( "${=words[1,CURRENT]}" )
    __cf_debug "Truncated words[*]: ${words[*]},"

    lastParam=${words[-1]}
    lastChar=${lastParam[-1]}
    __cf_debug "lastParam: ${lastParam}, lastChar: ${lastChar}"

    # For zsh, when completing a flag with an = (e.g., cf -n=<TAB>)
    # completions must be prefixed with the flag
    setopt local_options BASH_REMATCH
    if [[ "${lastParam}" =~ '-.*=' ]]; then
        # We are dealing with a flag with an =
        flagPrefix="-P ${BASH_REMATCH}"
    fi

    # Prepare the command to obtain completions, ensuring arguments are quoted for eval
    local -a args_to_quote=("${(@)words[2,-1]}")
    if [ "${lastChar}" = "" ]; then
        # If the last parameter is complete (there is a space following it)
        # We add an extra empty parameter so we can indicate this to the go completion code.
        __cf_debug "Adding extra empty parameter"
        args_to_quote+=("")
    fi

    # Use Zsh's (q) flag to quote each argument safely for eval
    local quoted_args=("${(@q)args_to_quote}")

    # Join the main command and the quoted arguments into a single string for eval
    requestComp="cf complete -- ${quoted_args[*]}"

    __cf_debug "About to call: eval ${requestComp}"

    # Use eval to handle any environment variables and such
    out=$(eval ${requestComp} 2>/dev/null)
    __cf_debug "completion output: ${out}"

    # Extract the directive integer following a : from the last line
    local lastLine
    while IFS='
' read -r line; do
        lastLine=${line}
    done < <(printf "%s
" "${out[@]}")
    __cf_debug "last line: ${lastLine}"

    if [ "${lastLine[1]}" = : ]; then
        directive=${lastLine[2,-1]}
        # Remove the directive including the : and the newline
        local suffix
        (( suffix=${#lastLine}+2))
        out=${out[1,-$suffix]}
    else
        # There is no directive specified.  Leave $out as is.
        __cf_debug "No directive found.  Setting to default"
        directive=0
    fi

    __cf_debug "directive: ${directive}"
    __cf_debug "completions: ${out}"
    __cf_debug "flagPrefix: ${flagPrefix}"

    if [ $((directive & shellCompDirectiveError)) -ne 0 ]; then
        __cf_debug "Completion received error. Ignoring completions."
        return
    fi

    local activeHelpMarker="%"
    local endIndex=${#activeHelpMarker}
    local startIndex=$((${#activeHelpMarker}+1))
    local hasActiveHelp=0
    while IFS='
' read -r comp; do
        # Check if this is an activeHelp statement (i.e., prefixed with $activeHelpMarker)
        if [ "${comp[1,$endIndex]}" = "$activeHelpMarker" ];then
            __cf_debug "ActiveHelp found: $comp"
            comp="${comp[$startIndex,-1]}"
            if [ -n "$comp" ]; then
                compadd -x "${comp}"
                __cf_debug "ActiveHelp will need delimiter"
                hasActiveHelp=1
            fi
            continue
        fi

        if [ -n "$comp" ]; then
            # If requested, completions are returned with a description.
            # The description is preceded by a TAB character.
            # For zsh's _describe, we need to use a : instead of a TAB.
            # We first need to escape any : as part of the completion itself.
            comp=${comp//:/\:}

            local tab="$(printf '\t')"
            comp=${comp//$tab/:}

            __cf_debug "Adding completion: ${comp}"
            completions+=${comp}
            lastComp=$comp
        fi
    done < <(printf "%s
" "${out[@]}")

    # Add a delimiter after the activeHelp statements, but only if:
    # - there are completions following the activeHelp statements, or
    # - file completion will be performed (so there will be choices after the activeHelp)
    if [ $hasActiveHelp -eq 1 ]; then
        if [ ${#completions} -ne 0 ] || [ $((directive & shellCompDirectiveNoFileComp)) -eq 0 ]; then
            __cf_debug "Adding activeHelp delimiter"
            compadd -x "--"
            hasActiveHelp=0
        fi
    fi

    if [ $((directive & shellCompDirectiveNoSpace)) -ne 0 ]; then
        __cf_debug "Activating nospace."
        noSpace="-S ''"
    fi

    if [ $((directive & shellCompDirectiveKeepOrder)) -ne 0 ]; then
        __cf_debug "Activating keep order."
        keepOrder="-V"
    fi

    if [ $((directive & shellCompDirectiveFilterFileExt)) -ne 0 ]; then
        # File extension filtering
        local filteringCmd
        filteringCmd='_files'
        for filter in ${completions[@]}; do
            if [ ${filter[1]} != '*' ]; then
                # zsh requires a glob pattern to do file filtering
                filter="\*.$filter"
            fi
            filteringCmd+=" -g $filter"
        done
        filteringCmd+=" ${flagPrefix}"

        __cf_debug "File filtering command: $filteringCmd"
        _arguments '*:filename:'"$filteringCmd"
    elif [ $((directive & shellCompDirectiveFilterDirs)) -ne 0 ]; then
        # File completion for directories only
        local subdir
        subdir="${completions[1]}"
        if [ -n "$subdir" ]; then
            __cf_debug "Listing directories in $subdir"
            pushd "${subdir}" >/dev/null 2>&1
        else
            __cf_debug "Listing directories in ."
        fi

        local result
        _arguments '*:dirname:_files -/'" ${flagPrefix}"
        result=$?
        if [ -n "$subdir" ]; then
            popd >/dev/null 2>&1
        fi
        return $result
    else
        __cf_debug "Calling _describe"
        if eval _describe $keepOrder "completions" completions -Q ${flagPrefix} ${noSpace}; then
            __cf_debug "_describe found some completions"

            # Return the success of having called _describe
            return 0
        else
            __cf_debug "_describe did not find completions."
            __cf_debug "Checking if we should do file completion."
            if [ $((directive & shellCompDirectiveNoFileComp)) -ne 0 ]; then
                __cf_debug "deactivating file completion"

                # Return 0 to indicate completion is finished and prevent zsh from
                # trying other completion algorithms (which could cause hanging).
                # We use NoFileComp directive to explicitly disable file completion.
                return 0
            else
                # Perform file completion
                __cf_debug "Activating file completion"

                # We must return the result of this command, so it must be the
                # last command, or else we must store its result to return it.
                _arguments '*:filename:_files'" ${flagPrefix}"
            fi
        fi
    fi
}

# don't run the completion function when being sourced or eval-ed
if [ "${funcstack[1]}" = "_cf" ]; then
    _cf
fi

