#!/usr/bin/env python3
"""Exact all-m double-star gadget certificates; see section 4 of proof."""
from itertools import product

CERT = """
0 0 0 0 1 0 2 111 000
0 0 0 0 2 1 2 111 000
0 0 0 1 0 0 1 000 000
0 0 0 1 2 1 2 111 000
0 0 0 2 0 0 1 000 000
0 0 0 2 1 0 2 111 000
0 0 1 0 1 0 2 0000 2222
0 0 1 0 2 1 3 1111 2222
0 0 1 1 0 0 1 1111 2222
0 0 1 1 2 1 3 1111 2000
0 0 1 2 0 0 1 0000 2222
0 0 1 2 1 0 2 0000 2222
0 1 0 0 1 0 3 1111 1111
0 1 0 0 2 1 2 0000 1111
0 1 0 1 0 0 1 0000 1111
0 1 0 1 2 1 2 0000 1111
0 1 0 2 0 0 1 1111 1111
0 1 0 2 1 0 3 1111 0100
0 1 1 0 1 0 3 00000 11111
0 1 1 0 2 1 2 00000 11111
0 1 1 1 0 0 1 00000 11111
0 1 1 1 2 1 2 00000 11111
0 1 1 2 0 0 1 00000 11111
0 1 1 2 1 0 3 00000 22222
1 0 0 0 1 0 1 000 000
1 0 0 0 2 1 2 111 000
1 0 0 1 0 2 2 111 000
1 0 0 1 2 1 2 111 000
1 0 0 2 0 2 2 111 000
1 0 0 2 1 0 1 000 000
1 0 1 0 1 0 1 0000 2222
1 0 1 0 2 1 3 1111 2222
1 0 1 1 0 1 2 0000 2222
1 0 1 1 2 1 3 1111 2222
1 0 1 2 0 1 2 0000 2222
1 0 1 2 1 0 1 0000 2222
1 1 0 0 1 0 1 0000 0021
1 1 0 0 2 1 2 0000 0002
1 1 0 1 0 0 2 0000 0100
1 1 0 1 2 1 2 0000 0002
1 1 0 2 0 0 2 0000 0100
1 1 0 2 1 0 1 0000 0021
1 1 1 0 1 0 1 00000 22222
1 1 1 0 2 1 2 00000 22222
1 1 1 1 0 1 3 00000 22222
1 1 1 1 2 1 4 11111 22222
1 1 1 2 0 0 2 00000 22222
1 1 1 2 1 0 1 00000 22222
1 2 0 0 1 0 1 00000 11111
1 2 0 0 2 1 2 11111 11111
1 2 0 1 0 0 2 11111 11111
1 2 0 1 2 1 2 11111 11111
1 2 0 2 0 0 2 11111 11111
1 2 0 2 1 0 1 00000 11111
1 2 1 0 1 0 1 000000 111111
1 2 1 0 2 1 2 111111 222222
1 2 1 1 0 0 2 111111 111111
1 2 1 1 2 1 2 111111 111111
1 2 1 2 0 0 2 111111 111111
1 2 1 2 1 0 1 000000 111111
"""

def graph(t,A,B):
    k=2+A+B
    H=[[0]*(k+1) for _ in range(k+1)]
    H[0][1]=H[1][0]=t
    for j in range(2,k+1):
        H[0][j]=H[j][0]=0 if 2<=j<2+A else 1
        H[1][j]=H[j][1]=0 if 2+A<=j<k else 2
    return H

def bad(H,roots,a,m,rep,cross):
    k=len(H)-1
    r=sum(x==k for x in roots)
    roots=list(roots); z=k
    for j in range(2):
        if roots[j]==k: roots[j]=z; z+=1
    rootset=set(roots); G=-2; O=-1
    def typ(x): return min(x,k)
    def new(x): return x!=O and x not in rootset
    def color(x,y):
        if x==O or y==O:
            v=y if x==O else x
            return -1 if v==O or v in rootset else cross[k if v==G else typ(v)]
        if x==G or y==G:
            if x==y: return rep[k]
            return H[k][typ(y if x==G else x)]
        if x==y: return rep[typ(x)]
        if x in rootset and y in rootset: return a
        return H[typ(x)][typ(y)]
    f=[]
    def bulk(s,newseen):
        candidates=[]
        for x in [*range(k+r+s),O,G]:
            if x in rootset and x in f: continue
            if x==G and m-r-s<=0: continue
            if all(color(x,y) in (-1,H[k][j]) for j,y in enumerate(f)):
                cap=1 if x in rootset else (m if color(x,x) in (-1,0) else
                                            (m-r-s if x==G else 1))
                candidates.append((x,cap,new(x)))
        candidates.sort(key=lambda t:(-t[1],-t[2]))
        def extend(L,count,nw):
            if count>=m and (nw or newseen): return True
            if count+sum(v[1] for v in L)<m: return False
            for i,(x,cap,isnew) in enumerate(L):
                if extend([v for v in L[i+1:] if color(x,v[0]) in (-1,0)],
                          count+cap,nw or isnew): return True
            return False
        return extend(candidates,0,False)
    def rec(i,s,nw):
        if i==k: return bulk(s,nw)
        for x in [*range(k+r+s),O]+([k+r+s] if s<m-r else []):
            if x in rootset and x in f: continue
            if all(color(x,y) in (-1,H[i][j]) for j,y in enumerate(f)):
                f.append(x)
                if rec(i+1,s+(x==k+r+s),nw or new(x)): return True
                f.pop()
        return False
    return rec(0,0,False)

if __name__=="__main__":
    seen=set(); checks=0
    for line in CERT.strip().splitlines():
        t,A,B,a,b,u,v=map(int,line.split()[:7])
        rep,cross=map(lambda s:tuple(map(int,s)),line.split()[7:])
        key=t,A,B,a,b
        assert key not in seen; seen.add(key)
        H=graph(t,A,B); k=len(H)-1
        assert 0<=u<=v<=k and (u<v or u==k)
        assert H[u][v]==b and a!=b
        assert len(rep)==len(cross)==k+1
        assert set(rep+cross)<=set(range(3))
        for m in range(2,2*k+4):
            assert not bad(H,(u,v),a,m,rep,cross),(key,m)
            checks+=1
    expected={(t,A,B,a,b) for t in (0,1) for A in range(2+t) for B in range(2)
              for a,b in product(range(3),repeat=2) if a!=b}
    assert seen==expected and len(seen)==60
    print(f"PASS: {len(seen)} parameter/direction certificates, {checks} finite capacity checks; all m>=2.")
