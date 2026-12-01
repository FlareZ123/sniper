"""Exact witness checker; no floating-point sign tests."""
from fractions import Fraction as F
from math import comb, factorial
from itertools import combinations

# Proper color partitions of the seven points in the Fano incidence graph.
def partitions(n):
    def visit(a,k):
        if len(a)==n:
            yield a;return
        for x in range(k+1):
            yield from visit(a+(x,),max(k,x+1))
    yield from visit((),0)

def mul(a,b,limit=None):
    n=len(a)+len(b)-1 if limit is None else min(len(a)+len(b)-1,limit+1)
    c=[0]*n
    for i,x in enumerate(a[:n]):
        for j,y in enumerate(b[:n-i]):c[i+j]+=x*y
    return c

def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a):c[i]+=x
    for i,x in enumerate(b):c[i]+=x
    return c

def powpoly(a,m,J):
    r=[1]
    while m:
        if m&1:r=mul(r,a,J)
        m//=2
        if m:a=mul(a,a,J)
    return r

def residue_from_chrom(a):
    # chi ascending; A=(-z)^n chi(-1/z); divide by 1+z
    n=len(a)-1;b=[(-1)**i*a[n-i] for i in range(n)]
    r=[];p=0
    for x in b[:-1]:p=x-p;r.append(p)
    assert p==b[-1] and all(x>0 for x in r)
    return r

def bipartite_sub_residue(n,neighbors):
    # Left vertices 0..n-1; subdivide edge from left 0 to right 0 by length 3.
    assert 0 in neighbors[0]
    C=[0];D=[0]
    for a in partitions(n):
        k=max(a)+1;f=[1]
        for j in range(k):f=mul(f,[-j,1])
        counts=[len({a[i] for i in line}) for line in neighbors]
        g=f
        for d in counts[1:]:g=mul(g,[-d,1])
        C=add(C,mul(g,[-counts[0],1]))
        if all(a[i]!=a[0] for i in neighbors[0] if i!=0):D=add(D,g)
    # C=chi_G, D=chi_{G/e}; endpoints different/same along length-three path.
    chi=add(mul(C,[3,-3,1]),mul(D,[2,-3,1]))
    return residue_from_chrom(chi)

SQUARE=[1,3,3]
K33=bipartite_sub_residue(3,[tuple(range(3))]*3)
# Cube as K4,4 minus a perfect matching; choose a right vertex not excluding left 0.
CUBE=bipartite_sub_residue(4,[tuple(i for i in range(4) if i!=j) for j in (1,0,2,3)])
HEAWOOD=bipartite_sub_residue(7,[tuple((j+d)%7 for d in (0,1,3)) for j in range(7)])
assert K33==[1,10,45,115,177,158,65]
assert CUBE==[1,13,78,282,675,1102,1208,821,267]
assert HEAWOOD==[1,22,231,1540,7315,26314,74273,167819,306155,450177,526663,476644,316367,138271,30099]

def matchings(a):
    if not a:
        yield ();return
    for j in a[1:]:
        for m in matchings(tuple(i for i in a[1:] if i!=j)):
            yield ((a[0],j),)+m

def tc_graph():
    points=list(combinations(range(6),2));lines=list(matchings(tuple(range(6))))
    edges=[(points.index(x),15+i) for i,m in enumerate(lines) for x in m]
    edges.remove((0,15));edges.extend([(0,30),(30,31),(31,15)])
    return 32,edges

def frontier_poly(n,edges,order):
    # Polynomial-valued color-partition transfer; valid at all integer q>=n,
    # hence as a polynomial. New color: q-k choices, k current color classes.
    adj=[set() for _ in range(n)]
    for u,v in edges:adj[u].add(v);adj[v].add(u)
    assert sorted(order)==list(range(n))
    remain=set(range(n));front=[];D={():[1]};states=0
    for i,v in enumerate(order):
        remain.remove(v)
        forbid=[i for i,u in enumerate(front) if u in adj[v]]
        g=front+[v];keep=[i for i,u in enumerate(g) if adj[u]&remain];front=[g[i] for i in keep]
        T={}
        for p,a in D.items():
            k=max(p,default=-1)+1;bad={p[i] for i in forbid}
            new=[-k*a[0]]+[a[j-1]-k*a[j] for j in range(1,len(a))]+[a[-1]]
            for j in range(k+1):
                if j in bad:continue
                q=p+(j,);mp={};q=tuple(mp.setdefault(q[i],len(mp)) for i in keep)
                b=new if j==k else a
                if q in T:
                    r=T[q]
                    for l,x in enumerate(b):r[l]+=x
                else:T[q]=b.copy()+[0]*(i+2-len(b))
        D=T;states+=len(D)
    assert list(D)==[()]
    return D[()],states

TC_ORDER=[30,31,0,15,17,16,13,10,24,19,1,7,29,22,25,11,2,12,3,26,9,8,20,23,5,4,27,21,28,6,18,14]
_n,_es=tc_graph()
_chi,_states=frontier_poly(_n,_es,TC_ORDER)
assert _states==130498
TC=residue_from_chrom(_chi)
assert TC==[1,46,1035,15180,163185,1370754,9366819,53524606,260929929,1101661424,4075671559,13334651946,38867512201,101520761468,238714328120,507062611136,975318800350,1701038223548,2690651890090,3855960687504,4994325547254,5822248131388,6071039673364,5611902957855,4541194105748,3160388085103,1843833095894,867774222994,309510275794,74500234201,9089685499]

def endpoint_check(a):
    r=len(a)-1;A=sum(a);mu=F(sum(i*x for i,x in enumerate(a)),A)
    alpha=mu-F(r,2)
    assert alpha>0
    # exp(2 alpha) > its positive Taylor partial sum; compare exact rationals.
    bound=sum((2*alpha)**j/F(factorial(j)) for j in range(41))
    assert F((1<<r)*a[-1],A)<bound
    print('endpoint PASS','rank',r,'alpha',alpha,flush=True)

def check(a,h,b,m,j):
    r=h-1+(len(a)-1)*b;N=1+m*r;A=(2**h-1)**m*sum(a)**(b*m)*2
    # reversed coefficients of C_h(z)=(1+z)^h-z^h.
    U=[comb(h,i+1) for i in range(j+2)]
    c=mul(powpoly(U,m,j+1),powpoly(a[::-1],b*m,j+1),j+1)
    c=mul(c,[1,1],j+1)
    # p0 is the nearby rational obtained by ignoring the tiny truncation correction to long-cycle mean.
    mu=F(sum(i*x for i,x in enumerate(a)),sum(a))
    p0=(F(1,2)+m*(F(h,2)+b*mu))/N
    eps=F(m*h,2*(2**h-1)*N)
    p=p0-eps
    eta=F(1,10**8)
    assert F(1,3)<p<p0<F(2,3)
    assert 3*N*eps<eta/2
    # for any index, the p-binomial/p0-binomial probability ratio is in [1-eta,1+eta].
    # Thus the same relative bounds hold for the sum with the exact NBC law.
    u,v=p0.numerator,p0.denominator
    # exact M_j^0 numerator with denominator A*v^N.
    vN=v**N
    z=[c[i]*vN+comb(N,i)*u**(N-i)*(v-u)**i*A for i in (j-1,j,j+1)]
    D=(10**8-1)**2*z[0]*z[2]-(10**8+1)**2*z[1]**2
    assert D>0
    print('PASS',N+1,h,b,m,j,'p0',p0,'certificate bit length',D.bit_length(),flush=True)

if __name__=='__main__':
    for a in [SQUARE,K33,CUBE,HEAWOOD,TC]:endpoint_check(a)
    for a,h,b,m,j in [(K33,801,43,21,53),(CUBE,1241,38,19,45),(HEAWOOD,1481,23,19,42),(SQUARE,2921,200,30,177),(TC,3161,15,18,38)]:
        check(a,h,b,m,j)
