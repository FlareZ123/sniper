#!/usr/bin/env python3
"""Exact (1,9) sole-fraction trinomial exclusion via connected components.
The search is a finite consequence of graph connectivity, not a degree cutoff.
SymPy 1.14.0; no floating point or SMT.
"""
from collections import Counter
from math import gcd,comb
import sympy as sp
X=sp.Symbol('x')

def sets(k,l,n):
 S={frozenset([k])}
 for _ in range(n-1):
  S={a|{i+j} for a in S for i in a for j in (k,-k,l,-l) if i+j>0 and i+j not in a}
 return sorted(tuple(sorted(s)) for s in S)

def edges(S,k,l):
 d={s:i for i,s in enumerate(S)}
 return tuple(tuple(sorted(d[t] for t in (s+k,s-l) if t in d)) for s in S)

def admissible(E):
 if any(not x for x in E):return False
 R=list(map(set,E))
 return all(not (i in R[j] and R[i]<=R[j]) for i in range(len(E)) for j in range(len(E)) if i!=j)

def positive_on_unit(f):
 assert not f.is_zero
 d=f.degree();a=list(reversed(f.all_coeffs()))
 # Coefficients of (1+y)^d f(y/(1+y)); all nonnegative and not all zero.
 b=[sum(a[i]*comb(d-i,j-i) for i in range(j+1)) for j in range(d+1)]
 return all(x>=0 for x in b) and any(x>0 for x in b)

def certificate(E,i,j,fb,lb):
 n=len(E);D=sp.Matrix(n,n,lambda r,c: X if r==c else int(c in E[r]))
 H=sp.Poly(D.det(method='domain-ge'),X,domain=sp.QQ)
 c=list(reversed(H.all_coeffs()));N=[[0]*n for _ in range(n)]
 for r in range(n):N[r][-1]=1
 for t in range(n-1,0,-1):
  for r in range(n):N[r][t-1]=c[t]-sum(N[s][t] for s in E[r])
 assert all(sum(N[s][0] for s in E[r])==c[0] for r in range(n))
 N=[sp.Poly.from_list(list(reversed(z)),X,domain=sp.QQ) for z in N]
 T=1-X+X**2;b=1-X
 bounds=[(i,T),(j,T),(0,b if fb else T),(n-1,b if lb else T)]
 G=N[i]-sp.Poly(T,X)*H
 for z,v in bounds[1:]:G=sp.gcd(G,N[z]-sp.Poly(v,X)*H)
 assert positive_on_unit(H) and positive_on_unit(G),(H,G)
 return H.as_expr(),G.as_expr()

def main():
 st=Counter()
 for k in range(1,7):
  for l in range(k+1,8-k):
   if gcd(k,l)!=1:continue
   for n in (7,4) if k+l==3 else (7,):
    local=Counter()
    for S in sets(k,l,n):
     local['connected sets']+=1
     E=edges(S,k,l)
     if not admissible(E):continue
     local['admissible sets']+=1
     for j,s in enumerate(S):
      span=s+l
      if span<=S[-1] or l in S or span-k in S:continue
      fb=S[0]<k;lb=S[-1]>s
      if (fb and any(0 in row for row in E)) or (lb and any(n-1 in row for row in E)):continue
      local['geometry']+=1
      H,G=certificate(E,S.index(k),j,fb,lb)
      print('PASS',k,l,S,span,'det',H,'gcd',G,flush=True)
    st.update(local);print('CASE',k,l,n,dict(local),flush=True)
 assert st==Counter({'connected sets':4766,'admissible sets':74,'geometry':14}),st
 print('PASS: all',dict(st),'candidates excluded.',flush=True)
if __name__=='__main__':main()
