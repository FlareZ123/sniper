from linear_threshold_22_agent14 import *

def jpoly5(p,t,gamma):
 changes={'01 01 01 01':2*gamma,'01 01 01 02':rup(gamma*(1+gamma)),
 '01 01 02 02':1+gamma,'01 01 02 12':1+gamma,
 '01 01 01 23':4*rup(gamma), '01 01 02 13':rup(2*(1+gamma)),
 '01 02 03 12':rup(2*(1+gamma)), '01 01 02 34':2*rup(1+gamma)}
 out=Counter();checks=0
 for h,k,a,b,c,pos in raw4:
  k=changes.get(h,k);terms=sorted((v,z)for v,z in coeffs(4)[normalize([tuple(map(int,e))for e in h.split()])].items()if z and v>=5)
  if not terms:continue
  for (u,y),(v,z) in zip(terms,terms[1:]):assert v==u+1 and y*z<0 and abs(z)*p<=abs(y);checks+=1
  v,z=terms[0]
  if z<0 and pos:continue
  out[(a,b,c,0)]+=abs(z)*k*ppower2(2*(v-c)-6-b,p,t)
 return dict(out),checks

def cond_poly5(p,t,dz):
 # Remove all four-vertex quartet contributions (two selected outside vertices).
 T,checks=cond_poly(p,t,dz)
 # T0 loses both same-index pair terms, T1 loses leading q2 terms;
 # q2 P_z term is replaced by <=4q3 P_z; same-index term by <=q3.
 Bz=add(B,scale(A,dz));T=add(T,scale(prod(power(A,2),B),-3*D),scale(power(A,3),-3*D*t),scale(power(A,3),3*(4*D*p*t-2*D*t)),scale(prod(power(A,2),Bz),3*(p-1)))
 assert all(v>=0 for v in T.values())
 return T,checks

def forms5(p,t,dz,ab,bc,xi,eps,epsd,eta,etac,gamma,lam,abd,bcd,xid):
 def gap(ab,bc,xi):
  h=2*dz*(1+p); ca=2*dz**2+p*dz**2+ab;cb=2+2*dz**2+p*(1+dz**2)+h*h/(4*ab)+bc;cc=p+h*h/(4*bc)
  hb=12*p*dz;d0=1-4*p-6*p*ca;da=d0-9*p-10*p*p-xi;dd=d0-13*p*p
  return min(da,dd),2-2*p-6*p*cb-hb*hb/(4*xi),F(4,3)-6*p*cc
 d,u,v=gap(ab,bc,xi);dd,ud,vd=gap(abd,bcd,xid)
 J,jchecks=jpoly5(p,t,gamma);JD,_=jpoly5(p,t,F(1));T,tchecks=cond_poly5(p,t,dz)
 X=add(scale(power(B,2),1-p),scale(power(C,2),F(2,3)));Y=scale(power(A,2),2*p)
 P=add(scale(power(X,2),1-eps),scale(power(Y,2),-(1/eps-1)),scale(power(A,4),d*(1-gamma)),scale(J,-p),scale(prod(power(A,2),power(B,2)),u*(1-eta)),scale(power(A,4),-u*(1/eta-1)*2*gamma*p),scale(prod(power(A,2),power(C,2)),v*(1-etac)),scale(power(A,4),-v*(1/etac-1)*gamma*p*p))
 a=add(scale(A,lam),E);Yd=add(Y,scale(prod(a,B),2*dz),scale(prod(a,C),2*p));Dlower=add(prod(power(a,2),power(A,2)),power(A,4))
 H=add(scale(power(X,2),1-epsd),scale(power(Yd,2),-(1/epsd-1)),scale(Dlower,dd),scale(prod(power(a,2),power(B,2)),ud),scale(prod(power(a,2),power(C,2)),vd),scale(JD,-p),scale(prod(a,T),-4*p*t))
 return P,H,(d,u,v,dd,ud,vd),(J,JD,T),(jchecks,tchecks)


# A triangulation of the nonnegative simplex gives exact positivity certificates.
# Homogeneous substitutions use integer vertices of sum 2 (scaling irrelevant).
EXP=[(i,j,4-i-j,0)for i in range(5)for j in range(5-i)]
V=((2,0,0),(0,2,0),(0,0,2),(1,1,0),(1,0,1),(0,1,1))
CHILD=((0,3,4),(3,1,5),(4,5,2),(3,4,5))
def maps():
 out=[]
 for child in CHILD:
  forms=[{tuple(int(i==j)for i in range(3))+(0,):V[child[j]][k]for j in range(3)if V[child[j]][k]}for k in range(3)]
  cols=[subst({e:1},forms)for e in EXP]
  out.append([[int(c.get(e,0))for c in cols]for e in EXP])
 return out

def certify(P,H,limit=15):
 z=add(A,B,C)
 hs=[mul({e[:3]+(0,):c for e,c in H.items()if e[3]==i},power(z,i))for i in range(3)]
 ps=[P]+hs
 assert all(sum(e)==4 and e[3]==0 for h in ps for e in h)
 den=lcm(*(c.denominator for h in ps for c in h.values()))
 root=[tuple(int(h.get(e,0)*den)for h in ps)for e in EXP]
 mats=maps();leaves=nodes=maxdepth=0
 def visit(cs,depth):
  nonlocal nodes,leaves,maxdepth
  nodes+=1;maxdepth=max(maxdepth,depth)
  if all(p>0 and a>0 and c>0 and (b>=0 or b*b<4*a*c)for p,a,b,c in cs):
   leaves+=1;return
  assert depth<limit,('uncertified',depth,cs)
  for mat in mats:
   child=[tuple(sum(m*cs[j][k]for j,m in enumerate(row)if m)for k in range(4))for row in mat]
   visit(child,depth+1)
 visit(root,0)
 print('Subdivision certificate:',nodes,'nodes;',leaves,'leaves; depth',maxdepth,';',15*leaves,'quartic and quadratic coefficient tests')

def main():
 p=F(1,20);t=F(22361,100000);dz=F(31623,100000)
 gamma,ab,bc,xi,eps,eta,etac,abd,bcd,xid,epsd=[F(x,100000)for x in [49242,10240,7033,2929,52372,50115,42998,23335,6212,6653,76151]]
 lam=F(98495,100000)
 assert t*t>=p and dz*dz>=2*p and lam*lam<=gamma/(1-gamma)
 assert 0<gamma<1 and all(0<x<1 for x in [eps,epsd,eta,etac]) and all(x>0 for x in [ab,bc,xi,abd,bcd,xid])
 P,H,c,_,checks=forms5(p,t,dz,ab,bc,xi,eps,epsd,eta,etac,gamma,lam,abd,bcd,xid)
 assert all(x>0 for x in c)
 print('Alternating comparisons:',checks,'; positive gap constants:',len(c))
 certify(P,H)
 print('PASS: n>=20(k-2)+2, k>=5; equality only support <=1')
if __name__=='__main__':main()
