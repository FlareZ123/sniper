from itertools import combinations
from collections import Counter, defaultdict
from math import isqrt, sqrt
import networkx as nx

# Values are stored as vectors of coefficients of h=J23, j=J24, l=J34.
def formula(k,x):
    s=k-1-x; t=(k-2)//2; L=t+2
    if x==0: return [(2*(L+(k%2)),0,0)]
    if k%2==0:
        a=max(0,x-t+1); f=(x-1)//2; m=x+1-a-f
        return [(2*(L-a),2*a,2*m)]
    ans=[]
    for q in range(3):
        if x<q or s<2-q: continue
        I=int(q>0); A=max(0,x-t+1-I); F=(x-1-int(q==2))//2
        M=x+1-A-I-F
        assert F>=0 and M>=0 and A<=L
        ans.append((2*(L-A)+(2-q),2*A+q,2*M+int(q==1)))
    return ans

def value(v,theta):
    h=sqrt((3-theta)**2+(2-theta)**2)-(5-2*theta)/sqrt(2)
    j=sqrt((4-theta)**2+(2-theta)**2)-(6-2*theta)/sqrt(2)
    l=sqrt((4-theta)**2+(3-theta)**2)-(7-2*theta)/sqrt(2)
    return sum(a*b for a,b in zip(v,(h,j,l)))

def penalty(T,S):
    a=Counter(v for i,e in enumerate(T.edges()) if i in S for v in e)
    z=[0,0,0]
    for v in T:
        r=T.degree(v); A=a[v]; B=r-A
        z[0]+=B*(3-r); z[1]+=A*(3-r); z[2]+=A*B
    return tuple(z)

# Exact rational comparisons via radical coefficient vectors and rational bounds.
def normalize(rad):
    q=1;p=2
    while p*p<=rad:
        while rad%(p*p)==0:rad//=p*p;q*=p
        p+=1
    return q,rad

def add(C,rad,coef):
    q,r=normalize(rad);C[r]+=q*coef
    if C[r]==0:del C[r]

def radical(v,theta):
    h,j,l=v; C=Counter()
    for count,u,w in [(h,2,3),(j,2,4),(l,3,4)]:
        add(C,(u-theta)**2+(w-theta)**2,2*count)
        add(C,2,-count*(u+w-2*theta))
    return C # twice the value

def sign(C):
    C={r:c for r,c in C.items() if c}
    if not C:return 0
    for digits in [12,24,48]:
        den=10**digits;lo=hi=0
        for rad,coef in C.items():
            v=isqrt(rad*den*den);w=v+(v*v!=rad*den*den)
            lo+=coef*(v if coef>0 else w);hi+=coef*(w if coef>0 else v)
        if lo>0:return 1
        if hi<0:return -1
    raise AssertionError(C)

def cmp(A,B):
    C=Counter(A);C.subtract(B);return sign(C)

def best(V,theta):
    R=[radical(v,theta) for v in V];res=R[0]
    for r in R[1:]:
        if cmp(r,res)<0:res=r
    return res

# Sharp rational uniform bounds are checked at theta=1, by monotonicity.
for idx,upper in enumerate((12,34,8)):
    v=[0,0,0];v[idx]=1
    R=Counter({r:100*c for r,c in radical(v,1).items()})
    R[1]-=2*upper
    assert sign(R)<0

# Complete nonisomorphic subcubic tree census; all subsets of its edges.
N=0
for k in range(2,11):
    mins={};counts=0
    for T in nx.nonisomorphic_trees(k):
        if max(dict(T.degree()).values())>3:continue
        for x in range(k):
            for S in combinations(range(k-1),x):
                v=penalty(T,S);N+=1
                for th in [0,1]:
                    R=radical(v,th);f=best(formula(k,x),th)
                    assert cmp(R,f)>=0,(k,x,th,v,formula(k,x))
                    if cmp(R,f)==0:
                        mins[(x,th)]=True
                        assert sum(d==2 for _,d in T.degree())==k%2
    assert len(mins)==2*k,(k,mins)
print('all colored subcubic tree comparisons',N*2)

# Independent cactus generator: all terminal block extensions, up to isomorphism.
# Retain a unique graph in each exact WL-hash/isomorphism bucket.
Gs={1:[nx.empty_graph(1)]}
for n in range(2,12):
    pool=defaultdict(list)
    for m in range(1,n):
        d=n-m
        for G in Gs[m]:
            for v in G:
                H=G.copy()
                if d==1:H.add_edge(v,m)
                else:
                    seq=[v]+list(range(m,n));H.add_edges_from(zip(seq,seq[1:]+seq[:1]))
                key=(H.number_of_edges(),nx.weisfeiler_lehman_graph_hash(H))
                if not any(nx.is_isomorphic(H,J) for J in pool[key]):pool[key].append(H)
    Gs[n]=[H for b in pool.values() for H in b]
    print(n,len(Gs[n]),flush=True)
N=0;eq=0;parameters=set()
for n,graphs in Gs.items():
    for G in graphs:
        k=G.number_of_edges()-n+1
        if not (k>=2 and 2*k+1<=n<3*k):continue
        x=3*k-n;parameters.add((n,k));N+=1
        for th in [0,1]:
            R=Counter()
            for u,v in G.edges():add(R,(G.degree(u)-th)**2+(G.degree(v)-th)**2,2)
            F=best(formula(k,x),th);add(F,2,(4-2*th)*n+(5-th)*(2*k-2)+2*x)
            z=cmp(R,F)
            assert z>=0,(n,k,th,list(G.edges()),R,F)
            if z==0:
                eq+=1
                cyc=nx.cycle_basis(G);assert all(len(C)==3 for C in cyc)
                c=Counter(v for C in cyc for v in C)
                assert all((c[v],G.degree(v)-2*c[v]) in [(1,0),(1,1),(2,0)] for v in G)
print('dense cactus exact comparisons',2*N,'equality cases',eq,'parameter classes',sorted(parameters))
