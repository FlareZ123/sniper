#!/usr/bin/env python3
"""Generate the suffix-resumable variant of the pinned spatial chain census.
Usage:
 python spatial_weight_resume68.py spatial_weight68.cpp spatial_weight_suffix68.cpp
 g++ -std=c++17 -O3 -march=native spatial_weight_suffix68.cpp -o spatial_weight_suffix68
 ./spatial_weight_suffix68 15 6 12 4 12 0 SHARD 4 0 SKIP
The first SKIP states of this shard are skipped, after the identical state
indexing and sharding test. Print every failing group (no first-ten cap).
"""
from pathlib import Path
import sys
s=Path(sys.argv[1]).read_text()
patches=[
 ('int t,e,h,n,kmin,kmax,step_limit,shard=0,shards=1,idle=0;',
  'int t,e,h,n,kmin,kmax,step_limit,shard=0,shards=1,idle=0;U skip=0,seen_shard=0;'),
 ('if(states%shards!=(U)shard)return;if(step_limit',
  'if(states%shards!=(U)shard)return;if(++seen_shard<=skip)return;if(step_limit'),
 ('if(fail<=10){','{'),
 ('if(argc>=10)idle=atoi(argv[9]);',
  'if(argc>=10)idle=atoi(argv[9]);if(argc>=11)skip=strtoull(argv[10],nullptr,10);'),
 ('<<" states "<<states<<" visited "',
  '<<" skip "<<skip<<" seen_shard "<<seen_shard<<" states "<<states<<" visited "')
]
for a,b in patches:
    assert s.count(a)==1,a
    s=s.replace(a,b)
Path(sys.argv[2]).write_text(s)
