#!/usr/bin/env python3
"""Exact short path counts and finite extremizer comparisons (stdlib only)."""
from fractions import Fraction as F
from itertools import combinations, permutations
from math import comb, factorial
from functools import lru_cache


def st(a):
    s = {x:i for i,x in enumerate(sorted(a))}
    return tuple(s[x] for x in a)


def complement(a):
    return tuple(len(a)-1-i for i in a)


def C(i):
    return comb(2*i,i)//(i+1)


@lru_cache(None)
def T(k,D):
    m=k-1; M=F(C(m+1),k**m); rho=F(k-2,k); c=comb(m,2);r=0
    while c*rho**r>1:r+=1
    S=r+c*rho**r/(1-rho)
    return sum((F(C(d+1),k**d) for d in range(D+1,m)),F())+M*m*S


def short(z,x,d):
    """Integer number of d-edge paths for d<=m, via observed-grid antichains."""
    m=len(z); assert 0<=d<=m
    if d==0:return int(z==x)
    L=m-d
    if st(z[d:]) != st(x[:L]):return 0
    A=[[] for _ in range(L+1)]; B=[[] for _ in range(L+1)]
    for i in range(d):
        A[sum(t<z[i] for t in z[d:])].append(i)
        B[sum(t<x[L+i] for t in x[:L])].append(i)
    out=1
    for a,b in zip(A,B):
        a.sort(key=z.__getitem__); b.sort(key=lambda i:x[L+i])
        # prefix sums of counts of nonempty increasing matchings ending in a cell.
        prev=[0]*(len(b)+1)
        for i in a:
            cur=[0]*(len(b)+1)
            for j,y in enumerate(b,1):
                f=1+prev[j-1] if y<=i else 0
                cur[j]=prev[j]+cur[j-1]-prev[j-1]+f
            prev=cur
        out*=1+prev[-1]
    return out


def verify_short():
    # Independent literal path counting for every pair, k=3..5, all d<=m.
    checked=0
    for k in range(3,6):
        m=k-1; vs=list(permutations(range(m))); idx={v:i for i,v in enumerate(vs)}
        dest=[[idx[st(tuple(x+(x>=r) for x in v[1:])+(r,))] for r in range(k)] for v in vs]
        for i,z in enumerate(vs):
            v=[0]*len(vs);v[i]=1
            for d in range(m+1):
                for j,x in enumerate(vs):
                    assert short(z,x,d)==v[j],(k,z,x,d,v[j],short(z,x,d))
                    checked+=1
                w=[0]*len(vs)
                for j,a in enumerate(v):
                    for l in dest[j]:w[l]+=a
                v=w
    return checked


def uvx(a):
    return st(a[:-1]),st(a[1:]),st(a[-1:]+a[:-2])


def parts(a,D):
    k=len(a);u,v,x=uvx(a)
    p=sum((F(short(v,u,d)-short(v,x,d),k**d) for d in range(D+1)),F())
    q=sum((F(short(u,u,d)-short(u,x,d),k**d) for d in range(D+1)),F())
    return p,q


def bounds(a,D):
    k=len(a);p,q=parts(a,D);t=T(k,D)
    assert k+p-t>0 and k-q-t>0
    return (p+q-2*t)/(2*k+p-q),(p+q+2*t)/(2*k+p-q)


def special_even(k):
    assert k%2==0 and k>=6
    path=list(range(k-2,-1,-2))+list(range(k-3,0,-2))+[k-1]
    a=[-1]*k
    for i,j in enumerate(path):a[j]=i
    return tuple(a)


def special_odd(k):
    assert k%2==1 and k>=5
    h=(k-1)//2
    return tuple(x for i in range(h) for x in (i,h+1+i))+(h,)


def one_step_negative(k,which):
    """All rank orders compatible with st(source[1:])=st(x[:-1]).

    This is an order-preserving partial bijection F on chronological labels.
    Missing range positions are starts of paths, missing domain positions ends.
    Nontrivial cycles forbid solutions. There are no fixed points for k>=5.
    Enumerate rank sets for the two starts and two ends, then two start assignments.
    """
    assert k>=5
    dom=tuple(range(1 if which==0 else 2,k-1 if which==0 else k))
    ran=(k-1,)+tuple(range(k-3))
    assert len(dom)==len(ran)==k-2
    Fpos=dict(zip(dom,ran))
    starts=tuple(i for i in range(k) if i not in ran)
    ends=tuple(i for i in range(k) if i not in dom)
    assert len(starts)==len(ends)==2 and not set(starts)&set(ends)
    paths=[]; used=set()
    for i in starts:
        p=[i]
        while i in Fpos:
            i=Fpos[i];assert i not in p;p.append(i)
        assert i in ends
        paths.append(p);used.update(p)
    if len(used)<k:
        # Remaining components are cycles, none fixed; impossible.
        assert all(Fpos[i]!=i for i in range(k) if i not in used)
        return []
    out=set()
    for d in combinations(range(k),2):
        d=set(d)
        for r in combinations([i for i in range(k) if i not in d],2):
            rset=set(r);f=dict(zip([i for i in range(k) if i not in d],[i for i in range(k) if i not in rset]))
            for rs in (r,r[::-1]):
                a=[-1]*k; ar=set();good=True
                for p,x in zip(paths,rs):
                    for j,i in enumerate(p):
                        if x in ar or (j<len(p)-1 and x in d) or (j==len(p)-1 and x not in d):
                            good=False;break
                        a[i]=x;ar.add(x)
                        if j<len(p)-1:x=f[x]
                    if not good:break
                if good:
                    assert len(ar)==k and min(a)==0
                    a=tuple(a);u,v,x=uvx(a)
                    assert short(u if which==0 else v,x,1)>0
                    out.add(a)
    return sorted(out)


def verify_enum():
    for k in range(5,9):
        for w in range(2):
            got=set(one_step_negative(k,w));expected=set()
            for a in permutations(range(k)):
                u,v,x=uvx(a)
                if short(u if w==0 else v,x,1)>0:expected.add(a)
            assert got==expected,(k,w,len(got),len(expected))
    return True


def verify_even():
    for k in range(10,24,2):
        a0=special_even(k);c0=complement(a0);D=k-2
        lo0,hi0=bounds(a0,D)
        assert lo0>0
        # All generic nonloop/no-negative cases have p>=-T1,q>=1-T1.
        # Loop p,q>=1-T1, hence also obey the same lower bound.
        t1=T(k,1)
        no_neg=(1-2*t1)/(2*k-1)
        assert no_neg>hi0,(k,no_neg,hi0)
        A=one_step_negative(k,0);B=one_step_negative(k,1)
        assert not set(A)&set(B)
        checked=0;worst=no_neg-hi0
        for a in A+B:
            if a>complement(a) or a in (a0,c0):continue
            u,v,x=uvx(a)
            if x==u:continue # exact ties, not positive minimum
            assert x!=v # even k
            lo,hi=bounds(a,D)
            assert lo>hi0,(k,a,float(lo),float(hi0))
            worst=min(worst,lo-hi0);checked+=1
        print('even',k,'negative families',len(A),len(B),'checked',checked,'gap>',float(worst),'min',float(lo0),float(hi0),flush=True)


def verify_odd():
    for k in (9,11,13,15):
        a=special_odd(k);lo,hi=bounds(a,k-2);e=T(k,0)
        # Non-alternating and non-tie: g>=1-2e, p-q<=2e (loop or nonloop).
        lower=(1-2*e)/(2*k+2*e)
        assert lower>hi,(k,float(lower),float(hi))
        if k>=11:assert lo>0,(k,float(lo))
        print('odd',k,'generic gap>',float(lower-hi),'min',float(lo),float(hi),flush=True)


def verify_formulas():
    # Integer equalities for all lengths 5..60 within short overlap ranges.
    for k in range(5,61):
        a=special_odd(k) if k%2 else special_even(k);u,v,x=uvx(a);m=k-1
        if k%2:
            assert x==v
            for d in range(m-1):
                j=d//2
                if d%2==0:
                    assert short(u,u,d)==C(j+1) and short(v,v,d)==C(j)
                    assert short(u,v,d)==short(v,u,d)==0
                else:
                    assert short(u,u,d)==short(v,v,d)==0
                    assert short(u,v,d)==short(v,u,d)==C(j+1)
        else:
            for d in range(m-2):
                j=d//2
                assert short(v,u,d)==short(v,x,d)==0
                if d%2==0:
                    assert short(u,u,d)==C(j+1) and short(u,x,d)==0
                else:
                    assert short(u,u,d)==0 and short(u,x,d)==C(j+2)
    print('short formulas 5..60 PASS',flush=True)

def verify_scalars():
    for k in range(8,17):assert 2*T(k,0)<1-F(2,factorial(k-1))
    k=17;q=F(4,k);H=k**4*q**(k-1)
    assert F(2,k)+F(5,k*(k-4))+H<F(1,5)
    assert 4*q**(k-2)+H<F(1,10*k*k)
    assert F(k+1,k)**6*F(4,k+1)<1
    k=24;q=F(4,k);H=k**4*q**(k-1)
    assert F(20,k)+F(56,k*k)+F(168,k*k*(k-4))+4*k*H<1
    print('scalar bases 8..17 and 24 PASS',flush=True)

if __name__=='__main__':
    print('short literal checked',verify_short(),flush=True)
    print('negative family enum through 8',verify_enum(),flush=True)
    verify_scalars();verify_formulas();verify_even();verify_odd()
