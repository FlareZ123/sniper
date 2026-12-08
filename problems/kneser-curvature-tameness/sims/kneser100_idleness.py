"""Exact all-idleness Kneser transport, using O(t) arithmetic for each pair.

Usage: python kneser100_idleness.py --check
All flow and literal graph tests are independent checks of the formula.
"""
from fractions import Fraction
from math import comb
from itertools import combinations
import argparse

def ceildiv(x,t): return (x+t-1)//t

def profile(k,t,s):
    m=k-s; P=ceildiv(s,t); Q=ceildiv(m,t)
    e=P*t-s; b=m-(Q-1)*t; h=min(m,t)
    D=min(2*Q,2*P+1)
    w=[comb(s+t,t)]
    for i in range(h):
        w.append(w[-1]*(m-i)*(t-i)//((i+1)*(s+i+1)))
    rho=[min(2*ceildiv(s+i,t),2*ceildiv(m-i,t)+1)-D for i in range(h+1)]
    return D,P,Q,e,b,w,rho

def signed_matrix(k,t,s):
    D,P,Q,e,b,w,rho=profile(k,t,s); m=k-s
    return [[D+rho[i]+rho[j]-min(2*ceildiv(m-min(i,j),t),2*ceildiv(max(0,s-t+i+j),t)+1) for j in range(len(w))] for i in range(len(w))]

def prefix(w):
    F=[0]
    for x in w: F.append(F[-1]+x)
    return F

def hall(w,lo,hi,C):
    """Maximum capacitated cardinality of the Ferrers triangle."""
    if lo>hi: return 0
    F=prefix(w[lo:hi+1]); L=hi-lo+1; T=C-2*lo
    return min([F[L]]+[F[a]+F[max(0,min(L,T-a+1))] for a in range(L)])

def triangle_square(w,lo,hi,C,b):
    """Weight two on i+j<=C; weight one elsewhere on i,j>=b."""
    if lo>hi: return 0
    F=prefix(w[lo:hi+1]); L=hi-lo+1; T=C-2*lo; h=max(0,min(L,b-lo))
    def c(a): return 0 if a==L else max(0,min(L,T-a+1))
    best=None; suffix=None
    for a in range(L,-1,-1):
        u=F[a]+F[c(a)]
        suffix=u if suffix is None else min(suffix,u)
        q=F[a]+F[c(a)]+F[L]-F[max(h,c(a))]+suffix
        best=q if best is None else min(best,q)
    return best

def coefficients(k,t,s):
    """Return D,v,radial sum,M,K1,K2 for W=D+eps*(radial-M)+max(0,eps*K1-alpha,eps*K2-2*alpha)."""
    D,P,Q,e,b,w,rho=profile(k,t,s); h=len(w)-1; delta=Q-P; v=sum(w)
    G=sum(x for x,r in zip(w,rho) if r==-1); S=sum(x for x,r in zip(w,rho) if r==0); U=sum(x for x,r in zip(w,rho) if r==1)
    if delta<=-1:
        M=2*U; K1=K2=0
    elif delta==0:
        M=2*U+hall(w,0,min(e,b-1,h),e); K1=K2=0
    else:
        Hg=hall(w,0,min(e,h),e) if P>0 else 0
        g=G-Hg; c=t+e
        if delta==1 and U==0:
            # no weight-two triangle on G if P=0; -1 square on i,j>=b
            bonus=triangle_square(w,0,min(e,h),e if P>0 else -1,b)
            M=S; K1=g; K2=2*G-bonus
        else:
            lo=e+1; hi=(min(b-1,h) if delta==1 else h)
            H2=hall(w,lo,hi,c)
            if delta==1:
                Mu=U+H2
            elif delta==2:
                Mu=triangle_square(w,lo,hi,c,b)
            else:
                Mu=2*H2
            a=g-U
            M=S+Mu; K1=a+Mu-H2; K2=2*a+Mu
    return D,v,2*(U-G),M,K1,K2

def wasserstein(k,t,s,alpha):
    D,v,R,M,K1,K2=coefficients(k,t,s)
    eps=(1-alpha)/v
    return D+eps*(R-M)+max(0,eps*K1-alpha,eps*K2-2*alpha)

def compressed_cost(k,t,s,alpha):
    """Independent exact network simplex on full signed orbit transportation incl centers."""
    import networkx as nx
    D,P,Q,e,b,w,rho=profile(k,t,s); v=sum(w); m=k-s
    eps=(1-alpha)/v
    from math import lcm
    den=lcm(alpha.denominator,eps.denominator)
    cap=[int(den*alpha)]+[int(den*eps*x) for x in w]
    h=len(w); G=nx.DiGraph()
    for i,x in enumerate(cap):
        G.add_node(('L',i),demand=-x); G.add_node(('R',i),demand=x)
    for i in range(h+1):
        for j in range(h+1):
            if i==0 and j==0: d=D
            elif i==0: d=D+rho[j-1]
            elif j==0: d=D+rho[i-1]
            else: d=min(2*ceildiv(m-min(i-1,j-1),t),2*ceildiv(max(0,s-t+i+j-2),t)+1)
            G.add_edge(('L',i),('R',j),capacity=den,weight=d)
    return Fraction(nx.network_simplex(G)[0],den)

def literal_cost(k,t,s,alpha):
    """Independent BFS distances on actual Kneser graph; no overlap distance formula."""
    import networkx as nx
    from math import lcm
    n=2*k+t; A=(1<<k)-1
    B=((1<<s)-1)|(((1<<(k-s))-1)<<k)
    verts=[sum(1<<j for j in c) for c in combinations(range(n),k)]
    adj={x:[y for y in verts if not x&y] for x in verts}
    L=[A]+adj[A]; R=[B]+adj[B]; v=len(L)-1; eps=(1-alpha)/v
    den=lcm(alpha.denominator,eps.denominator); cap=[int(den*alpha)]+[int(den*eps)]*v
    G=nx.DiGraph()
    for i,c in enumerate(cap):
        G.add_node(('L',i),demand=-c); G.add_node(('R',i),demand=c)
    for i,x in enumerate(L):
        dist={x:0}; q=[x]
        for u in q:
            for y in adj[u]:
                if y not in dist: dist[y]=dist[u]+1; q.append(y)
        for j,y in enumerate(R): G.add_edge(('L',i),('R',j),capacity=den,weight=dist[y])
    return Fraction(nx.network_simplex(G)[0],den)

def check():
    rows=0; transports=0; triple=None; sharp={}
    for k in range(1,13):
        for t in range(1,k+3):
            for s in range(k):
                D,v,R,M,K1,K2=coefficients(k,t,s)
                # Sample the interiors of each potential affine region, exact breakpoints, and endpoints.
                from math import lcm
                zvals={Fraction(0),Fraction(1,2),Fraction(1),Fraction(3,2),Fraction(v),Fraction(v+1)}
                for z in [K1,Fraction(K2,2),K2-K1]:
                    for d in [Fraction(-1,2),Fraction(0),Fraction(1,2)]:
                        if z+d>=0: zvals.add(z+d)
                alphas={z/(v+z) for z in zvals}|{Fraction(1)}
                for alpha in sorted(alphas):
                    assert wasserstein(k,t,s,alpha)==compressed_cost(k,t,s,alpha),(k,t,s,alpha,coefficients(k,t,s),wasserstein(k,t,s,alpha),compressed_cost(k,t,s,alpha))
                    transports+=1
                rows+=1
                if 0<K2-K1<K1 and triple is None: triple=(k,t,s,D,v,R,M,K1,K2)
                slopes=tuple(x for x in [2,1,0] if (x==2 and K2>max(0,K1)) or (x==1 and K1>max(0,K2-K1)) or x==0)
                sharp.setdefault(slopes,(k,t,s,D,v,R,M,K1,K2))
    print('compressed pair cases',rows,'exact transport comparisons',transports,'first three-piece profile',triple,'examples',sharp)
    literal=0
    for k in range(1,5):
        for t in range(1,4):
            for s in range(k):
                D,v,R,M,K1,K2=coefficients(k,t,s)
                for a in [Fraction(0),Fraction(1,v+1),Fraction(1,2),Fraction(1)]:
                    assert wasserstein(k,t,s,a)==literal_cost(k,t,s,a),(k,t,s,a)
                    literal+=1
    print('literal BFS / transport checks',literal)
    edge=boundary=0
    for k in range(2,81):
        for t in range(1,k):
            D,P,Q,e,b,w,rho=profile(k,t,0)
            A=sum(w[1:(t+1)//2]); C=w[t//2] if t%2==0 else 0
            B=sum(w[j] for j in range(t//2+1,t+1) if j>=k-t)
            U=sum(w[j] for j in range(t//2+1,t) if j<k-t)
            assert coefficients(k,t,0)[3]==3*A+2*C+B+min(A,U)
            edge+=1
        for s in range(1,k):
            m=k-s; H=m-1
            D,v,R,M,K1,K2=coefficients(k,k-1,s)
            w=profile(k,k-1,s)[5]
            assert D==2 and R==-2*w[m] and K1==K2==0
            assert M==2*sum(w[:(H+1)//2])+(w[H//2] if H%2==0 else 0)
            boundary+=1
    assert literal_cost(5,1,3,Fraction(1,2))==Fraction(11,3)
    print('A61 closed-edge and boundary checks',edge,boundary,'O6 literal d=4 W(1/2)=11/3')

if __name__=='__main__':
    ap=argparse.ArgumentParser(); ap.add_argument('--check',action='store_true'); a=ap.parse_args()
    if a.check: check()
