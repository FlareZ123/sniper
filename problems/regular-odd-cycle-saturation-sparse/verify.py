#!/usr/bin/env python3
"""Exact integer checks for sparse complete (ell,1)-sum-free constructions."""
from functools import reduce
from random import Random

def radices(ell,d,q):
    g=(2-d-q)%(ell+1)
    assert d>=2*g and q>=2
    rs=[2]*(d-2*g)+[4]*g+[q]
    D=sum(b-1 for b in rs)
    assert (D-1)%(ell+1)==0
    return rs,(D-1)//(ell+1)

def weight(x,rs):
    w=0
    for b in rs:
        x,a=divmod(x,b); w+=a
    assert x==0
    return w

def params(ell,n):
    assert ell>=4 and ell%2==0
    # An integer surrogate for log2(n) avoids floating-point rounding.
    L=n.bit_length()
    H=1<<((2*n//L).bit_length()-1)
    d=H.bit_length()-1
    B=(n+ell-1)//2 if n%2 else n//2+ell
    # Choose q in its required congruence class, with c>=ell*H.
    qmax=(B-ell*(ell+1)*H)//(ell*H)
    q0=(B*pow(ell*H,-1,ell+1))%(ell+1)
    q=qmax-(qmax-q0)%(ell+1)
    c=(B-ell*q*H)//(ell+1)
    rs,t=radices(ell,d,q)
    assert t>=q-1 and ell*H<=c<2*ell*H
    assert n==2*ell*q*H+2*(ell+1)*c+(-ell+1 if n%2 else -2*ell)
    return d,q,c,rs,t

def construct(ell,d,q,c,odd=True):
    rs,t=radices(ell,d,q)
    assert t>=q-1 and c>=ell*(1<<d)
    H=1<<d; P=q*H-1; M=P+c
    n=2*ell*M+2*c+(ell+1 if odd else 0)
    T={x for x in range(P+1) if weight(x,rs)<=t}
    X=set(range(c))|{M-x for x in T}
    if odd:
        S={2*x+1 for x in X}
        S|={(-x)%n for x in S}
    else:
        S={(n//2+x)%n for x in X}|{(n//2-x)%n for x in X}
    assert 0 not in S and len(S)==2*(c+len(T))-(not odd) and S=={(-x)%n for x in S}
    return n,S,T,rs,t

def sumset_mask(mask,S,n):
    allbits=(1<<n)-1
    out=0
    for s in S:
        out|=((mask<<s)&allbits)|(mask>>(n-s))
    return out

def check_cyclic(ell,d,q,c,odd=True):
    n,S,T,rs,t=construct(ell,d,q,c,odd)
    mask=1
    for _ in range(ell): mask=sumset_mask(mask,S,n)
    smask=sum(1<<s for s in S)
    assert mask^smask==(1<<n)-1 and not (mask&smask),(ell,d,q,c,n)
    # This implies no odd zero-sum of length ell+1 by symmetry.
    return n,len(S)

def check_digits(ell,d,q):
    rs,t=radices(ell,d,q); P=q*(1<<d)-1
    T={x for x in range(P+1) if weight(x,rs)<=t}
    mask=1; clip=(1<<(P+1))-1
    for _ in range(ell):
        mask=reduce(int.__or__,(mask<<x for x in T),0)&clip
    for x in range(P+1):
        assert ((mask>>(P-x))&1)==(x not in T)
    return P+1

def check_paths(ell,d,q,c,odd):
    n,S,_,_,_=construct(ell,d,q,c,odd)
    # Layered predecessor maps give exact ell-step walks to every nonedge of 0.
    layer={0:None}; predecessors=[]
    for _ in range(ell):
        nxt={}
        for x in layer:
            for s in S:
                nxt.setdefault((x+s)%n,x)
        predecessors.append(nxt); layer=nxt
    checked=0; padded=0
    for y in range(1,n):
        if y in S: continue
        v=y; path=[v]
        for pred in reversed(predecessors):
            v=pred[v]; path.append(v)
        path.reverse()
        assert path[0]==0
        while len(set(path))<len(path):
            i,j=next((i,j) for i in range(len(path)) for j in range(i+1,len(path)) if path[i]==path[j])
            assert (j-i)%2==0
            path=path[:i]+path[j:]
        if len(path)<ell+1: padded+=1
        while len(path)<ell+1:
            a,b=path[:2]; old=set(path)
            s=next(s for s in S if (a+s)%n not in old and (b+s)%n not in old)
            path=[a,(a+s)%n,(b+s)%n]+path[1:]
        assert len(path)==ell+1==len(set(path)) and path[0]==0 and path[-1]==y
        assert all((b-a)%n in S for a,b in zip(path,path[1:]))
        checked+=1
    return checked,padded

def main():
    digits=0
    for ell in (4,6,8,10):
        for d in range(2,10):
            for q in range(2,5):
                g=(2-d-q)%(ell+1)
                if d>=2*g:
                    digits+=check_digits(ell,d,q)
    print('PASS digit reflection:',digits,'integer positions',flush=True)
    cyclic=[]
    for ell,d,q in [(4,4,2),(4,5,2),(4,6,2),(4,7,3),(4,9,3),(6,6,2),(6,7,2),(8,8,2)]:
        g=(2-d-q)%(ell+1)
        if d<2*g: continue
        rs,t=radices(ell,d,q)
        if t<q-1: continue
        H=1<<d
        for c in [ell*H,ell*H+1]:
            for odd in (False,True):
                n,k=check_cyclic(ell,d,q,c,odd)
                cyclic.append((ell,d,q,c,n,k))
                print('PASS cyclic',cyclic[-1],flush=True)
    print('PASS cyclic total',len(cyclic),'orders',sum(x[4] for x in cyclic),'residues',flush=True)
    paths=[check_paths(4,4,2,64,odd) for odd in (False,True)]
    print('PASS distinct-vertex saturation paths',paths,flush=True)
    rng=Random(20261203); count=0
    # For astronomical orders test parameter arithmetic, not enumeration.
    for ell in (4,6,8,10,12,16,20,30):
        for bits in (100*(ell+1)**2,200*(ell+1)**2,400*(ell+1)**2):
            for _ in range(100):
                n=(1<<(bits-1))|rng.getrandbits(bits-1)
                d,q,c,rs,t=params(ell,n)
                assert sum(r-1 for r in rs)==(ell+1)*t+1
                count+=1
    print('PASS arbitrary order parameter arithmetic',count,flush=True)

if __name__=='__main__': main()
