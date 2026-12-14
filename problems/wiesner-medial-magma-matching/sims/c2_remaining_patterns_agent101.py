#!/usr/bin/env python3
"""C2 patterns only on the 843 supports outside the pinned A9 LRAT ledger.

The excluded indices are 0..639 except 322,327,354,356, as recorded in
rank-channel309-agent9.md and the cost309 CI ledger. This is a research
search scope, not an assertion that the retained supports are feasible.
"""
import hashlib
import itertools
import json
import sys
from collections import Counter
from c2_patterns_agent101 import patterns, check

total = 0
hist = Counter()
digest = hashlib.sha256()
default_filter = next((int(arg.split('=', 1)[1]) for arg in sys.argv[2:]
                       if arg.startswith('--defaults=')), None)
for index, line in enumerate(open(sys.argv[1])):
    if index < 640 and index not in (322, 327, 354, 356):
        continue
    support = tuple(map(int, line.split()))
    for mixed in sorted(patterns(support)):
        check(support, mixed)
        defaults = sum(row == (1,)*8 for row in mixed)
        if default_filter is not None and defaults != default_filter:
            continue
        total += 1
        hist[defaults] += 1
        raw = (' '.join(map(str, (index, *support, *itertools.chain.from_iterable(mixed))))+'\n').encode()
        digest.update(raw)
        sys.stdout.buffer.write(raw)
    if index % 20 == 0:
        print('at', index, 'patterns', total, file=sys.stderr, flush=True)
print(json.dumps({'scope': '843 supports outside pinned 636-support ledger',
                  'default_filter': default_filter,
                  'patterns': total, 'by_default_count': dict(hist),
                  'sha256': digest.hexdigest()}, sort_keys=True), file=sys.stderr)
