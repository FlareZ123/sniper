#!/usr/bin/env python3
"""Exploratory joint tail/interface/seed SAT synthesis with binary sum gates.

Usage: SLOPE=12/17 TBD=2 IBND=5 python gap_synth103.py 16 128 8 0 binary
Requires CaDiCaL (CADICAL env overrides executable). GAP_WORKDIR controls output.
A search failure/timeout proves nothing about the unrestricted problem.
The independent gap_glue103.verify checks each emitted row, not the SAT solver.
"""
import sys,math,os,json,subprocess
from pathlib import Path
from gap_glue103 import verify
s=int(sys.argv[1]) if len(sys.argv)>1 else 16
R=int(sys.argv[2]) if len(sys.argv)>2 else 8*s
BND=int(sys.argv[3]) if len(sys.argv)>3 else 7
seed=int(sys.argv[4]) if len(sys.argv)>4 else 0
binary=len(sys.argv)>5 and sys.argv[5]=='binary'
p,q=map(int,os.getenv('SLOPE','12/17').split('/'));u,v=q,2*p
assert 0<p<q<2*p and s>0 and R>0 and seed>=0
X,Y=2*p+q,2*(p+q)
TBD=int(os.getenv('TBD','2'))
ac=(p/q-.5)*s;bc=(q/(2*p)-.5)*s
A0=lambda t:math.floor(p/q*t+ac+.5)
B0=lambda t:math.floor(q/(2*p)*t+bc+.5)
C=1
while True:
 if q*C>2*R+s and 2*p*C>2*R+s and q*C-R-1-s>=R and 2*p*C-R-1-s>=R and Y*C+B0(-R)+B0(-R-s)-2*TBD>=X*C+R and 2*X*C+A0(-R)+A0(-R-s)-2*TBD>=Y*C+R and Y*C+A0(q*C-R-1)+A0(q*C-R-1-s)+2*TBD<=2*X*C-R and 2*X*C+B0(2*p*C-R-1)+B0(2*p*C-R-1-s)+2*TBD<=2*Y*C-R:break
 C+=1
 if C>100000: raise ValueError('bad C')
C+=seed
N=X*C-R-s;L=X*C-R
print('joint tails',p,q,'C,N,L',C,N,L,'tailwidth',TBD,flush=True)
lo=[0];hi=[0]
def new(l,h):
 assert l<=h,(l,h)
 i=len(lo);lo.append(l);hi.append(h);return(i,0)
def cons(x):return(0,x)
def plus(term,x):return(term[0],term[1]+x)
def lower(t):return lo[t[0]]+t[1]
def upper(t):return hi[t[0]]+t[1]
AA=[new(A0(i)-TBD,A0(i)+TBD) for i in range(q)]
BB=[new(B0(i)-TBD,B0(i)+TBD) for i in range(2*p)]
def A(t):return plus(AA[t%q],p*(t//q))
def B(t):return plus(BB[t%(2*p)],q*(t//(2*p)))
def profile(n):
 c=float(C)
 while n<X*c:c/=2
 while n>=2*X*c:c*=2
 return (p+q)*c+p/q*(n-X*c) if n<Y*c else X*c+q/(2*p)*(n-Y*c)
F=[];G=[]
for i in range(-R,R+1):
 for arr,x,nom in ((F,B(i) if i<0 else A(i),B0(i) if i<0 else A0(i)),(G,A(i) if i<0 else B(i),A0(i) if i<0 else B0(i))):
  if i in (-R,R):arr.append(x)
  else:arr.append(new(nom-int(os.getenv("IBND","6")),nom+int(os.getenv("IBND","6"))))
def f(t):return B(t) if t < -R else A(t) if t>R else F[t+R]
def g(t):return A(t) if t < -R else B(t) if t>R else G[t+R]
P=[cons(0),cons(1)]
for n in range(2,N):
 if n in (s+1,s+2):P.append(cons(s+1));continue
 if n<=s: P.append(cons(n) if binary else new(1,s+1));continue
 v0=profile(n);P.append(new(max(s+1,math.floor(v0)-BND),max(s+1,math.ceil(v0)+BND)))
def a(n):
 if n<=0:return cons(0)
 if n<N:return P[n]
 c=C
 while n>=2*X*c-R:c*=2
 return plus(f(n-X*c),(p+q)*c) if n<Y*c-R else plus(g(n-Y*c),X*c)
edges=[(A(t),A(t+1),1) for t in range(q)]+[(B(t),B(t+1),1) for t in range(2*p)]
for t in range(-R-1,R+1):edges.extend([(f(t),f(t+1),1),(g(t),g(t+1),1)])
for n in range(N):edges.append((a(n),a(n+1),1 if n>=s+1 or binary else s+1))
recs=[(A(t),A(t-s),B,t) for t in range(q)]+[(B(t),B(t-s),A,t) for t in range(2*p)]
for t in range(-R-1,R+s+1):recs.extend([(f(t),f(t-s),g,t),(g(t),g(t-s),f,t)])
for n in range(s+1,L):recs.append((a(n),a(n-s),a,n))
changed=False
def tighten(term,l=None,h=None):
 global changed
 i,o=term;nl=lo[i] if l is None else max(lo[i],l-o);nh=hi[i] if h is None else min(hi[i],h-o)
 if nl>nh:raise ValueError((term,l,h,lo[i],hi[i]))
 if nl!=lo[i] or nh!=hi[i]:changed=True;lo[i],hi[i]=nl,nh
try:
 for rep in range(1000):
  changed=False
  for x,y,d in edges:
   tighten(y,lower(x),upper(x)+d);tighten(x,lower(y)-d,upper(y))
  for x,y,h,m in recs:
   l=lower(x)+lower(y);u=upper(x)+upper(y)
   while l<=u and upper(h(l))<m:l+=1
   while l<=u and lower(h(u))>m:u-=1
   if l>u:raise ValueError(('rec',m,x,y,l,u))
   tighten(x,l-upper(y),u-lower(y));tighten(y,l-upper(x),u-lower(x))
   tighten(h(l),h=m);tighten(h(u),l=m)
  if not changed:break
except ValueError as e: print('bounds UNSAT',rep,e,flush=True);sys.exit(2)
print('propagation',rep,'variables',len(lo),'range',sum(h-l for l,h in zip(lo,hi)),flush=True)
base=[0]*len(lo);num=1
for i in range(1,len(lo)):
 base[i]=num;num+=hi[i]-lo[i]
def ge(term,k):
 i,o=term;k-=o
 if k<=lo[i]:return 1
 if k>hi[i]:return -1
 return base[i]+k-lo[i]
clauses=[]
def clause(*c):
 if 1 in c:return
 c=tuple(dict.fromkeys(x for x in c if x!=-1))
 if any(-x in c for x in c):return
 clauses.append(c)
for i in range(1,len(lo)):
 for k in range(lo[i]+1,hi[i]):clause(-ge((i,0),k+1),ge((i,0),k))
for x,y,d in edges:
 for k in range(lower(x),upper(x)+1):clause(-ge(x,k),ge(y,k))
 for k in range(lower(y),upper(y)+1):clause(-ge(y,k),ge(x,k-d))
# Binary exact sum encoding; lower(x) is a constant offset.
bitcache={}
def fresh():
 global num
 num+=1;return num
def bits_of(term):
 i,o=term
 if i not in bitcache:
  W=hi[i]-lo[i];bs=[fresh() for _ in range(W.bit_length())]
  for w in range(W+1):
   for j,b in enumerate(bs):
    clause(-ge((i,0),lo[i]+w),ge((i,0),lo[i]+w+1),b if (w>>j)&1 else -b)
  bitcache[i]=bs
 return bitcache[i]
for x,y,h,m in recs:
 wx=upper(x)-lower(x);wy=upper(y)-lower(y)
 bx,by=bits_of(x),bits_of(y);w=wx+wy
 carry=-1;ss=[]
 for j in range(w.bit_length()):
  u=bx[j] if j<len(bx) else -1;v=by[j] if j<len(by) else -1
  z,c=fresh(),fresh()
  for ub in (0,1):
   for vb in (0,1):
    for cb in (0,1):
     n=ub+vb+cb
     ante=[-u if ub else u,-v if vb else v,-carry if cb else carry]
     clause(*ante,z if n%2 else -z);clause(*ante,c if n>=2 else -c)
  ss.append(z);carry=c
 clause(-carry)
 for j in range(w+1):
  neg=[-z if (j>>k)&1 else z for k,z in enumerate(ss)]
  z=h(lower(x)+lower(y)+j)
  clause(*neg,-ge(z,m+1));clause(*neg,ge(z,m))
name=f'{s}-{R}-{BND}-{seed}-joint-{p}_{q}-T{TBD}-adder'+('-binary' if binary else '')
work=Path(os.getenv('GAP_WORKDIR','.'));work.mkdir(parents=True,exist_ok=True)
cnf=work/(name+'.cnf');out=work/(name+'.sol')
with cnf.open('w') as f0:
 f0.write(f'p cnf {num} {len(clauses)+1}\n1 0\n');f0.writelines(' '.join(map(str,c))+' 0\n' for c in clauses)
print('CNF',num,len(clauses),flush=True)
with out.open('w') as o:
 r=subprocess.run([os.getenv('CADICAL','cadical'),'-q','-t',os.getenv('TIME_LIMIT','100'),str(cnf)],stdout=o)
if r.returncode!=10:print('solver exit',r.returncode,flush=True);sys.exit(3)
vset=set(int(x) for l in out.open() if l.startswith('v ') for x in l[2:].split() if int(x)>0)
val=[lo[i]+sum(j in vset for j in range(base[i]+1,base[i]+hi[i]-lo[i]+1)) for i in range(len(lo))]
def ev(t):return val[t[0]]+t[1]
for x,y,d in edges:assert 0<=ev(y)-ev(x)<=d
for x,y,h,m in recs:assert ev(h(ev(x)+ev(y)))==m
av=[ev(A(i)) for i in range(q)];bv=[ev(B(i)) for i in range(2*p)]
fv=[ev(t) for t in F];gv=[ev(t) for t in G];pv=[ev(t) for t in P]
def hx(vals):
 ds=[b-a for a,b in zip(vals,vals[1:])];assert set(ds)<={0,1}
 return format(int(''.join(map(str,ds)) or '0',2),'x')
row=[s,p,q,R,C,av,bv,fv[0],hx(fv),gv[0],hx(gv),pv[:s+2],hx(pv[s+1:])]
print('PASS',verify(row),flush=True)
(work/(name+'.row.json')).write_text(json.dumps(row)+'\n')
