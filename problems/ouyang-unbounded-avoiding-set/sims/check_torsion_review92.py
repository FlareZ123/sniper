#!/usr/bin/env python3
"""Independent exact replay of Critic torsion-rectangle potential.
Read the frozen author's data as inert text, never execute that source.
"""
import ast,base64,struct,zlib,sys
from itertools import product
from pathlib import Path
src=Path(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name("check_torsion_rectangle_critic.py"))
tree=ast.parse(src.read_text())
data={t.id:ast.literal_eval(node.value) for node in tree.body if isinstance(node,ast.Assign) for t in node.targets if isinstance(t,ast.Name) and t.id in ("DATA0","DATA1")}
def graph(nx,ny):
    n=2*nx*ny; adj=[0]*n
    for i,j,k in product(range(nx),range(ny),range(2)):
        v=(i*ny+j)*2+k
        for dx,dy,dk in ((0,0,0),(1,0,0),(0,1,0),(1,1,1)):
            if i+dx<nx and j+dy<ny:
                a=((i+dx)*ny+j+dy)*2+(k^dk)
                adj[v]|=1<<a
    return n,adj
def legal(n,adj):
    for a in range(1<<n):
        zero=0; groups={}
        for i,b in enumerate(adj):
            hit=a&b
            if not hit:zero|=1<<i
            elif not hit&(hit-1):groups.setdefault(hit,[]).append(1<<i)
        choices=[0]
        for g in groups.values():choices=[u|v for u in choices for v in [0]+g]
        for c in choices:
            z=zero
            while True:
                yield a,c|z
                if not z:break
                z=(z-1)&zero
def enc(a,b,n):return sum((((a>>i)&1)|(((b>>i)&1)<<1))<<(2*i) for i in range(n))
def canon(w,n):return min(w,sum(((w>>(2*i))&3)<<(2*(i^1)) for i in range(n)))
def star(w,n):
    return sum((((w>>(2*i))&1)*2+((w>>(2*i+1))&1))<<(2*(n-1-i)) for i in range(n))
def table(nx,ny,j):
    n,adj=graph(nx,ny); words=sorted(enc(a,b,n) for a,b in legal(n,adj))
    assert len(set(words))==len(words)
    keys=[w for w in words if w==canon(w,n) and w<canon(star(w,n),n)]
    raw=zlib.decompress(base64.b64decode(data["DATA"+str(j)]))
    assert zlib.adler32(raw)==(0x709d694c,0x7d7cf5a1)[j]
    T=dict(zip(keys,struct.unpack("<"+"h"*len(keys),raw)))
    H={w:T.get(canon(w,n),0)-T.get(canon(star(w,n),n),0) for w in words}
    return H,len(keys),len(words)
P,k0,n0=table(2,2,0);Q,k1,n1=table(3,1,1)
assert (k0,k1,n0,n1)==(3336,475,13441,1936)
n,adj=graph(3,2);assert sum(a.bit_count() for a in adj)==30
def proj(w,ix):return sum(((w>>(2*j))&3)<<(2*i) for i,j in enumerate(ix))
count=tight=0;mn=10**9;mx=-mn
for a,b in legal(n,adj):
    w=enc(a,b,n)
    s=P[w&65535]-P[w>>8]+Q[proj(w,(0,1,4,5,8,9))]-Q[proj(w,(2,3,6,7,10,11))]-940*(a.bit_count()+b.bit_count()-n)
    assert s>=0,(a,b,s)
    count+=1;tight+=s==0;mn=min(mn,s);mx=max(mx,s)
assert (count,tight,mn,mx)==(1108531,40669,0,18668)
print("PASS",count,tight,mn,mx)
