#!/usr/bin/env python3
"""Independent integer-only replay of cohort-split and anticode Hall certificates.
Requires verify_conditioned_and80.py (or verify80.py locally) for the elementary
composition/orbit routines. No LP, numpy, numba or floating arithmetic.
"""
import json, sys
from itertools import product
from functools import lru_cache
from math import comb
from pathlib import Path
try:
    from verify_conditioned_and80 import compositions, overlap, q, partitions_by_v, canonical, orbit, owner_domains, grid, hall_orbit
except ModuleNotFoundError:
    from verify80 import compositions, overlap, q, partitions_by_v, canonical, orbit, owner_domains, grid, hall_orbit

def balanced(q,t):
    a,b=divmod(t,q)
    return q*comb(a,2)+a*b

def joint_canonical(g,z,G):
    a=list(g);b=list(z)
    for ix in G:
        for i,(x,y) in zip(ix,sorted(((g[j],z[j]) for j in ix),reverse=True)):
            a[i]=x;b[i]=y
    return tuple(a),tuple(b)

def check(k,v,rec):
    assert 1<=k<=5 and sum(v)==12-k and len(v)==6 and min(v)>=0 and max(v)<=3 and tuple(sorted(v[1:],reverse=True))==v[1:]
    G=partitions_by_v(v);D=owner_domains(v);assert all(D)
    assert rec['k']==k and tuple(rec['v'])==v and rec['split']
    u=12-k;N=[u,k]+list(map(len,G));W12=grid(12);Wu=grid(u)
    kinds=['whole','square0','cross0']+(['cross1'] if k>=2 else [])
    epi={(kind,i):0 for kind in kinds for i in range(len(G))}
    qv=q(v);rhs=0;rows=[];seen=set()
    for key,w in rec['weights']:
        assert type(w) is int and w>0
        s=json.dumps(key,separators=(',',':'));assert s not in seen;seen.add(s)
        name=key[0]
        if name=='N':
            _,i,sign=key;assert 0<=i<len(N) and sign in (-1,1)
            rhs+=w*sign*N[i]
            fn=lambda typ,h,g,z,i=i,sign=sign:sign if typ==i else 0
        elif name in ('sub','mix','ball'):
            _,x=key;x=tuple(x);assert len(x)==(6 if name=='mix' else 7) and min(x)>=0 and canonical(x,G)
            if name=='sub':assert sum(x)==10
            elif name=='mix':assert sum(x)==3
            else:assert sum(x)>=10 and sum(x)<=28
            O=orbit(x,G);rhs+=w*len(O)
            if name=='sub':fn=lambda typ,h,g,z,O=O:sum(all(a<=b for a,b in zip(s,h)) for s in O)
            elif name=='mix':fn=lambda typ,h,g,z,O=O:0 if g is None else sum(all(a<=b for a,b in zip(s,g)) for s in O)
            else:
                threshold=(sum(x)+11)//2
                fn=lambda typ,h,g,z,O=O,threshold=threshold:sum(overlap(h,s)>=threshold for s in O)
        elif name=='E':
            assert len(key)==1;rhs+=21*w
            fn=lambda typ,h,g,z:0 if g is None else 12-max(g)
        elif name=='cap':
            _,kind=key
            if kind=='whole':
                rhs+=w*(2*9*comb(12,2)-2*(qv+comb(k,2))-2*k*comb(k,2))
                for i in range(len(G)):epi['whole',i]+=w
                fn=lambda typ,h,g,z:0 if g is None else 2*q(g)
            elif kind=='zero':
                rhs+=w*(2*9*comb(u,2)-2*qv)
                for i in range(len(G)):epi['square0',i]+=w;epi['cross0',i]+=w
                fn=lambda typ,h,g,z:0 if g is None else 2*q(tuple(a-b for a,b in zip(g,z)))
            else:
                assert kind=='one' and k>=2;rhs+=w*2*(9-k-1)*comb(k,2)
                for i in range(len(G)):epi['cross1',i]+=w
                fn=lambda typ,h,g,z:0 if g is None else 2*q(z)
        elif name in ('mass','tangent'):
            _,kind,i,s=key;assert 0<=i<len(G)
            ix=G[i];vg=sum(v[j] for j in ix)
            def mass(typ,h,g,z,kind=kind,ix=ix):
                if kind=='whole':return sum(h[j] for j in ix) if g is None else -sum(g[j] for j in ix)
                if kind=='square0':return (1 if typ==0 else -1)*sum(h[j] for j in ix) if g is None else sum(2*z[j]-g[j] for j in ix)
                assert kind in ('cross','cross0','cross1')
                return (sum(h[j] for j in ix) if typ==1 else 0) if g is None else -sum(z[j] for j in ix)
            if name=='mass':
                assert kind in ('square0','cross') and s in (-1,1)
                constant=vg if kind=='square0' else 0;cap=len(ix)*(u*u if kind=='square0' else u*k)
                rhs+=w*(cap+constant if s==1 else -constant)
            else:
                assert kind in kinds and type(s) is int and s>=0
                if kind=='whole':vals=W12;constant=vg
                elif kind=='square0':vals=Wu;constant=vg
                elif kind=='cross0':vals=[2*balanced(k,t) for t in range(u*k+1)];constant=0
                else:vals=[2*balanced(u,t) for t in range(u*k+1)];constant=0
                rhs+=w*(len(ix)*max(s*t-y for t,y in enumerate(vals))+s*constant);epi[kind,i]-=w
            fn=lambda typ,h,g,z,s=s,mass=mass:s*mass(typ,h,g,z)
        elif name=='cohortHall':
            _,typ0,desc,plus=key;assert typ0 in (0,1) and plus in (0,1) and (typ0==0 or plus==0)
            O=hall_orbit(desc,G);assert len(O[0][1])+plus>0
            rhs-=w*plus*sum(sum(v[i] for i in L) for L,U in O)
            def fn(typ,h,g,z,O=O,typ0=typ0,plus=plus):
                if g is None:
                    return -sum(min(sum(h[i] for i in L),len(U)+plus) for L,U in O) if typ==typ0 else 0
                own=max(range(6),key=g.__getitem__)
                return sum(sum(g[i]-z[i] if typ0==0 else z[i] for i in L) for L,U in O if own in U)
        else:raise ValueError(key)
        rows.append((w,fn))
    assert min(epi.values())>=0,epi
    H=[[(7+g[0],)+g[1:]+(0,) for g in d] for d in D]
    B1=(6+v[0],)+v[1:]+(k+1,)
    mins=[];counts=[]
    for typ,num in enumerate(N):
        if not num:mins.append(0);counts.append(0);continue
        if typ<2:
            def candidates():
                for x in compositions(19-typ*(k+1),6):
                    if not canonical(x,G):continue
                    h=x+(typ*(k+1),)
                    if overlap(h,B1)>9:continue
                    if all(any(overlap(h,g)<=9 for g in d) for d in H):yield h,None,None
        else:
            def candidates():
                seen=set()
                for i in G[typ-2]:
                    for g in D[i]:
                        for z in compositions(k,6):
                            if any(a>b for a,b in zip(z,g)):continue
                            gg,zz=joint_canonical(g,z,G)
                            if (gg,zz) not in seen:
                                seen.add((gg,zz));yield (7+gg[0],)+gg[1:]+(0,),gg,zz
        scores=[sum(w*fn(typ,h,g,z) for w,fn in rows) for h,g,z in candidates()]
        assert scores,(k,v,typ);mins.append(min(scores));counts.append(len(scores))
    gap=sum(n*d for n,d in zip(N,mins))-rhs
    assert gap==rec['gap'] and gap>0,(k,v,gap,rec['gap'],mins,rhs)
    print('PASS',k,''.join(map(str,v)),'gap',gap,'row representatives',sum(counts),flush=True)
    return gap,sum(counts)
if __name__=='__main__':
    data=json.loads(Path(sys.argv[1]).read_text());data=[data] if isinstance(data,dict) else data
    for rec in data:check(rec['k'],tuple(rec['v']),rec)
