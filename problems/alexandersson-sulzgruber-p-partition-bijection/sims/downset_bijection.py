#!/usr/bin/env python3
"""Exhaustive forward/inverse verification for natural posets through n=4."""
from itertools import permutations, product


def posets(n):
    pairs = [(i,j) for i in range(n) for j in range(i+1,n)]
    for mask in range(1<<len(pairs)):
        le = [{i} for i in range(n)]
        for k,(i,j) in enumerate(pairs):
            if mask>>k&1: le[j].add(i)
        if all(le[i] <= le[j] for j in range(n) for i in le[j]):
            yield le


def orders(le):
    n=len(le)
    for k in range(1,n+1):
        for f in product(range(k),repeat=n):
            if len(set(f))==k and all(f[y]<=f[x] for x in range(n) for y in le[x]):
                yield f


def blocks(f):
    return [[x for x in range(len(f)) if f[x]==j] for j in range(max(f)+1)]


def typ(f): return tuple(map(len,blocks(f)))


def roots(le, f):
    rr=[]
    for B in blocks(f):
        rs=[x for x in B if all(x in le[y] for y in B)]
        if len(rs)!=1:return None
        rr.append(rs[0])
    return rr


def refinement(alpha,beta):
    out=[]; j=0; used=0
    for a in alpha:
        if j==len(beta):return None
        out.append(j); used+=a
        if used>beta[j]:return None
        if used==beta[j]:j+=1;used=0
    return out if j==len(beta) and used==0 else None


def forward(le, sigma, f0):
    B=blocks(f0)
    labels={x:y for x,y in zip((x for b in B for x in b),sigma)}
    fine=[]; word=[]
    for b in B:
        maxima={x:max(labels[y] for y in le[x] if y in b) for x in b}
        for m in sorted(set(maxima.values())):
            C=[x for x in b if maxima[x]==m]
            r=next(x for x in C if labels[x]==m)
            fine.append(C)
            word.extend(labels[x] for x in C if x!=r)
            word.append(m)
    f=[None]*len(f0)
    for j,C in enumerate(fine):
        for x in C:f[x]=j
    return tuple(word),tuple(f)


def inverse(le, tau, f, beta):
    rr=roots(le,f);assert rr is not None
    B=blocks(f);alpha=typ(f); R=refinement(alpha,beta);assert R is not None
    labels={};f0=tuple(R[i] for i in f);k=0
    for C,r in zip(B,rr):
        for x in [x for x in C if x!=r]+[r]:
            labels[x]=tau[k];k+=1
    return tuple(labels[x] for b in blocks(f0) for x in b),f0


def consistent(tau,alpha,beta):
    R=refinement(alpha,beta)
    if R is None:return False
    last=-1; prev=-1;k=0
    for a,j in zip(alpha,R):
        block=tau[k:k+a];k+=a
        if block[-1]!=max(block):return False
        if prev==j and block[-1]<=last:return False
        last=block[-1];prev=j
    return True


def check(n):
    perms=list(permutations(range(1,n+1))); np=0; total=0
    for le in posets(n):
        np+=1; fs=list(orders(le)); fsstar=[f for f in fs if roots(le,f)]
        for beta in set(map(typ,fs)):
            images=set(); domain=0
            for f0 in (f for f in fs if typ(f)==beta):
                for sigma in perms:
                    tau,f=forward(le,sigma,f0); domain+=1
                    assert f in fsstar and consistent(tau,typ(f),beta)
                    assert inverse(le,tau,f,beta)==(sigma,f0)
                    images.add((tau,f))
            expected={(tau,f) for f in fsstar for tau in perms if consistent(tau,typ(f),beta)}
            assert len(images)==domain and images==expected
            total+=domain
    print(n,np,total)
    return total
if __name__=='__main__':
    print('total checked:',sum(check(n) for n in range(1,5)))
