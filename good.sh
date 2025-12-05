#!/bin/bash

set -euo pipefail

bazel --ignore_all_rc_files test //:traefik_version_test
