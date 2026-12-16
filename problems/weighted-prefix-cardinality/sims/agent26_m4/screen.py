"""Exact phase-compatible core-support pressure screen for H3[4], m=4.
All arithmetic used to discard a root is integer or Fraction.
The ordinary one-b superdictionary potential follows A4/A26.
"""
from fractions import Fraction as F
from itertools import combinations
from collections import Counter, defaultdict
from functools import lru_cache
from math import comb
import json,sys,time

M=10**9; D=10**9
@lru_cache(None)
def info(w):return w.count('a'),w.count('b'),len(w)-len(w.lstrip('b')),len(w)-len(w.rstrip('b'))
@lru_cache(None)
def decode(n):return bin(n)[3:].translate(str.maketrans('01','ab'))
def enc(s):return int('1'+s.translate(str.maketrans('ab','01')),2)
@lru_cache(None)
def g(j,s):return 0 if s<0 else (3**s if not j else sum(comb(k+j-1,j-1)*3**(s-k) for k in range(s+1)))
@lru_cache(None)
def cost(a,b,j=3,S=4):return g(j-a,S-b) if a<j else 2**(a-j)*g(0,S-b-a+j)
DS=(frozenset(),frozenset((2,)),frozenset((1,3)),frozenset((1,2,3)))
def compatible(p,q,d):
 i,j=divmod(p,4); k,l=divmod(q,4)
 return (k-i)%4 not in d|{0} or (l-j)%4 in d
MAX=[]
for d in DS:
 good=[0]
 for p in range(16):good += [a|(1<<p) for a in good if all(compatible(p,q,d) for q in range(p) if a>>q&1)]
 maximal=[a for a in good if all(a>>p&1 or not all(compatible(p,q,d) for q in range(16) if a>>q&1) for p in range(16))]
 assert all(a.bit_count()==4 for a in maximal)
 MAX.append(maximal)
assert list(map(len,MAX))==[256,64,64,256]
@lru_cache(None)
def relations(o,used,avail):
 masks={a&avail&~used for a in MAX[o] if a&used==used}
 return tuple(sorted(a for a in masks if not any(a!=b and a&b==a for b in masks)))
@lru_cache(None)
def fixed_occ(base,m,S=4,I=5):
 pos=[(w,*info(w)) for w in base if 'a' in w]
 occ=defaultdict(Counter)
 def visit(core,a,b,l,r):
  occ[core][(l%m)*m+((-r)%m)]+=1
  for w,aa,bb,ll,rr in pos:
   if a+aa>I:continue
   bb0=bb-ll-rr
   for gap in range(r+ll,S-b-bb0+1,m):
    visit(core+'b'*gap+w.strip('b'),a+aa,b+gap+bb0,l,rr)
 for w,a,b,l,r in pos:
  if b-l-r<=S:visit(w.strip('b'),a,b-l-r,l,r)
 return {c:dict(v) for c,v in occ.items()}

@lru_cache(8000)
def automaton(base,d=5):
 pref={''}
 for w in base:pref.update(w[:i] for i in range(1,len(w)+1))
 trie={w:tuple(w+c if w+c in pref else None for c in 'ab') for w in pref}
 base=set(base);init=(frozenset({(0,0)}),frozenset({''}))
 def step(s,c):
  hi,lo=s;nxt=set();accept=False
  for a,b in hi:
   if c=='a':
    if a==d:continue
    aa,bb=a+1,b
   else:aa,bb=a,min(2,b+1)
   nxt.add((aa,bb));accept|=bb==2
  ln={trie[w][c=='b'] for w in lo};ln.discard(None)
  if accept or ln&base:nxt.add((0,0));ln.add('')
  least=d+1;keep=set()
  for a,b in sorted(nxt,key=lambda p:(-p[1],p[0])):
   if a<least:keep.add((a,b));least=a
  ln={w for w in ln if any(trie[w])}
  if not keep and not ln:return None
  return frozenset(keep),frozenset(ln)
 states=[init];idx={init:0};rows=[]
 for s in states:
  row=[]
  for i in range(2*d+1):
   t=step(s,'b')
   if t is not None:
    if t not in idx:idx[t]=len(states);states.append(t)
    row.append((i,idx[t]))
   s=step(s,'a')
   if s is None:break
  else:assert s is None or step(s,'b') is None
  rows.append(tuple(row))
 return tuple(rows)
@lru_cache(180000)
def certify(rows,x,scale=10**5):
 a,b=x.numerator,x.denominator;maxg=max(g for row in rows for g,_ in row)
 p=[a**g*b**(maxg-g) for g in range(maxg+1)];den=b**maxg;q=[10**7]*len(rows)
 for _ in range(20):
  u=[sum(p[g]*q[j] for g,j in row) for row in rows];z=max(u);q=[max(1,v*10**7//z) for v in u]
 v=[sum(p[g]*q[j] for g,j in row) for row in rows]
 y=F(min(qi*den*scale//vi for qi,vi in zip(q,v)),scale)
 assert 0<y<1 and all(y.numerator*vi<=y.denominator*qi*den for qi,vi in zip(q,v))
 return y
XS=[F(2,3)]+[F(i,100) for i in [70,72,74,68,65,63,60,58,56,54,76,78,80,82,84,86,88,90,52,50,48,46,44,42,40,38,36,34,32,30]]

def prep(base,V,o,m=4,j=3,S=4):
 occ=fixed_occ(tuple(base),m,S)
 for core,d in occ.items():
  if max(d.values())>1 or not relations(o,sum(1<<p for p in d),0):return None
 C=defaultdict(lambda:defaultdict(set));sparse=set(info(w)[:2] for w in base if info(w)[0]==1)
 for w in V:
  a,b,l,r=info(w)
  if a==1 and (a,b) in sparse:continue
  C[w.strip('b')][(l%m)*m+((-r)%m)].add(b)
 cl=Counter()
 for core,slots in C.items():
  used=sum(1<<p for p in occ.get(core,{}));avail=sum(1<<p for p in slots)
  rels=relations(o,used,avail)
  if not rels:return None
  possible=set()
  for mask in rels:
   possible.add(tuple(sorted(tuple(sorted(bs)) for p,bs in slots.items() if mask>>p&1)))
  if core=='a':
   opts=set()
   for bslist in possible:
    def visit(k,selected):
     if k==len(bslist):opts.add(tuple(sorted(selected)));return
     visit(k+1,selected)
     for b in bslist[k]:
      if b not in selected:visit(k+1,selected+(b,))
    visit(0,())
   possible=set(tuple((b,) for b in a) for a in opts if not any(set(a)<set(c) for c in opts))
  if possible!={()}:cl[info(core)[0],tuple(sorted(possible))]+=1
 return tuple((a,n,p) for (a,p),n in cl.items())

def dual(groups,base,x,y,B,j=3,S=4):
 mass={(a,b):int(M*x**a*y**b) for a in range(1,6) for b in range(2,S+1)}
 K=int(M*(1-sum(x**info(w)[0]*y**info(w)[1] for w in base)));assert K>=0
 data={(a,bs):tuple((D*cost(a,b,j,S),mass[a,b]) for b in bs) for a,n,poss in groups for opt in poss for bs in opt}
 def value(lam):
  best={k:max([(0,0)]+[(c-lam*w,-w) for c,w in z]) for k,z in data.items()}
  u=lam*K;used=0
  for a,n,poss in groups:
   v,w=max((sum(best[a,bs][0] for bs in opt),sum(best[a,bs][1] for bs in opt)) for opt in poss)
   u+=n*v;used-=n*w
  return u,used
 lo=0;hi=max((c//w+1 for z in data.values() for c,w in z if w),default=1);best=None
 while lo<=hi:
  l=(lo+hi)//2;u,used=value(l)
  if best is None or u<best:best=u
  if u<D*(B+1):return True,u,l
  if used>K:lo=l+1
  else:hi=l-1
 return False,best,None

def screen(path,output,start=0,end=None):
 stat=Counter();bad=[];t=time.monotonic()
 with open(path) as f:lines=f.readlines()
 for k,line in enumerate(lines):
  if k<start or (end is not None and k>=end):continue
  ids=list(map(int,line.split()));i=ids.index(0);base=tuple(map(decode,ids[:i]));V=tuple(map(decode,ids[i+1:]));B=g(3,4)-1-sum(cost(*info(w)[:2]) for w in base)
  rows=automaton(tuple(w for w in base if info(w)[1]==1));y=certify(rows,F(2,3))
  if F(g(3,4),3**4)/F(3,2)**3>F(1,3)/y:
   stat['cutoff']+=1;continue
  for o in range(4):
   groups=prep(base,V,o)
   if groups is None:stat['orientation_impossible']+=1;continue
   direct=sum(n*max(sum(max(cost(a,b) for b in bs) for bs in opt) for opt in poss) for a,n,poss in groups)
   if direct<=B:stat['direct']+=1;continue
   ok=False;U=direct*D
   for x in XS:
    y=certify(rows,x);pass_,v,lam=dual(groups,base,x,y,B);U=min(U,v)
    if pass_:ok=True;break
   if ok:stat['dual']+=1
   else:bad.append([ids[:i],o,B,U//D]);stat['bad']+=1
  if (k+1)%100==0:print(k+1,dict(stat),'secs',round(time.monotonic()-t,1),flush=True)
  if (k+1)%100==0 or k==len(lines)-1:
   with open(output,'w') as f:json.dump({'stats':dict(stat),'bad':bad,'through':k+1},f)
 with open(output,'w') as f:json.dump({'stats':dict(stat),'bad':bad,'through':min(len(lines),end if end is not None else len(lines))},f)
 print('FINAL',dict(stat),len(bad),round(time.monotonic()-t,1),flush=True)
if __name__=='__main__':screen(sys.argv[1],sys.argv[2],int(sys.argv[3]) if len(sys.argv)>3 else 0,int(sys.argv[4]) if len(sys.argv)>4 else None)
