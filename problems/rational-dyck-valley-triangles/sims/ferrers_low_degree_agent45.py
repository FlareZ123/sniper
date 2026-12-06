"""Exact polynomial certificates: every straight Ferrers board of rook degree <=4.
Run Python 3 + SymPy. No floating point, no bounded parameter search.
"""
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
from functools import lru_cache
from itertools import permutations
from math import factorial

@lru_cache(None)
def stirling(n,k):
    if n==0: return int(k==0)
    if k==0 or k>n: return 0
    return k*stirling(n-1,k)+stirling(n-1,k-1)

@lru_cache(None)
def ncoef(n):
    return [(k,stirling(n,k)*factorial(k)) for k in range(n+1) if stirling(n,k)]

def to_newton(p,R):
    for i in range(R.ngens):
        q=R.zero
        for mon,c in p.items():
            for k,a in ncoef(mon[i]):
                e=mon[:i]+(k,)+mon[i+1:]
                q[e]=q.get(e,0)+a*c
        p=q
    return {e:c for e,c in p.items() if c}

def choose(X,j):
    p=X.ring.one
    for k in range(j): p*=X-k
    return p/factorial(j)

def width(d):
    R,*v=ring(','.join('X'+str(i) for i in range(d)),QQ)
    f={(0,0):R.one}
    def upd(U,cs):
        nonlocal f
        g={}
        for (a,b),c in f.items():
            for p,z in enumerate(cs):
                A=a+p*U; B=b+p*(not U)
                if B>A or A>d or not z: continue
                g[A,B]=g.get((A,B),R.zero)+c*z
        f=g
    for j in range(d):
        upd(True,[R.one,R.one]);upd(False,[choose(v[j],p) for p in range(d+1)])
    return R,[f.get((i,i),R.zero) for i in range(d+1)]

def determinant(M,R):
    a=[list(r) for r in M];n=len(a);prev=R.one;sign=1
    for k in range(n-1):
        if not a[k][k]:
            j=next((j for j in range(k+1,n) if a[j][k]),None)
            if j is None:return R.zero
            a[k],a[j]=a[j],a[k];sign=-sign
        x=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                a[i][j]=(a[i][j]*x-a[i][k]*a[k][j]).exquo(prev)
        for i in range(k+1,n):a[i][k]=R.zero
        prev=x
    return sign*a[-1][-1]

def hermite(d,R,c):
    ps=[R(d)]
    for k in range(1,2*d-1):
        z=sum(c[j]*ps[k-j] for j in range(1,min(k-1,d)+1))
        if k<=d:z+=k*c[k]
        ps.append(-z)
    return [[ps[i+j] for j in range(d)] for i in range(d)]

def bezout(f,g,R):
    n=max(len(f),len(g))-1
    f=f+[R.zero]*(n+1-len(f));g=g+[R.zero]*(n+1-len(g))
    B=[[R.zero for j in range(n)] for i in range(n)]
    for i in range(1,n+1):
        for j in range(i):
            c=f[i]*g[j]-f[j]*g[i]
            for l in range(i-j):B[i-1-l][j+l]+=c
    return B

def ordered(p,R,perm):
    v=R.gens;ss=[R.zero]*len(v);acc=R.zero
    for i,j in enumerate(perm):acc+=v[i];ss[j]=acc
    return p.compose(list(zip(v,ss)))

def certify(B,C,R,label):
    # C>0 is the domain guard. Ordered cells cover all nonnegative integer tuples.
    cells=0
    for i in range(1,len(B)+1):
        D=determinant([r[:i] for r in B[:i]],R)
        for perm in permutations(range(R.ngens)):
            NC=to_newton(ordered(C,R,perm),R)
            ND=to_newton(ordered(D,R,perm),R)
            assert all(c>0 for c in NC.values()),(label,i,perm,'guard sign')
            assert all(c>0 for c in ND.values()),(label,i,perm,'minor sign')
            assert all(any(all(bj<=aj for bj,aj in zip(b,a)) for b in ND) for a in NC),(label,i,perm,'support coverage')
            cells+=1
        print(label,'minor',i,'cells',cells,flush=True)
    return cells

def width_pair(m):
    R,g=width(m);v=R.gens[-1]
    f=[p.compose(v,v+1) for p in g]
    return certify(bezout(g[::-1],f[::-1],R),g[-1],R,'pair'+str(m))

def double_long(a_one=False):
    names='x,y' if a_one else 'x,y,a'
    R,*v=ring(names,QQ);x,y=v[:2];a=R.one if a_one else v[2]
    G=[R.one,x+2*y,choose(y,2)+x*y]
    F1=[p.compose(y,y+1) for p in G];F=[p.compose(y,y+2) for p in G]
    P=F+[R.zero]*(1 if a_one else 2);Q=F1+[R.zero]
    for k in range(3):
        P[k+1]+=a*(F1[k]+G[k]);Q[k+1]+=a*G[k]
        if not a_one:P[k+2]+=choose(a,2)*G[k]
    if a_one:
        return certify(bezout(Q[::-1],P[::-1],R),G[-1],R,'double-a1')
    return certify(bezout(P[::-1],Q[::-1],R),P[-1],R,'double-a>=2')

if __name__=='__main__':
    total=0
    for d in (2,3,4):
        R,c=width(d);total+=certify(hermite(d,R,c),c[-1],R,'width'+str(d))
    for m in (1,2,3):total+=width_pair(m)
    total+=double_long();total+=double_long(True)
    print('PASS',total,'exact ordered-cell/minor certificates')
