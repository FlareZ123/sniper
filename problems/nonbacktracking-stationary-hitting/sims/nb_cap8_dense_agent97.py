"""Exact certificate: all genuine D=8 rooted caps through order 18.
The analytic reductions are in the accompanying proof. NumPy only proposes
rational approximations for small graph solves; exact integer residuals and
rational score bounds certify every graph. No floating point decision is used.
Run Python 3.9+ with numpy, e.g. OPENBLAS_NUM_THREADS=1 python this_file.py.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, permutations
import numpy as np

D=8; C=F(1156379,17539800); M=F(-4172173,26309700); TAU=F(2,9)
Q=1<<30

def target(n,k):return (n-1)*(F(1,8)+C)+(k//2)*M

# A139 spectral cancellation bounds, specialized to d=8.
def old_spectral(n,k):
    N=n-1; a=F(n*k,N); V=F(n,N)*(k-F(k*k,N)); ell=18-n
    z=a-V/ell; mu=F(8*N-F(k,N),N-1)
    VC=72*N-k-F(2*k,N)+F(k*k,N*N)-(N-1)*mu**2
    assert ell>0 and z>0 and VC>=0
    Uc=(N-1)/mu**2+VC*(2*ell+mu)/(mu**3*ell**2)
    U=(1+V/ell**2)**2/z**2+2*V/(ell**3*z)+Uc
    return F(1,k+1)+F(N,9)+U-(k+1)*max(0,F(N,n)/a-F(1,k+1))**2

def old_kron(n,k):
    N=n-1; ell=17-n; mu=F(8*N-1,N-1)
    V=72*N-16+k-1-(N-1)*mu**2
    assert ell>0 and V>=0
    return (F(N-k,9)+F(k,8)+(N-1)/mu**2+V*(2*ell+mu)/(mu**3*ell**2)
            +F(1,k)+F((k-1)**2,k*ell**2)-F(k-1,(N+1)**2))

# H is the number of missing edges among the k root neighbors in the interior.
@lru_cache(None)
def rho(n,k,H,signless):
    a=n-10; b=a+1; hi=min(b,k-1,H); lo=min(a,k)
    assert a>=0
    # Positive test vector with ratio t on the two complement degree classes.
    return min(max((b if signless else 0)+hi+F(b-hi)/t,
                   (a if signless else 0)+a-lo+lo*t)
               for t in (F(i,1000) for i in range(1000,2001)))

@lru_cache(None)
def full_eigen_floor(n,k,H):
    N=n-1; a=F(n*k,N); V=F(n,N)*(k-F(k*k,N))
    r=rho(n,k,H,False); ell=9-r; hi=min(n,9+r)
    assert ell>0 and hi>ell
    # Exact first moment of the coupling vector's spectral measure.
    muv=F(8*k-k*(k-1)+2*H-F(2*k*k,N)+F(k**3,N*N),k-F(k*k,N))
    assert ell<=muv<=hi
    best=F(0)
    for i in range(1,int(1000*ell)):
        x=F(i,1000)
        chord=V*((hi-muv)/(ell-x)+(muv-ell)/(hi-x))/(hi-ell)
        if a-x>chord: best=x
        else: break
    assert best>0
    return best

def inv_moment(mu,var,ell):
    assert 0<ell<mu and var>=0
    h=mu+var/(mu-ell)
    return 1/h-(mu-h)/h**2+(var+(mu-h)**2)/(h*h*ell)

def edge_upper(b,c,ell,adj=1):
    mu=F(b+c+2*adj,2)
    var=F((b+adj)**2+(c+adj)**2+b+c-2*adj,2)-mu**2
    return min(F(1),2*inv_moment(mu,var,ell)) if adj else 2*inv_moment(mu,var,ell)

@lru_cache(None)
def interior_floor(n,k,H):return n-1-rho(n,k,H,True)

def interior_upper(n,k,H):
    ell=interior_floor(n,k,H)
    return min(F(1),max(edge_upper(b,c,ell) for b,c in ((7,7),(7,8),(8,8)))) if ell>0 else F(1)

# Lower cut-size bound, including the obligatory missing root incidences.
def cutlb(k,s,root):
    return s*(9-s)-(8-k)*root+2*(max(0,s-1-k) if root else 0)

@lru_cache(None)
def pack(n,k,K):
    cand=[(s,r) for s in range(2,n//2+1) for r in (0,1)
          if cutlb(k,s,r)<=K and cutlb(k,n-s,1-r)<=K]
    scores=[]
    @lru_cache(None)
    def forest(s,r):
        return max([0]+[v+forest(s-u,r-f) for v,u,f in scores
                        if u<=s and f<=r and u-f<=s-r])
    for s,r in cand:
        v=1+max(forest(s-1,r) if s-r>0 else 0,forest(s-1,r-1) if r else 0)
        scores.append((v,s,r))
    # The centroid itself is unavailable to the away-shore forest.
    return max(forest(n-1,0),forest(n-1,1))

P8=F(8,9)**7

def extra(n,k,B,mincut=2):
    return sum((F(2,K)-F(2,K+2))*((pack(n,k,K) if K>=mincut else 0)
                  +((n-1)*P8 if K>=8 else 0)) for K in range(2,B,2))

def forest_bound(n,k,U,V,mincut=2):
    N=n-1; m=(8*N+k)//2; lb=F(k+6,8*k-1)
    lo=k*lb; hi=min(k*V,N-TAU*(m-k))
    assert TAU<=U<=1 and lb<=V<=1 and lo<=hi
    best=None
    for B in (8,10,12,14,16,18,20):
        beta=F(2,B)
        # Convex in total root leverage mu. The endpoint maximum also couples
        # the leaf probability to the same trace, avoiding incompatible extrema.
        v=max((TAU+U)*(N-mu)-TAU*U*(m-k)+(lb+V)*mu-lb*V*k+beta*N
              +max(0,F(2,k)-beta)*((k-mu)/(k-1))**(k-1) for mu in (lo,hi))
        z=v+extra(n,k,B,mincut)
        if best is None or z<best:best=z
    return best

def root2_bound(n,H):
    k=2; N=n-1; m8=4*N-1
    ell=interior_floor(n,k,H); assert ell>0
    # The two neighbors have degree seven after root deletion. H=1 iff
    # they are nonadjacent. Use the actual pair type in the moment bound.
    rmax=edge_upper(7,7,ell,1-H)
    wlo=F(5,9); whi=(1+rmax)/(2+rmax)
    U=interior_upper(n,k,H)
    if n<=17:U=min(U,edge_upper(8,8,full_eigen_floor(n,k,H)))
    assert wlo<=whi<1 and TAU<=U<=1
    ans=[]
    for B in (8,10,12,14,16,18,20):
        beta=F(2,B)
        v=max((TAU+U)*(N-2*w)-TAU*U*m8+2*w*w+beta*N+2*(1-beta)*(1-w)
              for w in (wlo,whi))
        ans.append(v+extra(n,k,B))
    return min(ans)

def analytic():
    margins=[]
    for n in range(11,15):
        for k in (2,4,6):
            if n==11 and k==2:continue
            v=min(old_spectral(n,k),old_kron(n,k))
            margin=target(n,k)-v; assert margin>0,(n,k,margin)
            margins.append((3*margin,n,k,-1))
    for n in range(15,18):
        for k in (2,4,6):
            for H in range(k*(k-1)//2+1):
                if k==2:v=root2_bound(n,H)
                else:
                    ell=full_eigen_floor(n,k,H)
                    u=min(edge_upper(8,8,ell),interior_upper(n,k,H));w=edge_upper(8,k,ell)
                    v=forest_bound(n,k,u,w)
                margin=3*target(n,k)-v; assert margin>0,(n,k,H,margin)
                margins.append((margin,n,k,H))
    for H in (0,1):
        margin=3*target(18,2)-root2_bound(18,H);assert margin>0
        margins.append((margin,18,2,H))
    for k in (4,6):
        m=(8*17+k)//2
        U=F(m-1,m-1+49); V=F(m-1,m-1+(k-1)**2)
        margin=3*target(18,k)-forest_bound(18,k,U,V,8);assert margin>0
        margins.append((margin,18,k,-2))
    print('analytic profiles',len(margins),'minimum 3-fold margin',min(margins))

# All following graph inequalities are certified by integer residuals.
def lap(n,E,modified=None):
    L=np.zeros((n,n),dtype=np.int64)
    for u,v in E:
        w=1 if modified is None else (6 if modified in (u,v) else 7)
        L[u,u]+=w;L[v,v]+=w;L[u,v]-=w;L[v,u]-=w
    return L

def graph_check(n,k,a,E):
    assert len(set(E))==len(E) and all(0<=u<v<n for u,v in E)
    L=lap(n,E)
    assert all(int(L[i,i])==(k if i==a else 8) for i in range(n))
    return L

def j0_upper(n,k,a,E):
    L=graph_check(n,k,a,E); ids=[i for i in range(n) if i!=a]
    G=L[np.ix_(ids,ids)]
    # Approximation is only a candidate, not an accepted numerical result.
    A=np.rint(Q*np.linalg.inv(G.astype(float))).astype(np.int64)
    assert int(np.max(np.abs(A)))<=n*Q
    R=G@A-Q*np.eye(n-1,dtype=np.int64)
    err=(n-1)**2*int(np.max(np.abs(R)))
    P=np.zeros((n,n),dtype=np.int64);P[np.ix_(ids,ids)]=A
    score=0
    for u,v in E:
        score+=(abs(int(P[u,u])-int(P[v,u]))+2*err)**2
        score+=(abs(int(P[v,v])-int(P[u,v]))+2*err)**2
    return F(score,Q*Q)

def cross_upper(n,k,a,E):
    graph_check(n,k,a,E); total=F(0)
    for v in range(n):
        if v==a:continue
        ids=[i for i in range(n) if i!=v]; b=np.zeros(n-1,dtype=np.int64);b[ids.index(a)]=1
        pots=[]
        for mod in (None,v):
            G=lap(n,E,mod)[np.ix_(ids,ids)];rhs=b*(1 if mod is None else 7)
            A=np.rint(Q*np.linalg.solve(G.astype(float),rhs.astype(float))).astype(np.int64)
            assert int(np.max(np.abs(A)))<=n*Q
            err=(n-1)**2*int(np.max(np.abs(G@A-Q*rhs)))
            pots.append((dict(zip(ids,map(int,A))),err))
        for x,y in E:
            if v not in (x,y):continue
            u=y if x==v else x
            total+=F(6*(abs(pots[0][0][u])+pots[0][1])*(abs(pots[1][0][u])+pots[1][1]),7*Q*Q)
    return total

def solve_exact(G,rhs):
    n=len(rhs); A=[[F(int(x)) for x in G[i]]+[F(int(rhs[i]))] for i in range(n)]
    for i in range(n):
        pivot=next(j for j in range(i,n) if A[j][i]); A[i],A[pivot]=A[pivot],A[i]
        v=A[i][i]; A[i]=[x/v for x in A[i]]
        for j in range(n):
            if j==i:continue
            v=A[j][i]
            if v:A[j]=[x-v*y for x,y in zip(A[j],A[i])]
    return [row[-1] for row in A]

def cross_exact(n,k,a,E):
    graph_check(n,k,a,E); total=F(0)
    for v in range(n):
        if v==a:continue
        ids=[i for i in range(n) if i!=v]; b=np.zeros(n-1,dtype=np.int64); b[ids.index(a)]=1
        pots=[]
        for mod in (None,v):
            G=lap(n,E,mod)[np.ix_(ids,ids)];rhs=b*(1 if mod is None else 7)
            pots.append(dict(zip(ids,solve_exact(G,rhs))))
        for x,y in E:
            if v in (x,y):
                u=y if x==v else x;total+=F(6,7)*pots[0][u]*pots[1][u]
    return total

def small_exact():
    ms=[]
    for k in (2,4,6):
        missing={(0,i) for i in range(1,10-k)}|{(i,i+1) for i in range(10-k,10,2)}
        E=[e for e in combinations(range(10),2) if e not in missing]
        v=target(10,k)-cross_exact(10,k,0,E);assert v>=0,(k,v);ms.append(v);print("minimal cap",k,v)
    for parts in ((2,2,2,4),(2,2,3,3)):
        missing=set();off=1
        for s in parts:
            missing.add((0,off));missing.add((0,off+s-1))
            missing.update((i,i+1) for i in range(off,off+s-1));off+=s
        E=[e for e in combinations(range(11),2) if e not in missing]
        v=target(11,2)-j0_upper(11,2,0,E);assert v>0;ms.append(v)
    print('small exact graphs',len(ms),'minimum margin',min(ms))

A_TYPES={2:[[(0,1)]],4:[[(0,1),(2,3)],[(0,1),(1,2)]],
         6:[[(0,1),(2,3),(4,5)],[(0,1),(1,2),(3,4)],[(0,1),(1,2),(2,3)],
            [(0,1),(0,2),(0,3)],[(0,1),(1,2),(0,2)]]}
def sig(E,r):
    V=sorted(set(x for e in E for x in e)); best=None
    for p in permutations(V):
        idx={v:i for i,v in enumerate(p)}
        s=(tuple(v<=r for v in p),tuple(sorted(tuple(sorted((idx[u],idx[v]))) for u,v in E)))
        if best is None or s<best:best=s
    return best

def b_types(k,K):
    J=8-k;t=(K+J)//2
    for r in range(J,min(8,t)+1):
        E=t-r; seen=set()
        for pairs in combinations(list(combinations(range(1,9),2)),E):
            s=sig(pairs,r)
            if s in seen:continue
            seen.add(s)
            yield [(0,i) for i in range(1,r+1)]+list(pairs)

def deg(E):
    b=[0]*9
    for u,v in E:b[u]+=1;b[v]+=1
    return b

def cross(a,b):
    rows=sorted([i for i in range(9) if a[i]],key=lambda i:(-a[i],i)); b=list(b)
    def go(t,E):
        if t==len(rows):
            if not any(b):yield E[:]
            return
        u=rows[t]
        for S in combinations([v for v in range(9) if b[v]],a[u]):
            for v in S:b[v]-=1
            yield from go(t+1,E+[(u,v+9) for v in S])
            for v in S:b[v]+=1
    yield from go(0,[])

def graphs(k,K):
    for A in A_TYPES[K]:
        a=deg(A);ea=[e for e in combinations(range(9),2) if e not in set(A)]
        for B in b_types(k,K):
            b=deg(B);b[0]-=8-k
            assert min(b)>=0 and sum(b)==K
            eb=[(u+9,v+9) for u,v in combinations(range(9),2) if (u,v) not in set(B)]
            for X in cross(a,b):yield ea+eb+X

def lowcut18():
    count=0;worst=None;counts={}
    for k in (4,6):
        for K in (2,4,6):
            cnt=0;best=None
            for E in graphs(k,K):
                v=target(18,k)-j0_upper(18,k,9,E)
                assert v>0,(k,K,E,v)
                if best is None or v<best:best=v
                cnt+=1;count+=1
            if best is not None and (worst is None or best<worst):worst=best
            counts[k,K]=cnt
            print('lowcut18',k,K,cnt,'min margin',best,flush=True)
    assert count==11541 and counts=={(4,2):0,(4,4):36,(4,6):3955,(6,2):2,(6,4):97,(6,6):7451}
    print('lowcut18 total',count,'minimum margin',worst)

if __name__=='__main__':
    analytic();small_exact();lowcut18();print('PASS: all D=8 genuine caps through n=18')
