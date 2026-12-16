#!/usr/bin/env python3
"""Exact necessary-condition enumeration for a 21-edge P cell at n=90.
Assume one matching Q (column 0), other two Q have four internal edges.
Only component-level ports are enumerated, hence this is a relaxation.
"""
from itertools import combinations, permutations, product
from collections import Counter
from functools import lru_cache

PATTERNS = [(6,3),(5,4),(5,3,1),(4,4,1),(4,3,2),(4,3,1,1),(3,3,2,1),(3,3,1,1,1),(3,3,3)]

def cols(m, fixed=False):
    for pat in PATTERNS:
        odd=tuple(x for x in pat if x%2); even=tuple(x for x in pat if not x%2)
        if len(odd)!=m:continue
        if fixed:
            yield odd+even+(0,)*(12-len(pat));continue
        for o in sorted(set(permutations(odd))):
            for inds in permutations(range(m,12),len(even)):
                c=list(o)+(12-m)*[0]
                for i,x in zip(inds,even):c[i]=x
                yield tuple(c)

def gtypes():
    for m in [1,3]:
        c=list(set(cols(m)))
        found=set()
        for a,b,d in product(cols(m,True),c,c):
            t=tuple(sorted(x for x in zip(a,b,d) if any(x)))
            if t not in found:
                found.add(t);yield t

def compositions(n,k):
    if k==1:
        yield (n,);return
    for a in range(n+1):
        for b in compositions(n-a,k-1):yield (a,)+b

def graphs(G, stat):
    k=len(G); z=12-k
    # A vertex of zero in all g columns has d=2 by the matching singleton constraint.
    always=[i for i,g in enumerate(G) if min(g)>0]
    pairs=[(i,j) for i,j in combinations(always,2) if min(a+b for a,b in zip(G[i],G[j]))>=3]
    if not pairs:return
    L=[tuple(2+(sum(g)-x)//2 for x in g) for g in G]
    lo=[max(x) for x in L]
    hi=[min(11,min(x+6 for x in l),l[0]+3*min(2,G[i][0]//2)) for i,l in enumerate(L)]
    if any(a>b for a,b in zip(lo,hi)):return
    allowed=[(i,j) for i,j in combinations(range(k),2) if min(a+b for a,b in zip(G[i],G[j]))>=1]
    need=21-2*z
    if not 0<=need<=len(allowed):return
    for counts in compositions(z,len(pairs)):
        deg0=[0]*k;zs=[]
        for (i,j),n in zip(pairs,counts):
            deg0[i]+=n;deg0[j]+=n;zs.extend([(i,j)]*n)
        if any(deg0[i]>hi[i] for i in range(k)):continue
        for E in combinations(allowed,need):
            deg=deg0.copy();adj=[0]*12
            for i,j in E:deg[i]+=1;deg[j]+=1;adj[i]|=1<<j;adj[j]|=1<<i
            if any(not lo[i]<=deg[i]<=hi[i] for i in range(k)):continue
            for q,(i,j) in enumerate(zs,k):adj[q]=(1<<i)|(1<<j);adj[i]|=1<<q;adj[j]|=1<<q
            gg=G+((0,0,0),)*z
            ok=True
            for i,j,l in combinations(range(12),3):
                e=((adj[i]>>j)&1)+((adj[i]>>l)&1)+((adj[j]>>l)&1)
                if e>=2 and any(gg[i][c]+gg[j][c]+gg[l][c]<2*e-1 for c in range(3)):
                    ok=False;break
            if not ok:continue
            R=[tuple(deg[i]-v for v in L[i]) for i in range(k)]
            assert all(sum(r[j] for r in R)==9 for j in range(3))
            stat['graphs']+=1
            yield E,zs,R

@lru_cache(None)
def port_options(G,R,j,kind):
    sizes=(2,2,2) if kind==3 else (2,4)
    cap=tuple(s*3//2 for s in sizes)
    rowopts=[]
    for g,r in zip(G,R):
        maxes=tuple(min(s,g[j]//2) if s==2 else s for s in sizes)
        rowopts.append([v for v in product(*(range(x+1) for x in maxes)) if sum(v)==r[j]])
    found=[]
    for rows in product(*rowopts):
        cols=tuple(zip(*rows))
        if tuple(map(sum,cols))!=cap:continue
        if kind==3 and cols!=tuple(sorted(cols)):continue
        found.append(cols)
    return tuple(found)

def cut_profiles(k,E,zs):
    res=[]
    for mask in range(1,1<<k):
        nr=mask.bit_count(); c=sum(((mask>>i)^(mask>>j))&1 for i,j in E)
        deg=[((mask>>i)&1)+((mask>>j)&1) for i,j in zs]
        c+=sum(deg);ds=sorted(2-2*a for a in deg)
        for z in range(len(ds)+1):
            if z:c+=ds[z-1]
            res.append((mask,nr+z,c))
    return res

def check(G,E,zs,R,port,ks):
    k=len(G)
    profiles=cut_profiles(k,E,zs)
    sizes=[(1,1,1) if t==3 else (1,2) for t in ks]
    vals={}
    for mask in range(1,1<<k):
        rj=[sum(r[j] for i,r in enumerate(R) if mask>>i&1) for j in range(3)]
        a=[[sum(x[i] for i in range(k) if mask>>i&1) for x in pp] for pp in port]
        mats=[]
        for l in range(3):
            tt=[(w,v) for j in range(3) if j!=l for w,v in zip(sizes[j],a[j])]
            best=[0]*7
            for w,v in tt:
                for t in range(6,w-1,-1):best[t]=max(best[t],best[t-w]+v)
            mats.append(best)
        vals[mask]=(rj,mats)
    for mask,c,b in profiles:
        rj,mats=vals[mask];r=sum(rj)
        for l in range(3):
            if 2*(b+r-2*mats[l][min(6,(15-c)//2)])<3*c:
                return False
            if c<=9 and 2*(b+r-2*rj[l]-2*mats[l][(9-c)//2])<3*c:
                return False
    return True

def main(ks=(3,4,4)):
    stat=Counter(); survivors=[]
    for G in gtypes():
        stat['gtypes']+=1
        for E,zs,R in graphs(G,stat):
            opts=[port_options(G,tuple(R),j,kind) for j,kind in enumerate(ks)]
            if not all(opts):continue
            stat['graphs_with_ports']+=1
            for p in product(*opts):
                stat['ports']+=1
                if check(G,E,zs,R,p,ks):
                    stat['survivors']+=1
                    survivors.append((G,E,zs,R,p))
                    if stat['survivors']<=3: print('SURVIVOR',survivors[-1],flush=True)
    print(dict(stat),flush=True)
    return survivors

if __name__=='__main__':
    assert not main()
