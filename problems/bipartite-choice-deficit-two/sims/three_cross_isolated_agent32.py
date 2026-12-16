"""Exact Bernstein replay for three-cross-row isolated-raw theorem.
Dependency: sympy (for expansion only). All certificate arithmetic is integer
or rational, with exhaustive dyadic subdivisions of the stated cubes.
"""
from fractions import Fraction as F
from itertools import combinations, product
from math import comb, lcm, prod
import sympy as S

def objective(a,u,v,d):
    """Return 686*(W-(1024/343)*L), after total mark saturation."""
    s=[u[i]+v[i] for i in range(3)]
    G=[686*a[i]+s[i]*(343-1024*(1-d)*(d+2*a[i])) for i in range(3)]
    return S.expand(sum((u[i]*v[j]+v[i]*u[j])*G[3-i-j]
                        for i,j in combinations(range(3),2))
                    +686*sum(u[i]*v[i]*a[(i+1)%3]*a[(i+2)%3]
                              for i in range(3)))

def certify(expr, variables, limit=1000000):
    poly=S.Poly(expr,*variables)
    deg=poly.degree_list(); coef=dict(poly.terms())
    inds=list(product(*(range(d+1) for d in deg)))
    den=lcm(*(c.q for c in coef.values()))*prod(
        lcm(*(comb(d,k) for k in range(d+1))) for d in deg)
    B={}
    for k in inds:
        v=sum(F(c)*den*prod(F(comb(i,j),comb(d,j))
                            for i,j,d in zip(k,p,deg))
              for p,c in coef.items() if all(j<=i for i,j in zip(k,p)))
        assert v.denominator==1
        B[k]=int(v)
    def split(B, axis):
        d=deg[axis]; left={}; right={}
        for k in inds:
            if k[axis]: continue
            def index(j): return k[:axis]+(j,)+k[axis+1:]
            v=[B[index(j)] for j in range(d+1)]
            left[index(0)]=v[0]<<d; right[index(d)]=v[-1]<<d
            for j in range(1,d+1):
                v=[v[i]+v[i+1] for i in range(len(v)-1)]
                left[index(j)]=v[0]<<(d-j)
                right[index(d-j)]=v[-1]<<(d-j)
        return left,right
    stack=[(B,0)]; nodes=depth=0
    while stack:
        b,k=stack.pop();nodes+=1;depth=max(depth,k)
        assert nodes<=limit and k<=100, "certificate did not close"
        if min(b.values())>=0: continue
        assert max(b.values())>=0, "negative Bernstein box"
        left,right=split(b,k%len(variables))
        stack.extend(((left,k+1),(right,k+1)))
    print("PASS",nodes,"nodes; depth",depth,"degrees",deg)
    return nodes

def exact_witness():
    a=[F(41,100),F(41,100),F(9,100),F(9,100)]
    u=[F(1,2),F(1,2),F(0),F(0)]
    v=[F(9,100),F(9,100),F(82,100),F(0)]
    r=[F(0),F(0),F(0),F(91,100)]
    W=L=F(0)
    # Per-row states: marked, raw, U, V, both columns (frozen center).
    for p in product(range(5),repeat=4):
        du=sum(i in (2,4) for i in p);dv=sum(i in (3,4) for i in p)
        if not du or not dv or (4 in p and (du>1 or dv>1)): continue
        w=prod((a[i],r[i],u[i],v[i],u[i]*v[i])[j] for i,j in enumerate(p))
        W+=w
        if 0 not in p:
            L+=w*sum(a[i] for i,j in enumerate(p)
                     if j==1 or (j==2 and du>1) or (j==3 and dv>1))
    assert L/W==F(5234593,15660525)
    assert F(1,3)<L/W<F(343,1024)
    print("exact witness loss ratio",L/W)

def main():
    t,c,d,b,x,y,z,w,h,k=S.symbols('t c d b x y z w h k')
    # A: both columns full, saturated row 1 is pure U.
    a=[t,c,1-t-c-d];u=[1-t,b,t-b];v=[0,1-b-c,b+c]
    P=objective(a,u,v,d)
    Q=P.subs({b:t*z,c:(1-t)*x,d:(1-t)*(1-x)*y})
    assert certify(Q,[t,x,y,z])==101
    # B: U full, V total w<=1, slack row 3 has v3=0.
    a=[(1-t-h-k)/2,(1-t+h+k)/2,t-d]
    u=[(1-w+t+h)/2,(1-w+t-h)/2,w-t]
    v=[(w+k)/2,(w-k)/2,0]
    P=objective(a,u,v,d)
    assert S.Poly(P,h,k).total_degree()<=2
    assert S.expand(P-P.subs({h:-h,k:-k},simultaneous=True))==0
    Q=P.subs({h:0,k:0,w:t+(1-t)*x,d:t*y})
    assert certify(Q,[t,x,y])==11
    Q=P.subs({h:-(1-w+t),k:2*t-w+2*(w-t)*z}).subs({w:t+(1-t)*x,d:t*y})
    assert certify(Q,[t,x,y,z])==233
    exact_witness()
if __name__=='__main__':
    main()
