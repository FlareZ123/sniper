"""Smaller-slice affine coefficient bounds and component degree lift."""
from shadow_lift import *
from gaps import sparse

def strengthen(L,S,H):
 q=Q(6*9,15*14);N=5005;F=2003;g=H['g'];B=S['B'];G=S['G'];D=S['D'];E=S['E']
 for r in range(1,4):
  n=15-r;d=C(n-6,6);b=C(n-7,5);cap=int(C(n,6)*(b+sparse(n,6,43))/(b+d))
  U=(cap-Q(F*(15-6*r),15))/(N*q)
  m=15-r;L.add([(j,Q(min(l,m))-Q(l*m,15))for l,j in enumerate(g,1)],U)
 for m in G:
  L.add([(G[m],1),(B[m],-min(m*m//4,int(m*sparse(15,6,m)/2)))])
 Hm={}
 for m in G:
  for d in range(1,min(35,m-1)+1):Hm[m,d]=L.var(('local-degree',m,d),hi=1)
  L.add([(j,1)for (a,d),j in Hm.items()if a==m]+[(B[m],-m)],0,True)
  L.add([(j,d)for(a,d),j in Hm.items()if a==m]+[(G[m],-2)],0,True)
  L.add([(j,d*d)for(a,d),j in Hm.items()if a==m]+[(G[m],-m)])
  for d in range(1,min(35,m-1)+1):L.add([(j,v)for(a,v),j in Hm.items()if a==m and v>=d]+[(j,-v)for(a,v),j in Hm.items()if a==m and v<=m-d])
  elo=max(m-1,(84*m-3003)//2+1)
  if m>2:
   maxleaf=max(l for l in range(m)if l+(m-l)**2//4>=elo)
   L.add([(Hm[m,1],1),(B[m],-maxleaf)])
   if maxleaf:
    L.add([(G[m],1),(B[m],-Q(m*m,4)),(Hm[m,1],Q(2*m-maxleaf,4)-1)])
 for d in range(1,36):L.add([(j,1)for (m,a),j in Hm.items()if a==d]+[(j,-1)for(a,z),j in D.items()if a==d],0,True)
 return Hm

def build(lo,hi):
 L,S=base();R=global_lift(L,S);H=mixed(L,S,lo,hi);extra_shadow(L,H,lo,hi)
 RS=profiles(L,H['DS'],'star',1,[(H['B'][0],-1),(H['Bp'][0],1)])
 split(L,dict(enumerate(H['B'])),dict(enumerate(H['Bp'])),H['DS'][0,0],RS,14,5,0,'star')
 L.add(RS['slack']+[(i,-c)for i,c in R['slack']]);strengthen(L,S,H)
 return L,S,H,R,RS
