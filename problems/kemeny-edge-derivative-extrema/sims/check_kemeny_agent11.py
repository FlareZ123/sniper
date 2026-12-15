from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
from math import comb
import sympy as sp

# Independent exact reconstruction. No imports of author code.
def S(v): return (4*v**3-v)//3
def E(N,r): return S(N+r*(r-1)//2)-S(r*(r+1)//2)+r**3
def B(b,q): return F(b)-F(2*b*b,q)+F(b*(4*b*b-1),3*q*q)
def P(k,t):
    q=t+2*(k-1)
    return 2*B(k-1,q)-2+F(3,q)
def L(n,k):
    b=n-k; q=k*(k-1)+2*b
    return 2*B(b,q)-2+F(3,q)+F(2*(k-1)**3,q*q)

def symbolic():
    a,b,c,t,N,r,j,d,l=sp.symbols('a b c t N r j d l', integer=True)
    Sx=lambda v:(4*v**3-v)/3
    Ex=lambda N,r:Sx(N+r*(r-1)/2)-Sx(r*(r+1)/2)+r**3
    H=4*N**2+4*N*r**2-5*r**3-10*r**2-8*r-3
    assert sp.expand(Ex(N,r+1)-Ex(N,r)-r*H)==0
    I=lambda N,r,j:Ex(N,r)+j*(4*N**2+4*N*r**2-5*r**3-10*r**2-8*r-3)
    s=2*N+r*(r-1)+2*j
    for name,rp,jp,sub in [('A1',r,j-d+1,{d:2+b,r:2+b+a+c,j:1+b+a,l:2+t}),('A2',r,j-d+1,{d:2+b,r:3+b+c,j:1+b,l:1}),('B',r-1,r-d+j,{d:2+a+b,r:2+a+b+c,j:a,l:1+t})]:
        Q=d*r*(I(N,r,j)-I(N-1,rp,jp))-r*(s-d)**2-d*r*(s-3*d+1)-d*j*(r-j)*(4*r*(l-1)+1)
        poly=sp.Poly(sp.expand(Q.subs(N,r+l).subs(sub,simultaneous=True)),a,b,c,t)
        assert all(co>0 and co.is_Integer for co in poly.coeffs())
        print(name,len(poly.terms()),'min',min(poly.coeffs()),'constant',poly.eval({a:0,b:0,c:0,t:0}),flush=True)
    n=sp.Symbol('n')
    assert sp.expand(I(n-1,n-2,n-3)-(n-2)*(n*n+1)-n*(n-3)*(n-2))==0
    print('symbolic identity and exceptional case PASS',flush=True)

@lru_cache(None)
def U(k,d,e,adj):
    den=2*adj+max(0,d+e-k+2*(1-adj))
    return min(F(k,4),F(2,den)) if den else F(k,4)

def dp(k,d):
    best={0:F(0)}
    for adj in [1]*d+[0]*(k-1-d):
        out={}
        for vol,v in best.items():
            for e in range(2,k-1+adj):
                w=v+e*U(k,d,e,adj)
                if vol+e not in out or w>out[vol+e]: out[vol+e]=w
        best=out
    return best

def profile():
    tested=0;mingap=None;arg=None
    for k in range(3,16): assert P(k,100)>F(k,2)
    for k in range(5,16):
        A={d:dp(k,d) for d in range(2,k)}
        for s in range(2*k,k*(k-1)+1,2):
            for t in range(0 if k>=7 else 2,100,2):
                q=s+t; vals=[]
                for d in range(2,k):
                    if s-d not in A[d]: continue
                    vals.append(min(F(q-d,q*q)*(A[d][s-d]+F(t*k,4)),F(k,4)*F(q-d,q)**2))
                if not vals: continue
                C=2*max(vals)-F(1,k)
                target=P(k,t) if t else max(L(k,i) for i in range(1,k))
                gap=target-C
                assert gap>0,(k,s,t,C,target)
                tested+=1
                if mingap is None or gap<mingap: mingap=gap;arg=(k,s,t)
    print('profile',tested,'min gap',mingap,'at',arg,flush=True)

# Integer Bareiss determinants and cofactors, not a floating-point inverse.
def det(A):
    n=len(A)
    if n==0: return 1
    B=[list(row) for row in A]; sign=1; prev=1
    for i in range(n-1):
        if not B[i][i]:
            p=next((p for p in range(i+1,n) if B[p][i]),None)
            if p is None: return 0
            B[i],B[p]=B[p],B[i];sign=-sign
        pivot=B[i][i]
        for u in range(i+1,n):
            for v in range(i+1,n):
                z=B[u][v]*pivot-B[u][i]*B[i][v]
                assert z%prev==0
                B[u][v]=z//prev
            B[u][i]=0
        prev=pivot
    return sign*B[-1][-1]

def connected(adj,removed=-1):
    n=len(adj); allowed=((1<<n)-1) ^ ((1<<removed) if removed>=0 else 0)
    seen=0;todo=allowed&-allowed
    while todo:
        bit=todo&-todo;todo^=bit
        if seen&bit: continue
        seen|=bit; todo|=adj[bit.bit_length()-1]&allowed&~seen
    return seen==allowed

def adjugate(adj,d):
    n=len(adj);A=[[d[i] if i==j else -int(bool(adj[i]&(1<<j))) for j in range(1,n)] for i in range(1,n)]
    D=det(A);assert D>0
    Q=[[0]*n for _ in range(n)]
    for i in range(1,n):
        for j in range(i,n):
            minor=[[A[u][v] for v in range(n-1) if v!=j-1] for u in range(n-1) if u!=i-1]
            Q[i][j]=Q[j][i]=(-1)**(i+j)*det(minor)
    assert all(sum(A[i-1][u-1]*Q[u][j] for u in range(1,n))==D*int(i==j) for i in range(1,n) for j in range(1,n))
    return D,Q

def score_nums(Q,D,d,t,c):
    n=len(d);w=d.copy();w[c]+=t;q=sum(w)
    z=[sum(Q[i][j]*w[j] for j in range(n)) for i in range(n)]
    u=sum(w[i]*z[i] for i in range(n))
    W=[q*q*Q[i][i]-2*q*z[i]+u for i in range(n)]
    for a,b in combinations(range(n),2):
        h=[Q[i][a]-Q[i][b] for i in range(n)]
        v=q*sum(w[i]*h[i]**2 for i in range(n))-(sum(w[i]*h[i] for i in range(n)))**2
        yield a,b,D*(W[a]+W[b])-q*v,q*q*D*D

def graph_enum():
    count=0; scores=0; mins={}; ties={}
    for n in range(3,7):
        edges=list(combinations(range(n),2));c_n=0
        target0=max(L(n,i) for i in range(1,n))
        for mask in range(1<<len(edges)):
            if mask.bit_count()<n: continue
            adj=[0]*n
            for i,(u,v) in enumerate(edges):
                if mask>>i&1: adj[u]|=1<<v;adj[v]|=1<<u
            d=[x.bit_count() for x in adj]
            if min(d)<2 or not all(connected(adj,i) for i in range(-1,n)): continue
            c_n+=1; count+=1
            D,Q=adjugate(adj,d)
            # At t=0, choice of attachment is irrelevant.
            for t in ([0]+list(range(2,100,2)) if n<=4 else [0]):
                target=target0 if t==0 else P(n,t)
                for c in (range(n) if t else [0]):
                    for a,b,num,den in score_nums(Q,D,d,t,c):
                        diff=target.numerator*den-num*target.denominator
                        assert diff>=0,(n,mask,t,c,a,b,F(num,den),target)
                        scores+=1; key=(n,t>0)
                        gap=F(diff,target.denominator*den)
                        mins[key]=min(mins.get(key,gap),gap)
                        if diff==0: ties[key]=ties.get(key,0)+1
        print('graphs',n,c_n,flush=True)
    print('graph total',count,'scores',scores,'min gaps',mins,'ties',ties,flush=True)

if __name__=='__main__':
    symbolic();profile();graph_enum()
