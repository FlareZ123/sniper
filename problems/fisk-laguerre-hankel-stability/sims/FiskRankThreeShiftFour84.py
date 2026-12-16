"""Exact rank-three shift-four product-RHP boundary certificate.
Python 3 + SymPy + NumPy; all acceptance arithmetic is exact.
Run without -O. A subdivision cap or failed assertion is not a pass.
"""
import sympy as S, itertools, sys, time
c,z,p,r,u,s=S.symbols('c z p r u s',real=True)
y=S.symbols('y1:4');e1,e2,e3=S.symbols('e1 e2 e3')
def lag(N): return S.expand(sum(S.binomial(N,j)*S.rf(c+j,N-j)*z**j for j in range(N+1)))
V=S.prod(y[j]-y[i] for i in range(3) for j in range(i+1,3))
def construct(n):
 ls=[S.Poly(lag(N),z) for N in (n,n+1,n+2)]
 P=0
 for inds in itertools.combinations(range(n+3),3):
  cf=S.factor(S.Matrix([[l.nth(j) for l in ls] for j in inds]).det())
  if cf==0: continue
  schur=S.cancel(S.Matrix([[v**j for j in inds] for v in y]).det()/V)
  sx,rem,d=S.symmetrize(schur,y,formal=True)
  assert rem==0
  P+=cf*sx.subs(dict(zip((x[0] for x in d),(e1,e2,e3))))
 P=S.Poly(P,e1,e2,e3)
 Z=S.expand(P.as_expr().subs({e1:S.I*s,e2:-p,e3:-S.I*r*s}));Re=S.Poly(S.re(Z).subs(s**2,u),u); Im=S.Poly(S.expand(S.im(Z)/s).subs(s**2,u),u)
 return P,Re,Im

import math, numpy as np
from fractions import Fraction as F
P,R,I=construct(4)
assert R.degree()==2 and I.degree()==1
R0,R1,R2=[R.nth(j) for j in range(3)]
I0,I1=[I.nth(j) for j in range(2)]
A=S.cancel(I0/(4*(c+3)))
B=S.cancel(I1/(4*(c+3)))
assert S.expand(I0-4*(c+3)*A)==0 and S.expand(I1-4*(c+3)*B)==0
E=S.cancel((R0*B**2-R1*A*B+R2*A**2)/((c+1)*(c+2)))
D=-4*r*A**2-(p*p+18*p*r-27*r*r)*A*B-4*p**3*B**2
Rlo=R0+3*p*R1+9*p*p*R2
Rhi=9*r*r*R0+3*r*p*p*R1+p**4*R2
Rmid=6*r*R0+(p*p+9*p*r)*R1+6*p**3*R2
polys=[E,p-9*r,25*r-c*c,A+3*p*B,3*r*A+p*p*B,D,Rlo,Rhi,Rmid]
def bernstein(expr,box,variables=(c,p,r),scaled=True):
    pol=S.Poly(expr,*variables,domain=S.QQ)
    deg=pol.degree_list(); arr=np.full(tuple(d+1 for d in deg),0,dtype=object)
    for idx,coeff in pol.terms():arr[idx]=F(int(coeff.p),int(coeff.q))
    for ax,d in enumerate(deg):
        lo,hi=box[ax];h=hi-lo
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
    f=a.flat; first=next(f)
    if first==0:return 0
    if first>0:return 1 if all(x>0 for x in f) else 0
    return -1 if all(x<0 for x in f) else 0
def possible(bs):
    if signs(bs[1])<0 or signs(bs[2])<0:return False
    if signs(bs[3])*signs(bs[4])==1:return False
    if signs(bs[5])<0:return False
    v=signs(bs[6]);
    if v and signs(bs[7])==v and signs(bs[8])==v:return False
    if signs(bs[0]):return False
    return True
def verify(box,local,limit=300000):
    print('degrees', [S.Poly(v,c,p,r).degree_list() for v in polys],flush=True)
    bs=[bernstein(v,box) for v in polys]
    st=[(box,bs,0)];n=0;deep=0;leaf=0;t=time.monotonic()
    while st:
        box,bs,d=st.pop();n+=1;deep=max(deep,d)
        if n%1000==0:print('nodes',n,'depth',deep,'pending',len(st),'t',round(time.monotonic()-t,1),flush=True)
        if not possible(bs):continue
        if all(lo>=a and hi<=b for (lo,hi),(a,b) in zip(box,local)):leaf+=1;continue
        if n>=limit or d>=125: raise RuntimeError(('UNRESOLVED',n,d,box))
        ax=max(range(3),key=lambda j:(box[j][1]-box[j][0])/[2,256,29][j]);lo,hi=box[ax];mid=(lo+hi)/2
        lr=[split(v,ax) for v in bs];l=list(box);h=list(box);l[ax]=(lo,mid);h[ax]=(mid,hi)
        st.append((h,[v[1] for v in lr],d+1));st.append((l,[v[0] for v in lr],d+1))
    print('PASS',n,'depth',deep,'local leaves',leaf,'seconds',time.monotonic()-t,flush=True)
if __name__=='__main__':
 verify([(F(29028,100000),F(2)),(F(0),F(256)),(F(0),F(29))],[(F(289,1000),F(291,1000)),(F(466,1000),F(471,1000)),(F(51,1000),F(53,1000))])
 w,v=S.symbols('w v',real=True)
 box=[(F(289,1000),F(291,1000)),(F(51,1000),F(53,1000)),(F(0),F(12,1000)),(F(0),F(48,1000))]
 PP=9*r+w; UU=3*PP+v
 bounds=[]
 for T in (R.as_expr(),I.as_expr()):
    t=S.expand(T.subs({p:PP,u:UU},simultaneous=True));row=[]
    for var in (c,r,w,v):
        a=bernstein(S.diff(t,var),box,(c,r,w,v),scaled=False)
        row.append((math.floor(min(a.flat)),math.ceil(max(a.flat))))
    bounds.append(row)
 print('local bounds',bounds,flush=True)
 def prod(a,b):
    vals=[x*y for x in a for y in b];return min(vals),max(vals)
 def sub(a,b):return a[0]-b[1],a[1]-b[0]
 def det(j,k):return sub(prod(bounds[0][j],bounds[1][k]),prod(bounds[0][k],bounds[1][j]))
 print('det',det(0,1),det(2,1),det(3,1),flush=True)
 assert det(0,1)[0]>0
 assert det(2,1)[0]+min(0,4*det(3,1)[0])>0
