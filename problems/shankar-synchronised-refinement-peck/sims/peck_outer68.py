"""Exact compatible prefix code and literal saturated-chain construction.
The labels are indexed (all labelings of a fixed kernel have equal status).
"""
from itertools import product
from collections import defaultdict
from math import prod
TABLE='''00:1,3 01:1,2 11:3,3 12:2,1 13:2,3 20:1,1 22:3,1 23:2,2 33:3,2
020:3,1 022:4,1 030:1,3 031:3,4 032:2,3 033:2,2 102:2,1 212:3,3 213:2,4 300:1,4 301:4,2 303:3,2 310:1,1 321:1,2 322:4,4 323:4,3
0213:4,2 0232:2,4 0233:2,2 1000:5,4 1010:4,1 1011:5,2 1030:1,1 1031:3,3 2100:4,5 2101:1,4 2102:3,1 2103:3,2 2110:5,3 2111:4,4 2112:2,1 2113:3,4 3022:5,5 3111:4,3 3113:3,5 3121:1,2 3122:2,5 3123:2,3 3131:1,3 3132:5,1 3200:1,5
02100:6,1 02110:5,4 02111:1,2 02112:4,1 02113:4,5 02121:5,2 02122:4,4 02303:4,2 02310:1,1 10011:5,3 10022:6,4 10023:6,2 10030:5,1 10032:2,4 10033:2,6 10123:6,3 10131:3,3 10321:1,3 10330:3,4 30200:1,5 30202:5,6 31100:4,6 31101:6,5 31102:3,1 31103:2,3 31200:1,6 31302:3,6 31303:2,2 31333:3,2 32011:6,6 32012:2,5 32020:5,5 32022:2,1 32023:4,3 32030:1,4 32032:3,5'''
def compatible(p,a):
 c=[(0,0),(1,1)]+[(x//2,x%2) for x in p]
 return all(c[a[r]-1][r]==c[-1][r] for r in range(2))
def prefix_code(maxlen):
 codes={tuple(map(int,p)):tuple(map(int,a.split(','))) for p,a in (x.split(':') for x in TABLE.split())}
 assert len(codes)==sum((t+1)**2 for t in range(2,6))
 assert all(compatible(p,a) for p,a in codes.items())
 assert all(not(p!=q and q[:len(p)]==p) for p in codes for q in codes)
 for t in range(2,6):assert {a for p,a in codes.items() if len(p)==t}==set(product(range(1,t+2),repeat=2))
 for t in range(6,maxlen+1):
  avail=[p for p in product(range(4),repeat=t-1) if not any(p[:len(q)]==q for q in codes)]
  assert len(avail)>=(t+1)**2
  for p,a in zip(avail,product(range(1,t+2),repeat=2)):
   c=[(0,0),(1,1)]+[(x//2,x%2) for x in p]
   b=2*c[a[0]-1][0]+c[a[1]-1][1]
   q=p+(b,);assert compatible(q,a);codes[q]=a
 return {(len(p)+2,a):p for p,a in codes.items() if len(p)<=maxlen}
def binary_code(i,a):
 return tuple(int(a!=1 and (j==i or j==a)) for j in range(3,i+1))
def states_low(n,e,m):
 coord=list(product(range(m-1),product(range(2),repeat=n-m)))
 for s in product(coord,repeat=e):yield m,s
def states_up(n,e,i):
 coord=list(product(range(1,i),product(range(2),repeat=n-i)))
 for s in product(coord,repeat=e):yield i,s
def encode(n,e,u,code):
 i,S=u;pre=code[i,(S[0][0],S[1][0])];out=[]
 for r,(a,tail) in enumerate(S):
  bits=tuple((x//2 if r==0 else x%2) for x in pre) if r<2 else binary_code(i,a)
  out.append((0,bits+tail))
 return 2,tuple(out)
def canonical(s):
 m,S=s
 if m==2:return 3,tuple((bits[0]+1,bits[1:]) for _,bits in S)
 assert m==3
 return 2,tuple((1,(a,)+bits) for a,bits in S)
def kernel(m,bits,n):
 return tuple([1]*(m-1)+[m]+[m if b else 1 for b in bits])
def labelcount(M):return prod(m-j for j,m in enumerate(M))
def refine(p,q):return all(p[j-1]==p[q[j-1]-1] for j in range(1,len(p)+1))
def chain_check(n,e):
 assert n>=4 and e>=2
 code=prefix_code(n-2);chosen={}
 for i in range(4,n+1):
  for u in states_up(n,e,i):
   s=encode(n,e,u,code);assert s not in chosen;chosen[s]=u
 leftovers=iter(sorted(canonical(s) for s in chosen))
 pairs=[]
 for m in range(2,n+1):
  for s in states_low(n,e,m):
   u=chosen.get(s,canonical(s)) if m<=3 else next(leftovers)
   pairs.append((s,u))
 assert next(leftovers,None) is None
 assert len(set(u for s,u in pairs))==len(pairs)==sum(((m-1)*2**(n-m))**e for m in range(2,n+1))
 counts=[defaultdict(int) for _ in range(n+1)]
 for (m,S),(i,U) in pairs:
  ks=tuple(kernel(m,bits,n) for a,bits in S)
  assert all(k[i-1]==k[a-1] for k,(a,bits) in zip(ks,U))
  M={1,m};r=2
  for j in range(n,1,-1):
   if j in (m,i):continue
   old=ks;new=[]
   for k,(a,bits) in zip(ks,U):
    z=list(k);z[j-1]=j
    if a==j:z[i-1]=j
    new.append(tuple(z))
   ks=tuple(new);M.add(j);r+=1
   assert all(refine(p,q) and set(q)==M for p,q in zip(old,ks))
   if r<n-1:
    key=tuple(ks);counts[r][key]+=1
    assert counts[r][key]<=labelcount(sorted(M))**e
   else:assert all(k[i-1]==a and all(k[j-1]==j for j in range(1,n+1) if j!=i) for k,(a,bits) in zip(ks,U))
 assert all(sum(counts[r].values())==len(pairs) for r in range(3,n-1))
 print('PASS n',n,'ell',e,'chains',len(pairs),'intermediate_cells',sum(len(c) for c in counts),'prefix_words',len(code))
if __name__=='__main__':
 for n in range(4,10):chain_check(n,2)
 for n in range(4,7):chain_check(n,3)
