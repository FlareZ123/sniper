#!/usr/bin/env python3
"""Independent exact regressions for the two-row and hole-charge theorems.
No search over finite-field witnesses; every inequality is an integer/rational one."""
from fractions import Fraction as Q
from itertools import combinations
from math import comb

def C(n): return n*(n-1)//2

def f(w):
    return max(0, *(w+2-t-(2*w)//t for t in range(1,w+1)))

def match_bound(n,a):
    b=n-a
    # Matched H_i,C_(b-1-i), i=1,...,b-1.
    # Unmatched H weights 1,...,a-b; negative cross weights
    # 1,...,b-1 and a-b copies of b; final positive cross has weight 1.
    return 2*(b-1)*(n-4)+2*(sum(f(w) for w in range(1,a-b+1))+
                             sum(f(w) for w in range(1,b))+(a-b)*f(b)+f(1))

def budgets(n,a,q):
    r=n+a-2;m=n+q
    return C(m)-r*(q+2), C(m+n-4)-r*(m-2)

def test_rectangle_graph():
    count=0
    for n in range(5,21):
        for a in range((n+1)//2,n):
            b=n-a
            R={(i,0) for i in range(a)}|{(i,1) for i in range(b)}
            D={(i,0) for i in range(1,a)}|{(j,1) for j in range(1-a,b)}
            w={d:sum((x+d[0],y+d[1]) in R for x,y in R) for d in D}
            assert len(D)==n+a-2 and sum(w.values())==C(n) and min(w.values())>0
            P=[((i,0),(b-1-i,1)) for i in range(1,b)]
            used={d for pair in P for d in pair}
            assert len(used)==2*len(P)
            for d,e in P:
                assert any((x+d[0],y+d[1]) in R and
                           (x+e[0],y+e[1]) in R and
                           (x+d[0]+e[0],y+d[1]+e[1]) in R for x,y in R)
            assert 2*len(P)*(n-4)+2*sum(f(w[d]) for d in D-used)==match_bound(n,a)
            S={(x,y) for x,y in R if (x+1,y) in R}
            neighbours={d for d in D if any((x+d[0],y+d[1]) in S for x,y in S)}
            assert len(neighbours)==(n+a-5 if b>=2 else n-3)
            count+=1
    print("literal two-row graphs:",count)

def test_match_arithmetic():
    # The large-n proof uses f(w)>=3w/5-3, not an extrapolation.
    for w in range(1,1001):
        assert 5*f(w)>=3*w-15
    count=0
    for n in range(5,61):
        for a in range((n+1)//2,n):
            for q in range(min(n-4,n//3)+1):
                assert sum(budgets(n,a,q))<match_bound(n,a),(n,a,q)
                count+=1
    # D(q) is concave in q; analytic endpoint certificates for n>=61:
    # D(0)>= (5n²-272n-1729)/60; D(n/3)>= (7n²-264n-144)/180.
    N=61
    assert 5*N*N-272*N-1729>0 and 10*N-272>0
    assert 7*N*N-264*N-144>0 and 14*N-264>0
    assert Q(4,15)*N-Q(41,5)>0
    # High-q analytic H1 degree obstruction; independently check a wide range.
    big=0
    for n in range(5,201):
        for a in range((n+1)//2,n):
            D=n+a-5 if n-a>=2 else n-3
            for q in range((n+2)//3,n-3):
                assert budgets(n,a,q)[0]<D*(q-1),(n,a,q)
                big+=1
    print("exact small-q rows:",count,"high-q arithmetic regressions:",big)

def gap_charge(B,g):
    return sum((b+j in B or b+j-g-1 in B) for b in B for j in range(1,g+1))

def test_hole_charge():
    count=0
    for d in range(4,13):
        for n in range(5,d+2):
            h=d+1-n
            for xs in combinations(range(d+1),n):
                B=set(xs)
                for g in range(1,d):
                    G=gap_charge(B,g)
                    k=g+1
                    q,t=divmod(d+1,k)
                    assert G>=g*(n-h)-t*min(k-t,h//q),(d,n,xs,g)
                    if q>=3:
                        assert 3*G>=g*(3*n-4*h)
                    elif q==2:
                        assert G>=Q(n*g)-Q(h*(n+h-2),2)
                        D=Q(n*(n-3),3)
                        E=Q(h*(n+h-2),2)
                        assert G*(D+E)>=g*n*D
                    else:
                        assert G*(n+2*h-2)>=g*n*(n-2)
                    if d<=2*n-2:
                        assert 3*G>=n*(g-2)
                    count+=1
    print("literal subset-gap checks:",count)

ROWS=[
(74000,5,-12,"0.1249","0.612","0.66675"),
(6000,8,0,"0.2403","0.6546","0.35"),
(5300,10,0,"0.2493","0.6666","0.33"),
(3800,40,0,"0.2726","0.6979","0.27"),
(3500,400,0,"0.2787","0.7062","0.25"),
]

def test_sparse_table():
    for N,c0,off,q,R0,beta in ROWS:
        q,R0,beta=map(Q,(q,R0,beta))
        c=Q(c0)+Q(off,N)
        sigma=(1+R0)/2
        # A97 support inequality, retaining the positive linear term:
        # (q² n + 6 + 7q)² > 16(1+q)(n-1).
        A=q**4
        B=2*q*q*(6+7*q)-16*(1+q)
        C=(6+7*q)**2+16*(1+q)
        assert A*N*N+B*N+C>0 and 2*A*N+B>0
        # Mixed Fourier lower bound, then A146's core transfer.
        assert (c-2)>2*(c-1)*R0**2
        assert (3*sigma-2*(1+q))*N>5
        assert (c0-3*(2*(1+q)-sigma))*N+off>3
        alpha=2*q+Q(2,N)
        lower=[1-Q(4,3)*alpha,
               1/(1+3*alpha*(1+alpha)/(2*(1-Q(3,N)))),
               (1-Q(2,N))/(1+2*alpha)]
        assert all(g>beta for g in lower)
        assert beta*(c0-2)>2
        assert (beta*(c0-2)-2)*N+beta*(off+4)+4>0
        print("certified sparse region n >=",N,", p >=",c0,"n +",off)
    print("All five exact rational rows passed.")

if __name__=="__main__":
    test_rectangle_graph()
    test_match_arithmetic()
    test_hole_charge()
    test_sparse_table()
