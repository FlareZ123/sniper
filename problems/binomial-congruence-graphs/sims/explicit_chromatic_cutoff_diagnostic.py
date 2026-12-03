"""Finite diagnostics for the explicit cutoff draft; not a proof of the theorem."""
from fractions import Fraction as Q
from math import gcd


def Dstar(k):
    return 5*k*k-k-1 if k%2==0 else 5*k*k-2*k-2


def centered(A,B,D):
    v = (D*pow(B,-1,A))%A
    u = (D-B*v)//A
    L=A+B
    j=(L//2-(u-v))//L
    u += B*j
    v -= A*j
    assert A*u+B*v==D and 2*abs(u-v)<=L
    return max(u,v),min(u,v)


def star(U,V,r,t):
    return (3*r<=5*t-2 and U<=2*r+t-1 and V<=3*t-2
            and 2*r-3*t+2<=U-V<=3*t-r-1)


def clique_points(t):
    # Sum of 3 directed edges in K_{t+1}, exact finite computation.
    E={(u,v) for u in range(t+1) for v in range(t+1) if u!=v}
    P={(0,0)}
    for _ in range(3):
        P={(a+c,b+d) for a,b in P for c,d in E}
    return P


def gcd2_scan():
    ns=nc=0
    for t in range(10,26):
        k=t+1; F=Dstar(k); P=clique_points(t)
        for A in range(t+1,F//(4*t-2)+2):
            for B in range(A+1,F//(2*t)+1):
                if gcd(A,B)!=1: continue
                for r in range(t,A):
                    lo=2*B*r+2*A*(t-1)
                    if lo>F: break
                    for D in range(lo+(lo%2==0),F+1,2):
                        if (A,B,r,D)==(k,k+1,t,F): continue
                        if r>=t+1 or A>=t+3:
                            U,V=centered(A,B,D)
                            assert star(U,V,r,t),(t,A,B,r,D,U,V)
                            ns+=1
                        else:
                            v0=(D*pow(B,-1,A))%A
                            V=v0+((3*t-v0)//A)*A
                            U=(D-B*V)//A
                            assert (U,V) in P,(t,A,B,r,D,U,V)
                            nc+=1
    return ns,nc


def rational_bounds():
    # Exact rational comparisons used in the coprime representable branch.
    q=lambda x: Q(str(x))
    assert Q(5)+Q(9,1000)+Q(3,10**6)<q(5.01)
    assert q(5.01)/q(2.489)<q(2.013)
    assert q(3.012)/q(1.49)<q(2.022)
    assert q(3.012)/q(1.333)<q(2.26)
    assert q(5.01)/q(2.379)-q(1.38)<q(.761)
    assert 2*(1-q(.001)-q(.761))-q(2.26)*(2*q(.761)-q(1.333))>0
    assert (q(2.332)+q(1.13)*q(1.9995))/q(2.13)*q(2.332)>q(5.01)
    assert q(5.01)/q(2.4985)<q(2.006)
    assert q(3.012)/q(1.4995)<q(2.009)
    assert (q(4.997)-q(2.009)*q(1.013))/q(4.015)>q(.737)
    assert (q(5.01)-2)/4<q(.753)
    assert (q(4.978)-q(2.022)*q(2.013))/q(2.013)>q(.44)
    assert 2*q(.737)-q(1.013)+2==q(2.461)
    assert 2*q(.753)-1+q(2.009)==q(2.515)
    assert 2*q(.737)+3-q(2.006)==q(2.468)
    assert 2*q(.753)+3*q(1.013)-2==q(2.545)
    assert q(2.545)-q(2.461)<q(.09)
    assert q(1.4995)-q(.09)>2*q(1.013)-2
    assert q(1.506)+q(.013)+q(.09)<2-2*q(.001)
    assert 2*q(1.4995)-q(2.515)>0

if __name__=='__main__':
    rational_bounds()
    ns,nc=gcd2_scan()
    print(f'PASS: {ns:,} centered-star and {nc:,} clique-sum instances; exact rational constants PASS.')
