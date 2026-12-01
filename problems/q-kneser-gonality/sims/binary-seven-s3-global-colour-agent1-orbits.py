"""Reduce the split-filter stdout to orbit representatives.
Usage: python ...py split.out > reps.txt; then compile the C++ checker,
run it as ./colors reps.txt > colors.out 2> colors.log.
"""
import sys
from itertools import product, permutations
U=[t+8*a for t in range(2,8) for a in range(2)]; idx={u:i for i,u in enumerate(U)}
def lin(v,b):
    z=0
    for i,x in enumerate(b):
        if v>>i&1:z^=x
    return z
maps=[]
for b1 in range(2,8):
 for b2 in range(2,8):
  b=(1,b1,b2)
  if len({lin(t,b) for t in range(8)})<8: continue
  for shift,ell,c in product(range(2),range(8),range(2)):
   f=tuple(lin(u&7,b)^shift^((((u>>3)^((ell&u).bit_count()&1)^c)&1)<<3) for u in range(16))
   maps.append((f,[idx[f[u]] for u in U]))
assert len(maps)==768
GL2=[(a,b,a^b) for a,b in permutations(range(1,4),2)]
def act(x,g):return 0 if not x else g[x-1]
def normalize(m,off):
    ret=list(off)
    for s in range(2):
        basis={}
        for i,u in enumerate(U):
            if (m>>i)&1 != s:continue
            v=1|(u<<1); x=ret[i]
            while v:
                j=v.bit_length()-1
                if j in basis:
                    w,y=basis[j];v^=w;x^=y
                else:
                    basis[j]=(v,x);x=0;break
            ret[i]=x
    return tuple(ret)
configs={}
for l in open(sys.argv[1]):
    m,o=l.split()[0].split(':');m=int(m);o=tuple(map(int,o));configs.setdefault(m,set()).add(o)
assert sum(map(len,configs.values()))==246
counts=[]
for m,cs in sorted(configs.items()):
    autom=[]
    for f,p in maps:
        m2=sum(((m>>i)&1)<<p[i] for i in range(12))
        if m2==m:autom.append((f,p,0))
        if m2==m^4095:autom.append((f,p,1))
    rem=set(cs);orbits=[]
    while rem:
        o=min(rem);orb=set()
        for _,p,s in autom:
            for g0,g1 in product(GL2,repeat=2):
                out=[0]*12
                for i,x in enumerate(o):
                    s2=((m>>i)&1)^s
                    out[p[i]]=act(x,g0 if s2 else g1)
                orb.add(normalize(m,out))
        assert orb<=cs,(m,o,orb-cs)
        assert orb<=rem
        rem-=orb;orbits.append((o,len(orb)))
    counts.append(len(orbits))
    print(m,'autom',len(autom),'orbits',len(orbits),orbits,file=sys.stderr)
    for o,n in orbits:print(m,*o)
assert counts==[6,4,2,9,11]
