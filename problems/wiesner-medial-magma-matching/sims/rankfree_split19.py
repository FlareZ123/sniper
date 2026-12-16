#!/usr/bin/env python3
"""Literal all-heavy (19,8) table CNF with rank-free AA regret and split budget.
All auxiliaries are exact except optional truncation of cross-cancellation (safe).
"""
import argparse,hashlib,itertools as it,math,json
A,M,R=11,8,9
C2=lambda n:n*(n-1)//2
class CNF:
 def __init__(self):self.n=0;self.clauses=[];self.cache={};self.T=self.new();self.F=-self.T;self.clauses.append((self.T,))
 def new(self):self.n+=1;return self.n
 def add(self,*l):
  if self.T in l:return
  s=set(l);s.discard(self.F)
  if any(-a in s for a in s):return
  self.clauses.append(tuple(sorted(s,key=lambda a:(abs(a),a))))
 def AND(self,a,b):
  if a==self.T:return b
  if b==self.T:return a
  if a==self.F or b==self.F or a==-b:return self.F
  if a==b:return a
  key=tuple(sorted((a,b)))
  if key in self.cache:return self.cache[key]
  z=self.new();self.add(-z,a);self.add(-z,b);self.add(z,-a,-b);self.cache[key]=z;return z
 def OR(self,a,b):return -self.AND(-a,-b)
 def any(self,L):
  ans=self.F
  for l in L:ans=self.OR(ans,l)
  return ans
 def iff(self,a,b):self.add(-a,b);self.add(a,-b)
 def one(self,L):
  self.add(*L)
  for a,b in it.combinations(L,2):self.add(-a,-b)
 def mono(self,L):
  for a,b in zip(L,L[1:]):self.add(a,-b)
 def u(self,L,k):return self.T if k<=0 else L[k-1] if k<=len(L) else self.F
 def merge(self,L,Q,K):
  L=L[:K];Q=Q[:K]
  if not L:return Q
  if not Q:return L
  # Only transitions between distinct thresholds can be actual exact counts.
  def possible(L):
   return [i for i in range(len(L)+1)if self.u(L,i)!=self.u(L,i+1) and self.u(L,i)!=self.F and self.u(L,i+1)!=self.T]
  I,J=possible(L),possible(Q)
  if not I or not J:self.add();return []
  S=sorted({min(K,i+j)for i in I for j in J});out=[self.T]*S[0]
  for a,b in zip(S,S[1:]):out.extend([self.new()]*(b-a))
  for i in I:
   for j in J:
    s=min(K,i+j)
    if s>=1:self.add(-self.u(L,i),-self.u(Q,j),self.u(out,s))
    if s<K:self.add(self.u(L,i+1),self.u(Q,j+1),-self.u(out,s+1))
  self.mono(out);return out
 def sum(self,groups,K):
  groups=[L[:K] for L in groups if L] if K>0 else []
  if not groups:return []
  while len(groups)>1:
   groups=[self.merge(groups[i],groups[i+1],K) if i+1<len(groups) else groups[i] for i in range(0,len(groups),2)]
  return groups[0]
 def exactly(self,groups,k):
  if k<0:self.add();return
  out=self.sum(groups,k+1);self.add(self.u(out,k));self.add(-self.u(out,k+1))
 def bounded(self,groups,k):
  if k<0:self.add();return
  self.add(-self.u(self.sum(groups,k+1),k+1))
 def write(self,path):
  with open(path,'w') as f:
   f.write(f'p cnf {self.n} {len(self.clauses)}\n');f.writelines(' '.join(map(str,c))+' 0\n' for c in self.clauses)

def encode(s,cross=1,lex='mixed',use_caps=True,defaultcap=True,local_regret=True):
 c=CNF();s=tuple(s)
 assert len(s)==M and all(s[b]>>b&1 and 0<s[b]<256 for b in range(M)) and all((a&b).bit_count()<=1 for a,b in it.combinations(s,2))
 e=[b.bit_count()-1 for b in s];h=[A-v for v in e];M0=sum(C2(x) for x in h);S=321-M0
 if S<0:c.add();return c,{},{}
 # Physical AA unordered cells and mixed cells, all literal.
 V={};X={}
 for x in range(A):
  for y in range(x,A):
   L=[c.new()for z in range(M)];c.one(L)
   for z,v in enumerate(L):V[x,y,z]=v
  for b in range(M):
   Z=[z for z in range(M)if s[b]>>z&1];L=[c.new()for z in Z];c.one(L)
   for z,v in zip(Z,L):X[x,b,z]=v
 def aa(x,y,z):return V[min(x,y),max(x,y),z]
 def ab(x,b,z):return X.get((x,b,z),c.F)
 for b in range(M):
  for z in range(M):
   if s[b]>>z&1:c.exactly([[ab(x,b,z)]for x in range(A)],h[b]if z==b else 1)
 # Full histograms, actual AA degrees and mixed histograms (unary).
 D={};U={};H={}
 for x in range(A):
  for z in range(M):
   dcap=6 if z==0 else A
   d=c.sum([[aa(x,y,z)]for y in range(A)],dcap+1);c.add(-c.u(d,dcap+1));D[x,z]=d[:dcap]
   u=c.sum([[ab(x,b,z)]for b in range(M)if s[b]>>z&1],M);U[x,z]=u
   hcap=6 if z==0 else dcap+len(u)
   q=c.merge(D[x,z],u,hcap+1);c.add(-c.u(q,hcap+1));H[x,z]=q[:hcap]
  for b in range(M):
   L=[H[x,z][:((h[b]if z==b else (s[b]>>z&1))+(M if z==0 else 0))]for z in range(M)]
   Q=c.sum(L,R+1);c.add(c.u(Q,1));c.add(-c.u(Q,R+1))
 c.bounded([[c.u(H[x,0],6)]for x in range(A)],1)
 # Symmetry: sort the mixed outputs of each physical row, then d lex if tied.
 def gap(a,b,t):
  return c.any([c.AND(c.u(a,j+t),-c.u(b,j+1))for j in range(len(b)+1)if j+t<=len(a)])
 for x in range(A-1):
  y=x+1;pre=c.T
  if lex=='mixed':
   for b in sorted(range(M),key=lambda b:(-e[b],b)):
    Z=[z for z in range(M)if s[b]>>z&1 and z!=b]+[b]
    for i,z in enumerate(Z):
     for w in Z[:i]:c.add(-pre,-ab(x,b,z),-ab(y,b,w))
    eq=c.any([c.AND(ab(x,b,z),ab(y,b,z))for z in Z]);pre=c.AND(pre,eq)
  if lex!='none':
   T=H if lex=='full' else D
   for z in range(M):
    g1=gap(T[x,z],T[y,z],1);g2=gap(T[y,z],T[x,z],1)
    c.add(-pre,-g2);pre=c.AND(pre,c.AND(-g1,-g2))
 # Full AA-pair overlaps and their deficits. Literal symmetry gives positivity.
 costs=[]
 for x,y in it.combinations(range(A),2):
  Q=c.sum([[c.AND(u,v)for u,v in zip(H[x,z],H[y,z])]for z in range(M)],R+1)
  c.add(c.u(Q,1));c.add(-c.u(Q,R+1));costs.append([-c.u(Q,k)for k in range(R,0,-1)])
 # Rank-free AA regret per color: 2P_z=sum_k(n_zk-3)^2+3*diag_z+28-9*dmax.
 # Nonnegativity is the signed-slot bound for that single symmetric color graph.
 if local_regret:
  for z in range(M):
   dcap=len(D[0,z]);groups=[]
   for k in range(1,dcap+1):
    n=c.sum([[c.u(D[x,z],k)]for x in range(A)],A)
    vals=[]
    for q in range(1,65):
     t=math.isqrt(q-1)+1
     vals.append(c.OR(-c.u(n,4-t),c.u(n,3+t)))
    groups.append(vals)
   for x in range(A):groups.append([aa(x,x,z)]*3)
   base=9*dcap-28
   Q=c.sum(groups,base+2*S+1);c.add(c.u(Q,base));c.add(-c.u(Q,base+2*S+1))
   # 2P_z is even for every symmetric AA graph; these are exact P_z thresholds.
   costs.append([c.u(Q,base+2*k)for k in range(1,S+1)])
 # C, mixed excess, via exact binomial level counts. At level one, h_z is fixed.
 for z in range(M):
  n=c.sum([[c.u(U[x,z],1)]for x in range(A)],A)
  c.add(c.u(n,h[z]))
  costs.append([c.u(n,k)for k in range(h[z]+1,A+1)for _ in range(k-1)])
  for j in range(2,len(U[0,z])+1):
   n=c.sum([[c.u(U[x,z],j)]for x in range(A)],A)
   costs.append([c.u(n,k)for k in range(2,A+1)for _ in range(k-1)])
 # X: opposite-order cancellation. cross=0 omits; cross=1 only first unit;
 # cross>=2 keeps up to that many units; cross=8 is exact for mixed histograms.
 if cross:
  for x,y in it.combinations(range(A),2):
   for z in range(M):
    kmax=min(cross,len(U[x,z]),len(D[x,z]))
    costs.append([c.AND(gap(U[x,z],U[y,z],k),gap(D[y,z],D[x,z],k))for k in range(1,kmax+1)])
    costs.append([c.AND(gap(U[y,z],U[x,z],k),gap(D[x,z],D[y,z],k))for k in range(1,kmax+1)])
 c.bounded(costs,S)
 # Rank-free top-k coordinate cap using actual full histogram level counts.
 if use_caps:
  for z in range(M):
   for k in range(2,A+1):
    base=sum(C2(max(0,k-e[b]))for b in range(M)if b!=z)
    cap=R-(base+C2(k)-1)//C2(k)
    if z==0:cap=min(cap,5)
    if cap>=0:c.bounded([[c.u(H[x,z],cap+1)]for x in range(A)],k-1)
    else:c.add()
 if defaultcap:
  defaults=[-c.any([-ab(x,b,b)for b in range(M)])for x in range(A)]
  c.bounded([[a]for a in defaults],3)
  for z in range(M):
   c.bounded([[c.AND(defaults[x],c.u(D[x,z],1))]for x in range(A)],2)
   c.bounded([[c.AND(defaults[x],c.u(D[x,z],2))]for x in range(A)],1)
 return c,V,X

def main():
 p=argparse.ArgumentParser();p.add_argument('out');p.add_argument('supports',nargs=8,type=int);p.add_argument('--cross',type=int,default=1);p.add_argument('--lex',choices=['mixed','full','none'],default='mixed');p.add_argument('--no-caps',action='store_true');p.add_argument('--no-defaultcap',action='store_true');p.add_argument('--no-regret',action='store_true');args=p.parse_args()
 c,V,X=encode(args.supports,args.cross,args.lex,not args.no_caps,not args.no_defaultcap,not args.no_regret);c.write(args.out)
 print(c.n,len(c.clauses),hashlib.sha256(open(args.out,'rb').read()).hexdigest(),flush=True)
 with open(args.out+'.map','w')as f:json.dump({'masks':args.supports,'aa':[[*k,v]for k,v in V.items()],'mixed':[[*k,v]for k,v in X.items()]},f)
if __name__=='__main__':main()
