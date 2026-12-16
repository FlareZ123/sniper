"""Independent exact finite DP and PL drift-map test of sliding Hall formula.
Python 3 standard library only. All PL arithmetic is Fraction.
"""
from itertools import product
from fractions import Fraction as F
from random import Random
from bisect import bisect_right

def optimum(w,L):
 c=[0]*(L+1)
 for x in w:c=[min(v+x*max(0,1+b-a) for a,v in enumerate(c)) for b in range(L+1)]
 return min(c)

def formula(w,L):return sum(min(w[j-L:j+1]) for j in range(L,len(w)))

def purchase(w,L):
 n=len(w);s=[0]*n
 for j in range(L,n):
  i=min(range(j-L,j+1),key=lambda i:(w[i],-i));s[i]+=1
 a=[min(n,L)]
 for x in s:a.append(a[-1]+x-1)
 assert all(0<=x<=L for x in a) and a[-1]==0
 assert all(s[j]==max(0,1+a[j+1]-a[j]) for j in range(n))
 return sum(x*y for x,y in zip(w,s))

class PL:
 def __init__(self,x,y):
  self.x=tuple(map(F,x));self.y=tuple(map(F,y))
  assert self.x[0]==0 and self.x[-1]==self.y[-1]==1 and all(a<b for a,b in zip(self.x,self.x[1:]))
  assert all(a<=b for a,b in zip(self.y,self.y[1:])) and all(a<b for a,b in zip(self.x[:-1],self.y[:-1]))
  self.m=tuple((d-c)/(b-a) for a,b,c,d in zip(self.x,self.x[1:],self.y,self.y[1:]))
  self.c=tuple(y-m*x for x,y,m in zip(self.x,self.y,self.m))
 def branch(self,u):return min(len(self.m)-1,bisect_right(self.x,u)-1)
 def __call__(self,u):i=self.branch(u);return self.m[i]*u+self.c[i]
 def compose(self,seg):
  out=[]
  for lo,hi,m,c in seg:
   if not m:out.append((lo,hi,F(0),self(c)));continue
   cuts=[lo]+[(z-c)/m for z in self.x[1:-1] if lo<(z-c)/m<hi]+[hi]
   for a,b in zip(cuts,cuts[1:]):
    i=self.branch(m*(a+b)/2+c);out.append((a,b,self.m[i]*m,self.m[i]*c+self.c[i]))
  return out
 def entry(self):
  t=F(0);j=0
  while t<self.x[-2]:t=self(t);j+=1
  return j
 def iters(self,n):
  seq=[[(F(0),self.y[0],F(1),F(0))]];t=[F(0)]
  for _ in range(n):seq.append(self.compose(seq[-1]));t.append(self(t[-1]))
  return seq,t

def integrate_windows(seqs,fun):
 if not seqs:return F(0)
 cuts=sorted({x for seg in seqs for a,b,_,_ in seg for x in (a,b)})
 return sum((b-a)*fun([next(m for lo,hi,m,c in seg if lo<=(a+b)/2<hi) for seg in seqs]) for a,b in zip(cuts,cuts[1:]))

def exact_pl(T,L):
 N=max(L+1,T.entry()+L);seq,t=T.iters(N)
 return sum(integrate_windows(seq[j-L:j+1],min) for j in range(L+1,N))+1-t[N]

def independent_pl(T,L):
 M=max(L+1,T.entry()+L)+4;seq,t=T.iters(M+1)
 return integrate_windows(seq[1:M+1],lambda w:optimum(w,L))+1-t[M+1]

def check():
 ncases=0
 for n in range(1,7):
  for w in product(range(4),repeat=n):
   for L in range(n+2):
    assert optimum(w,L)==formula(w,L)==purchase(w,L);ncases+=1
 rng=Random(20261208)
 for _ in range(1000):
  n=rng.randrange(1,40);L=rng.randrange(20);w=[F(rng.randrange(40),rng.randrange(1,20)) for j in range(n)]
  assert optimum(w,L)==formula(w,L)==purchase(w,L);ncases+=1
 T=PL([0,F(1,5),F(3,10),F(3,5),1],[F(1,5),F(3,10),F(3,5),F(4,5),1])
 assert exact_pl(T,0)==F(4,5) and exact_pl(T,1)==F(1,2) and exact_pl(T,2)==F(3,10)
 plcases=0
 for _ in range(200):
  n=rng.randrange(2,7);x=[F(i,n) for i in range(n+1)];raw=[];prev=0
  for i in range(n):
   prev=rng.randrange(max(prev,i*12+1),12*n+1);raw.append(F(prev,12*n))
  T=PL(x,raw+[1]);L=rng.randrange(5)
  assert exact_pl(T,L)==independent_pl(T,L);plcases+=1
 print('PASS arbitrary finite weights='+str(ncases)+' exact PL maps='+str(plcases)+' explicit H1=1/2')

if __name__=='__main__':check()
