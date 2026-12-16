#!/usr/bin/env python3
"""Exact replay of conditioned stable-AND certificates. Standard library only.
Domain: n=19,m=7,b=1, k=3..5; assumes the established distinct heavy-owner
lemma (owner>=4, offowner<=2, each v_i<=3). See accompanying manuscript.
"""
import itertools as I, json, sys
from functools import lru_cache
from pathlib import Path

def C(x):return x*(x-1)//2

def Q(a):return sum(map(C,a))

def ov(a,b):return sum(min(x,y) for x,y in zip(a,b))

@lru_cache(None)
def comp(n,d):
 if d==1:return ((n,),)
 return tuple((i,)+u for i in range(n+1) for u in comp(n-i,d-1))

def groups(v):return ((0,),)+tuple(tuple(i for i in range(1,6) if v[i]==t) for t in sorted(set(v[1:]),reverse=True))

def canonical(x,G):return all(all(x[i]>=x[j] for i,j in zip(ix,ix[1:])) for ix in G)

def canon_pair(a,b,G):
 a=list(a);b=list(b)
 for ix in G:
  for i,(x,y) in zip(ix,sorted(((a[j],b[j]) for j in ix),reverse=True)):a[i]=x;b[i]=y
 return tuple(a),tuple(b)

def perms(G):
 for pp in I.product(*(tuple(I.permutations(ix)) for ix in G)):
  p=list(range(6))
  for ix,q in zip(G,pp):
   for i,j in zip(ix,q):p[i]=j
  yield p

def orbit(x,G):return {tuple(x[p[i]] for i in range(6))+tuple(x[6:]) for p in perms(G)}

def hallorbit(L,U,G):
 assert 0<L<64 and 0<=U<64
 z=tuple(2*((L>>i)&1)+((U>>i)&1) for i in range(6))
 assert canonical(z,G)
 return {(tuple(i for i in range(6) if (L>>p[i])&1),tuple(i for i in range(6) if (U>>p[i])&1)) for p in perms(G)}

def grid(s):
 w=[0]
 for x in sorted(i+j for i in range(s) for j in range(s)):w.append(w[-1]+x)
 return w

def bal(n,m):return n*C(m//n)+(m%n)*(m//n)

def domains(k,v,G,split):
 D=[]
 for i in range(6):
  rows=[]
  for x in I.product(range(3),repeat=5):
   g=x[:i]+(12-sum(x),)+x[i:]
   if g[i]>=4 and min(7+g[0],6+v[0])+ov(g[1:],v[1:])<=9:rows.append(g)
  D.append(rows)
 while True:
  DD=[[g for g in D[i] if all(any(ov(g,h)<=2 for h in D[j]) for j in range(6) if j!=i)] for i in range(6)]
  if DD==D:break
  D=DD
 if any(not d for d in D):return None
 H=[[(7+g[0],)+g[1:] for g in d] for d in D]
 zero=(0,)*6;A=[]
 for t in (0,1):
  a=[]
  for h in comp(19-t*(k+1),6):
   if not canonical(h,G):continue
   if ov(h,(6+v[0],)+v[1:])+t*(k+1)>9:continue
   if not all(any(ov(h,g)<=9 for g in d) for d in H):continue
   rr=comp(12-k,6) if split and t==1 else (zero,)
   for r in rr:
    if any(x>y for x,y in zip(r,h)):continue
    if split and t==1 and canon_pair(h,r,G)!=(h,r):continue
    a.append((t,h,zero,zero,r))
  A.append(a)
 for ti,ix in enumerate(G,2):
  seen=set()
  for i in ix:
   for g in D[i]:
    for z in comp(k,6):
     if any(x>y for x,y in zip(z,g)):continue
     seen.add(canon_pair(g,z,G))
  A.append([(ti,(7+g[0],)+g[1:],g,z,zero) for g,z in sorted(seen)])
 return A

def verify(rec):
 k=rec['k'];v=tuple(rec['v']);split=rec.get('split',False);u=12-k
 assert k in (3,4,5) and len(v)==6 and sum(v)==u and min(v)>=0 and max(v)<=3 and tuple(sorted(v[1:],reverse=True))==v[1:]
 G=groups(v);pop=[u,k]+list(map(len,G));D=domains(k,v,G,split);assert D is not None
 assert list(map(len,D))==rec['counts'],(k,v,list(map(len,D)),rec['counts'])
 def derived(t,h,g,z,r):
  s=tuple(h[i]-r[i] if t==1 else 0 for i in range(6))
  X=r if split else tuple((h[i] if t==1 else 0)-z[i] for i in range(6))
  Y=tuple((h[i] if t==0 else 0)-r[i]+z[i]-g[i] for i in range(6)) if split else tuple((h[i] if t==0 else -h[i] if t==1 else 0)+2*z[i]-g[i] for i in range(6))
  T=tuple((h[i] if t<2 else 0)-g[i] for i in range(6))
  return s,X,Y,T
 def rowsum(a,ix):return sum(a[i] for i in ix)
 rhs=0;funcs=[];seen=set()
 for key,w in rec['weights']:
  assert type(w) is int and w>0
  ss=json.dumps(key,separators=(',',':'));assert ss not in seen;seen.add(ss)
  name=key[0]
  if name=='E':
   assert len(key)==1;b=21;f=lambda t,h,g,z,r,s,X,Y,T:12-max(g) if t>=2 else 0
  elif name in ('sub','mix','ball'):
   _,c=key;c=tuple(c);assert min(c)>=0 and canonical(c,G) and len(c)==(6 if name=='mix' else 7)
   assert (sum(c)==3 if name=='mix' else sum(c)==10 if name=='sub' else 10<=sum(c)<=28)
   O=orbit(c,G);b=len(O)
   if name=='mix':f=lambda t,h,g,z,r,s,X,Y,T,O=O:sum(all(x<=y for x,y in zip(a,g)) for a in O) if t>=2 else 0
   elif name=='sub':f=lambda t,h,g,z,r,s,X,Y,T,O=O:sum(all(x<=y for x,y in zip(a,h+(k+1 if t==1 else 0,))) for a in O)
   else:
    L=(sum(c)+11)//2
    f=lambda t,h,g,z,r,s,X,Y,T,O=O,L=L:sum(ov(a,h+(k+1 if t==1 else 0,))>=L for a in O)
  elif name=='eqmix':
   _,j,sign=key;assert split and 0<=j<len(G) and sign in (-1,1);ix=G[j];b=0
   f=lambda t,h,g,z,r,s,X,Y,T,ix=ix,sign=sign:sign*(rowsum(s,ix)-rowsum(z,ix))
  elif name=='mass':
   _,kind,j,sign=key;assert kind in ('X','Y') and 0<=j<len(G) and sign in (-1,1);ix=G[j]
   c=rowsum(v,ix) if kind=='Y' else 0;cap=len(ix)*(u*u if kind=='Y' else u*k);b=cap+c if sign==1 else -c
   f=lambda t,h,g,z,r,s,X,Y,T,ix=ix,sign=sign,kind=kind:sign*rowsum(X if kind=='X' else Y,ix)
  elif name=='hall':
   _,co,L,U,p,Cc,S=key;assert co in (0,1) and p in (0,1) and Cc in (0,1) and S in (0,1)
   assert not(co==1 and (p or S or (split and Cc)))
   O=hallorbit(L,U,G);cap=U.bit_count()+p+Cc*(k if co==0 else u)+S*u;assert cap>0
   b=(S-p)*sum(rowsum(v,l) for l,U0 in O)
   def f(t,h,g,z,r,s,X,Y,T,co=co,O=O,cap=cap,Cc=Cc,S=S):
    out=0;own=max(range(6),key=g.__getitem__)
    for l,U0 in O:
     if t==co:out-=min(rowsum(s if split and co==1 else h,l),cap)
     if t>=2 and own in U0:out+=rowsum(z,l) if co else rowsum(g,l)-rowsum(z,l)
     out+=Cc*rowsum(X,l)+S*rowsum(Y,l)
    return out
  elif name=='layer':
   _,kind,sl=key;assert kind in ('A0','A1','A','B')
   n={'A0':u,'A1':k,'A':12,'B':6}[kind];lev=12 if kind=='B' else 19
   assert len(sl)==len(G)*lev and all(type(m) is int and 0<=m<n for m in sl)
   b={'A0':9*C(u),'A1':(8-k)*C(k),'A':9*C(12)-(k+1)*C(k),'B':2*C(6)}[kind]
   coeff=[(ix,j,m) for a,ix in enumerate(G) for j in range(1,lev+1) if (m:=sl[a*lev+j-1])]
   b+=sum(len(ix)*C(m+1) for ix,j,m in coeff)
   def f(t,h,g,z,r,s,X,Y,T,kind=kind,coeff=coeff):
    if (kind=='A0' and t!=0) or (kind=='A1' and t!=1) or (kind=='A' and t>=2) or (kind=='B' and t<2):return 0
    a=g if kind=='B' else h
    return sum(m*sum(a[i]>=j for i in ix) for ix,j,m in coeff)
  elif name=='grid':
   _,kind,sl=key;assert kind in ('whole','zero','one')
   if kind=='whole':
    arr=[('T',v,grid(12))];b=2*9*C(12)-2*(Q(v)+C(k))-2*k*C(k)
   elif kind=='zero':
    arr=[('Y',v,grid(u))];b=2*9*C(u)-2*Q(v)
    if not split:arr.append(('X',(0,)*6,[2*bal(k,m) for m in range(u*k+1)]))
   else:arr=[('X',(0,)*6,[2*bal(u,m) for m in range(u*k+1)])];b=2*(8-k)*C(k)
   assert len(sl)==len(arr)*len(G) and all(type(m) is int and m>=0 for m in sl)
   coeff=[]
   for a,(which,const,vals) in enumerate(arr):
    for j,ix in enumerate(G):
     m=sl[a*len(G)+j];b+=m*rowsum(const,ix)+len(ix)*max(m*x-y for x,y in enumerate(vals));coeff.append((which,ix,m))
   def f(t,h,g,z,r,s,X,Y,T,kind=kind,coeff=coeff):
    a={'X':X,'Y':Y,'T':T};base=2*Q(g) if kind=='whole' else 2*Q(z) if kind=='one' else 2*(Q(tuple(x-y for x,y in zip(g,z)))+(Q(r) if split else 0))
    return base+sum(m*rowsum(a[which],ix) for which,ix,m in coeff)
  else:raise ValueError(key)
  rhs+=w*b;funcs.append((w,f))
 mins=[]
 for d in D:
  def score(row):
   x=derived(*row);return sum(w*f(*row,*x) for w,f in funcs)
  mins.append(min(map(score,d)))
 gap=sum(a*b for a,b in zip(pop,mins))-rhs
 assert gap==rec['gap'] and gap>0,(k,v,gap,rec['gap'],mins,rhs)
 print('PASS',k,''.join(map(str,v)),'split',split,'counts',rec['counts'],'gap',gap,flush=True)
 return gap

if __name__=='__main__':
 a=json.loads(Path(sys.argv[1]).read_text());a=[a] if isinstance(a,dict) else a
 assert len({(r['k'],tuple(r['v'])) for r in a})==len(a)
 for r in a:verify(r)
