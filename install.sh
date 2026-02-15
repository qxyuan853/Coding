#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

# Load user profile to enable Maven if configured there.
if [[ -f "$HOME/.bash_profile" ]]; then
  # shellcheck disable=SC1090
  source "$HOME/.bash_profile"
fi

MAVEN_CMD=""
if [[ -x "$SCRIPT_DIR/mvnw" ]]; then
  MAVEN_CMD="$SCRIPT_DIR/mvnw"
elif command -v mvn >/dev/null 2>&1; then
  MAVEN_CMD="mvn"
else
  echo "Error: Maven not found. Install Maven or add mvnw." >&2
  exit 1
fi

# Prefer the provided JDK 17 path if it exists.
DEFAULT_JAVA_HOME="/Library/Java/JavaVirtualMachines/jdk-17.jdk/Contents/Home"
if [[ -d "$DEFAULT_JAVA_HOME" ]]; then
  export JAVA_HOME="$DEFAULT_JAVA_HOME"
  export PATH="$JAVA_HOME/bin:$PATH"
fi

if ! command -v java >/dev/null 2>&1; then
  echo "Error: Java not found. Install JDK 17+ or set JAVA_HOME." >&2
  exit 1
fi

JAVA_VERSION_STR="$(java -version 2>&1 | head -n 1)"
if ! echo "$JAVA_VERSION_STR" | grep -q '"17' ; then
  echo "Error: JDK 17 required. Detected: $JAVA_VERSION_STR" >&2
  echo "Hint: set JAVA_HOME to /Library/Java/JavaVirtualMachines/jdk-17.jdk/Contents/Home" >&2
  exit 1
fi

"$MAVEN_CMD" -q -DskipTests=false -Dtest=TestDemo test

echo "TestDemo completed."
