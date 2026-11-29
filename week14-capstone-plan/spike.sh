#!/bin/bash
# spike.sh - can repeated web errors be grouped without counting INFO lines?
mkdir -p testdata
printf '%s\n' \
   '[INFO] Physics simulation loaded.' \
   'TypeError: canvas is null at physics.js:18' \
   'ReferenceError: gravity is not defined at physics.js:42' \
   'TypeError: canvas is null at physics.js:18' \
   '[HTML] Error: unclosed tag <section> at index.html:27' \
   'Failed to load resource: 404 /scripts/forces.js' \
   '[INFO] Simulation step 404 completed.' > testdata/physics.log
awk '/TypeError:|ReferenceError:|\[HTML\] Error:|Failed to load resource:/' testdata/physics.log | sort | uniq -c | sort -rn

