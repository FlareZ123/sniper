"""Independent exact half-density quartic replay (A19).

Check A27's original 64P cap and the sharper 2P cap separately.
No external packages, numerical roots, or assumed upper bound on h.
Every candidate root is first bounded by Cauchy's inequality; recursive
forward differences partition the integer interval into monotone pieces,
then exact binary search isolates zero values. Modular filters are optional
necessary conditions, not heuristic root searches.
"""
from math import comb, isqrt
from collections import Counter

H0 = 3750
PRIMES = (7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43)

def coeff(c, m, k):
    # Descending order. c is the proven multiplier in J | c P_h.
    return (2*k*k - 202500*c*m,
            -3*k*k - 360*k*m + 1316250*c*m,
            -6*k*k + 450*k*m + 16200*m*m - 2835000*c*m,
            5*k*k - 495*k*m - 16200*m*m + 1721250*c*m,
            6*k*k + 945*k*m + 68850*m*m + 1012500*c*m)

def ev(p, n):
    v = 0
    for a in p:
        v = v*n+a
    return v

def clean(p):
    i = 0
    while i < len(p)-1 and p[i] == 0:
        i += 1
    return p[i:]

def ceildiv(a, b):
    assert b > 0
    return -((-a)//b)

def ceilroot(a):
    if a <= 0:
        return 0
    return isqrt(a-1)+1

def delta(p):
    # Coefficients of P(n+1)-P(n), exact binomial expansion.
    d = len(p)-1
    return tuple(sum(p[i]*comb(d-i,d-1-j) for i in range(j+1))
                 for j in range(d))

def sign(x):
    return (x > 0)-(x < 0)

def first_true(lo, hi, pred):
    # Binary search an increasing Boolean predicate, with sentinel hi+1.
    a,b=lo,hi+1
    while a<b:
        mid=(a+b)//2
        if pred(mid): b=mid
        else: a=mid+1
    return a

def signs(p, lo, hi):
    """Partition every integer in [lo,hi] by the exact sign of P."""
    if lo > hi:
        return []
    p=clean(p)
    if len(p)==1 or lo==hi:
        return [(lo,hi,sign(ev(p,lo)))]
    result=[]
    def add(a,b,s):
        if a>b: return
        if result and result[-1][1]+1==a and result[-1][2]==s:
            result[-1]=(result[-1][0],b,s)
        else:
            result.append((a,b,s))
    pieces=signs(delta(p),lo,hi-1)
    for i,(a,b,step) in enumerate(pieces):
        # The forward-difference sign controls P on [a,b+1].
        # Leave b+1 to the next piece, except at the last piece.
        if i+1==len(pieces): b+=1
        if step==0:
            add(a,b,sign(ev(p,a)))
        else:
            x=first_true(a,b,lambda j:step*ev(p,j)>=0)
            y=first_true(x,b,lambda j:step*ev(p,j)>0)
            add(a,x-1,-step)
            add(x,y-1,0)
            add(y,b,step)
    assert result[0][0]==lo and result[-1][1]==hi
    assert all(result[i][1]+1==result[i+1][0] for i in range(len(result)-1))
    return result

def roots(p, lo):
    p=clean(p)
    if len(p)==1:
        assert p[0]!=0
        return []
    # Cauchy bound: at |h|>1+max |a_j/a_0|, leading term dominates.
    hi=1+ceildiv(max(map(abs,p[1:])),abs(p[0]))
    return [h for a,b,s in signs(p,lo,hi) if s==0 for h in range(a,b+1)]

def modular_tables(c):
    # Each table marks all residue pairs (m,k) admitting any h mod p.
    return [tuple(tuple(any(ev(coeff(c,m,k),h)%p==0 for h in range(p))
                        for k in range(p)) for m in range(p)) for p in PRIMES]

def k_interval(c,m,T):
    # Necessary leading-coefficient bound at every h>=H0.
    # Upper bounds on |A_j| over all 1<=k<=T, by triangle inequality.
    U=(3*T*T+360*T*m+1316250*c*m,
       6*T*T+450*T*m+16200*m*m+2835000*c*m,
       5*T*T+495*T*m+16200*m*m+1721250*c*m,
       6*T*T+945*T*m+68850*m*m+1012500*c*m)
    B=ceildiv(sum(v*H0**(3-i) for i,v in enumerate(U)),H0**4)
    C=202500*c*m
    return max(1,ceilroot(ceildiv(C-B,2))), min(T,isqrt((C+B)//2))

def run(c,M,extra,use_interval=True):
    tables=modular_tables(c)
    ct=Counter()
    found=[]
    for m in range(1,M+1):
        T=isqrt(101250*c*m)+extra
        lo,hi=k_interval(c,m,T) if use_interval else (1,T)
        ct['K_candidates']+=max(0,hi-lo+1)
        rows=[tab[m%p] for tab,p in zip(tables,PRIMES)]
        for k in range(lo,hi+1):
            if not all(row[k%p] for row,p in zip(rows,PRIMES)):
                continue
            ct['modular_survivors']+=1
            for h in roots(coeff(c,m,k),H0):
                assert ev(coeff(c,m,k),h)==0
                found.append((m,k,h))
    print('c=',c,dict(ct),'roots=',found,flush=True)
    assert not found
    return ct

def selftest():
    # Exhaustively compare signs/roots with direct evaluation on small ranges.
    from itertools import product
    for d in range(1,5):
        for p in product(range(-2,3),repeat=d+1):
            if p[0]==0: continue
            ss=signs(p,-9,9)
            vals=[s for a,b,s in ss for _ in range(a,b+1)]
            assert vals==[sign(ev(p,x)) for x in range(-9,10)]
            assert roots(p,1)==[x for x in range(1,20) if ev(p,x)==0]
    print('forward-difference selftest PASS',flush=True)

if __name__=='__main__':
    selftest()
    old=run(64,7199,401)
    assert old['K_candidates']==3462923
    new=run(2,224,14,False)
