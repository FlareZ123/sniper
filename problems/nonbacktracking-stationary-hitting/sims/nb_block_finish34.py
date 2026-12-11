"""Finite block-credit additions and exact certificates for new degree caps."""
from nb_block_general34 import *

def charge(lp,ts,rmax):
 pairs=list(combinations_with_replacement(range(len(ts)),2))
 def ag(r,fn=lambda i,j:1):return [((f'z{r}',i,j),fn(i,j)) for i,j in pairs]
 for r in range(2,rmax+1):
  lp.ub(ag(r,lambda i,j:min(ts[i][1],ts[j][1])-(2*r-3))+sum((ag(k,lambda i,j:2) for k in range(2,r)),[])+[(('leaf',i),-1) for i,(d,p) in enumerate(ts) if p<=r]+[(('t',),1)],1)
 lp.ub(ag(2,lambda i,j:min(ts[i][1],ts[j][1])-1)+[(('s2',i),-1) for i in range(len(ts))]+[(('t',),1)],1)
 for P in range(3,10):
  for r in range(2,min(rmax,P-1)+1):
   s=max(j for j in range((P+1)//2+1) if j*(P+1-j)<=2*r)
   if 2*s>=P+1-s:continue
   K=1+F(P,2*(s+1))
   lp.ub(ag(r,lambda i,j:K)+[(('n',i),-P) for i,(d,p) in enumerate(ts) if p<P]+[(('t',),P+1)],1)
 return lp

def mincut(lp,ts,q,k,sides,Dmax,tail=False):
 # Two disjoint inclusion-minimal minimum-cut sides, k=2 or 3.
 n=len(ts);pairs=list(combinations_with_replacement(range(n),2));rm=1 if tail else 1-F(2,Dmax)
 def p(i):return ts[i].pl if tail else ts[i][1]
 def a(i):return ts[i].ah if tail else F(1,ts[i][0])
 def b(i):return ts[i].al if tail else F(1,ts[i][0])
 def rl(i,j):return 1-a(i)-a(j)
 def ell(i,j):
  if tail:
   from nb_block_tail34 import bounds,ell as f
   return f(bounds(ts[i],ts[j])[0],bounds(ts[j],ts[i])[0])
  L=(F(3,4)-a(i))/(p(i)-1)+(F(3,4)-a(j))/(p(j)-1);return L/(rl(i,j)+L)
 def U(i,j,s,pi,pj):
  r=rl(i,j);l=min(s-1,max(2,s+3-pi-pj));v=rm*l/(rm*l+r)
  if k>=3:v=min(v,rm*(s-1)/(rm*(s-1)+(k-1)*r))
  cn=max(0,pi+pj-s)
  if cn:v=min(v,2*rm/(2*rm+r*cn))
  return v
 for side,s in enumerate(sides):
  for i in range(n):lp.add(('V',side,i))
  for i,j in pairs:
   for name in ['M','W']:lp.add((name,side,i,j))
  lp.eq([(('V',side,i),1) for i in range(n)],F(s,q))
  lp.eq([(('V',side,i),p(i)) for i in range(n)]+[(('M',side,i,j),-2) for i,j in pairs],F(k,q))
  lp.ub([(('W',side,i,j),1) for i,j in pairs],F(s-1,q))
  lp.ub([(('W',side,i,j),-1) for i,j in pairs],F(-max(0,s-k),q))
  for i in range(n):
   if s==1:
    if p(i)!=k:lp.eq([(('V',side,i),1)])
   elif p(i)>s+k-2 or p(i)<k:lp.eq([(('V',side,i),1)])
   else:
    h=max(k,p(i)-k+1);high=min(s-1,p(i))
    inc=[(('M',side,a,b),int(i==a)+int(i==b)) for a,b in pairs if i in (a,b)]
    lp.ub(inc+[(('V',side,i),-high)])
    lp.ub([(key,-c) for key,c in inc]+[(('V',side,i),h)])
  for i,j in pairs:
   M=('M',side,i,j);W=('W',side,i,j);l=ell(i,j)
   if s==1:lp.eq([(M,1)]);lp.eq([(W,1)]);continue
   us=U(i,j,s,max(k,p(i)-k+1),max(k,p(j)-k+1))
   lp.ub([(M,l),(W,-1)]);lp.ub([(W,1),(M,-us)])
 for i in range(n):lp.ub([(('V',side,i),1) for side in range(len(sides))]+[(('n',i),-1)])
 for i,j in pairs:
  lp.ub([(('M',side,i,j),1) for side in range(len(sides))]+[(('m',i,j),-1)])
  lp.ub([(('W',side,i,j),1) for side in range(len(sides))]+[((f'z{k}',i,j),1),(('w',i,j),-1)])
  r=rl(i,j);l=ell(i,j);u=U(i,j,q,p(i),p(j));row=[(('z',i,j),1),(('w',i,j),-(u+l)),(('m',i,j),u*l)]
  for side,s in enumerate(sides):
   if s==1:continue
   us=U(i,j,s,max(k,p(i)-k+1),max(k,p(j)-k+1));c=max(0,u-us)
   row += [(('W',side,i,j),c),(('M',side,i,j),-c*l)]
  lp.ub(row)
 lp.ub([((f'z{k}',i,j),1) for i,j in pairs],F(q-sum(sides)+1,q))
 return lp

def sidepairs(q,k,pmin):
 s0=[1] if pmin<=k else []
 if k==2:s0+=list(range(3 if pmin==2 else 4,q))
 else:s0+=list(range(4,q))
 for s in s0:
  for t in s0:
   if s<=t and s+t<=q:yield (s,t)

if __name__=='__main__':
 import sys,time
 D=int(sys.argv[1]) if len(sys.argv)>1 else 7
 for q,kind,pmin in [(9,'three',3),(10,'two',3)]:
  lp,ts=make(D,q,q,kind,pmin,rmax=7,star='wedge');charge(lp,ts,7);v=certificate(lp,D,True,'wedge');print('charge',D,q,kind,float(v),flush=True)
  if v<0:continue
  k=2 if kind=='two' else 3
  if k==3:
   lp,ts=make(D,q,q,'four',4,rmax=7,star='wedge');charge(lp,ts,7);v=certificate(lp,D,False,'wedge');print('four',D,q,float(v),flush=True)
  for sides in sidepairs(q,k,pmin):
   lp,ts=make(D,q,q,kind,pmin,rmax=7,star='wedge');charge(lp,ts,7);mincut(lp,ts,q,k,sides,D);v=certificate(lp,D,False,'wedge');print('sides',D,q,k,sides,None if v is None else float(v),flush=True)
