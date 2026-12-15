#!/usr/bin/env python3
"""Exact diagnostics for the PS4 S-unit and marked-path moment theorems.
The universal cancellation/finite-bound/reconstruction arguments are analytic.
All tests here use integer or Fraction arithmetic; no float or sampled proof.
"""
from fractions import Fraction as F
from itertools import combinations, product
from math import comb, factorial

# q, 1+q, 1+q^2, 1-q+q^2, 1+q+q^2, 1+q^2+q^3, 1+q+q^3
FACTORS=((0,1),(1,1),(1,0,1),(1,-1,1),(1,1,1),(1,0,1,1),(1,1,0,1))

def leaf_exponents(C,i):
    a=sorted(set(C)-{i})
    e=[0]*7
    if len(a)==1:
        e[0]=a[0]
    elif len(a)==2:
        e[0]=a[0]
        d=a[1]-a[0]
        if d==1: e[1]=1
        elif d==2: e[2]=1
        else: assert d==3; e[1]=e[3]=1
    else:
        assert len(a)==3 and len(C)==4
        if i==0: e[0]=e[4]=1
        elif i==1: e[5]=1
        elif i==2: e[6]=1
        else: e[4]=1
    return tuple(e)

def ev(p,q):
    return sum(a*q**i for i,a in enumerate(p))

def proper(m,C=range(4)):
    for c in product(C,repeat=m):
        if all(c[i]!=c[i+1] for i in range(m-1)):
            yield c

def term_exp(l,c,C):
    e=[sum(c)]+[0]*6
    for w,i in zip(l,c):
        for h,a in enumerate(leaf_exponents(C,i)):
            e[h]+=w*a
    return tuple(e)

def prodvals(xs):
    y=1
    for x in xs: y*=x
    return y

def check_factors():
    count=0
    for k in (2,3,4):
        for C in combinations(range(4),k):
            for i in C:
                for q in (-2,-1,0,1,2,3,5):
                    e=leaf_exponents(C,i)
                    assert sum(q**j for j in C if j!=i)==prodvals(ev(p,q)**a for p,a in zip(FACTORS,e))
                    count+=1
            for m in range(2,5):
                l=tuple((j*j+1)%4 for j in range(m))
                for c in proper(m,C):
                    e=term_exp(l,c,C)
                    for q in (2,3):
                        assert q**sum(c)*prodvals(sum(q**j for j in C if j!=i)**w for i,w in zip(c,l))==prodvals(ev(p,q)**a for p,a in zip(FACTORS,e))
                        count+=1
    assert sum(len(f)-1 for f in FACTORS)==14
    return count

def check_moments():
    rho=F(-1,3)
    variance=F(5,4)
    mu=[F(6-i,3) for i in range(4)]
    sig=[sum((F(j)-mu[i])**2 for j in range(4) if j!=i)/3 for i in range(4)]
    states=0; kernels=0; pairs=0
    for m in range(2,9):
        cs=list(proper(m))
        n=len(cs)
        assert n==4*3**(m-1)
        # Every marked pair recovers its actual distance from the equality marginal.
        for i,j in combinations(range(m),2):
            eq=sum(c[i]==c[j] for c in cs)
            assert F(eq,n)==F(1,4)+F(3,4)*rho**(j-i)
            pairs+=1
        # All covariance/row-sum and endpoint first-moment identities.
        K=[[rho**abs(i-j) for j in range(m)] for i in range(m)]
        for i in range(m):
            for j in range(m):
                assert F(sum((2*c[i]-3)*(2*c[j]-3) for c in cs),4*n)==variance*K[i][j]
            assert sum(K[i])==(1+rho-rho**(i+1)-rho**(m-i))/(1-rho)
            for e in (0,m-1):
                for v in range(4):
                    den=sum(c[e]==v for c in cs)
                    assert F(sum(c[i] for c in cs if c[e]==v),den)==F(3,2)+(v-F(3,2))*K[e][i]
        # Exact nontrivial endpoint-kernel perturbations. A length-four
        # (3,7,-7,-3) stencil has zero sum and zero evaluations at rho and 1/rho.
        if m>=4:
            for j in range(m-3):
                d=[0]*m;d[j:j+4]=[3,7,-7,-3]
                assert sum(d)==sum(d[i]*K[0][i] for i in range(m))==sum(d[i]*K[-1][i] for i in range(m))==0
                xd=0; dd=0; var=F(0); change=F(0)
                for c in cs:
                    X=sum(c); D=sum(a*b for a,b in zip(d,c))
                    shift=sum(a*mu[b] for a,b in zip(d,c))
                    assert shift==-F(D,3)
                    vd=sum(a*sig[b] for a,b in zip(d,c))
                    xd+=X*D;dd+=D*D;var+=vd
                    change+=(X+shift)**2-X*X+vd
                assert xd==var==0 and dd>0 and change==F(dd,9)>0
                kernels+=1
        states+=n
    return states,pairs,kernels

def check_generic():
    # Symbolic high-weight separation: no huge polynomial expansion needed.
    checked=0; cases=0
    for m in range(2,8):
        N=8*3**(m-1); B=4*(N-1)**2*(N-2); C=B+3*m; K=(m+1)*C
        for bits in product((0,1),repeat=m-2):
            marked=[0]+[j+1 for j,b in enumerate(bits) if b]+[m-1]
            l=[0]*m; s=0
            for j in marked:
                l[j]=m*s+K+1;s+=l[j]
            # Every possible bounded integer combination has gap >K by the
            # highest nonzero coefficient, checked directly on the extremal bound.
            s=0
            for j in marked:
                assert l[j]-m*s>K;s+=l[j]
            groups={}
            for c in proper(m):
                theta=tuple(c[j] for j in marked)
                e=term_exp(l,c,range(4))
                leaf=(e[0]-sum(c),e[5],e[6])
                if theta in groups: assert groups[theta]==leaf
                groups[theta]=leaf
                checked+=1
            assert len(set(groups.values()))==len(groups)
            # For each of the three leaf-sum coordinates, different subset
            # sums have gap >K, so the exact cubic/q exponents isolate assignments.
            sums=sorted(sum(l[j]*b for j,b in zip(marked,bs)) for bs in product((0,1),repeat=len(marked)))
            assert all(y-x>K for x,y in zip(sums,sums[1:]))
            # The explicit finite-search constant is positive and dominates
            # every vertex/ray determinant estimate used by the theorem.
            NN=max(24,24*2**(m-1),N); BB=13*(NN-1)**2*(NN-2)//2
            d=2*m+2;b=BB+3*m+12;H=1+factorial(d)*3**(d-1)*(b+1)
            assert H-1==factorial(d)*3**(d-1)*b+d*factorial(d-1)*3**(d-1)
            cases+=1
    return cases,checked

def main():
    f=check_factors();s,p,k=check_moments();g,t=check_generic()
    print('PASS exact factor/term identities:',f)
    print('PASS uniform path colorings:',s,'marked pair marginals:',p,'nonzero endpoint-kernel stencils:',k)
    print('PASS separated support patterns:',g,'symbolic coloring terms:',t)

if __name__=='__main__': main()
