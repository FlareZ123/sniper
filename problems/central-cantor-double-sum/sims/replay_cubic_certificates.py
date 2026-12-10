#!/usr/bin/env python3
"""Replay every listed classification. No timeouts; run from this directory.
Build: g++ -std=c++17 -O3 net_fast.cpp -o net_fast
"""
from cubic_pisot import Field,parameters,upper_cert,minimize
from net_intervals import net_graph
from short_relations import graph_short,restrict,dfa
import json,subprocess
from collections import Counter
cert=json.load(open('cubic_certificates.json'))
P=set(parameters());assert len(P)==452
seen={}
def add(p,s):
 p=tuple(p)
 assert p in P and p not in seen,p
 seen[p]=s
 print(p,s,flush=True)
for a,b,cs in cert['net_null_groups']:
 for c in cs:
  Q,R,gaps,bad=net_graph(Field(a,b,c))
  assert len(bad)==len(Q),(a,b,c)
  add((a,b,c),'null')
for p in cert['net_positive']:
 Q,R,gaps,bad=net_graph(Field(*p))
 assert len(bad)<len(Q),p
 add(p,'cantorval')
for a,b,c,L,k in cert['short_null']:
 f=Field(a,b,c);r,d=graph_short(f)
 M=minimize(dfa(restrict(r,d,L),50000))
 result=upper_cert(f,M,cap=k)
 assert result is not None and result[0]==k,(a,b,c,L,k)
 add((a,b,c),'null')
for key,s in [('fast_null','null'),('fast_positive','cantorval')]:
 for p in cert[key]:
  result=json.loads(subprocess.check_output(['./net_fast',*map(str,p),'1000000']))
  assert result['status']==s,(p,result)
  add(p,s)
assert Counter(seen.values())=={'null':321,'cantorval':3}
print('PASS',len(seen),'classified;',len(P)-len(seen),'unresolved')
