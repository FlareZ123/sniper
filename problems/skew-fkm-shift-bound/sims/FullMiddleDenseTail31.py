"""Exact symbolic endpoint certificates for bounded smaller outer overhang.
Requires SymPy for the sparse integer polynomial-ring checker.
Run: python FullMiddleDenseTail31.py [max_tail=30] [sample_width=24]
Other imported files are sibling A31 exact word/checker utilities.
"""
from collections import Counter
from math import comb, factorial
from functools import reduce
from operator import mul
from sympy.polys.rings import ring
from sympy import ZZ
from SingletonOuterRow31 import mono, word_product, wsum, wpoly, pmul, padd
from FullMiddleSeparated31 import literal_det
R,Q,V,Z=ring('Q,V,Z',ZZ)
def prod(seq): return reduce(mul,seq,R.one)
def symbolic(u,q0,v0,diag=False):
    """All q>=q0, v>=v0 (or v=v0 if diag). Exact symbolic proof."""
    q=Q+q0;v=V+v0 if not diag else R(v0)
    p=q+u;r=q+v;a=r+u;A=a-1;d=u+3
    B=(p+1)*(r+1);L=prod(r+i for i in range(1,u+3));M=q*prod(q+i for i in range(1,u+1))
    t=A;Y=Z-1
    P=(B-q*(p+r+2)+q*(q-1))*t*t+(B-2*q*(q-1))*t*Y+(q*(p+r+2)+q*(q-1))*Y*Y
    F=L*t*prod(t+(q+i)*Y for i in range(u))*P + B*M*prod(t+(a-1-i)*Y for i in range(u))*(t-Y)*(t-2*Y)*(t+q*Y)
    fac=prod(a+i for i in range(3,7))*4**(q0-3)
    den=6*factorial(3+u)*(q+u+1)*(a-u+1)*A**d
    checked=terms=0
    for i in range(d+1):
        c=R.from_dict({(j,k,0):w for (j,k,l),w in F.items() if l==i})
        if diag and i==0:
            assert c==0
            continue
        goal=d*(A-1) if i<d else 1
        g=c*fac-den*goal
        assert all(co>0 for co in g.values()),(u,q0,v0,diag,i,[(mon,co) for mon,co in g.items() if co<0][:3])
        assert g.get((0,0,0),0)>0
        checked+=1;terms+=len(g)
    return checked,terms
def bracket(p,q,r):
    assert p>=q>=3 and r>=p
    N=p+q+r;a=p+r-q;m=p;M=r;u=m-q
    D=factorial(N)//(factorial(p)*factorial(q)*factorial(r))
    B1=D*q//(p+1);B2=D*q//(r+1);E=D*q*(q-1)//((p+1)*(r+1))
    C=factorial(N)//(factorial(a+2)*factorial(q-1)**2);assert C%q==0
    P=(B1+B2+E,D-2*E,D-B1-B2+E)
    S=(2*C,C*(2-3*q)//q,C*(q-3)//q,C//q)
    F=padd(pmul(wpoly((0,)+tuple(range(q,m))),P),pmul(wpoly(tuple(range(a-u,a))),S))
    G=tuple(range(M))+tuple(range(1,q))+tuple(range(2,q))
    return a,F,G
def carry(P,A):
    """Signed integer basis then descending Euclidean radix carry."""
    d=len(P)-1;R=Counter()
    for i,ci in enumerate(P):
        for b in range(d-i+1):
            R[(d-b,b)] += ci*comb(d-i,b)*(-1)**(d-i-b)
    for b in range(d,0,-1):
        for a in range(d-b+1):
            q,r=divmod(R[a,b],A)
            R[a,b]=r
            R[a+1,b-1]+=(A-1)*q
            R[a,b-1]+=q
    assert all(c>=0 for c in R.values())
    out=Counter({(0,)*a+(1,)*b+(A,)*(d-a-b):c for (a,b),c in R.items() if c})
    assert wsum(out)==P
    return out
def divide_monic(P,A):
    d=len(P)-1;Q=[0]*d;Q[-1]=P[-1]
    for j in range(d-2,-1,-1):Q[j]=P[j+1]-A*Q[j+1]
    assert A*Q[0]==P[0]
    return tuple(Q)
def certificate(p,q,r):
    if p>r:p,r=r,p
    a,P,G=bracket(p,q,r);A=a-1
    if p==q+1==r:
        P=divide_monic(P,A);G=G+(A,)
    return A,word_product(mono(G),carry(P,A))
def main(limit,sw):
    n,terms=symbolic(1,3,1,True)
    k,l=symbolic(1,3,2);n+=k;terms+=l
    for u in range(2,limit+1):
        k,l=symbolic(u,max(3,u+1),u);n+=k;terms+=l
    print(f'PASS symbolic: {n} endpoint inequalities, {terms} positive integer coefficients, 1 exact zero; smaller overhang <= {limit}.',flush=True)
    samples=words=0
    for q in range(3,sw+1):
        for u in range(1,min(limit,q-1)+1):
            for v in range(u,sw-q-u+1):
                p,r=q+u,q+v;A,C=certificate(p,q,r)
                assert all(len(w)==p+q+r and max(w)<=A and c>0 for w,c in C.items())
                assert wsum(C)==literal_det(p,q,r)
                samples+=1;words+=len(C)
    print(f'PASS sample construction: {samples} determinant identities, {words} compressed terms, widths <= {sw}.')
if __name__=='__main__':
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 30,int(sys.argv[2]) if len(sys.argv)>2 else 24)
