#!/usr/bin/env python3
"""Integer/rational certificate for the small-k equality table and persistence.
No external modules, floating point, or published monotonicity result.
Analytic reductions, endpoint principle, family minima and propagation are
proved in the companion manuscript. Only the finite arithmetic is checked here.
"""
from fractions import Fraction as F
from itertools import product
from collections import Counter

LAST = dict(enumerate((11,25,43,69,99,135,176,223,275,335,397,467,542,623,709,799,897,999),3))


def witness(k,n,exceptional=False):
    """Direct unnormalized deficit of explicit compressed lists, not D0/D1."""
    s=k-2; C=frozenset(range(s)); a1,a2,b1,b2=range(s,s+4)
    A=C|{a1,a2}; B=C|{b1,b2}; counts=Counter()
    M=n//2
    if exceptional:
        assert n%2 and n>=3
    H=M-int(exceptional)
    for a,b,aa,bb,m in ((a1,b1,a2,b2,H//2),(a1,b2,a2,b1,(H+1)//2)):
        counts[C|{a,b}]+=m+int(exceptional)
        counts[C|{aa,bb}]+=m
    if exceptional:
        counts[(C-{0})|{a2,b1,b2}]+=1
    elif n%2:
        counts[C|{a1,b1}]+=1
    assert sum(counts.values())==n and all(len(L)==k for L in counts)
    N=0
    for a,b in product(A,B):
        w=1
        for L,m in counts.items(): w*= (k-len({a,b}&L))**m
        N+=w
    return N-(k*(k-1)**n+k*(k-1)*(k-2)**n)


def certify(k,N):
    q=k-1; z=F(1,q); rho=1-z; p=1-z*z; s=k-2
    rp=[rho**i for i in range(N+6)]
    pp=[p**i for i in range(N+6)]
    G=lambda j:pp[j//2]+pp[(j+1)//2]
    endpoints=0; special=0; fallback=0
    # d>=3: fix U and use the analytic endpoint principle on n.
    for d in range(3,k+1):
        cap=min(d,k-d)
        for U in range(min(N*cap,d*q-1)+1):
            lo=max(1,(U+cap-1)//cap) if cap else 1
            for n in {lo,N}:
                R=rp[n]; T=(1+(d-1)*R-F(U,d*q))/d
                endpoints+=1
                if T<=R: continue
                j=(U+d-1)//d
                # The cheaper weaker certificate implies the refined one.
                if rho**(4*j)*pp[n]>=T**4: continue
                fallback+=1
                assert rho**(4*U)*p**(n*d-U)>=T**(4*d),(k,n,d,U)
    # d=2: fix L,J, except separately treated U=0,1 and U=2,J=1.
    for U in range(2,2*q):
        for J in range(U//2+1):
            L=U-2*J
            if (J and k<4) or (U==2 and J==1) or L+J>N:continue
            for n in {L+J,N}:
                R=rp[n]; T=(1+R-F(U,2*q))/2
                endpoints+=1
                if T<=R:continue
                assert rho**(2*U)*pp[n-L-J]>=T**4,(k,n,U,J)
    # Exact/lower family expressions for each n, no reliance on a
    # joint D1 minimizer. Two independent lower minima suffice for U=1.
    C=2-z; B=C-z*z; w1=s+z; w2=s*rho+z
    assert p*max(C,B)<min(C,B) and rho*w1<w2<=w1
    def split_min(total,a,b):
        if total<0:return None
        return max(a,b)*pp[(total+1)//2]+min(a,b)*pp[total//2]
    for n in range(1,N+1):
        M=n//2; m=n-1; H=m//2
        D0=2*G(M)-2+2*s*(rp[M]+rp[(n+1)//2])-(4*k-6)*rp[n]
        assert D0>=0,(k,n,'U=0')
        special+=1
        S=min(x for x in (split_min(m//2,C,C),split_min((m-1)//2,C,B),split_min((m-2)//2,B,B)) if x is not None)
        W=(w1+3*w2)*rp[H] if m%2==0 else (w1+w2)*rp[H+1]+2*w2*rp[H]
        lower=-2+z+S+W+rp[m]*((s-1)*(s-2)*rho+2*(s-1)-k*(k-1)*rho)
        assert lower>=0,(k,n,'U=1')
        special+=1
        if k>=4:
            DJ=-2+2*z+2*rho*G(H)+2*(2+(s-2)*rho)*(rp[H]+rp[(m+1)//2])+rp[m]*((s-2)*(s-3)*rho+4*(s-2)+2*(1+z)-k*(k-1)*rho)
            assert DJ>=0,(k,n,'U=2,J=1')
            special+=1
    # First failure is an actual list assignment. All later n are covered
    # by four direct U=0 witnesses and the n -> n+4 deficit recurrence.
    first=N+1
    first0=witness(k,first)
    first1=witness(k,first,True) if first%2 else 0
    assert min(first0,first1)<0,(k,first,'first failure')
    for n in range(N+2,N+6):
        assert witness(k,n)<0,(k,n,'residue failure')
    assert 4*s >= (4*k-6)*(1+rho*rho)*rp[(N+2)//2],(k,'propagation')
    return endpoints,special,fallback,'D0' if first0<0 else 'D1'

if __name__=='__main__':
    totals=[0,0,0]
    for k,N in LAST.items():
        e,s,f,w=certify(k,N); totals=[a+b for a,b in zip(totals,(e,s,f))]
        print(f'k={k:2}  L={N:3}  endpoints={e:4}  special={s:4}  refined={f:3}  first={w}',flush=True)
    assert all(LAST[k]<LAST[k+1] for k in range(3,20))
    print('PASS:',totals[0],'endpoint checks;',totals[1],'special-family checks;',totals[2],'refined fallback checks;',5*len(LAST),'actual failing witnesses; 18 propagation inequalities.')
