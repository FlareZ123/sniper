#!/usr/bin/env python3
import sys, sympy as sp
from functools import lru_cache
from itertools import combinations
x=sp.Symbol('x')
@lru_cache(None)
def poly(a):return sp.Poly.from_list(a,x,domain=sp.QQ)
@lru_cache(None)
def allreal(q):
 return sum(m for _,m in q.intervals())==q.degree()
def interlace(p,q):
 if not allreal(q):return 'q nonreal'
 gcd=sp.gcd(p,q);p=p.exquo(gcd);q=q.exquo(gcd)
 d=q.degree()
 if not d:return ''
 if sp.gcd(q,q.diff()).degree():return 'repeated pole'
 h=(-p*q.diff()).rem(q)
 c=q.all_coeffs();s=[d]
 for k in range(1,3*d-2):s.append(-sum(c[j]*s[k-j] for j in range(1,min(k-1,d)+1))-(k*c[k] if k<=d else 0))
 hc=[h.nth(i) for i in range(d)];T=sp.Matrix(d,d,lambda i,j:sum(hc[k]*s[i+j+k] for k in range(d)))
 for k in range(1,d+1):
  for idx in combinations(range(d),k):
   if T.extract(idx,idx).det()<0:return 'negative residue'
 return ''
expected={((1,5,6,1),(1,7,13,7,1)),((1,5,6,1),(1,8,18,13,2)),((1,6,7,1),(1,8,16,8,1)),((1,6,7,1),(1,9,22,15,2)),((1,6,7,1),(1,10,28,22,3)),((1,6,8,1),(1,8,17,9,1)),((1,6,8,1),(1,9,23,17,2))}
m=sp.Symbol('m');bad=set();count=0
for line in sys.stdin:
 r=tuple(map(int,line.split()));assert len(r)==9
 q,p=r[:4],r[4:];count+=1
 why=interlace(poly(p),poly(q))
 if not why:continue
 assert why=='negative residue' and (q,p) in expected,(q,p,why)
 bad.add((q,p));Q=poly(q);P=poly(p)
 assert allreal(P)
 D=sp.Poly(sp.discriminant(P.as_expr()+m*Q.as_expr(),x),m,domain=sp.QQ)
 assert D.eval(0)>0 and D.count_roots(0,sp.oo)==0,(q,p,D)
 print(q,p,'positive discriminant on nonnegative half-line:',D.as_expr())
assert count==6224 and bad==expected
print('6224 pairs; 6217 all-real pencils; 7 additional nonnegative-real pencils.')
