#!/usr/bin/env python3
"""Exact combinatorial/algebraic diagnostics and separate floating inverse tests.
Requires numpy/scipy only for the numerical section. The manuscript is analytic.
"""
from collections import Counter, deque
from fractions import Fraction as F
from itertools import combinations, product
import random


def graph(m, n, mask):
    return [(i, m+j) for i in range(m) for j in range(n) if mask >> (i*n+j) & 1]


def adjacency(n, edges):
    adj = [set() for _ in range(n)]
    for i, j in edges:
        adj[i].add(j); adj[j].add(i)
    return adj


def connected(adj):
    seen={0}; stack=[0]
    while stack:
        for v in adj[stack.pop()]-seen:
            seen.add(v); stack.append(v)
    return len(seen)==len(adj)


def cycle_basis(n, edges):
    # Fundamental cycles, represented as ordered edge indices with alternating signs.
    a=[[] for _ in range(n)]
    for k,(u,v) in enumerate(edges):
        a[u].append((v,k)); a[v].append((u,k))
    tree=[[] for _ in range(n)]; seen={0}; q=deque([0]); used=set()
    while q:
        u=q.popleft()
        for v,k in a[u]:
            if v not in seen:
                seen.add(v); q.append(v); used.add(k)
                tree[u].append((v,k)); tree[v].append((u,k))
    for k,(u,v) in enumerate(edges):
        if k in used: continue
        par={u:(None,None)}; q=deque([u])
        while v not in par:
            a0=q.popleft()
            for b0,j in tree[a0]:
                if b0 not in par: par[b0]=(a0,j); q.append(b0)
        cyc=[k]; t=v
        while t!=u:
            t,j=par[t]; cyc.append(j)
        assert len(cyc)%2==0
        yield cyc


def quotient_forest(adj, edges):
    # Equal open neighbourhoods are twins; no cross-part twins in a connected graph with an edge.
    cls={}
    for u,a in enumerate(adj): cls[u]=tuple(sorted(a))
    qedges={frozenset((cls[u],cls[v])) for u,v in edges}
    return len(qedges)==len(set(cls.values()))-1


def twin_identity_census():
    cnt=forest=0
    for m in range(1,4):
        for n in range(1,5):
            for mask in range(1,1<<(m*n)):
                e=graph(m,n,mask); a=adjacency(m+n,e)
                if not connected(a): continue
                keys=[(tuple(sorted(a[u])),tuple(sorted(a[v]))) for u,v in e]
                identity=all(Counter(keys[k] for k in c[::2])==Counter(keys[k] for k in c[1::2]) for c in cycle_basis(m+n,e))
                q=quotient_forest(a,e)
                assert identity==q,(m,n,mask)
                cnt+=1; forest+=q
    return cnt,forest


def square_quotient_census():
    graphs=choices=0
    for m,n in [(2,2),(2,3),(3,3)]:
        for mask in range(1,1<<(m*n)):
            e=graph(m,n,mask); a=adjacency(m+n,e)
            if not connected(a): continue
            ix={uv:k for k,uv in enumerate(e)}
            rect=[]; basis={}
            for i,k in combinations(range(m),2):
                for j,l in combinations(range(m,m+n),2):
                    if not all(uv in ix for uv in [(i,j),(i,l),(k,j),(k,l)]): continue
                    rect.append((i,k,j,l))
                    z=sum(1<<ix[uv] for uv in [(i,j),(i,l),(k,j),(k,l)])
                    while z:
                        b=z.bit_length()-1
                        if b not in basis: basis[b]=z; break
                        z^=basis[b]
            if len(basis)!=len(e)-(m+n)+1: continue
            graphs+=1
            for bits in range(1<<len(rect)):
                p=list(range(m+n))
                def find(i):
                    while p[i]!=i: i=p[i]
                    return i
                for h,(i,k,j,l) in enumerate(rect):
                    u,v=(i,k) if bits>>h&1 else (j,l)
                    p[find(u)]=find(v)
                qe={tuple(sorted((find(u),find(v)))) for u,v in e}
                assert len(qe)==len({find(i) for i in range(m+n)})-1,(m,n,mask,bits)
                choices+=1
    return graphs,choices


def exact_law(n, e, x):
    a=adjacency(n,e); d=[sum((x[v] for v in s),F(0)) for s in a]
    return [x[u]*x[v]*(1/d[u]+1/d[v]) for u,v in e]


def rational_example():
    e=[(0,2),(0,3),(1,2),(1,3),(0,4),(1,5),(3,6)]
    x=list(map(F,['21/8','21/4','3/4','7/8','1','1','21/2']))
    a=list(map(F,['1','2','1','1','2','3/2','11']))
    assert exact_law(7,e,x)==[a[u]*a[v] for u,v in e]
    assert sum(x)==22 and sum(x[i] for i in [0,1,6])/sum(x)==F(147,176)
    # Two distinct flat-side solutions: symmetric activities/leaf totals.
    z=F(3); A=B=F(4); L=F(1,2)
    assert F(2)/(z+1)==F(3)/(z+3)==L
    assert A*B>z*z # both flat at once would require U_A>L+(B/z)U_B and vice versa


def numerical_tests():
    import numpy as np
    from scipy.optimize import least_squares, brentq
    from scipy.special import softmax
    rng=random.Random(3207)
    def law(c,x,y):
        return c*x[:,None]*y[None,:]*(1/(c@y)[:,None]+1/(c.T@x)[None,:])
    def inverse(c,d,e,alpha):
        m,n=c.shape; S=sum(d)
        def rates(z):
            return alpha*S*softmax(np.r_[z[:m-1],0.]),(1-alpha)*S*softmax(np.r_[z[m-1:],0.])
        def fun(z):
            x,y=rates(z); p=law(c,x,y)
            return np.r_[(p.sum(1)-d)[:-1],(p.sum(0)-e)[:-1]]/S
        if m+n==2: return rates(np.zeros(0))
        z=least_squares(fun,np.zeros(m+n-2),xtol=1e-13,ftol=1e-13,gtol=1e-13,max_nfev=1000)
        x,y=rates(z.x)
        assert np.max(np.abs(fun(z.x)))<2e-8
        return x,y
    worst=0.; cases=0; treecases=0
    for it in range(220):
        m,n=rng.randint(1,6),rng.randint(1,6)
        while True:
            mask=rng.randrange(1,1<<(m*n)); e=graph(m,n,mask)
            if connected(adjacency(m+n,e)): break
        c=np.zeros((m,n))
        for i,j in e: c[i,j-m]=rng.randint(1,5)
        x=np.array([rng.randint(1,12) for _ in range(m)],dtype=float)
        y=np.array([rng.randint(1,12) for _ in range(n)],dtype=float)
        p=law(c,x,y); d=p.sum(1); f=p.sum(0); alpha=sum(x)/(sum(x)+sum(y))
        X,Y=inverse(c,d,f,alpha)
        err=max(np.max(abs(X-x)),np.max(abs(Y-y))); worst=max(worst,err)
        assert err<2e-5,(it,err)
        alpha2=(alpha+1)/2; X2,Y2=inverse(c,d,f,alpha2)
        assert min(X2-X)>-1e-7 and max(Y2-Y)<1e-7
        if len(e)==m+n-1:
            assert np.max(abs(law(c,X2,Y2)-p))<2e-5; treecases+=1
        cases+=1

    def leaf_rate(w,T): return w/(1+T)
    def branch(w,children,X,T):
        # children = [(edge weight, grandchildren), ...]
        if not children: return leaf_rate(w,T)
        def fn(p):
            xx=p/T; tt=(w-p)/X
            return p*(1+1/T)-w-sum(tt*branch(wc,cc,xx,tt) for wc,cc in children)
        return brentq(fn,1e-13*w,(1-1e-13)*w,xtol=1e-13)/T
    bcases=0
    # Reverse exact rates on the path from an arbitrary fixed parent through a depth-2 star.
    for it in range(100):
        X,T,x=(rng.uniform(.5,4) for _ in range(3)); leaves=[rng.uniform(.2,4) for _ in range(rng.randrange(1,5))]
        t=x/(X+sum(leaves)); w=T*x+X*t
        children=[(t*l+l,[]) for l in leaves] # leaf t=l/x, directed leaf->v = l
        assert abs(branch(w,children,X,T)-x)<1e-8
        bcases+=1

    def flat_leaf_design(a,b,ell,m,z):
        A=sum(a); L=ell[0]*a[0]/(z+a[0])
        def b_rates(U):
            ys=[]; leafs=[]
            for bj,mj in zip(b,m):
                qmax=z*bj/(z+A)
                if mj==0: q=qmax
                else:
                    q=brentq(lambda q:z*bj-(z+A)*q-mj*bj*q/(U+q),0,qmax,xtol=1e-13)
                ys.append(z*(bj-q)); leafs.append(mj*bj/(1+q/U))
            return ys,leafs
        U=brentq(lambda u:u-L-sum(b_rates(u)[0])/z,1e-10,L+sum(b)+1,xtol=1e-13)
        ys,bl=b_rates(U); xs=[ai*U for ai in a]; al=[li*ai*z/(z+ai) for ai,li in zip(a,ell)]
        da=[sum(ys)+v for v in al]; db=[sum(xs)+v for v in bl]
        assert max(abs(v-z*U) for v in da)<1e-8
        for i,xi in enumerate(xs):
            for j,yj in enumerate(ys): assert abs(xi*yj*(1/da[i]+1/db[j])-a[i]*b[j])<1e-8
            if ell[i]: assert abs(al[i]*(1+xi/da[i])-a[i]*ell[i])<1e-8
        for j,yj in enumerate(ys):
            if m[j]: assert abs(bl[j]*(1+yj/db[j])-b[j]*m[j])<1e-8
        return U
    for it in range(120):
        a=[rng.randint(1,5) for _ in range(rng.randint(2,5))]; b=[rng.randint(1,5) for _ in range(rng.randint(2,5))]
        z=rng.uniform(.5,6); L=rng.uniform(0,3); ell=[L*(z+ai)/ai for ai in a]; m=[rng.randint(0,4) for _ in b]
        flat_leaf_design(a,b,ell,m,z)
    return cases,treecases,bcases,120,worst

if __name__=='__main__':
    print('EXACT twin identity census',twin_identity_census())
    print('EXACT square quotient census',square_quotient_census())
    rational_example(); print('EXACT isolated-rate witness PASS')
    print('NUMERICAL inverse/tree/branch/leaf designs, worst rate error',numerical_tests())
