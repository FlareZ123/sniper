#!/usr/bin/env python3
"""Independent certificate checker, stdlib only. No search algorithm trusted."""
import base64, hashlib, pathlib, zlib
ROOT=pathlib.Path(__file__).parent
EXPECTED={25:(15,121,'0d889e6d40cb959946387f36ecf977b0d976d166491b6c0ffd1edad30e47f98a'),29:(41,356,'db0baf19c099ced52848da296f1fbd22201755097c00b14470e76a9a17fd5ec6')}
ABC='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ'
for n,(graphs,maps,sha) in EXPECTED.items():
 data=zlib.decompress(base64.b64decode((ROOT/f'certificate{n}.z64').read_text()))
 assert hashlib.sha256(data).hexdigest()==sha
 lines=data.decode('ascii').splitlines(); assert len(lines)==2*graphs
 assert len(set(lines[::2]))==graphs
 count=0;k=(n-1)//2;target=k+2
 for j in range(graphs):
  g6=lines[2*j]; assert ord(g6[0])-63==n and len(g6)==1+(n*(n-1)//2+5)//6
  A=[[0]*n for _ in range(n)];p=0
  for v in range(1,n):
   for u in range(v):
    A[u][v]=A[v][u]=((ord(g6[1+p//6])-63)>>(5-p%6))&1;p+=1
  assert all(sum(a)==k for a in A)
  assert all(sum(x*y for x,y in zip(A[u],A[v]))==k//2-A[u][v] for u in range(n) for v in range(u+1,n))
  cover=set()
  for w in lines[2*j+1].split():
   assert len(w)==2*target
   L=[ABC.index(c) for c in w[::2]]; R=[ABC.index(c) for c in w[1::2]]
   assert all(0<=a<n for a in L+R) and len(set(L))==len(set(R))==target and L!=R
   assert all(A[L[u]][L[v]]==A[R[u]][R[v]] for u in range(target) for v in range(u+1,target))
   cover.update(set(range(n))-set(L)-set(R));count+=1
  assert cover==set(range(n)),(n,j,set(range(n))-cover)
 assert count==maps
 print(f'{n}: {graphs} graphs, {count} witness maps, {graphs*n} deletion cases covered; PASS')
