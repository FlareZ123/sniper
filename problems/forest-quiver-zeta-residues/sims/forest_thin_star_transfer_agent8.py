#!/usr/bin/env python3
"""Independent ideal-chain vs center transfer checks; binary x-adic regression."""
from fractions import Fraction as Q
from itertools import product, combinations
from random import Random
from math import prod


def tree(c, incoming, outgoing):
    w = [c]
    arcs = []
    for a,b in incoming:
        i = len(w); w.extend([a,b]); arcs.extend([(i,0),(i,i+1)])
    for path in outgoing:
        prev=0
        for a in path:
            i=len(w); w.append(a); arcs.append((prev,i)); prev=i
    return w,arcs


def proper_ideals(c,incoming,outgoing,n):
    w,arcs=tree(c,incoming,outgoing); M=sum(w); v=len(w)
    E=[a+M*(n-1)*(1-sum(i==j for j,k in arcs)) for i,a in enumerate(w)]
    masks=[(0,0)]
    for m in range(1,(1<<v)-1):
        if all(not ((m>>j)&1) or ((m>>i)&1) for i,j in arcs):
            masks.append((m,sum(E[i] for i in range(v) if (m>>i)&1)))
    assert all(e for m,e in masks if m)
    return M,masks


def ideal_chain(x,c,incoming,outgoing,n):
    M,masks=proper_ideals(c,incoming,outgoing,n)
    dp={0:Q(1)}
    for m,e in masks[1:]:
        dp[m]=sum((z for k,z in dp.items() if k&m==k),Q(0))/(x**e-1)
    return sum(dp.values(),Q(0)) # H, all-ones ray removed


def center_value(x,c,incoming,outgoing,n):
    M=c+sum(a+b for a,b in incoming)+sum(map(sum,outgoing)); r=n-1
    C=[]; R=[]; powers=[]
    for a,b in incoming:
        u=x**(M*r-a); v=x**(-M*r-b)
        C.append(-v/((1-v)*(1-u*v)))
        R.append((1-u*v)/(v*(u-1)))
        powers.append(x**(M*r+b))
    alpha=[]; bases=[]; A0=[]
    for path in outgoing:
        u=[Q(1)]+[x**(M*r+sum(path[j:])) for j in range(len(path))]
        A=[1/prod(1-y/z for l,y in enumerate(u) if l!=j) for j,z in enumerate(u)]
        A0.append(A[0]); alpha.append([v/A[0] for v in A]); bases.append(u)
    total=Q(0); Z=x**(-M*n)
    for mask in product((0,1),repeat=len(incoming)):
        k=prod(R[j] for j,t in enumerate(mask) if t)
        lam=Z*prod(powers[j] for j,t in enumerate(mask) if t)
        for inds in product(*(range(len(u)) for u in bases)):
            total+=k*prod(alpha[j][i] for j,i in enumerate(inds))/(1-lam*prod(bases[j][i] for j,i in enumerate(inds)))
    return (1-Z)*prod(C)*prod(A0)*total


def factor(a,k,inverse,M):
    """Multiply by (1+X^k)^(+/-1) mod X^M in F_2."""
    assert k>0
    lim=(1<<M)-1
    if not inverse:
        return (a^(a<<k))&lim if k<M else a
    while k<M:
        a=(a^(a<<k))&lim; k*=2
    return a


def unit_series(shift,numer,denom,M):
    assert shift>=0
    if shift>=M: return 0
    a=1<<shift
    for k in numer: a=factor(a,k,False,M)
    for k in denom: a=factor(a,k,True,M)
    return a


def mul(a,b,M):
    out=0; lim=(1<<M)-1
    while b:
        low=b&-b; out^=a<<(low.bit_length()-1); b^=low
    return out&lim


def ideal_series(c,incoming,outgoing,n):
    M,masks=proper_ideals(c,incoming,outgoing,n)
    dp={0:1}
    for m,e in masks[1:]:
        a=0
        for k,z in dp.items():
            if k&m==k: a^=z
        if e<0:
            a=(a<<(-e))&((1<<M)-1)
        dp[m]=factor(a,abs(e),True,M)
    out=0
    for z in dp.values(): out^=z
    return out


def transfer_series(c,incoming,outgoing,n,delete=frozenset()):
    """Return X^E * X^(-Mn) times normalized transfer, and E.
    All deleted terms must have mutually cancelling exact values;
    used only to expose the residual minimum in a known tie.
    """
    M=c+sum(a+b for a,b in incoming)+sum(map(sum,outgoing)); r=n-1
    E=max([0]+[a+b for a,b in incoming]+([a+c for (a,b),(c,d) in combinations(incoming,2)] if n==2 else []))
    U=[[0]+[M*r+sum(path[j:]) for j in range(len(path))] for path in outgoing]
    S=0
    for J in product((0,1),repeat=len(incoming)):
        idx=tuple(i for i,t in enumerate(J) if t)
        lam=-M*n+sum(M*r+incoming[i][1] for i in idx)
        base=E-M*n+sum(M*r-incoming[i][0] for i in idx)
        N=[sum(incoming[i]) for i in idx]; D=[M*r-incoming[i][0] for i in idx]
        for I in product(*(range(len(u)) for u in U)):
            if not any(I) and idx in delete: continue
            shift=base; num=N.copy(); den=D.copy(); exponent=lam
            for u,j in zip(U,I):
                if j==0: continue
                exponent+=u[j]; num.extend(u[1:])
                for l,v in enumerate(u):
                    if l==j: continue
                    k=v-u[j]; den.append(abs(k))
                    if k<0: shift-=k
            assert exponent!=0
            if exponent<0: shift-=exponent
            den.append(abs(exponent))
            S^=unit_series(shift,num,den,M)
    return S,E


def to_H(S,E,c,incoming,outgoing,n):
    M=c+sum(a+b for a,b in incoming)+sum(map(sum,outgoing)); r=n-1
    den=[]; shift=sum(a+b for a,b in incoming)-E
    for a,b in incoming: den.extend([M*r+b,a+b])
    for path in outgoing:
        den.extend(M*r+sum(path[j:]) for j in range(len(path)))
    return mul(S,unit_series(shift,[M*n],den,M),M)


def ternary_cost(a,M,parity):
    # eligible mass in lowest terms a/M = odd/even numerator / 3^r
    from math import gcd
    g=gcd(a,M); num=a//g; den=M//g
    if den==1 or num%2!=parity: return 0
    z=den
    while z%3==0: z//=3
    return M//den if z==1 else 0


def split_mass(total,k,rng):
    assert total>=k
    cuts=sorted(rng.sample(range(1,total),k-1)); return [b-a for a,b in zip([0]+cuts,cuts+[total])]


def budget_case(M,As,Os,rng,first_sink=None,inactive=()):
    A=list(As)+list(inactive); O=list(Os)
    rem=M-sum(A)-sum(O); count=len(A)+len(O)+1
    if first_sink is None: parts=split_mass(rem,count,rng)
    else:
        parts=[first_sink]+split_mass(rem-first_sink,count-1,rng)
    incoming=list(zip(A,parts[:len(A)])); outgoing=[(a,b) for a,b in zip(O,parts[len(A):-1])]
    return parts[-1],incoming,outgoing


def minbit(s): return (s&-s).bit_length()-1 if s else None


def main():
    rng=Random(8172026); exact=series=lead=budget=ties=0
    for z in range(180):
        k=rng.randrange(4); h=rng.randrange(4)
        inc=[(rng.randrange(1,5),rng.randrange(1,5)) for _ in range(k)]
        out=[tuple(rng.randrange(1,5) for _ in range(rng.randrange(1,4))) for _ in range(h)]
        # bounded independent enumeration, no sampling claim about theorem
        if 1+2*k+sum(map(len,out))>11: continue
        c=rng.randrange(1,5); n=rng.randrange(2,5)
        x=Q(3,2) if z%2 else Q(2)
        assert center_value(x,c,inc,out,n)==ideal_chain(x,c,inc,out,n)
        exact+=1
        S,E=transfer_series(c,inc,out,n)
        assert to_H(S,E,c,inc,out,n)==ideal_series(c,inc,out,n)
        series+=1
        if inc:
            count=sum(a+b==E for a,b in inc)
            if n==2: count+=sum(a+c==E for (a,b),(c,d) in combinations(inc,2))
            assert (S&1)==(count%2)
            lead+=1
    for z in range(180):
        M=27*12
        if z%3==0:
            # exactly two eligible incoming; enough outgoing cost to pass A12
            c,inc,out=budget_case(M,[M//3,M//9],[2*M//9]*2,rng,inactive=(1,))
        else:
            # three distinct eligible incoming: 1/3,1/9,1/27
            b1={1:M//9,2:None}[z%3]
            c,inc,out=budget_case(M,[M//3,M//9,M//27],[2*M//9,2*M//27,2*M//27],rng,first_sink=b1)
        C=sum(ternary_cost(a,M,1) for a,b in inc)
        O=sum(ternary_cost(path[0],M,0) for path in out if len(path)==2)
        if 3*(C+O)<2*M: continue
        eligible=[ternary_cost(a,M,1) for a,b in inc if ternary_cost(a,M,1)]
        assert len(eligible)<=2 or (len(eligible)==3 and len(set(eligible))==3)
        S,E=transfer_series(c,inc,out,2)
        assert S, (M,c,inc,out)
        if z%3==1:
            assert inc[0][1]==inc[1][0]
            S2,E2=transfer_series(c,inc,out,2,frozenset({(0,),(0,1)}))
            assert E2==E and S2==S
            assert minbit(S)==E-inc[0][0]-inc[2][0]
            ties+=1
        budget+=1
    print('PASS exact ideal-chain',exact,'binary truncated ideal-chain',series,'leading parity',lead,'budget cases',budget,'exact tied-pair cancellations',ties)


if __name__=='__main__': main()
