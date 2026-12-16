#!/usr/bin/env python3
# Independent Burnside profile count (only the supplied core classification is shared).
import json,sys,itertools
D=json.load(open(sys.argv[1]))
c=D[int(sys.argv[2])];var=set(map(int,sys.argv[3].split(',')));p=len(c['S']);pref=set(range(p))-var;b=len(var);N=int(sys.argv[4])
A={tuple(a[i] for i in sorted(pref)) for a in c['aut'] if {a[i] for i in var}==var}
short=[{i for i in range(p) if w>>i&1} for w in c['code'] if w.bit_count()==2]
assert all(s<=pref for s in short)
def fixed(a,forced):
    m=dict(zip(sorted(pref),a));unseen=set(pref);f=[1]+[0]*N
    while unseen:
        i=min(unseen);cyc={i};j=m[i]
        while j!=i:cyc.add(j);j=m[j]
        unseen-=cyc;L=len(cyc);g=[0]*(N+1)
        for k in ([1] if cyc&forced else range(1,13)):
            for s in range(N+1-L*k):g[s+L*k]+=f[s]
        f=g
    return sum(v*max(0,min(11*b,N-b-s)+1) for s,v in enumerate(f))
numerator=0
for a in A:
    for mask in range(1<<len(short)):
        forced=set().union(*(s for i,s in enumerate(short) if mask>>i&1))
        numerator+=(-1)**mask.bit_count()*fixed(a,forced)
assert numerator%len(A)==0
print('core',c['id'],'block',sorted(var),'prefix group',len(A),'profiles',numerator//len(A))
