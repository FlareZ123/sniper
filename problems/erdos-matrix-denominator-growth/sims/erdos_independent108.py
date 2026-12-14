"""Independent exact review of Agent36's all-order Erdos denominator candidate.
No imports of the author's certificate. Python 3, networkx for its independent
free-tree generator. All arithmetic in the certificate is integer/rational.
"""
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement, product
from math import gcd,lcm,prod
from functools import lru_cache
import networkx as nx


def solve_spd(mat,rhs):
    """Fraction-free elimination, determinant and exact solution."""
    N=len(mat)
    A=[list(map(int,r))+[int(b)] for r,b in zip(mat,rhs)]
    old=1
    for k in range(N-1):
        pivot=A[k][k]
        assert pivot>0
        for i in range(k+1,N):
            v=A[i][k]
            for j in range(k+1,N+1):
                num=pivot*A[i][j]-v*A[k][j]
                A[i][j],rem=divmod(num,old)
                assert rem==0
            A[i][k]=0
        old=pivot
    det=A[-1][-2]
    assert det>0
    z=[0]*N
    for i in reversed(range(N)):
        numerator=det*A[i][-1]-sum(A[i][j]*z[j] for j in range(i+1,N))
        z[i],rem=divmod(numerator,A[i][i]);assert rem==0
    assert all(sum(a*x for a,x in zip(r,z))==det*b for r,b in zip(mat,rhs))
    return det,z


def arm_edges(arms):
    """Bipartition of the missing starlike tree plus one edge and isolate."""
    sides=[0];edges=[];lengths=[]
    for l in arms:
        prev=0
        for j in range(1,l+1):
            nxt=len(sides);sides.append(j%2);edges.append((prev,nxt));prev=nxt
    u=len(sides);sides.extend([0,1]);edges.append((u,u+1))
    sides.append(int(sides.count(1)<sides.count(0)))
    left={v:i for i,v in enumerate(j for j,s in enumerate(sides) if s==0)}
    right={v:i for i,v in enumerate(j for j,s in enumerate(sides) if s==1)}
    assert len(left)==len(right)
    return [(left[u],right[v]) if u in left else (left[v],right[u]) for u,v in edges]


def tree_h(n,arms,check=False):
    """Eliminate arms from leaves by Schur complements on K=aI-A_line.
    Reconstruct all edge weights K^{-1}1 by back substitution, and compute
    h=n det(K)+1^t adj(K)1 independently of the paper's polynomial recurrence.
    """
    a=n-2
    pivots=[];rhs=[];hist=[];det=Q(a);quad=Q(1,a)
    for l in arms:
        diag=Q(a);b=Q(1);path=[]
        for _ in range(l-1):
            path.append((diag,b))
            det*=diag;quad+=b*b/diag
            diag,b=a-1/diag,1+b/diag
        pivots.append(diag);rhs.append(b);hist.append(path)
    # Central 3x3 matrix D+I-11^t, solve directly by rank-one identity.
    u=[1/(d+1) for d in pivots]
    s=sum(u);assert s<1
    bsum=sum(x*y for x,y in zip(u,rhs))/(1-s)
    central=[x*(y+bsum) for x,y in zip(u,rhs)]
    det*=prod(d+1 for d in pivots)*(1-s)
    quad+=sum(x*y for x,y in zip(central,rhs))
    assert det.denominator==1
    det=int(det);h=det*(n+quad);assert h.denominator==1;h=int(h)
    if not check:return h
    ws=[]
    for l,path,x in zip(arms,hist,central):
        y=[x]
        for diag,b in reversed(path):
            x=(b+x)/diag;y.append(x)
        ws+=y # central edge first, then toward leaf
    ws.append(Q(1,a));w=[det*x for x in ws]
    assert all(x.denominator==1 for x in w);w=list(map(int,w))
    assert h==n*det+sum(w)
    missing=arm_edges(arms);assert len(missing)==len(w)
    R=[0]*n;C=[0]*n
    for (i,j),x in zip(missing,w):R[i]+=x;C[j]+=x
    # Verify original sparse equations, then positive additive margin matrix.
    assert all(n*x==det+R[i]+C[j] for (i,j),x in zip(missing,w))
    miss=set(missing);numer=[[0 if (i,j) in miss else det+R[i]+C[j] for j in range(n)] for i in range(n)]
    assert all(numer[i][j]>0 for i in range(n) for j in range(n) if (i,j) not in miss)
    assert all(sum(r)==h for r in numer) and all(sum(r[j] for r in numer)==h for j in range(n))
    # Nonnegative extension to missing entries proves Erdos equality by support matching.
    assert all(det+R[i]+C[j]>=0 for i,j in miss)
    g=gcd(h,*(x for row in numer for x in row));assert g==gcd(*w)
    return h,h//g


def primitive(n,arms):
    return (all(gcd(l,2*n-3)==1 for l in arms) and
            all(gcd(2*i+1,2*j+1)==1 for i,j in combinations(arms,2)) and
            not(n%2 and all(l%3==2 for l in arms)))


def triples(n):
    T=2*n-4
    for r in range((T-3)//3,0,-1):
        for s in range((T-r-1)//2,r,-1):
            yield (r,s,T-r-s)


def witness(n):
    tr=next(tr for tr in triples(n) if primitive(n,tr));h,lcd=tree_h(n,tr,True);assert h==lcd
    return tr,h


def trace4(n,S,E3,R,U,C3,C4):
    m=2*n-3
    W1=8*n-24+S;W2=32*n+8*S-144+R;W3=128*n+48*S-768+8*R+U
    B2=12*n-30+S;B3=40*n+9*S-144+E3;B4=140*n-582+31*S+2*R+48*C3+8*C4
    return (Q(2*m,n)-Q(m,n*n),Q(B2,n*n)-Q(2*W1,n**3)+Q(m*m,n**4),
            Q(B3,n**3)-Q(3*W2,n**4)+Q(3*m*W1,n**5)-Q(m**3,n**6),
            Q(B4,n**4)-Q(4*W3,n**5)+Q(4*m*W2+2*W1*W1,n**6)-Q(4*m*m*W1,n**7)+Q(m**4,n**8))


def log_bounds(a,b,K=16):
    """Exact bounds for ln(a/b), a>=b>0, via atanh expansion."""
    z=Q(a-b,a+b);assert 0<=z<1
    lower=2*sum(z**(2*i+1)/(2*i+1) for i in range(K))
    return lower,lower+2*z**(2*K+1)/((2*K+1)*(1-z*z))


def loss_upper(n,h):
    _,log2=log_bounds(2,1)
    logr,_=log_bounds(64*h,n**(2*n-2))
    return 6*log2-logr


def moments_loss(ts,N=20):
    q=len(ts);assert ts[-2]>0 and ts[-1]>0
    ratio=ts[-1]/ts[-2]
    return sum(t/j for j,t in enumerate(ts[:-1],1))+sum(ts[-1]*ratio**(j-q)/j for j in range(q,N+1))


def check_threshold(n,h):
    k=2*n-3;kap=Q(n-1,n);omega=Q(n-2,n)
    U=n**(2*n-2)*kap**(2*k)
    assert 2*h>U and h>(n-1)**(2*n-4) and n*kap**2>2
    assert h>n**(2*n-2)*kap**(2*n)*omega**(n-2)


def finite_exclusions():
    count=0;worstS=None;worstC=None
    for n in range(8,100):
        tr,h=witness(n)
        if n<18:check_threshold(n,h)
        if n<13:
            vals=[(tree_h(n,p,True),p) for p in triples(n)]
            assert all((h0==lcd)==primitive(n,p) for ((h0,lcd),p) in vals)
            assert all(lcd<h or p==tr for ((h0,lcd),p) in vals)
        U=loss_upper(n,h)
        f=trace4(n,12,-18,12,0,0,0)[:3]
        f1=trace4(n,13,-18,16,0,0,0)[:3]
        assert f[1]>0 and f[2]>0 and f1[1]>f[1] and f1[2]>f[2]
        assert (f1[2]-f[2])*f[1]>=(f1[1]-f[1])*f[2]
        gap=moments_loss(f)-U;assert gap>0,(n,'S')
        if worstS is None or gap<worstS[0]:worstS=gap,n
        for k,b,j,c in product(range(4),repeat=4):
            if b>k or c>j:continue
            minlength=6+k+b+j+c;T=2*n-4
            if minlength>T or (b+c==0 and minlength!=T):continue
            R=4+2*(k+j);uu=8+k*k+k+2*b+j*j+j+2*c
            ts=trace4(n,10,-6,R,uu,2,0)
            gap=moments_loss(ts)-U;assert gap>0,(n,k,b,j,c)
            count+=1
            if worstC is None or gap<worstC[0]:worstC=gap,n,k,b,j,c
        if n%10==0:print('finite exclusions through',n,flush=True)
    print('PASS 92 S>=12 bounds,',count,'C profile bounds, 10 threshold checks, 5 strict lex checks')
    print('minimum rational margin S (approx)',float(worstS[0]),worstS[1:])
    print('minimum rational margin C (approx)',float(worstC[0]),worstC[1:])


def additive(n,rows):
    """Return exact additive solution, or None when absent/nonpositive."""
    G=nx.Graph();G.add_nodes_from(range(2*n))
    G.add_edges_from((i,n+j) for i,row in enumerate(rows) for j in range(n) if row>>j&1)
    E={}
    for comp in nx.connected_components(G):
        left=sum(v<n for v in comp)
        if 2*left!=len(comp):return None
        vs=sorted(comp)[:-1];root=max(comp)
        mat=[[G.degree(u) if u==v else -int(G.has_edge(u,v)) for v in vs] for u in vs]
        det,z=solve_spd(mat,[1 if u<n else -1 for u in vs]);p={u:Q(x,det) for u,x in zip(vs,z)};p[root]=Q(0)
        for u,v in G.subgraph(comp).edges:
            if u>=n:u,v=v,u
            w=p[u]-p[v]
            if w<=0:return None
            E[u,v-n]=w
    lcd=lcm(*(x.denominator for x in E.values()))
    mat=[[int(E.get((i,j),0)*lcd) for j in range(n)] for i in range(n)]
    assert all(sum(r)==lcd for r in mat) and all(sum(r[j] for r in mat)==lcd for j in range(n))
    # DP exact largest permutation sum.
    dp={0:0}
    for row in mat:
        nex={}
        for mask,val in dp.items():
            for j,x in enumerate(row):
                if mask>>j&1==0:
                    m=mask|1<<j;nex[m]=max(nex.get(m,-1),val+x)
        dp=nex
    isE=sum(x*x for row in mat for x in row)==lcd*dp[(1<<n)-1]
    return lcd,isE


@lru_cache(None)
def trees(v):
    if v==1:return (((),(0,)),)
    ans=[]
    for G in nx.nonisomorphic_trees(v):
        cc=nx.bipartite.color(G);ans.append((tuple(G.edges),tuple(cc[i] for i in range(v))))
    return tuple(ans)


def forest_masks(n):
    full=(1<<n)-1;out=set()
    for a in range(1,2*n):
        for b in range(a,2*n-a):
            c=2*n-a-b
            if c<b:continue
            for comps in product(trees(a),trees(b),trees(c)):
                for flips in product((0,1),repeat=3):
                    X=Y=0;rows=[full]*n
                    for (edges,sides),flip in zip(comps,flips):
                        L={v:X+i for i,v in enumerate(j for j,s in enumerate(sides) if s==flip)}
                        R={v:Y+i for i,v in enumerate(j for j,s in enumerate(sides) if s!=flip)}
                        X+=len(L);Y+=len(R)
                        if X>n or Y>n:break
                        for u,v in edges:
                            if u not in L:u,v=v,u
                            rows[L[u]]^=1<<R[v]
                    else:
                        assert X==Y==n;out.add(tuple(sorted(rows)))
    return out


def small_exact():
    vals=[]
    for n in range(1,8):
        if n<5:
            rows=combinations_with_replacement(range(1,1<<n),n)
        else:
            rows=forest_masks(n)
        pos=0;best=0;bestadd=0
        for row in rows:
            ans=additive(n,row)
            if ans is None:continue
            pos+=1;d,isE=ans;bestadd=max(bestadd,d)
            if isE:best=max(best,d)
        if n>=5:
            tr,h=witness(n);check_threshold(n,h);assert h==best==bestadd
        vals.append(best)
        print('small exhaustive',n,'positive',pos,'Erdos max',best,'additive max',bestadd,flush=True)
    assert vals==[1,2,5,43,10226,1499473,331963304]
    print('PASS small',vals,'tree counts',[len(trees(i)) for i in range(1,13)])

if __name__=='__main__':
    finite_exclusions();small_exact()
