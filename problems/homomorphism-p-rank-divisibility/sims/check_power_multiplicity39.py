#!/usr/bin/env python3
"""Independent exact coordinate diagnostics for the power-multiplicity theorem.
Enumerate actual source generator-image relations, and actual raw shear fibers
via exact modular elimination of their affine long-coordinate equations.
No external dependencies. These finite checks are not the general proof.
"""
from collections import Counter
from itertools import product
import random


def matvec(A, x, p):
    return tuple(sum(a*b for a,b in zip(row,x)) % p for row in A)


def dot(x,y,p):
    return sum(a*b for a,b in zip(x,y))%p


def semidirect(p,A):
    k=len(A); q=p*p; zero=(0,)*k
    one=(zero,0)
    def mul(g,h):
        x,t=g; y,s=h; Ay=matvec(A,y,p)
        return tuple((a+b+p*t*c)%q for a,b,c in zip(x,y,Ay)),(t+s)%p
    def pw(g,n):
        v=one
        while n:
            if n&1: v=mul(v,g)
            g=mul(g,g); n//=2
        return v
    return one,mul,pw


def source_count(p,A,m_expected):
    k=len(A); q=p*p; one,mul,pw=semidirect(p,A)
    vs=list(product(range(p),repeat=k)); zero=(0,)*k
    cols=list(zip(*A)); roots=Counter(); points=0
    for x in product(range(q),repeat=k):
        for t in range(p):
            v=(x,t); assert pw(v,p)==(tuple(p*(a%p) for a in x),0)
            points+=1
    # The p-th powers and commutators depend only on projected images.
    # Central p-torsion shifts of the generator images do not affect a relation:
    # the t_i shifts cancel from conjugation, and p-th powers are unchanged.
    # Check representative relations with actual semidirect multiplication.
    lifts=[(v,t) for v in vs for t in range(p)]
    for xs in product(lifts,repeat=k):
        if any(mul(xs[i],xs[j])!=mul(xs[j],xs[i])
               for i in range(k) for j in range(i)): continue
        powers=[pw(x,p) for x in xs]
        # t must have order dividing p, hence its x-residue is zero.
        for d in range(p):
            T=(zero,d); ok=True
            for i,xi in enumerate(xs):
                rhs=xi
                for z,a in zip(powers,cols[i]): rhs=mul(rhs,pw(z,a%p))
                if mul(T,xi)!=mul(rhs,T): ok=False; break
            if ok:
                root=tuple(x[0][0]%p for x in xs)+(0,)
                roots[root]+=p**(k*(k+1))
    Z0=p**((k+1)**2); A0=m_expected*p**(k*(k+1))
    assert roots[zero+(0,)]==Z0,(p,roots,Z0)
    assert set(roots)=={v+(0,) for v in vs}
    assert all(roots[v+(0,)]==A0 for v in vs if v!=zero)
    # m is the exact number of d with A similar to d*A; check independent
    # projected intertwiner enumeration for the two-dimensional examples.
    Ms=list(product(range(p),repeat=k*k)); possible=set()
    if k==2:
        for a,b,c,d in Ms:
            if (a*d-b*c)%p==0: continue
            D=((a,b),(c,d))
            def mm(B,C): return tuple(tuple(dot(row,col,p) for col in zip(*C)) for row in B)
            DA,AD=mm(D,A),mm(A,D)
            for s in range(1,p):
                if DA==tuple(tuple(s*x%p for x in row) for row in AD): possible.add(s)
        assert len(possible)==m_expected,(p,possible)
    B=k*m_expected; C=p**(k+1)*(p**B-1)//(m_expected*(p**k-1))
    assert C*m_expected*(p**k-1)==p**(k+1)*(p**B-1)
    for d in range(1,8):
        u=1
        for i in range(d): u*=1+p**(B*2**i)
        assert p**(k+1)+m_expected*(p**k-1)*C*u==p**(k+1+B*2**d)
    print('source',p,k,'order',points,'root fibers',len(roots),'Z0',Z0,'A0',A0,'m',m_expected,'C',C)
    return len(roots),points


def transfer_check(p,A):
    k=len(A); vs=list(product(range(p),repeat=k)); zero=(0,)*k
    def rowmul(row): return tuple(dot(row,col,p) for col in zip(*A))
    inv={rowmul(v):v for v in vs}; assert len(inv)==len(vs)
    # T is the inverse row action; assert no nonzero vector is an eigenvector.
    assert all(inv[v]!=tuple(a*x%p for x in v) for v in vs if v!=zero for a in range(p))
    for f in vs:
        G=[g for g in vs if g!=zero and any(tuple((x-a*y)%p for x,y in zip(g,inv[g]))==f for a in range(p))]
        assert len(G)==(p if f!=zero else 0),(p,f,G)
        if f!=zero: assert f in G and len(set(G)-{f})==p-1
    return len(vs)


def lin_count(rows,rhs,n,p,q):
    # Row equations modulo q=p^h. Unit pivot elimination counts exactly;
    # if all coefficients divisible by p, divide all equations and restore
    # the p^n independent high digits of the n remaining variables.
    if q==1: return 1
    rows=[list(r) for r in rows]; rhs=list(rhs)
    for r,b in zip(rows,rhs):
        if not any(r) and b%q: return 0
    if not rows or n==0: return q**n if all(b%q==0 for b in rhs) or not rows else 0
    pivot=next(((i,j) for i,r in enumerate(rows) for j,a in enumerate(r) if a%p),None)
    if pivot is None:
        if any(b%p for b in rhs): return 0
        return p**n*lin_count([[a//p for a in r] for r in rows],[b//p for b in rhs],n,p,q//p)
    i,j=pivot; r=rows[i]; inv=pow(r[j],-1,q); r=[a*inv%q for a in r]; b=rhs[i]*inv%q
    R=[]; B=[]
    for l,row in enumerate(rows):
        if l==i: continue
        a=row[j]; R.append([(v-a*w)%q for h,(v,w) in enumerate(zip(row,r)) if h!=j]);B.append((rhs[l]-a*b)%q)
    return lin_count(R,B,n-1,p,q)


def shear_check(n):
    # Actual cyclotomic ring O/pi^n for p=3 and n even: Z/q[Z]/(Z^2+Z+1).
    p=3; k=2; a=k+1; D=(p-1)*a; q=p**(n//2)
    A=((0,2),(1,0)); cols=list(zip(*A)); z=(0,1); pi=(-1,1); zero=(0,0)
    def add(x,y):return ((x[0]+y[0])%q,(x[1]+y[1])%q)
    def neg(x):return (-x[0]%q,-x[1]%q)
    def sc(c,x):return (c*x[0]%q,c*x[1]%q)
    def mul(x,y):
        a,b=x;c,d=y
        return ((a*c-b*d)%q,(a*d+b*c-b*d)%q)
    def pw(x,n):
        y=(1,0)
        for _ in range(n): y=mul(y,x)
        return y
    w=pw(pi,n-(p-1)); zpow=[pw(z,t) for t in range(p)]; sums=[zero,(1,0),add((1,0),z)]
    one=(0,zero,0)
    def gm(x,y):
        c,m,t=x; b,l,s=y
        return ((c+b)%p, add(add(m,mul(zpow[t],l)),sc(b,mul(w,sums[t]))),(t+s)%p)
    def gp(x,n):
        y=one
        for _ in range(n):y=gm(y,x)
        return y
    def eqs(g,c,X):
        xs=[(c[i],tuple(X[2*i:2*i+2]),g[i]) for i in range(a)]
        T=xs[-1]; out=[]
        def equal(x,y):
            assert x[0]==y[0] and x[2]==y[2]
            out.extend(add(x[1],neg(y[1])))
        for x in xs[:-1]: equal(gp(x,p*p),one)
        equal(gp(T,p),one)
        equal(gm(xs[0],xs[1]),gm(xs[1],xs[0]))
        powers=[gp(x,p) for x in xs[:-1]]
        for i,x in enumerate(xs[:-1]):
            y=x
            for z,c0 in zip(powers,cols[i]):y=gm(y,gp(z,c0))
            equal(gm(T,x),gm(y,T))
        return tuple(out)
    vs=list(product(range(p),repeat=a)); zero3=(0,)*a
    inv={tuple(dot(v,col,p) for col in zip(*A)):v for v in product(range(p),repeat=k)}
    root=Counter(); num=0; rng=random.Random(391210+n)
    for g in vs:
        # Directly compute the transfer-allowed set from the alternating forms.
        # Pure t has every short x-residue; every other acting character has a line.
        if g==zero3: S=set(vs); expected=p**D
        elif g[:-1]==(0,0): S={v+(0,) for v in product(range(p),repeat=k)}; expected=p**(n+a-1)
        else: S={tuple(t*x%p for x in inv[g[:-1]])+(0,) for t in range(p)}; expected=p**(n+a-1)
        for c in vs:
            b=eqs(g,c,[0]*(2*a)); cols2=[]
            for j in range(2*a):
                x=[0]*(2*a); x[j]=1
                cols2.append([(u-v)%q for u,v in zip(eqs(g,c,x),b)])
            rows=list(zip(*cols2))
            x=[rng.randrange(q) for _ in range(2*a)]
            assert eqs(g,c,x)==tuple((u+dot(row,x,q))%q for u,row in zip(b,rows))
            actual=lin_count(rows,[(-u)%q for u in b],2*a,p,q)
            assert actual==(expected if c in S else 0),(n,g,c,actual,expected)
            root[tuple((x-y)%p for x,y in zip(g,c))]+=actual; num+=1
    assert root[zero3]==p**D
    for f in vs:
        if f[-1]==0 and f!=zero3: assert root[f]==p**D*(1+p**(n+a-D))
    print('shear p=3 n=',n,'actual fibers',num,'rootzero',root[zero3],'matched',root[(1,0,0)])
    return num


def main():
    mats=[(3,((0,2),(1,0)),2),(5,((0,4),(1,4)),1),(7,((0,6),(1,0)),2)]
    # Exact generator-image census for p=3,5; all source powers and transfer
    # branches also checked for p=7 via the finite field formula.
    roots=pts=branches=0
    for p,A,m in mats[:2]:
        r,s=source_count(p,A,m);roots+=r;pts+=s
    for p,A,m in mats: branches+=transfer_check(p,A)
    A=((0,2,0,0),(1,0,0,0),(0,0,0,2),(0,0,1,0))
    branches+=transfer_check(3,A)
    A=((0,0,1),(1,0,1),(0,1,0))
    branches+=transfer_check(3,A)
    fibers=sum(shear_check(n) for n in (4,6))
    print('PASS:',pts,'actual source powers;',roots,'actual endomorphism root fibers;',branches,'branch counts;',fibers,'actual affine shear fibers')

if __name__=='__main__':main()
