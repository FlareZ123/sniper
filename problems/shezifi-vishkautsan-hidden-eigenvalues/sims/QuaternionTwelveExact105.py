"""Exact rational certificate for exactly 12 stable hidden nonreal values of both transposes.
No floating point in verification. SymPy expands the exact Krylov polynomials;
Fraction intervals certify contraction, simple slice, outer masses, radius,
and exclusion of the opposite transpose in nine disjoint upper-hemisphere boxes per sign.
Exact resultant/Sturm counts certify exhaustiveness.
"""
from fractions import Fraction as Q
import sympy as sp
from QuaternionCheck105 import fg
from itertools import combinations

class I:
    def __init__(self,a,b=None):
        if isinstance(a,I):
            self.a,self.b=a.a,a.b
        else:
            self.a=Q(a);self.b=Q(a if b is None else b)
        assert self.a<=self.b
    def __add__(self,o):
        o=I(o);return I(self.a+o.a,self.b+o.b)
    __radd__=__add__
    def __neg__(self):return I(-self.b,-self.a)
    def __sub__(self,o):return self+-I(o)
    def __rsub__(self,o):return I(o)+-self
    def __mul__(self,o):
        o=I(o);v=[a*b for a in (self.a,self.b) for b in (o.a,o.b)];return I(min(v),max(v))
    __rmul__=__mul__
    def __truediv__(self,o):
        o=I(o);assert o.a>0 or o.b<0
        return self*I(1/o.b,1/o.a)
    def __rtruediv__(self,o):return I(o)/self
    def __pow__(self,n):
        assert n>=0
        if n==0:return I(1)
        if n%2==0:
            l=min(self.a**2,self.b**2) if self.a*self.b>0 else Q(0)
            h=max(self.a**2,self.b**2)
            return I(l,h)**(n//2) if n>2 else I(l,h)
        return self*(self**(n-1))
    def mag(self):return max(abs(self.a),abs(self.b))
    def sign(self):return 1 if self.a>0 else -1 if self.b<0 else 0
    def __repr__(self):return str((self.a,self.b))

def polycoef(p,x,y):
    return [(i,j,Q(int(c.p),int(c.q))) for (i,j),c in sp.Poly(p,x,y).terms()]
def ev(p,x,y):return sum((c*x**i*y**j for i,j,c in p),I(0))
def matvec(W,v):return [sum(a*b for a,b in zip(row,v)) for row in W]
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def cross(a,b):return [a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]]
def add(a,b):return [x+y for x,y in zip(a,b)]
def sub(a,b):return [x-y for x,y in zip(a,b)]
def norm2(a):return sum(x**2 for x in a)

def polys(S,W):
    z=sp.Symbol('z');x,y=sp.symbols('x y',real=True)
    f,g=fg(sp.diag(*S),sp.Matrix(W))
    F=sp.expand((f+sp.Symbol('q')*g).subs({z:x+sp.I*y,sp.Symbol('q'):x-sp.I*y}))
    P=[sp.expand(sp.re(F)),sp.expand(sp.im(F))]
    return [polycoef(p,x,y) for p in P],[[polycoef(sp.diff(p,t),x,y) for t in (x,y)] for p in P]

def sturm_count(R):
    # Primitive signed pseudo-remainder Sturm sequence. Multiplication by
    # a positive scalar leaves the usual Sturm variation unchanged.
    P=R.primitive()[1];Q=P.diff().primitive()[1]
    chain=[P,Q]
    while Q.degree()>0:
        d=P.degree()-Q.degree()+1
        sign=-1 if Q.LC()<0 and d%2 else 1
        T=(-sign*P.prem(Q)).primitive()[1]
        assert not T.is_zero and T.degree()<Q.degree()
        chain.append(T);P,Q=Q,T
    plus=[1 if f.LC()>0 else -1 for f in chain]
    minus=[a*(-1)**f.degree() for a,f in zip(plus,chain)]
    var=lambda s:sum(a!=b for a,b in zip(s,s[1:]))
    print('Sturm degrees:',[f.degree() for f in chain], 'variations',var(minus),var(plus))
    return var(minus)-var(plus)

def exhaustiveness(S,W):
    z,q=sp.symbols('z q');x,y=sp.symbols('x y',real=True)
    f,g=fg(sp.diag(*S),sp.Matrix(W))
    assert sp.degree(f,z)==sp.degree(g,z)==7 and sp.gcd(f,g)==1
    H=sp.expand((f+q*g).subs({z:x+sp.I*y,q:x-sp.I*y}))
    P,Q=sp.re(H).expand(),sp.im(H).expand()
    r=sp.subresultants(P,Q,y)
    R,L=sp.Poly(r[-1],x),sp.Poly(r[-2],y)
    assert R.degree()==50 and L.degree()==1
    assert sp.gcd(R,sp.Poly(L.nth(1),x)).degree()==0
    assert sp.gcd(R,R.diff()).degree()==0
    assert sturm_count(R)==18
    assert len(sp.intervals(R,eps=sp.Rational(1,10**12)))==18
    print('degree-50 resultant has exactly 18 real roots; linear subresultant gives at most one y per x')

def verify(S,W,centers,aroots,classes,rad=Q(1,10**8)):
    exhaustiveness(S,W)
    # Global simple-slice check from the two extreme-axis gap equalities.
    inds=sorted(range(3),key=lambda j:S[j]);Winv=sp.Matrix(W).inv()
    for i in [inds[0],inds[2]]:
        j,k=[l for l in range(3) if l!=i]
        v=Winv[:,i];assert (S[i]-S[j])*(S[i]-S[k])*v.dot(v)!=1
    actual=0
    P,DP=polys(S,W);Pneg,_=polys(S,[[-a for a in row] for row in W])
    boxes=[]
    for (xc,yc),aa,kind in zip(centers,aroots,classes):
        xc,yc=Q(xc),Q(yc);x,y=I(xc-rad,xc+rad),I(yc-rad,yc+rad)
        assert (x*x+y*y).b<1
        boxes.append((x,y))
        val=[ev(p,xc,yc).a for p in P]
        J=[[ev(dp,xc,yc).a for dp in row] for row in DP]
        det=J[0][0]*J[1][1]-J[0][1]*J[1][0]
        assert det!=0
        B=[[J[1][1]/det,-J[0][1]/det],[-J[1][0]/det,J[0][0]/det]]
        U=[[ev(dp,x,y) for dp in row] for row in DP]
        E=[[I(int(i==j))-sum(B[i][k]*U[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
        q=max(sum(a.mag() for a in row) for row in E)
        res=max(abs(sum(B[i][k]*val[k] for k in range(2))) for i in range(2))
        assert q< Q(1,100) and res+q*rad<rad
        # At a root, simple slice and outer positive masses force middle zero.
        d=1+x**2+y**2
        e=[-2*x/d,-2*y/d,(1-x**2-y**2)/d]
        f=[(1-x**2+y**2)/d,-2*x*y/d,2*x/d]
        g=[-2*x*y/d,(1+x**2-y**2)/d,2*y/d]
        w,u,v=matvec(W,e),matvec(W,f),matvec(W,g)
        sw=[a*b for a,b in zip(S,w)]
        su=[a*b for a,b in zip(S,u)];sv=[a*b for a,b in zip(S,v)]
        e1=sum(S);e2=S[0]*S[1]+S[0]*S[2]+S[1]*S[2]-norm2(w)
        e3=S[0]*S[1]*S[2]-dot(w,sw)
        def char(t):return t**3-e1*t**2+e2*t-e3
        al=[I(Q(a)-Q(1,10**4),Q(a)+Q(1,10**4)) for a in aa]
        assert all(al[i].b<al[i+1].a for i in range(2))
        for a in al:assert char(a.a).sign()*char(a.b).sign()==-1
        m0=norm2(u)+norm2(v)
        m1=dot(u,su)+dot(v,sv)+2*dot(u,cross(v,w))
        m2=norm2(add(su,cross(v,w)))+norm2(sub(sv,cross(u,w)))
        beta=[]
        for j in range(3):
            k,l=[i for i in range(3) if i!=j]
            beta.append((m2-(al[k]+al[l])*m1+al[k]*al[l]*m0)/((al[j]-al[k])*(al[j]-al[l])))
        # Class + means a true positive-radius middle zero, - means
        # a middle zero with negative s; 0 means positive middle mass.
        floor=lambda z:z.numerator//z.denominator
        if kind==0:
            assert beta[1].a>0
            print('box',xc,yc,'q<1/100, positive middle mass >',floor(beta[1].a),'excluded')
            continue
        assert beta[0].a>0 and beta[2].a>0
        p=al[0]-al[1];r=al[2]-al[1]
        h=-(p+r+beta[0]/p+beta[2]/r)/2
        s=beta[0]+beta[2]+p*r-h**2
        if kind<0:
            assert s.b<0
            print('box',xc,yc,'q<1/100, negative radius squared <',-floor(-s.b),'excluded')
            continue
        assert s.a>0
        actual+=1
        vneg=[ev(p,x,y) for p in Pneg]
        assert any(p.sign()!=0 for p in vneg)
        print('box',xc,yc,'q<1/100, residual bound passes; beta0,2 >',floor(beta[0].a),floor(beta[2].a),'s>',floor(s.a),'transpose excluded')
    for (x,y),(xx,yy) in combinations(boxes,2):
        assert x.b<xx.a or xx.b<x.a or y.b<yy.a or yy.b<y.a
    assert len(boxes)==9 and actual==6
    print('PASS:',2*actual,'distinct stable hidden values, exactly')

if __name__=='__main__':
    S=[0,-5,4];W=[[1,-2,2],[-1,1,8],[4,-6,-1]]
    centers=[('0.047580853275','0.204637311310'),('0.372140219289','0.290456728951'),('-0.126719935195','0.307407846450'),('-0.587066764773','0.502175601094'),('0.871202167477','0.382650850148'),('-0.887523307889','0.097262899979'),('-0.266094967855','-0.183060455833'),('-0.145125976348','-0.978752393545'),('0.314940478598','-0.264527073760')]
    aroots=[('-7.0327281087','-3.5797886587','9.6125167674'),('-5.5724750137','-3.1562065257','7.7286815395'),('-8.1618361096','-1.5601712092','8.7220073188'),('-9.7517459550','2.8799104695','5.8718354855'),('-5.3217590474','0.1159325030','4.2058265444'),('-7.7673346889','2.3332482457','4.4340864432'),('-6.0074344142','-3.7570739413','8.7645083556'),('-8.6197366144','2.5105517066','5.1091849079'),('-9.7684945231','-1.0271629437','9.7956574668')]
    verify(S,W,centers,aroots,[1]*6+[0,0,-1])
    centers=[('-0.163383045155','0.115319165330'),('-0.641104788923','-0.639765047052'),('-0.363692351142','-0.191742440233'),('0.312308634359','0.185748376524'),('-0.171661216661','0.173105678900'),('0.133256085400','-0.356390659263'),('0.323980150749','0.898314554962'),('-0.915310608065','0.248024602770'),('-0.179935479175','0.785567893777')]
    aroots=[('-7.2847183987','-3.2253611832','9.5100795820'),('-5.4447717137','0.2578172074','4.1869545063'),('-5.4770548050','-3.3765318399','7.8535866450'),('-6.1882009967','-3.6294622516','8.8176632483'),('-7.6206037446','-2.6328595070','9.2534632516'),('-9.6782799551','-1.2130966116','9.8913765667'),('-7.5946766372','2.0910444165','4.5036322207'),('-8.5820962099','2.6471823800','4.9349138299'),('-9.6821572040','2.8582222423','5.8239349617')]
    verify(S,[[-a for a in row] for row in W],centers,aroots,[1,1,1,0,1,-1,1,0,1])
