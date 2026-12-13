#!/usr/bin/env python3
"""A20's filtered 510 skeletons, in the original order, as solver type matrices."""
import collections
import sys
import FanoStarSkeleton20 as a20

old_graphs = a20.graphs
a20.graphs = lambda m: old_graphs(m) if m < 4 else ()
xs = [x for x in a20.gen()
      if x["profile"][2] != 3 and x["profile"][1] != 5
      and tuple(x["profile"]) not in [(8,4,2),(10,4,1),(10,4,2)]]
assert len(xs) == 510
x = xs[int(sys.argv[1])]
k, ms, ss, es = x["active"], x["masks"], x["stars"], set(x["edges"])
ts = [(1,ms[i],ss[i],i) for i in range(k)]
for m,n in collections.Counter(ms[k:]).items():
    ts.append((n,m,m.bit_count(),-1))
ts.sort(key=lambda t:(-t[2],t[0],t[3]<0,t[1],t[3]))
print(len(ts),*x["profile"])
for q,m,s,i in ts:
    print(q,m,s,*(int(i>=0 and j>=0 and (min(i,j),max(i,j)) in es)
                    for _,_,_,j in ts))
