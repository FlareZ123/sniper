"""Mixed retained-star, deleted-star and outsider pair/degree constraints."""
from global_lp import *
from gaps import gaps, sparse
@lru_cache(None)
def polys(v,a,b):
 w=[C(a,j)*C(v-a,b-j)for j in range(min(a,b)+1)];pp=[];norms=[]
 for i in range(len(w)):
  x=[Q(C(j,i))for j in range(len(w))]
  for p0,norm in zip(pp,norms):
   c=sum(wj*p1*x1 for wj,p1,x1 in zip(w,p0,x))/norm
   x=[x1-c*p1 for x1,p1 in zip(x,p0)]
  norm=sum(wj*x1*x1 for wj,x1 in zip(w,x));assert norm>0;pp.append(x);norms.append(norm)
 return w,pp
@lru_cache(None)
def cap_cross(r,s):
 if not r or not s:return 0
 def moments(a,b,r):
  out=[]
  for u in range(a,15):
   q=1 if u==a else C(u-1,a)+1
   if q>r:break
   out.append((q,C(14-u,b)))
  return out
 ms=[(r,s,moments(6,5,r)),(s,r,moments(5,6,s))];lo,hi=0,min(r*s,56*r,84*s)
 while lo<hi:
  z=(lo+hi+1)//2;ok=True
  for R,S,ls in ms:
   q,w=divmod(z,S)
   for l,b in ls:
    if S*C(q,l)+w*C(q,l-1)>C(R,l)*b:ok=False;break
   if not ok:break
  if ok:lo=z
  else:hi=z-1
 return lo
@lru_cache(None)
def clique(v,u,r,t):
 if u<r:return C(v,u)
 lo,hi=0,C(v,u)
 while lo<hi:
  mid=(lo+hi+1)//2
  if shadow(mid,v,u,r)<=t:lo=mid
  else:hi=mid-1
 return lo

def lower_hull(pts):
 out=[]
 for x,y in pts:
  while len(out)>=2 and (out[-1][1]-out[-2][1])*(x-out[-1][0])>=(y-out[-1][1])*(out[-2][0]-out[-1][0]):out.pop()
  out.append((x,y))
 return out

def mixed(L,S,lo,hi):
 F=2003;n,k,v=15,6,14;alpha=C(v,5);q0=Q(k*(n-k),n*(n-1));N=C(n,k)
 T=L.var('T',lo=Q(lo,F),hi=Q(hi,F));T2=L.var('T2',lo=Q(lo*lo,F),hi=Q(hi*hi,F))
 L.add([(T2,1),(T,-(lo+hi))],-Q(lo*hi,F))
 for a in range(lo,hi+1,max(1,(hi-lo)//20)):L.add([(T2,-1),(T,2*a)],Q(a*a,F))
 L.add([(T2,-1),(T,2*hi)],Q(hi*hi,F))
 g=gaps(L,S,lo);L.add([(T,1)]+[(j,Q(N)*q0/F*Q(n-m,n))for m,j in enumerate(g,1)],Q(n-k,n),True)
 A,B,Cx=[],[],[];Ap,Bp,Cp=[],[],[]
 for r,ss,Z,Zp in [(6,6,A,Ap),(5,5,B,Bp),(6,5,Cx,Cp)]:
  for j in range(min(r,ss)+1):
   w=C(r,j)*C(v-r,ss-j);z=L.var(('mix',r,ss,j),hi=min(F,w));zp=L.var(('mixloc',r,ss,j),hi=43);Z.append(z);Zp.append(zp);L.add([(zp,1),(z,-1)])
   if r==6:L.add([(z,1),(T,-w)])
   if ss==5:
    ww=C(ss,j)*C(v-ss,r-j);L.add([(z,1),(T,ww)],ww)
  if r==ss:
   L.add([(Z[-1],1),(T,-1 if r==6 else 1)],0 if r==6 else 1,True);L.add([(Z[-1],1),(Zp[-1],-1)],0,True)
 L.add([(j,1)for j in A]+[(T2,-1)],0,True);L.add([(j,1)for j in B]+[(T,2*F),(T2,-1)],F,True);L.add([(j,1)for j in Cx]+[(T,-F),(T2,1)],0,True)
 L.add([(A[0],1),(Ap[0],-1)],0,True);L.add([(Cx[0],1),(Cp[0],-1)],0,True)
 L.add([(j,1)for j in Ap+Cp]+[(T,-43)]);L.add([(j,1)for j in Bp+Cp]+[(T,43)],43)
 for j in range(6):
  for J,AA,BB,CC in [(S['J'],A,B,Cx),(S['K'],Ap,Bp,Cp)]:L.add([(J[j],1),(AA[j],-1),(CC[j],-2)]+([(BB[j-1],-1)]if j else []),0,True)
 wa,pa=polys(v,6,6);wb,pb=polys(v,5,5);wc,pc=polys(v,6,5)
 for aa,bb,cc in [(A,B,Cx),(Ap,Bp,Cp)]:
  for l in range(1,6):
   ra=pa[l];rb=pb[l];rc=pc[l];fac=ra[-1]
   L.add([(j,-x/fac)for j,x in zip(aa,ra)]);L.add([(j,-x/fac)for j,x in zip(bb,rb)])
   for num in range(-48,49):
    if not num:continue
    y=Q(num,8);L.add([(j,-x/fac)for j,x in zip(aa,ra)]+[(j,-y*y*x/fac)for j,x in zip(bb,rb)]+[(j,-2*y*x/fac)for j,x in zip(cc,rc)])
  L.add([(j,-x/pa[6][-1])for j,x in zip(aa,pa[6])])
 # D-D, S-D, T-D, with D=full star minus retained S.
 D=[];SD=[];TD=[]
 for j in range(6):
  w=wb[j];dd=L.var(('DD',j),hi=w);sd=L.var(('SD',j),hi=w);td=L.var(('TD',j),hi=wc[j]);D.append(dd);SD.append(sd);TD.append(td)
  L.add([(dd,1),(B[j],-1),(T,-2*w)],-Q(F+1,F)*w,True)
  L.add([(sd,1),(B[j],1),(T,w)],w,True);L.add([(td,1),(Cx[j],1),(T,-wc[j])],0,True)
  L.add([(dd,1),(T,-w)],-Q(w,F));L.add([(sd,1),(T,-w)],-Q(w,F));L.add([(td,1),(T,-C(5,j)*C(9,6-j))],-Q(C(5,j)*C(9,6-j),F))
 for j in range(3,6):
  u=2+j;mult=C(12-j,6)*C(6,j);vals=[clique(v,u,5,t-1)for t in range(lo,hi+1)]
  slope=Q(vals[-1]-vals[0],max(1,hi-lo));b=max(Q(z)-slope*t for t,z in zip(range(lo,hi+1),vals));L.add([(A[j],1),(Ap[j],-1),(T,-mult*slope)],Q(mult,F)*b)
 # exact composition per component; include isolates.
 M={};U={};V={}
 for r in range(44):
  for s in range(44-r):
   m=r+s
   if m==0 or(r==0 and s>1):continue
   elo=max(m-1,(84*m-3003)//2+1);ehi=m*m//4;z=cap_cross(r,s);hh=min(r*r//4,int(Q(r,2)*sparse(14,6,r)))if r else 0
   if z+hh<elo or (s and m>1 and z<s):continue
   M[r,s]=L.var(('cmix',r,s),hi=Q(1,m));U[r,s]=L.var(('eTT',r,s),hi=Q(hh,m));V[r,s]=L.var(('eTS',r,s),hi=Q(z,m));ii=M[r,s];u=U[r,s];vv=V[r,s]
   L.add([(u,1),(ii,-hh)]);L.add([(vv,1),(ii,-z)]);L.add([(ii,elo),(u,-1),(vv,-1)]);L.add([(u,1),(vv,1),(ii,-ehi)])
   if m>1:L.add([(ii,s),(vv,-1)])
 for m in S['B']:
  L.add([(i,1)for (r,s),i in M.items()if r+s==m]+[(S['B'][m],-1)],0,True)
  if m>1:L.add([(i,1)for (r,s),i in U.items()if r+s==m]+[(i,1)for(r,s),i in V.items()if r+s==m]+[(S['G'][m],-1)],0,True)
 L.add([(i,r)for(r,s),i in M.items()]+[(T,-1)],0,True);L.add([(i,s)for(r,s),i in M.items()]+[(T,1)],1,True)
 for vec,fun in [(Ap,lambda r,s:r*r),(Bp,lambda r,s:s*s),(Cp,lambda r,s:r*s)]:L.add([(i,1)for i in vec]+[(i,-fun(r,s))for(r,s),i in M.items()],0,True)
 L.add([(i,2)for i in U.values()]+[(A[0],-1)],0,True);L.add([(i,1)for i in V.values()]+[(Cx[0],-1)],0,True)
 DT={};DS={};tlink=defaultdict(list)
 for x in range(36):
  for y in range(min(28,35-x)+1):
   d=x+y
   for z in range(9):
    if C(z,3)<x or C(z,2)<y or z>3*x+2*y or (d and z==0):continue
    zfull=z+int(y>0)
    if (d,zfull)not in S['D']:continue
    j=L.var(('DT',x,y,z),hi=1);DT[x,y,z]=j;tlink[d,zfull].append((j,1))
 for (d,z),j in S['D'].items():
  ds=L.var(('DS',d,z),hi=1);DS[d,z]=ds;L.add(tlink[d,z]+[(ds,1),(j,-1)],0,True)
 L.add([(i,1)for i in DT.values()]+[(T,-1)],0,True);L.add([(i,1)for i in DS.values()]+[(T,1)],1,True)
 L.add([(i,x)for(x,y,z),i in DT.items()]+[(Cx[0],-1)],0,True);L.add([(i,y)for(x,y,z),i in DT.items()]+[(A[0],-1)],0,True);L.add([(i,d)for(d,z),i in DS.items()]+[(Cx[0],-1)],0,True)
 L.add([(DT[0,0,0],1),(M[1,0],-1)],0,True);L.add([(DS[0,0],1),(M[0,1],-1)],0,True)
 for q in range(1,36):
  L.add([(i,1)for (x,y,z),i in DT.items()if x>=q]+[(i,-r)for(r,s),i in M.items()if s>=q]);L.add([(i,1)for (x,y,z),i in DT.items()if y>=q]+[(i,-r)for(r,s),i in M.items()if r>q]);L.add([(i,1)for (d,z),i in DS.items()if d>=q]+[(i,-s)for(r,s),i in M.items()if r>=q])
 def lin(vec,fun):return [(j,fun(key))for key,j in vec.items()]
 L.add(lin(DT,lambda x:x[0]*(x[0]-1))+[(Bp[j],-C(4+j,6))for j in range(5)]);L.add(lin(DT,lambda x:x[1]*(x[1]-1))+[(Ap[j],-C(2+j,6))for j in range(6)]);L.add(lin(DS,lambda x:x[0]*(x[0]-1))+[(Ap[j],-C(2+j,5))for j in range(6)]);L.add(lin(DT,lambda x:x[0]*x[1])+[(Cp[j],-C(3+j,6))for j in range(6)])
 L.add(lin(DT,lambda x:(56-x[0])*(55-x[0]))+[(D[j],-C(4+j,6))for j in range(5)]);L.add(lin(DT,lambda x:x[0]*(56-x[0]))+[(SD[j],-C(4+j,6))for j in range(6)]);L.add(lin(DT,lambda x:(56-x[0])*x[1])+[(TD[j],-C(3+j,6))for j in range(6)])
 Wd=L.var('Wd',hi=84*83);L.add([(Wd,1)]+lin(DS,lambda x:x[0]*(x[0]-1))+[(A[j],-C(2+j,5))for j in range(6)],0,True)
 for w in range(1,84):L.add([(Wd,-1),(T,112*w-w*(w+1)),(Cx[0],-2*w)],-Q(w*(w+1),F))
 for l in range(1,4):
  j=6-l
  def sh0(x,y,z,l):return z if l==1 else max(shadow(x,8,3,l),shadow(y,8,2,l)if l<=2 else 0)
  L.add([(A[j],1),(Ap[j],-1)]+lin(DT,lambda x:-C(6,l)*(C(8,l)-sh0(*x,l))))
  j=5-l;L.add([(B[j],1),(Bp[j],-1)]+lin(DS,lambda x:-C(5,l)*(C(9,l)-(x[1]if l==1 else shadow(x[0],9,3,l)))))
 for l in range(0,3):
  j=5-l;L.add([(Cx[j],1),(Cp[j],-1)]+lin(DS,lambda x:-C(5,l)*(C(9,l+1)-(x[1]if l==0 else shadow(x[0],9,3,l+1)))))
 for l in range(1,4):
  j=6-l;L.add([(Cx[j],1),(Cp[j],-1)]+lin(DT,lambda x:-C(6,l)*(C(8,l-1)-shadow(x[1],8,2,l-1))))
 L.add([(Cx[0],Q(490,19)),(T,-(28+Q(13426,19)))],-Q(84,F))
 print('mixed rows',len(L.c),len(L.le),len(L.eq),flush=True)
 return locals()
