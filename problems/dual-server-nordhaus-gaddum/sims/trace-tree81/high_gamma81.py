#!/usr/bin/env python3
"""Degree-four N=13, gamma(F)=6: fixed proper six-center forest.
No trace-disjointness assumption for this case. All clauses necessary for
failure to choose four T labels bichromatically plus five F vertices.
"""
from trace_tree81 import CNF
from itertools import combinations
import sys
N,d,c=13,4,5
cn=CNF();e={p:cn.var() for p in combinations(range(N),2)};t={(v,a):cn.var() for v in range(N) for a in range(d)}
def E(i,j):return e[tuple(sorted((i,j)))]
def T(i,a):return t[i,a]
# Proper forest of six stars: five single edges, one 2-leaf star.
L=[(6+i,) for i in range(5)]+[(11,12)]
for j,leaves in enumerate(L):
 for v in leaves:cn.add(E(j,v))
for v in range(N):
 cn.add(*(T(v,a) for a in range(d)))
 cn.at_least([E(v,w) for w in range(N) if w!=v]+[T(v,a) for a in range(d)],d)
for v,w in combinations(range(N),2):
 cn.add(*(cn.conj([E(v,z),E(w,z)]) for z in range(N) if z not in (v,w)),*(cn.conj([T(v,a),T(w,a)]) for a in range(d)))
for v in range(N):
 for a in range(d):
  cn.add(*(T(v,b) for b in range(d) if b!=a),*(cn.conj([E(v,w),T(w,a)]) for w in range(N) if w!=v))
# gamma(F)>=6
for S in combinations(range(N),5):
 cn.add(*(cn.conj([-E(v,w) for w in S]) for v in range(N) if v not in S))
# If both vertices of a 2-vertex star see both T colors and all
# two-leaf-star leaves share an available color, whiten both endpoints.
# Remaining four 2-vertex stars each provide one white; two-leaf star two.
# Gives 8 F whites with 5 selected centers.
for A in range(1,1<<(d-1)):
 red=[a for a in range(d) if A>>a&1];blue=[a for a in range(d) if not A>>a&1]
 R=[cn.disj([T(v,a) for a in red]) for v in range(N)]
 B=[cn.disj([T(v,a) for a in blue]) for v in range(N)]
 both=[cn.conj([R[v],B[v]]) for v in range(N)]
 # Any feasible orientation of two-leaf star (old center 5 or recentered
 # at leaf if the other leaf edge exists).
 for center,leaves,extra in [(5,(11,12),None),(11,(5,12),E(11,12)),(12,(5,11),E(11,12))]:
  compat=cn.disj([cn.conj([R[v] for v in leaves]),cn.conj([B[v] for v in leaves])])
  for j in range(5):cn.add(-compat,-both[j],-both[6+j],*([-extra] if extra else []))
# Lex minimum under permutations preserving the fixed forest; all
# obstruction properties are invariant under these relabelings.
coords=[('e',i,j) for i,j in combinations(range(N),2)]+[('t',i,a) for i in range(N) for a in range(d)]
base=[E(i,j) if k=='e' else T(i,j) for k,i,j in coords]
def lexperm(p,q):
 perm=[E(p[i],p[j]) if k=='e' else T(p[i],q[j]) for k,i,j in coords];cn.lex(base,perm)
for j in range(5):
 p=list(range(N));p[j],p[6+j]=p[6+j],p[j];lexperm(p,list(range(d)))
for j in range(4):
 p=list(range(N));p[j],p[j+1]=p[j+1],p[j];p[6+j],p[7+j]=p[7+j],p[6+j];lexperm(p,list(range(d)))
p=list(range(N));p[11],p[12]=p[12],p[11];lexperm(p,list(range(d)))
for a in range(d-1):
 q=list(range(d));q[a],q[a+1]=q[a+1],q[a];lexperm(list(range(N)),q)
cn.write(sys.argv[1]);print('high gamma base',cn.n,len(cn.cl))
