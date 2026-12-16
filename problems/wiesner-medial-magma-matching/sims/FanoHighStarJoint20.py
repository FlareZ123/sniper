#!/usr/bin/env python3
"""Exact joint high-star cap for the normalized E=28 Fano mixed array.
Standard library, no input files or heuristic search. Hall's condition is applied
only to the seven literal mixed columns; no AA realizability is assumed.
"""
from itertools import combinations
from collections import Counter
G=((8,2,2,0,0,0,0),(0,8,0,2,0,2,0),(0,0,8,2,0,0,2),(2,0,0,8,2,0,0),(0,2,0,0,8,0,2),(0,0,2,0,2,8,0),(2,0,0,0,0,2,8))
F=tuple((g[0]+7,)+g[1:]for g in G)
S=tuple(sum(1<<z for z in range(7)if g[z])for g in G)
# For a subset U of colors, all columns supported entirely in U must be assigned in U.
HALL=tuple((tuple(z for z in range(7)if u>>z&1),sum(s&u==s for s in S))for u in range(1,128)if any(s&u==s for s in S))
def comp(n,k,cap):
 if k==1:
  if 0<=n<=cap:yield (n,)
  return
 for a in range(max(0,n-cap*(k-1)),min(cap,n)+1):
  for b in comp(n-a,k-1,cap):yield (a,)+b
def overlap(a,b):return sum(min(x,y)for x,y in zip(a,b))
def domain(s):
 # Heavy entry 8 in each nonstar column, so s>=2 implies h_z<=9-s.
 return [(s,)+h for h in comp(19-s,6,9-s)if all(overlap((s,)+h,f)<=9 for f in F)and all(sum(((s,)+h)[z]for z in u)>=v for u,v in HALL)]
def main():
 a,b=domain(3),domain(2);print('domain sizes:',len(a),len(b));assert (len(a),len(b))==(128,1660)
 # Bitset neighbor sets in the star-2 domain.
 B=[sum(1<<j for j,y in enumerate(b)if overlap(x,y)<=9)for x in a]
 adj=[sum(1<<j for j,y in enumerate(a)if overlap(x,y)<=9)for x in a]
 dist=Counter();detail=[];minimum=20;cliques=0
 for i,j,k in combinations(range(len(a)),3):
  if not(adj[i]>>j&1 and adj[i]>>k&1 and adj[j]>>k&1):continue
  cliques+=1;v=B[i]&B[j]&B[k];n=v.bit_count();dist[n]+=1
  if n<2:continue
  js=[l for l in range(len(b))if v>>l&1];mn=min(overlap(b[x],b[y])for x,y in combinations(js,2));minimum=min(minimum,mn);detail.append(((i,j,k),n,mn));assert mn>9
 assert cliques==162 and dist==Counter({0:132,1:26,2:1,3:2,7:1})
 print('triple cliques:',cliques,'star-2 neighbor counts:',sorted(dist.items()))
 print('nontrivial triples (zero-based lex indices, candidates, minimum overlap):',detail)
 print('minimum overlap among possible distinct star-2 pairs:',minimum)
 print('PASS: r=3 forces q<=4')
if __name__=='__main__':main()
