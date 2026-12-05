import sympy as sp
from random import Random
from math import comb
def mulX(a,q):
    b=[0]*(len(a)+1)
    for k,x in enumerate(a):b[k]+=q**k*x;b[k+1]+=x
    return b
def det(A,I,J,x):
    dp={0:sp.Poly(1,x)}
    for i in I:
      nd={}
      for mask,v in dp.items():
        for p,j in enumerate(J):
          if mask>>p&1 or j>=len(A[i]):continue
          z=mask|1<<p
          nd[z]=nd.get(z,sp.Poly(0,x))+(-1)**((mask>>(p+1)).bit_count())*v*A[i][j]
      dp=nd
    return dp.get((1<<len(I))-1,sp.Poly(0,x))
def check_W():
    s=sp.symbols('s');q=sp.Poly((1+s)**2,s);a=[sp.Poly(0,s),sp.Poly(1,s)];W=[[sp.Poly(1,s)]]
    N=6
    for u in range(1,N+1):
      W.extend([a,mulX(a,q)])
      v=mulX(mulX(a,q),q)
      for k,c in enumerate(a):v[k]-=q**u*c
      a=v
    rng=Random(2026120539);count=0
    for _ in range(800):
      m=rng.randrange(2,5);I=sorted(rng.sample(range(1,2*N+1),m));J=sorted(rng.sample(range(1,2*N+1),m))
      if not all(j<len(W[i]) for i,j in zip(I,J)):continue
      v=det(W,I,J,s);assert min(v.all_coeffs())>=0;count+=1
    print('interleaved minors',count)
def check_derivative():
    X,B=sp.symbols('X B');count=0
    for q in (2,3,sp.Rational(3,2)):
      N=7;G=[sp.prod(1+B*(q**h-1) for h in range(n)) for n in range(N+1)]
      Ns=[sp.prod(X-q**h for h in range(n)) for n in range(N+1)]
      P=[[0]*(N+1) for _ in range(N+1)];P[0][0]=1
      for n in range(1,N+1):
        for k in range(n+1):P[n][k]=q**k*P[n-1][k]+(P[n-1][k-1] if k else 0)
      for u in range(1,N+1):
        S=sum(P[u][l]*B**l*q**comb(l,2)*sp.prod(1+B*(q**h-1) for h in range(l,u))*X**l*Ns[l]*Ns[u-l] for l in range(u+1))
        Q=Ns[u].subs(X,X**2);R=X*(X-1)*sp.prod(X**2-q**h for h in range(1,u));eta=q**comb(u-1,2)*P[u][1]
        target=sp.diff(G[u],B).subs(B,1)*Q+eta*R
        assert sp.expand(sp.diff(S,B).subs(B,1)-target)==0;count+=1
    print('derivative identities',count)
if __name__=='__main__':check_W();check_derivative()
