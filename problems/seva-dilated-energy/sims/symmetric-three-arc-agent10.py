import sympy as S
from itertools import combinations
x=S.symbols('x',real=True)
a=2-x;b=2*x
# circle 12, total length 4. Small interval centered 0, large at 3 and 9.
# Fold t into [0,6]. The half-circle overlap has breakpoints below.
base=[S.Integer(0),b,a,3-(a+b)/2,3-(a-b)/2,3+(a-b)/2,3+(a+b)/2,6-a,S.Integer(6)]
pts=list(dict.fromkeys(base+[t/2 for t in base]+[6-t/2 for t in base]))
# eliminate duplicates algebraically
pts=list(dict.fromkeys(map(S.expand,pts)))
cuts={S.Rational(0),S.Rational(2,3)}
for u,v in combinations(pts,2):
 sol=S.solve(u-v,x)
 if sol and sol[0].is_Rational and 0<sol[0]<S.Rational(2,3):cuts.add(sol[0])
cuts=sorted(cuts)
print('cuts',cuts)
def g(t,sample):
 # choose branch at a fixed interior sample for x; t is affine in x
 val=lambda y:S.expand(y).subs(x,sample)
 # periodic even: t between 0 and 12; fold >6
 if val(t)>6:t=12-t
 pos=lambda y:y if val(y)>0 else S.Integer(0)
 ab=lambda y:y if val(y)>=0 else -y
 cross=pos((a+b)/2-ab(t-3))
 if val(cross)>val(b):cross=b
 return S.expand(2*pos(a-t)+pos(b-t)+2*cross+2*pos(a-6+t))
polys=[]
for lo,hi in zip(cuts,cuts[1:]):
 mid=(lo+hi)/2
 p=sorted(pts,key=lambda v:v.subs(x,mid))
 # Each piece exact because g and g∘2 are affine in t.
 J=0
 for u,v in zip(p,p[1:]):
  if u==v:continue
  gu,gv=g(u,mid),g(v,mid)
  hu,hv=g(2*u,mid),g(2*v,mid)
  J+=(v-u)*(2*gu*hu+gu*hv+gv*hu+2*gv*hv)/3 # doubled half integral
 J=S.factor(J)
 if polys and polys[-1][2]==J:polys[-1]=(polys[-1][0],hi,J)
 else:polys.append((lo,hi,J))
print('polynomials')
for lo,hi,J in polys:
 print(lo,hi,J,'ratio',S.factor(J/64))
vals=[]
for lo,hi,J in polys:
 for y in [lo,hi,*S.solve(S.diff(J,x),x)]:
  if y.is_real and lo<=y<=hi:vals.append((float(J.subs(x,y)/64),y,S.simplify(J.subs(x,y)/64)))
print('max',max(vals,key=lambda t:t[0]));print('rational x=1/5',[(l,h,S.simplify(J.subs(x,S.Rational(1,5))/64)) for l,h,J in polys if l<=S.Rational(1,5)<=h])
