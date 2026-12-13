"""Exact rank-three shift-three stability certificate; Python 3 + SymPy + NumPy.
NumPy arrays contain arbitrary-precision integers or Fractions only.
A failed assertion or subdivision limit is a failed certificate.
"""
import sympy as S, itertools
c,z,p,r,u,s=S.symbols('c z p r u s',real=True)
y=S.symbols('y1:4');e1,e2,e3=S.symbols('e1 e2 e3')
def lag(N): return S.expand(sum(S.binomial(N,j)*S.rf(c+j,N-j)*z**j for j in range(N+1)))
V=S.prod(y[j]-y[i] for i in range(3) for j in range(i+1,3))
ls=[S.Poly(lag(N),z) for N in (3,4,5)]
P=0
for inds in itertools.combinations(range(6),3):
 cf=S.factor(S.Matrix([[l.nth(j) for l in ls] for j in inds]).det())
 if cf==0: continue
 schur=S.cancel(S.Matrix([[v**j for j in inds] for v in y]).det()/V)
 sx,rem,d=S.symmetrize(schur,y,formal=True)
 assert rem==0
 P+=cf*sx.subs(dict(zip((x[0] for x in d),(e1,e2,e3))))
P=S.Poly(P,e1,e2,e3)
Z=S.expand(P.as_expr().subs({e1:S.I*s,e2:-p,e3:-S.I*r*s}));Re=S.Poly(S.re(Z).subs(s**2,u),u); Im=S.Poly(S.expand(S.im(Z)/s).subs(s**2,u),u)
assert Re.degree()==Im.degree()==1
R0=Re.nth(0);R1=Re.nth(1);I0=Im.nth(0);I1=Im.nth(1)
E=S.cancel((R0*I1-R1*I0)/(2*(c+1)*(c+2)))
A=R0+3*p*R1; B=3*r*R0+p*p*R1
C=I0+3*p*I1; D=3*r*I0+p*p*I1
D0=-4*r*I0**2-(p*p+18*p*r-27*r*r)*I0*I1-4*p**3*I1**2
D1=-4*r*R0**2-(p*p+18*p*r-27*r*r)*R0*R1-4*p**3*R1**2
import math, numpy as np
from fractions import Fraction as F
import time

def bernstein(expr,box,variables=(c,p,r),scaled=True):
    pol=S.Poly(expr,*variables,domain=S.QQ)
    deg=pol.degree_list(); arr=np.full(tuple(d+1 for d in deg),0,dtype=object)
    # compose with affine box change in each axis, via successive univariate transforms
    for idx,coeff in pol.terms():arr[idx]=F(int(coeff.p),int(coeff.q))
    for ax,d in enumerate(deg):
        lo,hi=box[ax];h=hi-lo
        # map power basis on x to Bernstein on [lo,hi]
        mat=[]
        for k in range(d+1):
            mat.append([sum((F(math.comb(j,i)*math.comb(k,i),math.comb(d,i))*lo**(j-i)*h**i for i in range(min(j,k)+1)),F(0)) for j in range(d+1)])
        a=np.moveaxis(arr,ax,0); b=np.empty_like(a)
        for k in range(d+1):
            b[k]=sum((mat[k][j]*a[j] for j in range(d+1)),0)
        arr=np.moveaxis(b,0,ax)
    if not scaled: return arr
    den=math.lcm(*(x.denominator if isinstance(x,F) else 1 for x in arr.flat));return np.vectorize(lambda x:int(x*den),otypes=[object])(arr)

def split(a,ax):
    a=np.moveaxis(a,ax,0);d=a.shape[0]-1
    if d==0:return np.moveaxis(a,0,ax),np.moveaxis(a,0,ax)
    l=np.empty_like(a);r=np.empty_like(a);v=a.copy()
    l[0]=v[0]<<d;r[d]=v[-1]<<d
    for k in range(1,d+1):
        v=v[:-1]+v[1:];l[k]=v[0]<<(d-k);r[d-k]=v[-1]<<(d-k)
    return np.moveaxis(l,0,ax),np.moveaxis(r,0,ax)

def signs(a):
    # 1 all positive, -1 all negative, 0 mixed or contains zero
    f=a.flat; first=next(f)
    if first==0:return 0
    if first>0:return 1 if all(x>0 for x in f) else 0
    return -1 if all(x<0 for x in f) else 0

def possible(bs):
    if signs(bs[0]) or signs(bs[1])<0 or signs(bs[2])<0:return False
    a,b=signs(bs[3]),signs(bs[4]);
    if a*b==1:return False
    a,b=signs(bs[5]),signs(bs[6]);
    if a*b==1:return False
    if signs(bs[7])<0 or signs(bs[8])<0:return False
    return True

def verify(box,local=None,limit=300000):
    polys=[E,p-9*r,16*r-c*c,A,B,C,D,D0,D1]
    print('degrees', [S.Poly(v,c,p,r).degree_list() for v in polys],flush=True)
    bs=[bernstein(v,box) for v in polys]
    st=[(box,bs,0)];n=0;deep=0;leaf=0;t=time.monotonic()
    while st:
        box,bs,d=st.pop();n+=1;deep=max(deep,d)
        if n%1000==0:print('nodes',n,'depth',deep,'pending',len(st),'t',round(time.monotonic()-t,1),flush=True)
        if not possible(bs):continue
        if local and all(lo>=a and hi<=b for (lo,hi),(a,b) in zip(box,local)):leaf+=1;continue
        if n>=limit or d>=110: raise RuntimeError(('UNRESOLVED',n,d,box))
        ax=max(range(3),key=lambda j:(box[j][1]-box[j][0])/[2,144,16][j]);lo,hi=box[ax];mid=(lo+hi)/2
        lr=[split(v,ax) for v in bs];l=list(box);h=list(box);l[ax]=(lo,mid);h[ax]=(mid,hi)
        st.append((h,[v[1] for v in lr],d+1));st.append((l,[v[0] for v in lr],d+1))
    print('PASS',n,'depth',deep,'local leaves',leaf,'seconds',time.monotonic()-t,flush=True);return True

# Scalar threshold: Hurwitz determinants.
Q=S.Poly(P.as_expr().subs({e1:3*z,e2:3*z*z,e3:z**3}),z)
assert Q.degree()==9 and Q.LC()==1
q=Q.all_coeffs()
Hmat=S.Matrix(9,9,lambda i,j: q[2*j-i+1] if 0<=2*j-i+1<=9 else 0)
hur=[S.expand(Hmat[:k,:k].det(method='domain-ge')) for k in range(1,10)]
assert all(all(a>=0 for a in S.Poly(h,c).all_coeffs()) and h!=0 for h in hur[:7])
h=S.Poly(S.cancel(hur[7]/(262144*c*(c+1)**5*(c+2)**8*(c+3)**5*(c+4))),c)
assert h.all_coeffs()==[262144,8388608,124551168,1138622464,7168566272,32922624000,113914754048,302223265792,619278163584,978303051776,1177177161472,1049382171648,652644739044,241778327328,19541747988,-23633351856,-7713093375]
assert S.expand(hur[8]-hur[7]*Q.nth(0))==0
assert Q.nth(0)==S.expand(c*(c+1)**2*(c+2)**3*(c+3)**2*(c+4))
assert h.eval(S.Rational(28608,100000))<0<h.eval(S.Rational(28609,100000))
print('PASS: all nine Hurwitz determinants and rational threshold bracket',flush=True)
# Global necessary-condition exclusion, allowing only a small local box.
assert verify([(F(28608,100000),F(2)),(F(0),F(144)),(F(0),F(16))],[(F(285,1000),F(287,1000)),(F(722,1000),F(728,1000)),(F(80,1000),F(81,1000))])
# Uniform derivative enclosure on the convex local coordinates (c,r,w,v).
w,v=S.symbols('w v',real=True)
box=[(F(285,1000),F(287,1000)),(F(80,1000),F(81,1000)),(F(0),F(8,1000)),(F(0),F(32,1000))]
PP=9*r+w; UU=3*PP+v
bounds=[]
for T in (R0+u*R1,I0+u*I1):
    t=S.expand(T.subs({p:PP,u:UU},simultaneous=True))
    row=[]
    for var in (c,r,w,v):
        a=bernstein(S.diff(t,var),box,(c,r,w,v),scaled=False)
        row.append((math.floor(min(a.flat)),math.ceil(max(a.flat))))
    bounds.append(row)
assert bounds==[[(-715,-650),(-38,169),(-302,-288),(9,12)],[(944,985),(-3637,-3577),(-148,-144),(1,2)]]
def prod(a,b):
    vals=[x*y for x in a for y in b];return min(vals),max(vals)
def sub(a,b):return a[0]-b[1],a[1]-b[0]
def det(j,k):return sub(prod(bounds[0][j],bounds[1][k]),prod(bounds[0][k],bounds[1][j]))
assert det(0,1)[0]>0
assert det(2,1)[0]+min(0,4*det(3,1)[0])>0
print('PASS: local derivative intervals',bounds,'determinants',det(0,1),det(2,1),det(3,1),flush=True)
# Exact counterexample to the analogous arbitrary-positive-residue implication.
tt=(1,10,75);ww=(943975864,2024095175,297241005375);yy=(5,8,35)
assert S.simplify(sum(S.Rational(w)/S.prod(t+S.I*y for y in yy) for t,w in zip(tt,ww)))==0
qg=S.Poly(sum(w*S.prod((z+a)**3 for a in tt if a!=t) for t,w in zip(tt,ww)),z).all_coeffs()
hg=S.Matrix(6,6,lambda i,j:qg[2*j-i+1] if 0<=2*j-i+1<=6 else 0)
assert all(hg[:j,:j].det()>0 for j in range(1,7))
print('PASS: arbitrary-residue counterexample',qg,flush=True)
