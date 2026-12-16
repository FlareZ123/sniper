"""Exact number-field eigenvector stage for the (2,5) final masks."""
from sympy.polys.polyclasses import ANP
from sympy.polys.domains import QQ
from functools import lru_cache
from collections import Counter
from seven_fraction_algebra_agent7 import integral,inside
from seven_fraction_matrix_rows_agent7 import init
from seven_fraction_support_agent7 import check
import sympy as sp
import json,sys,time

x=sp.Symbol('b3')
@lru_cache(None)
def factors(coeff):
 p=sp.Poly.from_list(list(reversed(coeff)),x,domain=QQ);out=[]
 for h,m in sp.factor_list(p)[1]:
  h=h.monic()
  if h.degree()<2 or not all(c.q==1 for c in h.all_coeffs()):continue
  ivs=tuple(iv for iv,mul in sp.polys.polytools.intervals(h,inf=0,sup=1,eps=sp.Rational(1,10**18)))
  if ivs:out.append((h,ivs))
 return out

def reduce_matrix(M,h):
 mod=[QQ.convert(c) for c in h.all_coeffs()];an=lambda v:ANP([QQ(v)],mod,QQ) if v else ANP([],mod,QQ)
 a=ANP([QQ(1),QQ(0)],mod,QQ);zero=an(0);one=an(1);two=an(2)
 rows=[[an(v)-(two*a if i==j else zero) for j,v in enumerate(row)]+[zero] for i,row in enumerate(M)];rows.append([one]+[zero]*5+[one]);r,piv=rref(rows,one)
 if r is None:return None,None,a,an
 return r,piv,a,an

def rref(rows,one):
 rows=[list(r) for r in rows];n=len(rows);piv=[];k=0
 for j in range(6):
  p=next((i for i in range(k,n) if rows[i][j]),None)
  if p is None:continue
  rows[k],rows[p]=rows[p],rows[k];inv=one/rows[k][j];rows[k]=[v*inv for v in rows[k]]
  for i in range(n):
   if i!=k and rows[i][j]:
    z=rows[i][j];rows[i]=[u-z*v for u,v in zip(rows[i],rows[k])]
  piv.append(j);k+=1
 if any(row[-1] and not any(row[:-1]) for row in rows):return None,None
 return rows[:k],piv

def poly_of(v):return sp.Poly.from_list([sp.Rational(c.numerator,c.denominator) for c in v.to_list()],x,domain=QQ)

def check_tuple(t,h,ivs,idx,s,Gs,stats):
 av=t[1:3];bv=[t[0]-t[1],*t[3:],t[0]-t[2]];one=t[0];zero=one-one
 # Exact boundary equations, necessary independent of exponent magnitudes.
 a,c,u,v,w=t[1:];L0=one-a+a*a;L1=one-c+c*c
 if not any(z in (a,one-a,L0) for z in ([c,u] if idx==0 else [u])):return
 if not any(z in (c,one-c,L1) for z in ([a,w] if idx==0 else [w])):return
 # First check all coefficient equations cheaply in the field.
 from itertools import product
 from seven_fraction_algebra_agent7 import allowed
 for G in Gs:
  aa,bb=allowed(2,5,G,s.A,s.B,s.rows);need=one-sum((av[i]*bv[j] for i,j in G),zero)
  vals=[av[i] for i in aa]+[bv[j] for j in bb];sums={zero}
  for v in vals:sums|={u+v for u in sums}
  if need not in sums:return
 stats['pair equations']+=1
 vv=[poly_of(v) for v in t[1:]]
 if not any(all(inside(v,h,iv) for v in vv) for iv in ivs):return
 if not all(integral(v,h) for v in vv):return
 stats['integral positive']+=1
 return str(h.as_expr()),tuple(str(v.as_expr()) for v in vv)

def lin_options(M,idx):
 # Necessary first boundary and (no-collision) cross-product linear constraints.
 def unit(i):return tuple(int(i==j) for j in range(6))
 one,a,c,u,v,w=map(unit,range(6));add=lambda x,y:tuple(a+b for a,b in zip(x,y));sub=lambda x,y:tuple(a-b for a,b in zip(x,y));sc=lambda a,k:tuple(k*x for x in a)
 left=[]
 for z in ([c,u] if idx==0 else [u]):
  left.extend([sc(sub(z,a),2),sc(sub(add(z,a),one),2),sub(sc(sub(add(z,a),one),2),M[1])])
 cross=[]
 if idx==0:
  for b in range(1,8):
   L=tuple(0 if i<3 else (b>>(i-3))&1 for i in range(6));cross.append(add(M[2],sc(sub(sub(one,c),L),2)))
 else:cross.append((0,)*6)
 return [(l,k) for l in left for k in cross]

def process(idx,path):
 stats=Counter();s,Gs=init(idx);seen=set();candidates=set();unknown=set();t0=time.monotonic()
 with open(path) as f:
  for line in f:
   data=tuple(map(int,line.split()));assert len(data)==43;coef=data[:7];M=tuple(tuple(data[7+6*i:13+6*i]) for i in range(6))
   if M in seen:continue
   seen.add(M);stats['matrices']+=1
   if stats['matrices']%1000==0:print('PROGRESS',idx,dict(stats),'cands',len(candidates),'unknown',len(unknown),round(time.monotonic()-t0,1),file=sys.stderr,flush=True)
   for h,ivs in factors(coef):
    stats['factors']+=1;r,piv,a,an=reduce_matrix(M,h)
    if r is None:continue
    stats['normalized']+=1;one=an(1);zero=an(0)
    if len(piv)==6:
     rec=check_tuple([row[-1] for row in r],h,ivs,idx,s,Gs,stats)
     if rec:candidates.add(rec)
     continue
    stats['nonunique before linear']+=1
    for left,cross in lin_options(M,idx):
     rr,pp=rref(r+[[an(v) for v in l]+[zero] for l in (left,cross)],one)
     if rr is None:continue
     if len(pp)==6:
      rec=check_tuple([row[-1] for row in rr],h,ivs,idx,s,Gs,stats)
      if rec:candidates.add(rec)
     else:
      # Capture the exact unresolved affine linear system, not an exclusion.
      record=(str(h.as_expr()),tuple(tuple(str(poly_of(v).as_expr()) for v in row) for row in rr),tuple(pp))
      unknown.add(record)
 print('stats',idx,dict(stats),'candidates',len(candidates),'unknown',len(unknown),'seconds',round(time.monotonic()-t0,1),file=sys.stderr,flush=True)
 survivors=[]
 for h,v in sorted(candidates):
  ok,nodes=check(2,5,idx,h,v)
  if ok:survivors.append((h,v))
 return {'index':idx,'stats':dict(stats),'candidates':sorted(candidates),'survivors':survivors,'unknown':sorted(unknown)}
if __name__=='__main__':
 idx=int(sys.argv[1]);r=process(idx,sys.argv[2] if len(sys.argv)>2 else f'mf{idx}.txt');print(json.dumps(r),flush=True)
