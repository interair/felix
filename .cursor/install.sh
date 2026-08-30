#!/usr/bin/env bash
# Idempotent build of the core Apache Felix runtime (framework + main).
#
# These two modules are the representative end-to-end product: `main` embeds the
# `framework` and produces a runnable felix.jar plus the Gogo shell bundles. The
# full multi-module reactor is a large collection of vintage sub-projects and is
# intentionally out of scope for the default dev bootstrap.
set -euo pipefail

# Felix's framework module compiles against the jsr14 target, which only JDK 7
# understands. Build everything with JDK 7 + Maven 3.6.3.
export JAVA_HOME="${JDK7_HOME:-/opt/jdk7}"
export PATH="$JAVA_HOME/bin:$PATH"

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_root"

echo "Building org.apache.felix.framework ..."
( cd framework && mvn -B -Dpackaging=bundle clean install )

echo "Building org.apache.felix.main (produces bin/felix.jar) ..."
( cd main && mvn -B -Dpackaging=bundle clean install )

echo "Felix core build complete: $(ls -1 "$repo_root"/main/bin/felix.jar)"
