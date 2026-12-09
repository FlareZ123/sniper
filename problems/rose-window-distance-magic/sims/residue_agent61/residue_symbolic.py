"""Exact univariate exclusion by residue-pair hull and periodic automaton.
Input residuals printed by residue_integer.py. Nonself pairs suffice for
exclusion; a surviving parameter family is NOT claimed to be a component.
"""
import ast,sys,math,itertools
from collections import Counter
from sympy import sympify,expand,denom
from residue_complete import frames,labels
from residue_automaton import possible,automaton
q=int(sys.argv[1]);v=frames((1,3,4,5));D=[max(map(abs,f))for f in v];ct=Counter()
def intersect(a,b):
 out=[]
 for l,h in a:
  for L,H in b:
   ll=L if l is None else l if L is None else max(l,L)
   hh=H if h is None else h if H is None else min(h,H)
   if ll is None or hh is None or ll<=hh:out.append((ll,hh))
 return out
def cuts(rows,kmax):
 C=set()
 for (a,b,t),(c,d,u) in itertools.combinations(rows,2):
  if a==c:continue
  for k in range(-kmax,kmax+1):
   x=(k-b+d)//(a-c);C.add(x);C.add(x+1)
 C=sorted(C)
 return [(l,None if h is None else h-1)for l,h in zip([None]+C,C+[None])]
def rep(l,h):return l if l is not None else h if h is not None else 0
def cells(rows,z):return [(a*z+b,k)for a,b,k in rows]
def necessary(hits):
 if len(set(hits))!=len(hits):return False
 S=set(hits);un=[r for r,k in hits if (r,1-k)not in S]
 if not un:return True
 lo,hi=min(un),max(un)
 return any(0<r-lo<=4 for r,k in hits) and any(0<hi-r<=4 for r,k in hits)
def congruence(R,T):
 r,m=0,1
 for row in R:
  a=expand(row).coeff(T);b=expand(row).subs(T,0);d=math.lcm(int(denom(a)),int(denom(b)));A=int(a*d);B=int(b*d)
  g=math.gcd(A,d);assert B%g==0;d//=g;A//=g;B//=g
  s=(-B*pow(A,-1,d))%d if d>1 else 0
  g=math.gcd(m,d);assert (s-r)%g==0
  k=((s-r)//g*pow(m//g,-1,d//g))%(d//g) if d//g>1 else 0
  r=(r+m*k)%(m*(d//g));m*=d//g
 return r,m

def parse(l):
 a,b=l.strip().split('] [',1);return ast.literal_eval(a[len('SYMBOLIC '):]+']'),sympify('['+b)

def check(ix,cs):
 syms=set().union(*(c.free_symbols for c in cs))
 if len(syms)!=1:return 'multivariate',None
 T=syms.pop();R=[(c-(2*(k%q)+D[k//q]+1))/(2*q)for c,k in zip(cs,ix)];r,m=congruence(R,T);cs=[expand(c.subs(T,m*T+r))for c in cs];pair={}
 for k,C in zip(ix,cs):
  for L in labels(v[k//q],C):
   n=expand((L-1)/2);a=n.coeff(T);b=n.subs(T,0);assert a.is_Integer and b.is_Integer and int(a)%q==0
   ar=int(a)//q;br,c=divmod(int(b),q);c2=q-1-c
   if c<c2:pair.setdefault(c,[]).append((ar,br,0))
   elif c>c2:pair.setdefault(c2,[]).append((-ar,-br-1,1))
 A=[(None,None)];pairs=sorted(pair.items(),key=lambda z:len(z[1]))
 for c,rows in pairs:
  B=[(l,h)for l,h in cuts(rows,4)if necessary(cells(rows,rep(l,h)))]
  A=intersect(A,B)
  if not A:return 'isolated-cell',c
 _,_,_,mu,P=automaton();C=[]
 for c,rows in pairs:C.extend(cuts(rows,mu+1))
 boundaries=sorted({l for l,h in C if l is not None})
 parts=[(l,None if h is None else h-1)for l,h in zip([None]+boundaries,boundaries+[None])]
 A=intersect(A,parts)
 for l,h in A:
  start=l if l is not None else h-P+1 if h is not None else 0
  stop=min(start+P-1,h)if h is not None else start+P-1
  for z in range(start,stop+1):
   if all(possible(cells(rows,z))for c,rows in pairs):
    return 'nonself-residual',(z,r,m,l,h)
 return 'automaton',None

for line in sys.stdin:
 if not line.startswith('SYMBOLIC '):continue
 ix,cs=parse(line);status,detail=check(ix,cs);ct[status]+=1
 if status.endswith('residual') or status=='multivariate':print(line.strip(),status,detail,flush=True)
print('DONE',ct,file=sys.stderr)
