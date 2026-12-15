#!/usr/bin/env python3
"""Finite diagnostics for the adjacent-ratio theorem (not the general proof)."""
from fractions import Fraction
from itertools import product
from math import lcm
from adjacent_projectors56 import GROUP, MUL, ONE, E0, E1, F, idem, evaluate

N=len(GROUP); zero=(0,)*N; one=tuple(int(i==ONE) for i in range(N))
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def neg(a): return tuple(-x for x in a)
def scale(a,c): return tuple(c*x for x in a)
def rmul(a,b):
    z=[0]*N
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                if y: z[MUL[i][j]]+=x*y
    return tuple(z)
def power(a,k):
    b=one
    while k:
        if k&1: b=rmul(b,a)
        a=rmul(a,a); k//=2
    return b

def inverse(a):
    # Exact rational linear dependence among 1,a,a^2,... .
    bases=[]; powers=[]; ak=one
    for k in range(N+1):
        powers.append(ak)
        v=list(map(Fraction,ak)); c=[Fraction(0)]*k+[Fraction(1)]
        for pivot,row,rep in bases:
            t=v[pivot]
            if t:
                v=[x-t*y for x,y in zip(v,row)]
                for j,y in enumerate(rep): c[j]-=t*y
        pivot=next((i for i,x in enumerate(v) if x),None)
        if pivot is None:
            assert c[0] and k>0
            out=zero
            for j in range(1,k+1): out=add(out,scale(powers[j-1],-c[j]/c[0]))
            assert rmul(a,out)==one==rmul(out,a)
            return out,k
        t=v[pivot]; bases.append((pivot,[x/t for x in v],[x/t for x in c])); ak=rmul(ak,a)
    raise AssertionError('linear dependence missing')

def matmul(a,b):
    return [[sum_ring(rmul(a[i][k],b[k][j]) for k in range(len(b))) for j in range(len(b[0]))] for i in range(len(a))]
def sum_ring(xs):
    out=zero
    for x in xs: out=add(out,x)
    return out

def test_actual_lift():
    # 4! powers are actual integral lifts of the idempotents mod 4.
    e0=power(E0,24); e1=power(E1,24); f=rmul(rmul(e1,F),e0)
    assert tuple(x%4 for x in e0)==idem(E0,4)[0]
    assert tuple(x%4 for x in e1)==idem(E1,4)[0]
    for flag in (0,1):
        assert evaluate(e0,flag)==evaluate(E0,flag)
        assert evaluate(e1,flag)==evaluate(E1,flag)
        assert evaluate(f,flag)==evaluate(F,flag)
    d0=add(one,e0); d1=add(one,e1)
    i0,k0=inverse(d0); i1,k1=inverse(d1)
    assert all(Fraction(2*x).denominator%2 for x in (*i0,*i1))
    # L=T=2, a single graded factor sigma=1,tau=0.
    S=[[d0,zero],[f,d1]]; T=[[d1,zero],[e1,d1]]; alpha=[[f,zero],[zero,e1]]
    AS=matmul(alpha,S); TA=matmul(T,alpha)
    assert all((u-v)%4==0 for a,b in zip(AS,TA) for x,y in zip(a,b) for u,v in zip(x,y))
    Ti=[[i1,zero],[neg(rmul(rmul(i1,e1),i1)),i1]]
    beta=matmul(Ti,AS)
    denominators=[Fraction(x).denominator for row in beta for e in row for x in e]
    c=lcm(*denominators); assert c%2
    beta=[[scale(e,c) for e in row] for row in beta]
    alpha=[[scale(e,c) for e in row] for row in alpha]
    assert all(Fraction(x).denominator==1 for row in beta for e in row for x in e)
    assert matmul(T,beta)==matmul(alpha,S)
    print(f'PASS actual integral Fano diagram: inverse degrees {k0},{k1}, odd clearing factor {c}')

def compositions(n):
    if n==0: yield (); return
    for mask in range(1<<(n-1)):
        a=[]; t=1
        for i in range(n-1):
            if (mask>>i)&1: a.append(t); t=1
            else: t+=1
        yield tuple(a+[t])

def cuts(part):
    a=[]; k=0
    for x in part[:-1]: k+=x; a.append(k)
    return set(a)

def thresholds(B,A,L,r):
    b=sum(B); a=sum(A); T=L+r; h=L-b
    assert a==b+r and h==T-a
    pairs=[(k,0) for k in sorted(cuts(B))]
    pairs += [(b,l) for l in sorted(cuts(A))]
    if h and a: pairs.append((b,a))
    if b: pairs.append((b,0))
    assert all(0<=s<=L and 0<=t<=T and t<=r+s for s,t in pairs)
    M=max(1,T)
    ws=[M*sum(s==i for s,t in pairs) for i in range(1,L)]
    wt=[M*sum(t==i for s,t in pairs) for i in range(1,T)]
    wa=[M*sum(i<=s and r+i>t for s,t in pairs) for i in range(1,L+1)]
    SB=B+((h,) if h else ()); TA=A+((h,) if h else ())
    assert {i for i,w in enumerate(ws,1) if w}==cuts(SB)
    assert {i for i,w in enumerate(wt,1) if w}==cuts(TA)
    assert all(w>=M for w in wa[:b]) and all(w==0 for w in wa[b:])
    assert all(wa[i]+wt[r+i]==ws[i]+wa[i+1] for i in range(L-1))
    return ws,wt,wa,SB,TA

def encode(p,part,coord,value):
    j=0; pos=coord
    while pos>=part[j]: pos-=part[j]; j+=1
    out=[0]*len(part); out[j]=(value*(-p)**pos)%(p**part[j]); return tuple(out)

def test_enumerated(B,A,L,r,p):
    ws,wt,wa,SB,TA=thresholds(B,A,L,r)
    T=L+r
    if not L: return
    mod=[p**k for k in TA]
    imgs=[encode(p,TA,r+i,p**w) for i,w in enumerate(wa)]
    # Every literal source relation maps to zero in the canonical target quotient.
    for i in range(L):
        for j,m in enumerate(mod):
            assert (p*imgs[i][j]+(p**ws[i]*imgs[i+1][j] if i+1<L else 0))%m==0
    starts=[]; s=0
    for k in SB: starts.append(s); s+=k
    image=set(); kernel=[]
    for x in product(*(range(p**k) for k in SB)):
        y=tuple(sum(x[i]*imgs[s][j] for i,s in enumerate(starts))%m for j,m in enumerate(mod))
        image.add(y)
        if not any(y): kernel.append(x)
    h=L-sum(B); assert len(image)==p**h and len(kernel)==p**sum(B)
    assert all(not any(x[len(B):]) for x in kernel)
    assert image==set((0,)*len(A)+x for x in (product(range(p**h)) if h else [()]))

def main():
    test_actual_lift(); n=0; e=0
    for L in range(0,7):
        for r in range(0,4):
            for b in range(L+1):
                for B in compositions(b):
                    for A in compositions(b+r):
                        thresholds(B,A,L,r); n+=1
                        if L<=3 and r<=2:
                            for p in (2,3,5): test_enumerated(B,A,L,r,p); e+=1
    print(f'PASS {n} composition-pair graded diagrams and {e} exact finite kernel/image enumerations')
if __name__=='__main__': main()
