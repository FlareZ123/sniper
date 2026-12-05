#!/usr/bin/env python3
"""Finite-window direct colon and Koszul diagnostics, arbitrary binary ideals."""
import random,functools
P=101
def rb(cols):
    piv={}
    for col in cols:
        col={i:v%P for i,v in col.items() if v%P}
        while col:
            i=max(col)
            if i not in piv:
                inv=pow(col[i],-1,P); piv[i]={j:v*inv%P for j,v in col.items()}; break
            v=col[i]
            for j,w in piv[i].items():
                n=(col.get(j,0)-v*w)%P
                if n:col[j]=n
                else:col.pop(j,None)
    return list(piv.values())
def sh(col,i):return {j+i:v for j,v in col.items()}
def mono(i):return {i:1}
def mul(g,h):
    r={}
    for i,a in g.items():
        for j,b in h.items():r[i+j]=(r.get(i+j,0)+a*b)%P
    return {i:a for i,a in r.items() if a}
def bincheck(gens):
    # Sparse vectors indexed by exponent of x in each ordinary degree.
    D=max(d for d,g in gens)
    d0,g0=min(gens,key=lambda x:x[0])
    lam=next(l for l in range(1,P) if sum(v*pow(-l,i,P) for i,v in g0.items())%P)
    @functools.lru_cache(None)
    def part(t,k):
        if k<0:return []
        return rb(sh(g,i) for d,g in gens if k-d>=t for i in range(k-d+1))
    def dims(t,k,dom=None):
        if dom is None:dom=[mono(i) for i in range(k+1)]
        T=part(t,k+1); r=len(T); off=k+2
        rows=T+[sh(g,off) for g in T]
        both=[{**sh(g,1),**sh(g,off)} for g in dom]
        def mulL(g):
            v=sh(g,1)
            for i,a in g.items():v[i]=(v.get(i,0)+lam*a)%P
            return v
        return len(rb(rows+both))-2*r, len(rb(T+[mulL(g) for g in dom]))-r
    fail3=fail2=fail1=-1
    for t in range(D+2):
        for k in range(2*D+t+1):
            rx,rL=dims(t+1,k)
            if k+1-rx>len(part(t,k)):fail3=t
            if k+1-rL>len(part(t,k)):fail1=t
            rx,rL=dims(t,k)
            if rL<rx:fail2=t
    reg=0
    # In degree q the Koszul complex of the fixed generator-degree block d
    # has spaces of dimensions h[q-2],2*h[q-1],h[q].
    for d in range(d0,D+1):
        for q in range(1,D+4):
            h=[]
            for j in (q,q-1,q-2):
                k=d+j
                h.append(len(part(j,k))-len(part(j+1,k)) if j>=0 else 0)
            rank1=h[0] # gr module generated in degree zero
            rank2=dims(q,d+q-2,part(q-2,d+q-2))[0] if q>=2 else 0
            assert 2*h[1]>=rank1+rank2 and h[2]>=rank2
            if 2*h[1]-rank1-rank2:reg=max(reg,q-1)
            if h[2]-rank2:reg=max(reg,q-2)
    return reg,fail1+1,fail3+1,fail2+1
if __name__=="__main__":
    rng=random.Random(5605); gslist=[]
    for _ in range(40):
        gs=[]
        for j in range(rng.randrange(1,6)):
            d=rng.randrange(1,6)
            g={i:rng.randrange(P) for i in range(d+1) if rng.random()<.6}
            if not any(g.values()):g={rng.randrange(d+1):1}
            gs.append((d,g))
        gslist.append(gs)
    for k in range(160):
        gs=[]
        for j in range(rng.randrange(1,7)):
            d=rng.randrange(1,8)
            g={i:rng.randrange(P) for i in range(d+1) if rng.random()<.5}
            if not any(g.values()):g={rng.randrange(d+1):1}
            gs.append((d,g))
        if k%3==0:gs=[(d+2,mul(g,{0:1,1:1,2:2})) for d,g in gs]
        if k%5==0:gs.extend([(7,{0:1}),(7,{7:1})])
        gslist.append(gs)
    counts={}
    for gs in gslist:
        v=bincheck(gs)
        assert len(set(v))==1,(gs,v)
        counts[v[0]]=counts.get(v[0],0)+1
    print("PASS",len(gslist),dict(sorted(counts.items())))
