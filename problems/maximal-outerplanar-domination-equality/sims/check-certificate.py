#!/usr/bin/env python3
"""Finite induction certificate for the MOP gamma <= 2 rho equality classification."""
from itertools import product,combinations
from functools import lru_cache,reduce
from collections import Counter
from operator import or_
DATA='''
.....ddd.dcc.dcc .c..acc..cca..ca
.....ccc.ccc.ccc .b..bdd..ddb..bb
.....ddd.dcc.dcc .a..aec..cca..aa
.....dcc.ccc.ccc .a..aee..eca..aa
.....ddd.dcc.dcc .a..ccc..ccc..aa
.....ddd.ccc.ccc .c..ccc..ccc..cc
.....dcc.dcc.dcc .c..aec..cca..ca
.....dcc.ccc.ccc .b..bed..ddb..b.
.....dcc.ccc.ccc ....bee..edb....
.....dcc.ccc.ccc .b...ee..ed...b.
.....ccc.ccc.ccc .....ee..ee.....
.....ddd.ccc.ccc .a..cec..ccc..aa
.....dcc.dcc.dcc .c..ccc..ccc..cc
.....ddd.ccb.ccb .c..cec..ccc..cc
.....ccc.ccc.ccc .c..cec..ccc..cc
.....dcc.dcc.dcc .b...dd..dd...b.
.....edd.dcc.dcc .....dd..dd.....
.....ddd.ccc.ccc ....bdd..ddb....
.....dcc.dcc.dbb .c..cec..ccc..cc
.....dcc.dcc.dbb .d...dd..dd...d.
.....ddd.ccb.ccb ....ddd..ddd....
.....dcc.dbb.dbb .d...ed..dd...d.
.....ddd.cbb.cbb ....ded..ddd....
.....d...d...d.. .....ee..ee.....
.....d...d...d.. .b..bdb..dbb..bb
.....ddd........ .b..bdd..bbb..bb
.....d...d...d.. .a..aec..eca..aa
.....d...d...d.. ....bed..edb....
.....e...d...d.. ....bdb..dbb....
.....e.......... .a..aec..caa..aa
.....d...d...d.. .b...ed..ed...b.
.....ddd........ .....ee..ee.....
.....ddd........ .a..aee..cca..aa
.....edd........ .b...dd..bb...b.
.....ddd........ .b...ee..dd...b.
.....e.......... .....ed..db.....
.....ddd........ ....bee..ddb....
.....e...d...d.. ....aec..eca....
.....edd........ .a...ee..cc...a.
'''
A=[tuple(None if c=='.' else ord(c)-ord('c') for c in l.replace(' ','')) for l in DATA.splitlines() if l]
I=[k for k in range(16) if 0 not in divmod(k,4)]
P=[k for k in range(16) if abs(k//4-k%4)<=1 and (k//4!=0 or k%4==1) and (k%4!=0 or k//4==1)]
def code(x,y):return 4*x+y
def weak(k,j):
 a,b=divmod(k%16,4);c,d=divmod(j%16,4)
 if (k<16)!=(j<16):return False
 if k<16:return k in I and j in I and (a==c or (a==3 and c==2)) and (b==d or (b==3 and d==2))
 return k-16 in P and j-16 in P and (a==0)==(c==0) and (b==0)==(d==0) and c<=a and d<=b
W=[[j for j in range(32) if weak(k,j)] for k in range(32)]
def obs(a,b):return 1 if a==1 else 3 if a==3 or b==1 else 2
T=[]
for i,j in product(I,repeat=2):
 a,b=divmod(i,4);c,d=divmod(j,4)
 if (b==1)!=(c==1) or b==c==2:continue
 k=code(obs(a,d),obs(d,a));T.extend((i,j,h,-int(b==1)) for h in W[k])
for i,j in product(P,repeat=2):
 a,b=divmod(i,4);c,d=divmod(j,4)
 if (b==0)!=(c==0):continue
 if b!=0 and min(b+c,a+1+d,a+1+c,b+1+d)<3:continue
 k=16+code(min(a,1+c,1+d),min(d,1+a,1+b));T.extend((16+i,16+j,h,2*int(b==0)) for h in W[k])
def base():
 z=[None]*32
 for a,b in product((1,2),repeat=2):
  for h in W[code(obs(a,b),obs(b,a))]:z[h]=0
 for k in (1,4,15):
  for h in W[16+k]:z[h]=0
 return tuple(z)
def merge(a,b):
 z=[None]*32
 for i,j,k,c in T:
  if a[i] is not None and b[j] is not None:
   v=a[i]+b[j]+c
   if z[k] is None or v>z[k]:z[k]=v
 return tuple(z)
def droot(a):return max(v-int(k//4==1)-int(k%4==1) for k,v in enumerate(a[:16]) if v is not None and 2 not in divmod(k,4))
def proot(a):return max(v+2*(int(k//4==0)+int(k%4==0)) for k,v in enumerate(a[16:]) if v is not None)
def margin(a):return droot(a)+proot(a)
def implies(a,b):
 if any(x is not None and y is None for x,y in zip(a,b)):return None
 lo=max(x-y for x,y in zip(a[:16],b[:16]) if x is not None);hi=min(y-x for x,y in zip(a[16:],b[16:]) if x is not None)
 return lo if lo<=hi else None
@lru_cache(None)
def exprs(n):
 if n==2:return ('.',)
 return tuple((a,b) for l in range(2,n) for a,b in product(exprs(l),exprs(n+1-l)))
@lru_cache(None)
def ev(e):return base() if e=='.' else merge(*map(ev,e))
def graph(e):
 E={(0,1)};n=2
 def rec(e,u,v):
  nonlocal n
  if e=='.':return
  x=n;n+=1;E.update(tuple(sorted(p)) for p in [(u,x),(x,v)]);rec(e[0],u,x);rec(e[1],x,v)
 rec(e,0,1);N=[1<<i for i in range(n)]
 for u,v in E:N[u]|=1<<v;N[v]|=1<<u
 return n,N
def check_small():
 small=[];zeros=[]
 for n in range(2,7):
  for e in exprs(n):
   a=ev(e);k,N=graph(e);U=(1<<k)-1
   g=next(m for m in range(k+1) if any(reduce(or_,(N[i] for i in S),0)==U for S in combinations(range(k),m)))
   p=max(m for m in range(k+1) if any(all(not N[i]&N[j] for i,j in combinations(S,2)) for S in combinations(range(k),m)))
   assert -droot(a)==g and proot(a)==2*p
   assert 2*p-g>=0
   if 2*p-g==0:
    assert n==6 and g==2 and p==1
    core=[i for i in range(k) if N[i].bit_count()==5];ears=[i for i in range(k) if N[i].bit_count()==3]
    assert len(core)==len(ears)==3 and all(N[i]>>j&1 for i,j in combinations(core,2))
    pairs={tuple(j for j in core if N[i]>>j&1) for i in ears}
    assert pairs==set(combinations(core,2));zeros.append(e)
  small.extend((n,a) for a in dict.fromkeys(map(ev,exprs(n))))
  print('small',n,'expressions',len(exprs(n)),'margins',Counter(margin(ev(e)) for e in exprs(n)))
 assert len(zeros)==2 and len(small)==16
 return small
def parse(s):
 p=0
 def go():
  nonlocal p
  c=s[p];p+=1
  if c=='.':return '.'
  assert c=='(';a=go();b=go();assert s[p]==')';p+=1;return(a,b)
 x=go();assert p==len(s);return x
def check():
 assert len(A)==39 and all(len(a)==32 for a in A)
 assert all(v is None or (i<16 and i in I) or (i>=16 and i-16 in P) for a in A for i,v in enumerate(a))
 assert all(margin(a)>=1 for a in A)
 print('large margins',Counter(map(margin,A)))
 S=check_small();total=0
 for name,seq in [('small-small',((a,b) for n,a in S for m,b in S if n+m-1>6)),('small-large',((a,b) for n,a in S for b in A)),('large-small',((b,a) for n,a in S for b in A)),('large-large',product(A,repeat=2))]:
  hist=Counter()
  for a,b in seq:
   z=merge(a,b);Wit=[(k,implies(c,z)) for k,c in enumerate(A) if implies(c,z) is not None]
   assert Wit,(name,a,b);hist[Wit[0][1]]+=1
  count=sum(hist.values());total+=count;print(name,count,dict(sorted(hist.items())))
 assert total==3005
 B=ev(parse('(.((((..)(..)).).))'));a1=merge(ev(parse('(..)')),B);a2=merge(a1,B)
 assert -droot(a1)==3 and proot(a1)==4
 assert all((x is None and y is None) or (x is not None and y==x+(-2 if k<16 else 2)) for k,(x,y) in enumerate(zip(a1,a2)))
 print('PASS: strict gap except 3-sun; repeating block gives gamma=2j+1, rho=j+1')
if __name__=='__main__':check()
