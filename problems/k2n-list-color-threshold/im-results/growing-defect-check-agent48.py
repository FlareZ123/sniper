"""Exact witnesses and finite regressions for the uniform and growing-defect theorems."""
from collections import Counter
from itertools import combinations, combinations_with_replacement
from math import exp, log1p
import importlib.util
from pathlib import Path
_spec=importlib.util.spec_from_file_location("phase",Path(__file__).with_name("quadratic-phase-check-agent48.py"))
_phase=importlib.util.module_from_spec(_spec);_spec.loader.exec_module(_phase)
stats,exact_count,formula=_phase.stats,_phase.exact_count,_phase.formula

def exact_odd_even_d(d,n):
    assert d%2==0 and n%2==1 and n>=2*d-3
    s=d//2; j=n//4; a=(1<<s)-1; b=((1<<d)-1)^a
    C=Counter({(a,a):j,(a,b):j,(b,a):j,(b,b):j})
    C[a,a]-=s-1
    for i in range(s): C[a|(1<<(s+i)),a^(1<<i)]+=1
    if n%4==3: C[a,a]+=1; C[b,b]+=1
    assert all(v>=0 for v in C.values())
    return C

def rotate(mask,i,d):
    return ((mask<<i)|(mask>>(d-i)))&((1<<d)-1)

def odd_d_witness(d,n):
    assert d%2==1 and d>=3
    s=d//2; allmask=(1<<d)-1; A=[rotate((1<<s)-1,i,d) for i in range(d)]; B=[rotate((1<<(s+1))-1,i,d) for i in range(d)]
    full,r=divmod(n,d*d); C=Counter()
    for i in range(d):
        for j in range(d): C[A[i],B[j]]+=full
    pairs,tail=divmod(r,2)
    for t in range(pairs):
        i,j=divmod(t,d); a,b=A[i],B[j]; C[a,b]+=1; C[allmask^a,allmask^b]+=1
    if tail: i,j=divmod(pairs,d); C[A[i],B[j]]+=1
    return C

def exact_general_count(k,d,leaves):
    A=set(range(k)); B=set(range(k-d))|set(range(k,k+d)); U=A|B
    out=0
    for a in A:
        for b in B:
            p=1
            for O in leaves:p*=k-len({a,b}&(U-O))
            out+=p
    return out

def continuous_lower(k,n):
    q=k-1; a=exp(n*log1p(-1/q**2)/4); t=min(k,1/(2*a)) if a else k
    return k-t+a*t*t

if __name__=='__main__':
    checked=0
    for d in range(2,102,2):
        for n in (2*d-3,2*d-1,2*d+1,2*d+17,4*d*d+1,4*d*d+3):
            C=exact_odd_even_d(d,n); N,B,E,A,BB,T=stats(C,d)
            assert (N,B,E)==(n,d//2,d//2)
            assert A==[(n+1)//2]*d and BB==[(n-1)//2]*d
            lo,rem=divmod(n*(d//2)**2-d//2,d*d)
            assert all(t in (lo,lo+1) for row in T for t in row)
            assert sum(t==lo+1 for row in T for t in row)==rem
            if d<=16 and n<1500: assert exact_count(max(64,d-1),d,C)==formula(max(64,d-1),d,n)
            checked+=1
    print('exact odd-n even-d constructions',checked)
    checked=0
    for d in range(3,62,2):
        s=d//2; t0=s*(s+1)
        for n in (1,2,3,d-1,d,d+1,d*d-1,d*d,d*d+1,2*d*d-1,2*d*d+3,17*d*d+5):
            C=odd_d_witness(d,n); N,_,_,A,B,T=stats(C,d)
            assert N==n and sum(A)+sum(B)==n*d and sum(map(sum,T))==n*t0
            assert max(abs(x+y-n) for x in A for y in B)<=1
            assert max(abs(x*d*d-n*t0) for row in T for x in row)<= (2*d+2)*d*d
            if n%d**2==0: assert all(x*d*d==n*t0 for row in T for x in row) and all(x+y==n for x in A for y in B)
            checked+=1
    print('odd-d growing witnesses',checked)
    checked=0
    for k in (3,4):
        for d in range(k+1):
            O=[frozenset(c) for c in combinations(range(k+d),d)]
            for n in range(1,5 if k==3 else 3):
                L=continuous_lower(k,n);q=k-1
                for leaves in combinations_with_replacement(O,n):
                    X=exact_general_count(k,d,leaves)/q**n
                    assert X+1e-10>=L,(k,d,n,leaves,X,L)
                    checked+=1
    print('continuous lower-bound finite assignments',checked)
