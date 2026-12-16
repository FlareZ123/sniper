"""Exact binary two-unit cores for maximum weight three, A39.

Enumerate all subset masks, test alignment against the modulus condition,
and optionally emit the ordered Lean path certificates. No randomness.
"""
from itertools import combinations_with_replacement, product
from collections import deque
from math import gcd
import sys

CYCLES=(((1,2),(2,1)),((1,3),(3,1)),((1,2),(2,3),(3,1)),((1,3),(3,2),(2,1)))
EXTRAS=(((2,2),),((3,3),),((2,3),(3,2)))

def cores():
    for i,j in combinations_with_replacement(range(4),2):
        for flags in product((False,True),repeat=3):
            yield CYCLES[i]+CYCLES[j]+tuple(p for flag,e in zip(flags,EXTRAS) if flag for p in e)

def modulus(ps):
    c=next(v for u,v in ps if u==1)
    D=0
    for u,v in ps: D=gcd(D,abs(v-c*u))
    return c,D

def paths(ps):
    n=sum(u for u,v in ps)
    adj=[{} for _ in range(2*(n+1))]
    for mask in range(1<<len(ps)):
        x=sum(u for j,(u,v) in enumerate(ps) if mask>>j&1)
        y=n+1+sum(v for j,(u,v) in enumerate(ps) if mask>>j&1)
        adj[x][y]=mask;adj[y][x]=mask
    cert=[]
    for x in range(n+1):
        end=x+n+1;prev={x:None};Q=deque([x])
        while Q:
            v=Q.popleft()
            if v==end: break
            for w,mask in sorted(adj[v].items()):
                if w not in prev:
                    prev[w]=(v,mask);Q.append(w)
        if end not in prev: return None,sum(len(a) for a in adj[:n+1]),2*(n+1)
        path=[];v=end
        while v!=x:
            v,mask=prev[v];path.append(mask)
        path.reverse();cert.append(path)
    return cert,sum(len(a) for a in adj[:n+1]),2*(n+1)

def main():
    certs=[];nc=na=ne=nv=np=nm=mx=0
    for ps in cores():
        c,D=modulus(ps)
        cert,e,v=paths(ps)
        assert (cert is not None)==(c%D==1%D), (ps,c,D)
        nc+=1;ne+=e;nv+=v
        if cert is None:
            certs.append([])
        else:
            na+=1;np+=len(cert);nm+=sum(map(len,cert));mx=max(mx,max(map(len,cert)))
            certs.append(cert)
    assert (nc,na,ne,nv,np,nm,mx)==(80,76,5367,2480,1203,1931,7)
    print("PASS cores",nc,"aligned",na,"obstructed",nc-na,"edges",ne,
          "vertices",nv,"paths",np,"masks",nm,"max path",mx)
    if len(sys.argv)>1:
        with open(sys.argv[1],"w",encoding="utf-8") as f:
            f.write("[\n"+",\n".join(str(c) for c in certs)+"\n]\n")

if __name__=="__main__": main()
