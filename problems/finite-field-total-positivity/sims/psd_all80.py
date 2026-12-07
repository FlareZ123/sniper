#!/usr/bin/env python3
"""Independent exact normalized PSD5 counts and Legendre trace diagnostics.
Uses digit-polynomial fields with irreducibility by trial monic divisors,
NumPy only for integer table operations. No cohomological premise is used by
this finite diagnostic. The recurrence and formulas are proved in the note.
"""
from itertools import product
import numpy as np


def poly_mod(a, f, p):
    a = list(a)
    while len(a) >= len(f):
        c = a[-1] % p
        for i in range(len(f)):
            a[len(a)-len(f)+i] = (a[len(a)-len(f)+i]-c*f[i])%p
        a.pop()
    return a


def irreducible(p, k):
    if k == 1:
        return (0, 1)
    divisors = [tuple(a)+(1,) for d in range(1,k//2+1)
                for a in product(range(p),repeat=d)]
    for a in product(range(p),repeat=k):
        if a[0] == 0:
            continue
        f = tuple(a)+(1,)
        if all(any(poly_mod(f,g,p)) for g in divisors):
            return f
    raise AssertionError('no irreducible polynomial')


def tables(p,k):
    q=p**k
    f=irreducible(p,k)
    v=np.arange(q,dtype=np.int64)
    ds=[v//p**i%p for i in range(k)]
    add=sum(((d[:,None]+d[None,:])%p)*p**i for i,d in enumerate(ds))
    neg=sum((-d%p)*p**i for i,d in enumerate(ds))
    coeff=[np.zeros((q,q),dtype=np.int64) for _ in range(2*k-1)]
    for i in range(k):
        for j in range(k):
            coeff[i+j]+=ds[i][:,None]*ds[j][None,:]
    for j in range(2*k-2,k-1,-1):
        c=coeff[j]%p
        for i in range(k):
            coeff[j-k+i]-=c*f[i]
    mul=sum((coeff[i]%p)*p**i for i in range(k))
    sq=mul[v,v]
    chi=-np.ones(q,dtype=np.int64)
    chi[sq]=1
    chi[0]=0
    return add,neg,mul,sq,chi,f


def direct(p,k):
    q=p**k
    add,neg,mul,sq,ch,f=tables(p,k)
    e=int(ch[neg[1]])
    D=np.where(ch[add[1,neg[sq]]] >= 0)[0]
    # normalized d ones, rest zero; check all three 2-minors literally.
    N=[]; Z=[]
    v=np.arange(q)
    for d in range(4):
        a,b,c=(int(d>=1),int(d>=2),int(d>=3))
        X=v[ch[add[a*b,neg[sq]]] >= 0]
        Y=v[ch[add[a*c,neg[sq]]] >= 0]
        W=v[ch[add[b*c,neg[sq]]] >= 0]
        y,z=np.meshgrid(Y,W,indexing='ij')
        # determinant a*b*c + 2xyz - a z^2 - b y^2 - c x^2
        pre=add[a*b*c,neg[add[mul[a,sq[z]],mul[b,sq[y]]]]]
        yz=mul[y,z]
        n=zero=0
        for x in X:
            delta=add[add[pre,neg[mul[c,sq[x]]]],mul[2,mul[x,yz]]]
            n+=int(np.sum(ch[delta]>=0)); zero+=int(np.sum(delta==0))
        N.append(n);Z.append(zero)
    # direct full Legendre moment, including square-weighted version
    base=mul[v,add[v,neg[1]]]
    at=np.array([-int(np.sum(ch[mul[base,add[v,neg[t]]]])) for t in range(q)])
    Lall=int(np.sum(at[2:]**2)); Lsq=int(np.sum(at[(ch==1)&(v!=1)]**2))
    Ltw=int(np.sum(ch[2:]*at[2:]**2)); T=2*Lsq-(q-3)*q; u=-4-T
    assert Lall==q*q-2*q-3 and T==q-3+Ltw
    # independent uniform formula (all integer numerators)
    n=q-e; d=(n+2)//2
    if e==1:
        npred=[q**3-(q-1)**3//2,q*q+(q-1)*(q+(q*q-1)//2),
               2*q*q+(d-2)*(2*q-1+(q-1)**2//2),
               (q**3+16*q*q-24*q+25-u)//16]
        zpred=[q**3-(q-1)**3,q*q+(q-1)**2,
               2*q+(d-2)*(2*q-1),(n*n+4)//2]
    else:
        npred=[1,1,d,(q**3+4*q*q+24*q+37-u)//16]
        zpred=[1,1,d,(n*n+4)//2]
    assert N==npred and Z==zpred,(p,k,N,npred,Z,zpred)
    s=(q-1)//2; weights=[1,3*s,3*s*s,s**3]
    P=sum(x*y for x,y in zip(N,weights));sing=sum(x*y for x,y in zip(Z,weights))
    R1=(q**3-1)//2; M=(q*q+q+e*(q-1))//2; L=(q+2+e)//2
    R2=(M**3-1-L*(q**3-1))//(2*n)
    assert sing==1+R1+R2
    print(f'p={p:2d} k={k} q={q:4d} eps={e:+d} f={f} N={N} Z={Z} u={u:7d} total={P} rank2={R2}',flush=True)
    return u


def main():
    count=0
    for p,maxk in [(3,6),(5,4),(7,3),(11,2),(13,2),(17,2),(19,2),(23,1),(29,1),(31,1),(37,1),(41,1),(43,1),(47,1)]:
        prev2,prev=2,None
        for k in range(1,maxk+1):
            u=direct(p,k)
            if k==1:
                tr=u;prev=u
            else:
                assert u==tr*prev-p**3*prev2,(p,k,u,tr*prev-p**3*prev2)
                prev2,prev=prev,u
            count+=1
    print('PASS',count,'literal fields, all 4 normalized diagonal patterns, all zero-determinant counts, full and twisted Legendre moments, trace recurrence, rank-two formula')

if __name__=='__main__':main()
