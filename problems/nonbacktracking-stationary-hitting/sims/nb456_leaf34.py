"""Finite block-credit residual: two disjoint inclusion-minimal cut sides."""
from nb456_block34 import *
from itertools import combinations_with_replacement

def leaf_data(q,k,pmin,sizes,require2=False,root_filter=None):
 kind='two' if k==2 else 'three';data=make(q,q,kind,pmin,require2,root_filter)
 keys,EQ,UB,obj=data;keys=list(keys);EQ=list(EQ);UB=list(UB);obj=list(obj)
 types=[(d,p) for d in range(4,7) for p in range(pmin,d+1) if p<q]
 n=len(types);pairs=list(combinations_with_replacement(range(n),2));L=len(sizes)
 for l in range(L):
  keys += [('V',l,i) for i in range(n)]
  keys += [(name,l,i,j) for i,j in pairs for name in ('M','W')]
 obj += [F(0)]*(len(keys)-len(obj));ids={v:i for i,v in enumerate(keys)}
 def vec(a):
  z={}
  for key,v in a:
   i=ids[key];z[i]=z.get(i,F(0))+F(v)
  return {i:v for i,v in z.items() if v}
 def eq(a,b=0):EQ.append((vec(a),F(b)))
 def ub(a,b=0):UB.append((vec(a),F(b)))
 def inc(name,l,i,sgn=1):return [((name,l,a,b),sgn*(int(a==i)+int(b==i))) for a,b in pairs if i in (a,b)]
 for l,s in enumerate(sizes):
  eq([(('V',l,i),1) for i in range(n)],F(s,q))
  eq([(('V',l,i),p) for i,(d,p) in enumerate(types)]+[(('M',l,i,j),-2) for i,j in pairs],F(k,q))
  for i,(d,p) in enumerate(types):
   if s==1:
    if p!=k:eq([(('V',l,i),1)])
   else:
    bmax=min(k-1,p-k);bmin=max(0,p-s+1)
    if bmax<bmin:eq([(('V',l,i),1)]);continue
    ub(inc('M',l,i)+[(('V',l,i),-(p-bmin))])
    ub(inc('M',l,i,-1)+[(('V',l,i),p-bmax)])
  ub([(('W',l,i,j),1) for i,j in pairs],F(s-1,q))
  ub([(('W',l,i,j),-1) for i,j in pairs],-F(max(0,s-k),q))
  if s==1:eq([(('M',l,i,j),1) for i,j in pairs])
 for i in range(n):ub([(('V',l,i),1) for l in range(L)]+[(('n',i),-1)])
 ub([(('z'+str(k),i,j),1) for i,j in pairs],F(q-sum(sizes)+L-1,q))
 for i,j in pairs:
  di,pi=types[i];dj,pj=types[j];R=1-F(1,di)-F(1,dj)
  alt=(F(3,4)-F(1,di))/(pi-1)+(F(3,4)-F(1,dj))/(pj-1);ell=alt/(R+alt)
  path=min(q-1,max(2,q+3-pi-pj));U=F(2,3)*path/(F(2,3)*path+R)
  if k==3:U=min(U,F(2,3)*(q-1)/(F(2,3)*(q-1)+2*R))
  cn=max(0,pi+pj-q)
  if cn:U=min(U,F(4,3)/(F(4,3)+R*cn))
  sec=[]
  for l,s in enumerate(sizes):
   if s==1:Us=U
   else:
    ip=max(k,pi-(k-1));jp=max(k,pj-(k-1));path=min(s-1,max(2,s+3-ip-jp));Us=min(U,F(2,3)*path/(F(2,3)*path+R))
    if k==3:Us=min(Us,F(2,3)*(s-1)/(F(2,3)*(s-1)+2*R))
    cn=max(0,ip+jp-s)
    if cn:Us=min(Us,F(4,3)/(F(4,3)+R*cn))
   ub([(('M',l,i,j),ell),(('W',l,i,j),-1)])
   ub([(('W',l,i,j),1),(('M',l,i,j),-Us)])
   sec += [(('W',l,i,j),U-Us),(('M',l,i,j),-ell*(U-Us))]
  ub([(('M',l,i,j),1) for l in range(L)]+[(('m',i,j),-1)])
  ub([(('W',l,i,j),1) for l in range(L)]+[(('w',i,j),-1),(('z'+str(k),i,j),1)])
  ub([(('W',l,i,j),1) for l in range(L)]+[(('M',l,i,j),-ell) for l in range(L)]+[(('m',i,j),ell),(('w',i,j),-1)])
  ub([(('W',l,i,j),-1) for l in range(L)]+[(('M',l,i,j),U) for l in range(L)]+[(('m',i,j),-U),(('w',i,j),1)])
  ub([(('z',i,j),1),(('w',i,j),-(ell+U)),(('m',i,j),ell*U)]+sec)
 return keys,EQ,UB,obj

def all_sizes(q,k,pmin):
 minimum=1 if pmin<=k else pmin+1
 sizes=[s for s in range(minimum,q) if s==1 or s>=k+1]
 for s in sizes:
  for t in sizes:
   if s<=t and s+t<=q:yield (s,t)

def float_bound(data):
 E,b,A,d,c=matrices(data);r=linprog(-c,A_ub=A,b_ub=d,A_eq=E,b_eq=b,bounds=(0,6),method='highs')
 return -r.fun if r.success else -1e3
