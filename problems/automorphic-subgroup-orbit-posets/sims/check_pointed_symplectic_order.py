#!/usr/bin/env python3
"""Exhaustive small-dimensional checks for pointed and power-center tables."""
from itertools import product

def vector_space(p,d):
    vectors=list(product(range(p),repeat=d)); idx={v:i for i,v in enumerate(vectors)}
    add=[[idx[tuple((x+y)%p for x,y in zip(a,b))] for b in vectors] for a in vectors]
    mul=[[idx[tuple(c*x%p for x in a)] for c in range(p)] for a in vectors]
    def spaces():
        start=frozenset([0]); seen={start}; queue=[start]
        for U in queue:
            covered=set(U)
            for v in range(len(vectors)):
                if v in covered: continue
                W=frozenset(add[u][w] for u in U for w in mul[v])
                covered.update(W)
                if W not in seen: seen.add(W);queue.append(W)
        return queue
    return vectors,idx,spaces

def logp(k,p):
    ans=0
    while k>1: assert k%p==0; k//=p; ans+=1
    return ans

def pointed_fits(a,b):
    r,t,x=a; R,T,y=b
    if r>R or t>T: return False
    if x=='A': return y=='A' or (y=='B' and r<R)
    if x=='B': return y=='B'
    if y=='A': return x=='C' and t<T
    if y=='B':
        return (x=='C' and r<R and t<T) or (x=='D' and t<T) or (x=='E' and r<R)
    if y=='C': return x=='C'
    if y=='D': return x=='D' or (x in 'CE' and r<R)
    if y=='E': return x=='E' or (x in 'CD' and t<T)
    assert False

def power_fits(a,b):
    r,t,x=a; R,T,y=b
    if r>R or t>T: return False
    if x=='I': return True
    if y=='I': return False
    if x=='0': return y=='0'
    if y=='0': return (x=='C' and t<T) or (x=='E' and r<R)
    if y=='C': return x=='C' or (x=='E' and r<R)
    if y=='E': return x=='E' or (x=='C' and t<T)
    assert False

def audit(p,n,central):
    d=2*n+int(central); vec,idx,spaces=vector_space(p,d); allspaces=spaces()
    def beta(a,b): return sum(a[2*i]*b[2*i+1]-a[2*i+1]*b[2*i] for i in range(n))%p
    e=(1,)+(0,)*(d-1); ei=idx[e]
    def label(U):
        if central:
            # projection to the kernel of the power functional
            M=[vec[v] for v in U if vec[v][-1]==0]
        else: M=[vec[v] for v in U]
        rad=[u for u in M if all(beta(u,v)==0 for v in M)]
        s=logp(len(rad),p); r=(logp(len(M),p)-s)//2;t=r+s
        if central:
            if len(M)==len(U): return (r,t,'I')
            v=next(vec[v] for v in U if vec[v][-1]==1)
            if v[:-1]+(0,) in M: tag='0'
            elif any(beta(v,w) for w in rad): tag='E'
            else: tag='C'
        else:
            if ei in U: tag='A' if e in rad else 'B'
            elif any(beta(e,v) for v in rad): tag='E'
            elif any(beta(e,v) for v in M): tag='D'
            else: tag='C'
        return (r,t,tag)
    labels=[label(U) for U in allspaces]; reps={a:U for a,U in zip(labels,allspaces)}
    fits=power_fits if central else pointed_fits
    for b,T in reps.items():
        actual={a for a,U in zip(labels,allspaces) if U<=T}
        expect={a for a in reps if fits(a,b)}
        assert actual==expect,(p,n,central,b,actual-expect,expect-actual)
    print('PASS',p,n,'central' if central else 'pointed','subspaces',len(allspaces),'types',len(reps),flush=True)
if __name__=='__main__':
    for p,n,central in [(3,1,False),(3,2,False),(5,1,False),(3,1,True),(3,2,True),(2,2,False)]: audit(p,n,central)
