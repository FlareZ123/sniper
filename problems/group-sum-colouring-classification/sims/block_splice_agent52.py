#!/usr/bin/env python3
"""Exact standard-library certificate for rounded-capacity detection."""
from math import factorial,prod,ceil
from functools import lru_cache
from itertools import product
from math import gcd,isqrt

def canon(xs):
 seen={}
 return tuple(seen.setdefault(x,len(seen)) for x in xs)

def partitions(n):
 if n==0:yield ();return
 for a in partitions(n-1):
  for v in range(max(a,default=-1)+2):yield a+(v,)


@lru_cache(None)
def sys_marked(s):
 d=s-1;systems=[]
 for anchor in partitions(d):
  start=anchor+anchor;out=[start];ix={start:0};trans=[]
  for S in out:
   C=max(S)+1;row=[]
   for v in range(C+1):
    T=canon(S[:d]+S[d+1:]+(v,))
    if T not in ix:ix[T]=len(out);out.append(T)
    W=S[d:]+(v,);r=len(set(W));minus=tuple(len(set(W[:b]+W[b+1:])) for b in range(s))
    row.append((ix[T],r,minus,1 if v<C else -C))
   trans.append(row)
  closure=[]
  for S in out:
   seq=S[d:]+S[:d]
   W=[seq[i:i+s] for i in range(d)]
   closure.append([(len(set(w)),tuple(len(set(w[:b]+w[b+1:])) for b in range(s))) for w in W])
  systems.append((anchor,trans,closure))
 return systems

@lru_cache(None)
def cwin(s,x,j,mark=None):
 y=x+j;l=[(i+1)*y//x-i*y//x for i in range(x)];d=s-1;ans=0
 # mark=(window, offset), delete one edge from one clone
 def weight(i,r,minus):
  if mark is not None and mark[0]==i:return (-r)**(l[i]-1)*(-minus[mark[1]])
  return (-r)**l[i]
 for anchor,trans,closure in sys_marked(s):
  row=[1]+[0]*(len(trans)-1)
  for i in range(x-d):
   new=[0]*len(row)
   for n,a in enumerate(row):
    if a:
     for m,r,minus,mul in trans[n]:new[m]+=a*mul*weight(i,r,minus)
   row=new
  r=max(anchor)+1
  ans+=(-1)**(r-1)*factorial(r-1)*sum(v*prod(weight(x-d+i,r0,minus) for i,(r0,minus) in enumerate(C)) for v,C in zip(row,closure))
 return abs(ans)

def coeff_complete(s,D,deletions=()):
 adj=[set(range(s)) for _ in range(D)]
 for u,v in deletions:adj[v].remove(u)
 ans=0
 for a in partitions(s):
  r=max(a)+1;ans+=(-1)**(r-1)*factorial(r-1)*prod(-len({a[u] for u in S}) for S in adj)
 return abs(ans)

def block(s,D,p):
 c=coeff_complete(s,D);d=coeff_complete(s,D,((0,0),))
 if d%p:return (1,c,d)
 assert c%p,('need voltage',s,D,p)
 for f in [(1,0),(0,1),(1,1)]:
  d2=coeff_complete(s,D,((0,0),f))
  if d2%p:return (2,d*d+2*c*d,d2*(d+c)+d*d)
 raise RuntimeError('no double deletion')

@lru_cache(None)
def residual(s,D,a0,r):
 d=D-s;b0=a0*d;b=b0+r;u=a0*s+(s*r+d-1)//d
 c=cwin(s,u,b)
 ds=tuple(sorted({cwin(s,u,b,(i,z)) for i in range(u) for z in range(s)},reverse=True))
 assert ds[0]>0 and 2*ds[0]>=c
 return b,u,c,ds


def data(s,D,a0,cA,dA,r):
 b,u,cB,ds=residual(s,D,a0,r);b0=a0*(D-s)
 return [(b*(cA+dA)*dB-b0*dA*cB,(cA+dA)*dB,dB,cB) for dB in ds if dB]


def vp(n,p):
 if n==0:return float('inf')
 v=0
 while n%p==0:v+=1;n//=p
 return v

PRIMES = {7: [2, 3, 5, 7, 53, 401, 644717, 18031459, 2518240727], 8: [3, 5, 7, 11, 17, 23, 53, 59, 283, 60013, 292183, 836191, 1913963, 4308737, 10290277], 9: [2, 3, 5, 7, 23, 41, 1009, 4993, 43159, 183047, 66631051, 1588782887, 250898330077, 325510883899], 10: [3, 7, 13, 71, 229, 239, 433, 719, 2953, 19289, 25391, 53629, 267419, 868787, 916633, 4379737, 881775569, 243844958603, 2548203731113], 11: [2, 5, 7, 11, 13, 17, 19, 101, 3001, 16931, 49297, 217163, 375773, 462739, 552301, 728687, 7459399, 200216069, 38843630213, 687766996859, 4948101286622393], 12: [3, 5, 7, 11, 19, 23, 29, 43, 53, 89, 127, 349, 673, 1583, 2069, 2297, 5273, 33469, 35603, 172093, 404357, 5374903, 8452351, 41568481, 4683481939, 23904859571, 278591073701, 716643386143, 24217576018613], 13: [2, 3, 5, 7, 13, 23, 53, 173, 541, 569, 661, 733, 739, 5519, 5689, 19861, 79903, 317483, 21949097, 406620971, 12280027751, 56232127181, 98246556319, 3097791375937, 7585883021363, 414081553222730669, 762222942175689193], 14: [3, 5, 7, 11, 17, 19, 29, 107, 131, 193, 331, 421, 599, 709, 37619, 76829, 3601079, 41390693, 49253689, 116288593, 191302607, 236683081, 525801869, 111623229997, 123903927167, 151021613731, 1593952409808943, 4684150672977961, 9678400815695309, 990589583450847559]}
CERTS = {18031459: [2, [2, 3, 17, 176779]], 2518240727: [5, [2, 1259120363]], 1259120363: [2, [2, 199, 3163619]], 3163619: [2, [2, 71, 22279]], 1913963: [2, [2, 17, 41, 1373]], 4308737: [3, [2, 2, 2, 2, 2, 2, 2, 2, 16831]], 10290277: [6, [2, 2, 3, 3, 285841]], 66631051: [7, [2, 3, 3, 5, 5, 263, 563]], 1588782887: [5, [2, 37, 181, 118619]], 250898330077: [5, [2, 2, 3, 37, 15583, 36263]], 325510883899: [2, [2, 3, 23, 2358774521]], 2358774521: [6, [2, 2, 2, 5, 58969363]], 58969363: [2, [2, 3, 17, 578131]], 4379737: [7, [2, 2, 2, 3, 182489]], 881775569: [3, [2, 2, 2, 2, 1361, 40493]], 243844958603: [2, [2, 7, 7193, 2421451]], 2421451: [7, [2, 3, 3, 5, 5, 5381]], 2548203731113: [5, [2, 2, 2, 3, 13, 19, 101, 4256029]], 4256029: [10, [2, 2, 3, 3, 7, 16889]], 7459399: [3, [2, 3, 3, 3, 107, 1291]], 200216069: [3, [2, 2, 13, 149, 25841]], 38843630213: [2, [2, 2, 97, 127, 788287]], 687766996859: [2, [2, 109, 3154894481]], 3154894481: [3, [2, 2, 2, 2, 5, 39436181]], 39436181: [2, [2, 2, 5, 7, 7, 40241]], 4948101286622393: [3, [2, 2, 2, 269209, 2297518511]], 2297518511: [7, [2, 5, 7, 32821693]], 32821693: [2, [2, 2, 3, 67, 40823]], 5374903: [3, [2, 3, 13, 68909]], 8452351: [3, [2, 3, 3, 3, 3, 5, 5, 2087]], 41568481: [13, [2, 2, 2, 2, 2, 3, 3, 5, 28867]], 4683481939: [2, [2, 3, 3, 3, 677, 128111]], 23904859571: [2, [2, 5, 17, 140616821]], 140616821: [2, [2, 2, 5, 7030841]], 7030841: [3, [2, 2, 2, 5, 137, 1283]], 278591073701: [2, [2, 2, 5, 5, 1249, 2230513]], 2230513: [5, [2, 2, 2, 2, 3, 31, 1499]], 716643386143: [10, [2, 3, 37, 89, 197, 184117]], 24217576018613: [3, [2, 2, 29, 283, 737710979]], 737710979: [2, [2, 368855489]], 368855489: [3, [2, 2, 2, 2, 2, 2, 593, 9719]], 21949097: [5, [2, 2, 2, 13, 211049]], 406620971: [7, [2, 5, 7, 47, 123593]], 12280027751: [17, [2, 5, 5, 5, 19, 23, 112403]], 56232127181: [3, [2, 2, 5, 87701, 32059]], 98246556319: [3, [2, 3, 463, 911, 38821]], 3097791375937: [5, [2, 2, 2, 2, 2, 2, 3, 277, 58246679]], 58246679: [14, [2, 7, 173, 24049]], 7585883021363: [2, [2, 3792941510681]], 3792941510681: [6, [2, 2, 2, 5, 7, 9829, 1378189]], 1378189: [13, [2, 2, 3, 3, 3, 7, 1823]], 414081553222730669: [2, [2, 2, 11, 1276027, 7375192211]], 1276027: [3, [2, 3, 212671]], 7375192211: [2, [2, 5, 53, 107, 130051]], 762222942175689193: [5, [2, 2, 2, 3, 11, 2887208114301853]], 2887208114301853: [2, [2, 2, 3, 11, 1692191, 12925721]], 1692191: [7, [2, 5, 169219]], 12925721: [3, [2, 2, 2, 5, 59, 5477]], 3601079: [11, [2, 13, 43, 3221]], 41390693: [2, [2, 2, 7, 7, 211177]], 49253689: [23, [2, 2, 2, 3, 3, 11, 62189]], 116288593: [13, [2, 2, 2, 2, 3, 7, 346097]], 191302607: [5, [2, 11, 8695573]], 8695573: [2, [2, 2, 3, 724631]], 236683081: [7, [2, 2, 2, 3, 3, 3, 5, 37, 5923]], 525801869: [2, [2, 2, 131450467]], 131450467: [2, [2, 3, 7, 59, 53047]], 111623229997: [2, [2, 2, 3, 163, 57067091]], 57067091: [2, [2, 5, 5706709]], 5706709: [2, [2, 2, 3, 7, 41, 1657]], 123903927167: [5, [2, 61951963583]], 61951963583: [5, [2, 23, 41, 2917, 11261]], 151021613731: [3, [2, 3, 5, 13, 53, 7306319]], 7306319: [11, [2, 23, 29, 5477]], 1593952409808943: [5, [2, 3, 10596811, 25069687]], 10596811: [7, [2, 3, 5, 7, 50461]], 25069687: [5, [2, 3, 263, 15887]], 4684150672977961: [7, [2, 2, 2, 3, 3, 5, 29, 151, 2971347259]], 2971347259: [3, [2, 3, 11, 45020413]], 45020413: [2, [2, 2, 3, 3, 29, 29, 1487]], 9678400815695309: [2, [2, 2, 797, 3035884822991]], 3035884822991: [11, [2, 5, 79, 3842892181]], 3842892181: [2, [2, 2, 3, 3, 3, 5, 373, 19079]], 990589583450847559: [7, [2, 3, 19, 9343, 930041989829]], 930041989829: [2, [2, 2, 7, 7, 19, 769, 324763]]}

@lru_cache(None)
def prove_prime(n):
 assert n>=2
 if n<=10**6:
  assert all(n%d for d in range(2,isqrt(n)+1)),n
  return True
 a,qs=CERTS[n]
 assert prod(qs)==n-1 and all(prove_prime(q) for q in set(qs))
 assert pow(a,n-1,n)==1 and all(gcd(pow(a,(n-1)//q,n)-1,n)==1 for q in set(qs)),n
 return True

def smooth(n,P):
 assert n>0
 for p in P:
  while n%p==0:n//=p
 assert n==1,n

def literal_mark(s,x,j,mark):
 y=x+j;l=[(i+1)*y//x-i*y//x for i in range(x)];ans=0
 for a in partitions(x):
  r=max(a)+1;w=1
  for i in range(x):
   W=[a[(i+b)%x] for b in range(s)];rr=len(set(W));w*=(-rr)**l[i]
   if mark and i==mark[0]:w=w//(-rr)*(-len(set(W[:mark[1]]+W[mark[1]+1:])))
  ans+=(-1)**(r-1)*factorial(r-1)*w
 return abs(ans)

if __name__=='__main__':
 count=0
 for s in (2,3,4):
  for x in range(s,8):
   for j in (3,5):
    for mark in [None,(0,0),(x-1,s-1),(x//2,1)]:
     assert cwin(s,x,j,mark)==literal_mark(s,x,j,mark);count+=1
 print('PASS marked coefficient direct partition comparisons',count,flush=True)
 P=set(p for ps in PRIMES.values() for p in ps)
 assert all(prove_prime(p) for p in P)
 assert len(P)==126 and len(CERTS)==85
 print('PASS exact candidate-prime certificates',len(P),'recursive witnesses',len(CERTS),flush=True)
 total=[0,0,0,0]
 for D in range(7,15):
  s=3;d=D-s;A=(1,coeff_complete(s,D),coeff_complete(s,D,((0,0),)))
  cA,dA=A[1:];assert gcd(cA,dA)==1
  assert cA==abs(1-3*2**D+2*3**D) and dA==abs(1-5*2**(D-1)+4*3**(D-1))
  smooth(d,PRIMES[D]);smooth(dA,PRIMES[D])
  for r in range(d):smooth(data(s,D,*A,r)[0][0],PRIMES[D])
  counts=[0,0,0,0]
  for p in PRIMES[D]:
   if p==2:continue
   aa=block(s,D,p);b0=aa[0]*d;assert aa[2]%p
   ms=[data(s,D,*aa,r)[0][0] for r in range(b0)];assert all(M>0 for M in ms)
   bound=max(vp(M,p) for M in ms);k=1
   while k<=bound or p**k<b0:
    j=p**k;counts[0]+=1
    if j<b0:
     x=max(s,(s*j+d-1)//d);assert cwin(s,x,j)%(j*j);counts[1]+=1
    else:
     counts[2]+=1;r=j%b0
     ok=[(j*L-M)%(p**(2*k+vp(b0,p)))!=0 for M,L,*_ in data(s,D,*aa,r)]
     assert any(ok),(D,p,k)
     if not ok[0]:counts[3]+=1;assert (D,p,k)==(9,23,1)
    k+=1
  total=[a+b for a,b in zip(total,counts)]
  print('D',D,'tests/small/splice/alternate',counts,flush=True)
 assert total==[179,24,155,1]
 print('PASS totals',total,flush=True)
