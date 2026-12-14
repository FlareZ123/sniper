"""Exact algebraic certificate for the controlling eleven-index threshold.

Standard-library only. The numerical search that suggested the rational box
is not used. Banach's fixed-point theorem is certified by exact interval
arithmetic applied to (F,F_z,F_w). All endpoint reconstruction denominators
and the positive dual weights are certified nonzero with the correct sign.
"""
from fractions import Fraction as R
from itertools import product
from hashlib import sha256
from pathlib import Path
import json

ZERO=(0,0,0)
def const(c): return {} if c==0 else {ZERO:c}
def var(i):
    e=[0]*3;e[i]=1;return {tuple(e):1}
def add(*pp):
    q={}
    for p in pp:
        for e,c in p.items(): q[e]=q.get(e,0)+c
    return {e:c for e,c in q.items() if c}
def scale(p,c):return {e:v*c for e,v in p.items() if v*c}
def mul(p,q):
    r={}
    for e,a in p.items():
        for f,b in q.items():
            g=tuple(u+v for u,v in zip(e,f));r[g]=r.get(g,0)+a*b
    return {e:c for e,c in r.items() if c}
def power(p,k):
    q=const(1)
    for _ in range(k):q=mul(q,p)
    return q
def diff(p,i):
    q={}
    for e,c in p.items():
        if e[i]:
            f=list(e);f[i]-=1;q[tuple(f)]=c*e[i]
    return q
def at(p,m):
    return sum((c*product_point(m,e) for e,c in p.items()),R(0))
def product_point(m,e):
    q=R(1)
    for a,k in zip(m,e):q*=a**k
    return q

class I:
    def __init__(self,a,b=None):self.a=R(a);self.b=R(a if b is None else b);assert self.a<=self.b
    @staticmethod
    def of(a):return a if isinstance(a,I) else I(a)
    def __add__(a,b):b=I.of(b);return I(a.a+b.a,a.b+b.b)
    __radd__=__add__
    def __neg__(a):return I(-a.b,-a.a)
    def __sub__(a,b):return a+-I.of(b)
    def __rsub__(a,b):return I.of(b)+-a
    def __mul__(a,b):
        b=I.of(b);p=[a.a*b.a,a.a*b.b,a.b*b.a,a.b*b.b];return I(min(p),max(p))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=I.of(b);assert not b.a<=0<=b.b
        return a*I(min(1/b.a,1/b.b),max(1/b.a,1/b.b))
    def __rtruediv__(a,b):return I.of(b)/a
    def __pow__(a,k):
        assert isinstance(k,int) and k>=0
        q=I(1)
        for _ in range(k):q=q*a
        return q
    def absmax(a):return max(abs(a.a),abs(a.b))
    def positive(a):return a.a>0

def interval_at(p,box):
    powers=[[I(1)] for _ in range(3)]
    for i in range(3):
        for k in range(max((e[i] for e in p),default=0)):
            powers[i].append(powers[i][-1]*box[i])
    ans=I(0)
    for e,c in p.items():
        v=I(c)
        for i,k in enumerate(e):v=v*powers[i][k]
        ans=ans+v
    return ans

def inv(M):
    n=len(M);A=[list(row)+[R(i==j) for j in range(n)]for i,row in enumerate(M)]
    for j in range(n):
        k=next(k for k in range(j,n)if A[k][j])
        A[j],A[k]=A[k],A[j]
        a=A[j][j];A[j]=[v/a for v in A[j]]
        for k in range(n):
            if k!=j:
                a=A[k][j];A[k]=[u-a*v for u,v in zip(A[k],A[j])]
    assert all(A[i][j]==(i==j)for i in range(n)for j in range(n))
    return [row[n:]for row in A]

def polynomial():
    x,z,w=[var(i)for i in range(3)];one=const(1)
    d=add(one,scale(x,-1))
    D=mul(z,add(scale(d,2),scale(z,-1)))
    A=add(D,scale(mul(x,d),-1))
    C=mul(add(z,scale(x,-2)),add(scale(d,2),scale(z,-1)))
    E=add(mul(A,C),scale(power(w,2),-1))
    P=add(E,scale(mul(mul(x,C),D),-1))
    Q=add(E,scale(mul(mul(x,add(A,C,scale(w,-2))),D),-1))
    F=add(mul(add(one,scale(x,-2)),add(power(P,2),scale(mul(P,Q),-4))),
          scale(mul(mul(mul(x,d),Q),E),4))
    # Independent denominator-cleared checks for the Schur identities.
    # The second diagonal of S2 is 1-2*x/(d+u1), with d+u1=z.
    assert add(C,scale(add(D,scale(mul(x,add(scale(d,2),scale(z,-1))),-2)),-1))=={}
    # delta_n/(4*E^2) is det(S3). Clearing the denominators in
    # e-x*c/det(S3)=0 gives residual_n, which must be exactly -F.
    delta_n=add(scale(mul(P,Q),4),scale(power(P,2),-1))
    residual_n=add(mul(add(one,scale(x,-2)),delta_n),
                   scale(mul(mul(mul(x,d),Q),E),-4))
    assert add(F,residual_n)=={}
    # These are also a coefficient-level check of F=(1-2*x)*E^2*G:
    # (1-x)*e=1-2*x and G=a^2-4*a*c+4*(x/e)*c.
    assert add(delta_n,add(power(P,2),scale(mul(P,Q),-4)))=={}
    # Verify the numerator of the dual block identity (14) independently.
    # Here 2*Delta*S3^-1*R=[[2*c,2*c-a],[-a,a]], with W diagonal.
    aa,cc,yy=[var(i)for i in range(3)]
    two_c=scale(cc,2);v=add(two_c,scale(aa,-1));four_c_minus_a=add(scale(cc,4),scale(aa,-1))
    gram_off=add(mul(mul(two_c,scale(aa,-1)),v),mul(mul(v,aa),two_c))
    gram_11=add(mul(power(two_c,2),v),mul(power(v,2),two_c))
    gram_22=mul(power(aa,2),add(v,two_c))
    assert gram_off=={}
    assert add(gram_11,scale(mul(mul(two_c,v),four_c_minus_a),-1))=={}
    assert add(gram_22,scale(mul(power(aa,2),four_c_minus_a),-1))=={}
    # At G=0 this polynomial identity yields G_c=-a^2/c, used in (15).
    abstract_G=add(power(aa,2),scale(mul(aa,cc),-4),scale(mul(yy,cc),4))
    assert add(mul(cc,diff(abstract_G,1)),power(aa,2),scale(abstract_G,-1))=={}
    assert all(type(c)is int for c in F.values())
    assert len(F)==127 and tuple(max(e[i]for e in F)for i in range(3))==(10,8,4)
    return F

def literal_pattern():
    """Check only the new theorem's fixed shape, not the prior classification."""
    indices=[1,6,4,36,24,216,144,1296,864,5184,20736]
    free=[];edges=[]
    for i in range(11):
        for j in range(i+1,11):
            low,high=sorted((indices[i],indices[j]));q,r=divmod(high,low)
            if r:free.append((i,j))
            elif q in (4,6):edges.append((i,j))
    assert free==[(1,2),(3,4),(5,6),(7,8)]
    expected=[(0,1),(0,2)]
    for first in (1,3,5):
        expected.extend([(first,first+2),(first,first+3),(first+1,first+3)])
    expected.extend([(7,9),(8,9),(9,10)])
    assert sorted(edges)==sorted(expected)
    return {'literal_indices':indices,'free_pairs':free,'nonzero_prescribed_edges':len(edges)}

def main():
    pattern=literal_pattern()
    F=polynomial();G=[F,diff(F,1),diff(F,2)]
    J=[[diff(p,i)for i in range(3)]for p in G]
    den=10**18
    m=list(map(lambda a:R(a,den),[242899695966112672,1003578123281482549,128527101408113496]))
    radius=R(1,10**15);box=[I(a-radius,a+radius)for a in m]
    Jm=[[at(p,m)for p in row]for row in J];Y=inv(Jm)
    gm=[at(p,m)for p in G]
    correction=[sum((Y[i][j]*gm[j]for j in range(3)),R(0))for i in range(3)]
    JB=[[interval_at(p,box)for p in row]for row in J]
    derivative=[[I(i==j)-sum((Y[i][k]*JB[k][j]for k in range(3)),I(0))for j in range(3)]for i in range(3)]
    row_norm=[sum((v.absmax()for v in row),R(0))for row in derivative]
    image_radius=[abs(correction[i])+radius*row_norm[i]for i in range(3)]
    contraction=max(row_norm)
    inclusion=max(v/radius for v in image_radius)
    assert contraction<R(1,10**5)
    assert inclusion<R(1,100)
    # Exact self-map and contraction prove one and only one zero in box.
    x,z,w=box;d=1-x;e=(1-2*x)/(1-x)
    D=z*(2*d-z);A=D-x*d;C=(z-2*x)*(2*d-z)
    E=A*C-w*w;P=E-x*C*D;Q=E-x*(A+C-2*w)*D
    a=P/E;c=Q/E;Delta=a*c-a*a/4
    quantities={'x':x,'d':d,'e':e,'D':D,'A':A,'C':C,'E':E,'P':P,'Q':Q,
                'a':a,'c':c,'2c-a':2*c-a,'Delta':Delta}
    assert all(v.positive()for v in quantities.values())
    assert x.b<R(1,4)
    lower=R(985697105537,2000000000000)
    upper=R(10000000436819158152705911269,20290209600150274116171899732)
    assert lower**2<x.a<x.b<upper**2
    # polynomial() separately checks the denominator-cleared Schur and dual
    # identities. At F=0 they give Delta=x*c/e and the last Schur block zero.
    report={'accepted':True,'system':['F','dF/dz','dF/dw'],
      'polynomial_terms':len(F),'polynomial_degrees_xyz':[10,8,4],
      'denominator_cleared_schur_and_dual_identities_checked':7,
      'box_center':list(map(str,m)),'box_radius':str(radius),
      'exact_contraction_less_than':'1/100000','exact_image_radius_less_than_box_radius_times':'1/100',
      'strictly_positive_reconstruction_quantities':list(quantities),
      'root_squared_threshold_inside_previous_bracket':True,
      'fixed_type_III_pattern':pattern,
      'analytically_reconstructed_primal_rank':9,'analytically_reconstructed_dual_rank':2,
      'independent_persistent_review':False,
      'checker_sha256':sha256(Path(__file__).read_bytes()).hexdigest()}
    print(json.dumps(report,indent=2))

if __name__=='__main__':main()
