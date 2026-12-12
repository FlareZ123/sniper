#!/usr/bin/env python3
"""Symmetry-restricted ten-colour isolated P5 search; literal model check."""
import argparse,itertools as it,json,subprocess,time
from collections import defaultdict
from pathlib import Path
Q=range(10)
def neg(x):return not x if isinstance(x,bool) else -x
class CNF:
 def __init__(self):self.ids={};self.cs=[]
 def var(self,k):
  if k not in self.ids:self.ids[k]=len(self.ids)+1
  return self.ids[k]
 def add(self,*l):
  if any(x is True for x in l):return
  a=tuple(dict.fromkeys(x for x in l if x is not False))
  if not any(-x in a for x in a):self.cs.append(a)
 def atmost(self,l,k):
  k-=sum(x is True for x in l);l=[x for x in l if not isinstance(x,bool)]
  if k<0:self.add();return
  for t in it.combinations(l,k+1):self.add(*map(neg,t))
 def exact(self,l,k):
  k-=sum(x is True for x in l);l=[x for x in l if not isinstance(x,bool)]
  if not 0<=k<=len(l):self.add();return
  for t in it.combinations(l,k+1):self.add(*map(neg,t))
  for t in it.combinations(l,len(l)-k+1):self.add(*t)
 def AND(self,k,*l):
  if any(x is False for x in l):return False
  l=tuple(dict.fromkeys(x for x in l if x is not True))
  if not l:return True
  if len(l)==1:return l[0]
  if any(-x in l for x in l):return False
  v=self.var(k)
  for x in l:self.add(-v,x)
  self.add(v,*map(neg,l));return v
 def OR(self,k,*l):return neg(self.AND(k,*map(neg,l)))
 def write(self,p):
  with open(p,'w') as f:
   print('p cnf',len(self.ids),len(self.cs),file=f)
   for c in self.cs:print(*c,0,file=f)
def words(D):
 for w in it.product(D,repeat=5):
  if all(a!=b for a,b in zip(w,w[1:])):yield w

def build(n,step,inact,refl,cuts,word_clauses):
 E=sorted({tuple(sorted((h,(h+1)%n))) for h in range(n)});N={h:set() for h in Q}
 for h,k in E:N[h].add(k);N[k].add(h)
 p=list(Q)
 for h in range(n):p[h]=(h+step)%n
 if inact:
  vals=list(map(int,inact.split(',')));assert sorted(vals)==list(range(n,10));p[n:]=vals
 def trans(k):
  t=k[0]
  if t=='F':_,s,h,b,a=k;return(t,s^refl,p[h],p[b],p[a])
  if t=='T':_,s,h,a,c,b=k;return(t,s^refl,p[h],p[a],p[c],p[b])
  _,h,b,d,c=k;return(t,p[h],p[d] if refl else p[b],p[b] if refl else p[d],p[c])
 C=CNF();actual={}
 def av(k):
  if k in actual:return actual[k]
  orb=[k];x=trans(k)
  while x!=k:orb.append(x);x=trans(x)
  v=C.var(min(orb))
  for z in orb:actual[z]=v
  return v
 for h in range(n):
  for s in range(2):
   for b in Q:
    if b!=h:C.atmost([av(('F',s,h,b,a)) for a in Q if a not in {h,b}|N[h]],1)
   for a,c in it.product(Q,repeat=2):
    if h not in (a,c):C.atmost([av(('T',s,h,a,c,b)) for b in Q if b not in (h,a,c)],1)
  for b,d in it.product(Q,repeat=2):
   if h not in (b,d):C.atmost([av(('M',h,b,d,c)) for c in Q if c not in {h,b,d}|N[h]],1)
 def F(s,h,b,a):return actual.get(('F',s,h,b,a),False)
 def T(s,h,a,c,b):return actual.get(('T',s,h,a,c,b),False)
 def M(h,b,d,c):return actual.get(('M',h,b,d,c),False)
 def hit(h,w):
  a,b,c,d,e=w;return F(0,h,b,a),T(0,h,a,c,b),M(h,b,d,c),T(1,h,e,c,d),F(1,h,d,e)
 def erep(e):
  orb=[e];x=tuple(sorted(p[h] for h in e))
  while x!=e:orb.append(x);x=tuple(sorted(p[h] for h in x))
  return min(orb)
 reps=sorted(set(map(erep,E)))
 for i,(h,k) in enumerate(reps):
  D=[x for x in Q if x not in (h,k)]
  if word_clauses:
   for w in words(D):C.add(*hit(h,w),*hit(k,w))
  V=lambda s,c,b:False if c==b else C.var(('V',i,s,c,b))
  for s in range(2):
   for c in D:
    C.exact([V(s,c,b) for b in D],4);C.exact([V(s,b,c) for b in D],4)
   U={}
   for b in D:
    for a in D:
     x,y=F(s,h,b,a),F(s,k,b,a);C.add(neg(x),neg(y));U[b,a]=True if a==b else C.OR(('U',i,s,b,a),x,y)
    C.exact([U[b,a] for a in D],3)
   for a in D:C.exact([U[b,a] for b in D],3)
   for c,a in it.product(D,repeat=2):
    for b in D:
     if b not in (c,a):C.add(V(s,c,b),U[b,a],T(s,h,a,c,b),T(s,k,a,c,b))
    if cuts>=2:
     r=[C.AND(('R',i,s,c,a,b),neg(V(s,c,b)),U[b,a]) for b in D if b!=c]
     rep=C.var(('P',i,s,c,a));C.exact([*r,neg(rep)],2)
   if cuts>=2:
    for c in D:
     C.exact([C.var(('P',i,s,c,a)) for a in D],1);C.exact([C.var(('P',i,s,a,c)) for a in D],1)
   if cuts>=3:
    for b,d in it.combinations(D,2):
     both=[C.AND(('I',i,s,b,d,a),U[b,a],U[d,a]) for a in D]
     for tr in it.combinations(both,3):C.add(*map(neg,tr))
  for b,d in it.product(D,repeat=2):
   rr=[]
   for c in D:
    l,r=V(0,c,b),V(1,c,d);x,y=M(h,b,d,c),M(k,b,d,c)
    C.add(neg(x),neg(y));C.add(neg(x),l);C.add(neg(x),r);C.add(neg(y),l);C.add(neg(y),r);C.add(neg(l),neg(r),x,y)
    rr.append(C.AND(('rect',i,c,b,d),l,r))
   C.exact(rr,2)
 return C,actual,E,reps

def main():
 ap=argparse.ArgumentParser();ap.add_argument('n',type=int);ap.add_argument('--step',type=int,default=1);ap.add_argument('--inactive',default='');ap.add_argument('--reflect',action='store_true');ap.add_argument('--cuts',type=int,default=2);ap.add_argument('--words',action='store_true');ap.add_argument('--limit',type=int,default=120);ap.add_argument('--seed',type=int,default=0);ap.add_argument('--out',required=True);ap.add_argument('--cadical',default='cadical');args=ap.parse_args()
 C,actual,E,reps=build(args.n,args.step,args.inactive,int(args.reflect),args.cuts,args.words);root=Path(args.out);root.parent.mkdir(parents=True,exist_ok=True);p=str(root)+'.cnf';C.write(p)
 print('model',args.n,args.step,args.inactive,args.reflect,len(C.ids),len(C.cs),'reps',reps,flush=True)
 st=time.monotonic();cp=subprocess.run([args.cadical,'--seed='+str(args.seed),'-t',str(args.limit),p,str(root)+'.proof'],capture_output=True,text=True);Path(str(root)+'.log').write_text(cp.stdout+cp.stderr)
 print('solver',cp.returncode,'seconds',round(time.monotonic()-st,2),flush=True)
 if cp.returncode==10:
  yes={int(x) for l in cp.stdout.splitlines() if l.startswith('v ') for x in l.split()[1:] if int(x)>0};assert all(any((x>0)==(abs(x) in yes) for x in cl) for cl in C.cs)
  table=defaultdict(list)
  for k,v in actual.items():
   if v in yes:table[k[:-1]].append(k[-1])
  assert all(len(v)==1 for v in table.values());table={k:v[0] for k,v in table.items()}
  def hit(h,w):
   a,b,c,d,e=w;return table.get(('F',0,h,b),-1)==a or table.get(('T',0,h,a,c),-1)==b or table.get(('M',h,b,d),-1)==c or table.get(('T',1,h,e,c),-1)==d or table.get(('F',1,h,d),-1)==e
  ct=0
  for h,k in E:
   for w in words([x for x in Q if x not in (h,k)]):
    assert hit(h,w) or hit(k,w),(h,k,w);ct+=1
  print('LITERAL CHECK PASS',ct,'proper words',flush=True);Path(str(root)+'.json').write_text(json.dumps({'edges':E,'table':[[list(k),v] for k,v in sorted(table.items())]},separators=(',',':'))+'\n')
 return cp.returncode
if __name__=='__main__':raise SystemExit(main())
