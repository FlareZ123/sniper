from math import isqrt
from collections import defaultdict, Counter
from itertools import permutations,product,combinations
from functools import lru_cache
from verify_four_vertex import edge, signed, check_anti

class Field:
 def __init__(self,p,d=1):
  self.p=p;self.d=d;self.q=p**d
  self.mod=None
  if d>1:
   for tail in product(range(p),repeat=d):
    if tail[0]==0:continue
    f=tail+(1,)
    if self.irreducible(f):self.mod=f;break
   assert self.mod
  self.ch=[0]+[-1]*(self.q-1)
  for x in range(1,self.q):self.ch[self.mul(x,x)]=1
  assert self.ch.count(1)==(self.q-1)//2
  self.reps=[x for x in range(1,self.q) if self.ch[x]==1]
 def irreducible(self,f):
  p,d=self.p,self.d
  for k in range(1,d//2+1):
   for a in product(range(p),repeat=k):
    g=a+(1,);r=list(f)
    for i in range(d,k-1,-1):
     t=r[i]
     for j in range(k+1):r[i-k+j]=(r[i-k+j]-t*g[j])%p
    if not any(r[:k]):return False
  return True
 @lru_cache(None)
 def digits(self,x):return tuple((x//self.p**i)%self.p for i in range(self.d))
 def enc(self,x):return sum((a%self.p)*self.p**i for i,a in enumerate(x))
 def add(self,x,y):
  if self.d==1:return (x+y)%self.p
  return self.enc(a+b for a,b in zip(self.digits(x),self.digits(y)))
 def neg(self,x):
  if self.d==1:return -x%self.p
  return self.enc(-a for a in self.digits(x))
 def sub(self,x,y):
  if self.d==1:return (x-y)%self.p
  return self.add(x,self.neg(y))
 def mul(self,x,y):
  if self.d==1:return x*y%self.p
  a,b=self.digits(x),self.digits(y);f=[0]*(2*self.d-1)
  for i,j in product(range(self.d),repeat=2):f[i+j]+=a[i]*b[j]
  for i in range(2*self.d-2,self.d-1,-1):
   t=f[i]%self.p
   for j in range(self.d+1):f[i-self.d+j]-=t*self.mod[j]
  return self.enc(f[:self.d])
 def chi(self,x):return self.ch[x]
 def cat(self,x,k):
  s,t=self.ch[self.sub(x,k)],self.ch[self.add(x,k)]
  assert self.ch[x]==1 and x!=k and s*t!=0
  return (s,t) # same as category because reps are squares

def repair(F):
 q=F.q;R=F.reps
 C=defaultdict(list)
 for x in R:
  if x!=1:C[F.cat(x,1)].append(x)
 odd=[c for c in C if len(C[c])%2];even=[c for c in C if len(C[c])%2==0]
 if not odd:return 'no repair'
 assert len(odd) in (2,4)
 # Try all relevant multisets of four residual nodes, then colored pairs.
 cases=[odd] if len(odd)==4 else [odd+[c,c] for c in even if len(C[c])>=2]
 cases=[tuple(t) for case in cases for t in sorted(set(permutations(case)))]
 @lru_cache(None)
 def bins(k):
  d=defaultdict(list)
  for x in R:
   if x not in (1,k):d[(F.cat(x,1),F.cat(x,k))].append(x)
  return d
 def pairs(k,l,a,b):
  for c in C:
   for x in bins(k).get((a,c),[]):
    if x==l:continue
    for y in bins(k).get((b,c),[]):
     if y!=l and y!=x:yield x,y
 for color,ls in sorted(C.items(),key=lambda z:-len(z[1])):
  for k,l in combinations(ls,2):
   for a,b,c,d in cases:
    for A,B in pairs(k,l,a,b):
     for C0,D in pairs(l,k,c,d):
      if len({A,B,C0,D})==4:
       return (k,l,A,B,C0,D)
 return None

def layout(F,witness):
 """Produce slots and exactly the selected near-perfect matching for label 0."""
 q=F.q;m=(q-1)//2;R=F.reps
 assert F.ch[F.neg(1)]==-1 and len(R)==m and 1 in R
 C=defaultdict(list)
 for x in R:
  if x!=1:C[F.cat(x,1)].append(x)
 chi2=F.ch[F.add(1,1)]
 assert chi2 in (-1,1)
 # With square representatives, same-plus=(1,1), same-minus=(-1,-1),
 # and unequal-plus=( -1,1 ) have the character-sum counts in the proof.
 if q%8==3:
  assert all(len(C[c])==(q-3)//8 for c in product((-1,1),repeat=2))
  assert chi2==-1
 else:
  r=(q-7)//8;assert chi2==1
  assert len(C[1,1])==r and len(C[-1,-1])==r+1
  assert len(C[-1,1])==r and len(C[1,-1])==r+1
 slots={0:1};selected=set()
 if witness=='no repair':
  assert all(len(v)%2==0 for v in C.values())
  skip=set();start=1
 else:
  k,l,A,B,C0,D=witness
  skip={k,l,A,B,C0,D};assert len(skip)==6 and 1 not in skip and skip<=set(R)
  assert F.cat(k,1)==F.cat(l,1)
  assert F.cat(A,k)==F.cat(B,k) and F.cat(C0,l)==F.cat(D,l)
  slots.update({1:A,m-1:C0,3:B,m-3:D,2:k,m-2:l})
  assert len(slots)==7
  selected.update((edge(A,B),edge(C0,D),edge(k,l)))
  start=4
 remaining=[]
 for cat,ls in sorted(C.items()):
  ls=[x for x in ls if x not in skip]
  assert len(ls)%2==0
  remaining.extend(zip(ls[::2],ls[1::2]))
 assert len(remaining)==(m+1)//2-start
 for i,(a,b) in enumerate(remaining,start):
  slots[i]=a;slots[m-i]=b;selected.add(edge(a,b))
 assert set(slots)==set(range(m)) and set(slots.values())==set(R)
 inv={x:i for i,x in slots.items()}
 seen=Counter(v for e in selected for v in e)
 assert set(seen)==set(R)-{1} and set(seen.values())<={1}
 for x,y in selected:
  color=slots[(inv[x]+inv[y])*((m+1)//2)%m]
  assert color not in (x,y) and F.cat(x,color)==F.cat(y,color)
 return slots,selected


def full_check(F,slots,selected):
 q=F.q;m=(q-1)//2;h=m+1
 groups={0:[edge(1,F.neg(1)),[]]}
 edge_factors=set()
 for c,k in slots.items():
  nk=F.neg(k)
  groups[k]=[edge(0,nk),[]];groups[nk]=[edge(0,k),[]]
  for t in range(1,(m+1)//2):
   x,y=slots[(c-t)%m],slots[(c+t)%m]
   e=edge(x,y);assert e not in edge_factors;edge_factors.add(e)
   special=e in selected
   if special:
    assert F.cat(x,k)==F.cat(y,k)
    B=lambda v:2*F.chi(v)-F.chi(F.sub(v,k))-F.chi(F.add(v,k))
    if B(x)!=B(y):y=F.neg(y)
    assert B(x)==B(y)
   nx,ny=F.neg(x),F.neg(y);V=(x,nx,y,ny)
   M0=((x,nx),(y,ny));M1=((x,y),(nx,ny));M2=((x,ny),(nx,y))
   plans=[(0,M0,M2),(k,M1,M0),(nk,M2,M1)] if special else [(k,M1,M2),(nk,M2,M1)]
   for label,M,N in plans:
    P,Q=signed(*M,1),signed(*N,-1);check_anti(P,Q,V)
    groups[label][1].append((P,Q))
 assert len(edge_factors)==m*(m-1)//2 and set(groups)==set(range(q))
 support=defaultdict(list)
 for k,(path,blocks) in groups.items():
  assert len(blocks)==(h-2)//2
  used={k,*path};assert len(used)==3;support[path].append((k,-1,0,1))
  for i,(P,Q) in enumerate(blocks):
   verts={v for e in P for v in e};assert len(verts)==4 and used.isdisjoint(verts);used|=verts
   for j,R in enumerate((P,Q)):
    for e,s in R.items():support[e].append((k,i,j,s))
  assert len(used)==q
 assert len(support)==q*(q-1)//2
 shared=defaultdict(list)
 for e,ls in support.items():
  if len(ls)==1:assert ls[0][1]==-1
  else:
   assert len(ls)==2
   a,b=sorted(ls);k,i,j,s=a;l,I,J,t=b
   assert k!=l and i>=0 and I>=0 and all(v not in (k,l) for v in e)
   diff=sum(F.chi(F.sub(v,k))-F.chi(F.sub(v,l)) for v in e)
   shared[(k,i,j,l,I,J)].append((diff,s*t))
 assert all(len(v)==2 and v[0][0]==v[1][0] and v[0][1]==-v[1][1] for v in shared.values())
 return len(groups)*h


def main():
 # Analytic threshold: sqrt(q)>=54, (q-49sqrt(q)-80)/32>=190/32>5.
 assert 54*54==2916 and 54*(54-49)-80>5*32
 N=2916;out=[];full=[]
 for p in range(3,N,4):
  if any(p%d==0 for d in range(2,isqrt(p)+1)):continue
  q=p;d=1
  while q<N:
   F=Field(p,d)
   if q in (7,11):
    out.append((q,'external/small'));q*=p*p;d+=2;continue
   res=repair(F);assert res is not None,(q,'missing witness')
   slots,selected=layout(F,res)
   print(q,'p,d',p,d,'mod',F.mod,'witness',res,flush=True)
   out.append((q,res))
   if q in (3,19,23,27,31,43,59,83,107,243,343):
    full.append((q,full_check(F,slots,selected)))
   q*=p*p;d+=2
 assert len(out)==218 and len({q for q,_ in out})==218
 stats=Counter('even categories' if r=='no repair' else 'small separate' if r=='external/small' else 'repair' for q,r in out)
 assert stats=={'even categories':56,'repair':160,'small separate':2}
 print('PASS all finite witnesses/layouts:',dict(stats))
 print('PASS full exact edge/phase structure:',full)
if __name__=='__main__':main()
