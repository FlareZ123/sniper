from sympy.polys.rings import ring
from sympy.polys.domains import ZZ

def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b): c[i+j]+=x*y
 return c

def add(a,b):
 return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))]
def scale(a,v):return [v*x for x in a]

def check(cone):
 Rg,Z,J,U,V=ring('Z,J,U,V',ZZ)
 z=2+Z;u=1+U
 if cone==0:j=1+J;v=j+V;k=j;w=v
 else:v=1+V;j=v+J;k=v;w=j
 q=z+j;p=q+u;r=z+v;a=q+u+v;A=a-1;R=q+v
 X=[A-1,1];Y=[A+1,-1];T=[A+2,-2]
 P=scale(mul(X,[A*(p+1)-q*(A+1),q]),A)
 C=scale(mul(Y,add(scale(X,-(p+1)),scale(Y,z-1))),q*r*A);cd=R*(R+1)*(p+1)
 D=scale(mul(mul(Y,T),[q*(A-1)-A*(z-1),q]),p*r);dd=a*(a+1)*(a+2)
 hd=R-k;gd=(2*z+k-1)*(2*R-k-1);hn=u+k-1;gn=4*A*k*w;H=[hn,hd];Jn=[hn*gd+gn*hd,hd*gd];jd=hd*gd
 ed=16*A*A
 # K=(1-eps) J P + H C, common denominator ed*jd*cd.
 K=add(scale(mul(Jn,P),(ed-1)*R*(R+1)),scale(mul(H,C),ed*gd))
 B=mul([u+v-1,q],K)
 C2=mul(mul([0,1],H),D)
 # Common denominator q*ed*jd*cd*dd.
 B=scale(B,dd);C2=scale(C2,q*ed*gd*cd)
 S=add(B,C2)
 denom=(q+1)*R;numer=A*(v-1)*(u-1)
 count=0
 for l in range(6):
  test=[S[l]]
  if l<4:test.append(S[l]*denom-C2[l+1]*numer)
  for aidx,t in enumerate(test):
   t=Rg(t); neg=[(m,c) for m,c in t.items() if c<0]
   print(cone,l,aidx,len(t),len(neg),min(t.values(),default=0),flush=True)
   assert t and not neg, neg[:5]
   count+=len(t)
 return count
if __name__=='__main__':
 print('TOTAL monomials',sum(check(i) for i in range(2)))
