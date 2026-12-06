# Independent literal finite-field verification of the extremal pair.
from collections import Counter
from itertools import combinations
F=2071; Q=2048; N=2047
A0=[1,258,740,104,1808]
B0=[1,274,2004,904,608]
def mul(a,b):
 c=0
 while b:
  if b&1:c^=a
  b>>=1; a<<=1
  if a&Q:a^=F
 return c
def powf(a,e):
 r=1
 while e:
  if e&1:r=mul(r,a)
  a=mul(a,a);e>>=1
 return r
def inv(a):return powf(a,Q-2)
def span(b):
 s=[0]
 for a in b:s+=[a^x for x in s]
 assert len(s)==len(set(s));return set(s)
def ratios(s):
 s=s-{0}
 return {mul(a,inv(b)) for a in s for b in s}
def jinvariant(a):
 z=mul(a,a^1);return mul(powf(z^1,3),inv(mul(z,z)))
def multiplicities(s):
 c=Counter()
 for a,b in combinations(sorted(s-{0}),2):
  if b < a^b: c[jinvariant(mul(a,inv(b)))]+=1
 return c
A=span(A0);B=span(B0);R=ratios(A)&ratios(B);print('A',sorted(A));print('B',sorted(B)); print('ratio sizes',len(ratios(A)),len(ratios(B)),'nontrivial overlap',len(R)-1,sorted(R-{1}));assert len(R)==55
ma,mb=multiplicities(A),multiplicities(B);print('shared orbit weights',[(j,ma[j],mb[j]) for j in sorted(ma.keys()&mb.keys())]);assert sum(ma.values())==sum(mb.values())==155
prod=Counter(mul(a,b) for a in A-{0} for b in B-{0});print('unique products',len(prod),'fiber histogram',Counter(prod.values()),'collision pairs',sum(n*(n-1)//2 for n in prod.values()),'weighted classes',sum(ma[j]*mb[j] for j in ma.keys()&mb.keys()))
# Recover power-progression generators and scalar factors, with a cheap necessary
# membership test 1,x,... after normalizing a chosen a0.
for s in (A,B):
 gen=[]
 for u in sorted(s-{0}):
  v={mul(a,inv(u)) for a in s}
  for x in sorted(v-{0,1}):
   p=[powf(x,i) for i in range(5)]
   if all(a in v for a in p) and span(p)==v:gen.append((u,x))
 print('power presentations',len(gen),gen)
# Positive-degree witnesses in the frozen A39 proof, direct polynomial multiplication.
def pmul(a,b):
 c=0
 while b:
  if b&1:c^=a
  a<<=1;b>>=1
 return c
C=span([1,2,4,8,16])-{0};D=span([1,32,74,406,642])-{0}
P={pmul(a,b) for a in C for b in D};print('polynomial positive certificate',len(P),'max degree',max(P).bit_length()-1);assert len(P)==961 and max(P)<1<<14

def mod(a,f):
 while a.bit_length()>=f.bit_length():a^=f<<(a.bit_length()-f.bit_length())
 return a
f13=(1<<13)|16|8|2|1
assert all(mod(f13,d) for k in range(1,7) for d in range(1<<k,1<<(k+1)))
D=span([1,884,5447,3754,4291])-{0};P={mod(pmul(a,b),f13) for a in C for b in D};print('positive degree-13 certificate',len(P));assert len(P)==961
# The weighted extremizer is different from the ratio-support extremizer.
W=span([1,1058,580,808,592]); Z=span([1,1218,516,1144,1792]);
mw,mz=multiplicities(W),multiplicities(Z)
wp=Counter(mul(a,b) for a in W-{0} for b in Z-{0}); wcol=sum(n*(n-1)//2 for n in wp.values()); score=sum(mw[j]*mz[j] for j in mw.keys()&mz.keys())
print('weighted witness: ratio sizes',len(ratios(W)),len(ratios(Z)),'nontrivial overlap',len(ratios(W)&ratios(Z))-1,'weights',score,'distinct products',len(wp),'histogram',Counter(wp.values()),'collisions',wcol)
assert score==26 and wcol==78
