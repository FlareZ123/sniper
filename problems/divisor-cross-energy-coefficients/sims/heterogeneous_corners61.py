"""Exact continuous discriminant certificates and scalar bounds.

For e=(2,2k) the cubic discriminant condition is D(cos t)<0 for every t,
with T=exp(it), W=T^k. Check rational witnesses on the ENTIRE [-1,1]
using integer-scaled Bernstein subdivision, not sampling. The separate
analytic manuscript proves the discriminant criterion, universal
obstruction, and existence by perturbation. No dependencies.
"""
from fractions import Fraction as F
from itertools import product
from math import comb, gcd, lcm

def add(a,b):
    out=[F(0)]*max(len(a),len(b))
    for j,c in enumerate(a): out[j]+=c
    for j,c in enumerate(b): out[j]+=c
    return trim(out)
def trim(a):
    while len(a)>1 and a[-1]==0: a.pop()
    return a
def scale(a,c): return trim([c*x for x in a])
def mul(a,b):
    out=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return trim(out)
def chebs(n):
    ts=[[F(1)],[F(0),F(1)]]
    for j in range(2,n+1):
        ts.append(add([F(0)]+scale(ts[-1],2),scale(ts[-2],-1)))
    return ts
def discriminant(k,a,b,c):
    T=chebs(3*k+1)
    A=add([1+b*b],scale(T[k],2*b))
    B=add([a*a+c*c],scale(T[k],2*a*c))
    X=[F(0)]
    for i in range(4):
        for j in range(2):
            v=F(comb(3,i))*a**(3-i)*c**i*b**j
            X=add(X,scale(T[abs((i-j)*k-(2*k+1))],v))
    return add(add(mul(B,B),scale(mul(A,B),18)),
               add(scale(mul(A,A),-27),scale(X,-8)))

def int_bernstein(p):
    """Integer vector proportional (positive scale) to Bernstein coeffs
    on x=2t-1, 0<=t<=1.
    """
    n=len(p)-1
    den=lcm(*(x.denominator for x in p))
    P=[int(x*den) for x in p]
    q=[2**j*sum(P[i]*comb(i,j)*(-1)**(i-j) for i in range(j,n+1))
       for j in range(n+1)]
    L=lcm(*(comb(n,j) for j in range(n+1)))
    b=[sum(q[j]*comb(i,j)*(L//comb(n,j)) for j in range(i+1))
       for i in range(n+1)]
    return reduce_common(b)
def reduce_common(b):
    g=gcd(*b)
    return [v//g for v in b] if g>1 else b
def half(b):
    """Exact midpoint de Casteljau with common denominator cleared."""
    n=len(b)-1
    row=b[:]; left=[];right=[]
    for j in range(n+1):
        left.append(row[0] << (n-j)); right.append(row[-1] << (n-j))
        row=[row[i]+row[i+1] for i in range(len(row)-1)]
    return reduce_common(left),reduce_common(right[::-1])
def prove_negative(p):
    stack=[(int_bernstein(p),0)]
    leaves=0;depth=0
    while stack:
        b,d=stack.pop()
        assert b[0]<0 and b[-1]<0, "nonnegative exact endpoint"
        if max(b)<0:
            leaves+=1;depth=max(depth,d);continue
        assert d<40,"certificate did not close at depth 40"
        L,R=half(b)
        stack.extend(((L,d+1),(R,d+1)))
    return leaves,depth

def rational_scalar_bounds():
    # The manuscript uses the elementary Archimedean bounds 3.14<pi<22/7.
    x=F(5,12); cv=F(251,540);v=F(1085,1000);t=F(31,100)
    assert 52*(x+x**3/6)>22
    assert 1-v*v/2+v**4/24-v**6/720>cv
    assert x*x*(1-cv*cv)/(1+x*cv)**2<t*t
    assert 16*v-68*(t-t**3/3+t**5/5)>-F(157,50)
    # Large odd k obstruction: discriminant radial gap bound.
    s=F(22,7)**2/F(2*19**2)
    assert 8*s/(64-24*s)==F(121,70393)<F(7,4000)
    b0=F(52,125);x0=F(839,2000);m0=(x0+b0)/2
    assert x0-b0==F(7,2000)
    rt=F(433,250)
    assert rt*rt<3
    t=rt*b0/(2+b0)
    assert t-t**3/3+t**5/5-t**7/7>F(11,38)
    coeff=[F(1),F(1,6),F(3,40),F(5,112),F(35,1152)]
    def lo(z):return sum(c*z**(2*i+1) for i,c in enumerate(coeff))
    def hi(z):return lo(z)+z**11/(1-z*z)
    assert 57*hi(x0)+19*hi(b0)-18*lo(m0)<8*F(157,50)
    return 9

def phase_grid_tests():
    checks=0
    for r in range(1,5):
        for e in product(range(1,7),repeat=r):
            E=lcm(*e)
            for i,ei in enumerate(e):
                L=E//ei;others=[j for j in range(r) if j!=i]
                a=[L*ei//e[j] for j in others]
                assert all(aj*e[j]==L*ei for aj,j in zip(a,others))
                assert gcd(L,*a)==1
                for bits in product((0,1),repeat=r-1):
                    D=sum((L-aj)*b for aj,b in zip(a,bits))%2
                    residues={sum((L-aj)*b for aj,b in zip(a,bits))%(2*L)}
                    for aj in a:
                        residues={(u-2*aj*m)%(2*L) for u in residues
                                  for m in range(L//gcd(L,aj))}
                    assert residues==set(range(D,2*L,2))
                    dist=lambda u,v:min((u-v)%(2*L),(v-u)%(2*L))
                    if ei%2==0:
                        actual=min(dist(u,L) for u in residues)
                        expected=0 if D==L%2 else 1
                    else:
                        actual=min(min(dist(u,0),dist(u,L)) for u in residues)
                        expected=0 if L%2 or D==0 else 1
                    assert actual==expected
                    checks+=1
    return checks

if __name__=="__main__":
    print("exact scalar bounds:",rational_scalar_bounds(),flush=True)
    print("exact phase-grid cases:",phase_grid_tests(),flush=True)
    # For k=2 take (a,b,c)=(0,2 eps,1+eps).
    # For odd k use (5/12+d eps,5/12,1+eps).
    configs=[(2,0,100),(3,3,1000),(5,4,1000),(7,5,10000),
             (9,7,10000),(11,11,100000),(13,17,100000),
             (15,30,1000000),(17,83,10000000)]
    for k,d,N in configs:
        eps=F(1,N)
        a,b,c=(F(0),2*eps,1+eps) if k==2 else (F(5,12)+d*eps,F(5,12),1+eps)
        assert 0<=a<1 and 0<=b<1 and c>1
        p=discriminant(k,a,b,c)
        leaves,depth=prove_negative(p)
        print(f"k={k}: a={a} b={b} c={c}; degree={len(p)-1}; "
              f"strict Bernstein leaves={leaves}, depth={depth}",flush=True)
    print("PASS exact continuous certificates and scalar inequalities",flush=True)
