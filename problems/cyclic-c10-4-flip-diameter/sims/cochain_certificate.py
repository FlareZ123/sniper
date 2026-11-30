"""Exact standard-library verifier for circuit-cochain flip-distance certificates."""
import base64
import itertools as it
import json
import math
import struct
import sys
import zlib

def verify(data):
    n = data["n"]
    d = data.get("d", 2)
    k = math.comb(n-d-2,d)
    def separated(t):
        return min([b-a for a,b in zip(t,t[1:])] + [n+t[0]-t[-1]]) >= 2
    faces = [t for t in it.combinations(range(n),d+1) if separated(t)]
    idx = {t:i for i,t in enumerate(faces)}
    cells = list(it.combinations(range(1,n),2*d+1))
    if "z" in data:
        z = data["z"]
    else:
        raw = zlib.decompress(base64.b64decode(data["z_b64_zlib_i16"],validate=True))
        z = struct.unpack("<"+"h"*len(cells),raw)
    assert len(z)==len(cells) and all(isinstance(x,int) for x in z)
    Z = dict(zip(cells,z))
    A,B = (set(map(tuple,data[key])) for key in ("A","B"))
    assert len(A)==len(B)==k and A<=idx.keys() and B<=idx.keys()
    conf = [0]*len(faces)
    circuits = []
    for s in it.combinations(range(n),2*d+2):
        e,o = idx[s[::2]],idx[s[1::2]]
        delta = sum((-1)**i*Z.get(s[:i]+s[i+1:],0) for i in range(len(s)))
        circuits.append((e,o,delta))
        conf[e] |= 1<<o
        conf[o] |= 1<<e
    a,b = (sum(1<<idx[t] for t in T) for T in (A,B))
    for T,s in ((A,a),(B,b)):
        assert all(not (s&conf[idx[t]]) for t in T)
    def potential(T):
        return sum(w for s,w in Z.items()
                   if all(not separated(t) or t in T for t in it.combinations(s,d+1)))
    P = potential(B)-potential(A)
    D = max(abs(delta) for _,_,delta in circuits)
    assert P==data["P"] and D==data["D"] and D>0
    L = data["lower"]-1
    if P>L*D:
        print("Direct lower bound",data["lower"])
        return
    threshold = P-(L-1)*D
    assert threshold>0
    pos,neg = [0]*len(faces),[0]*len(faces)
    for e,o,delta in circuits:
        if delta>=threshold:
            pos[o]|=1<<e
            neg[e]|=1<<o
        if -delta>=threshold:
            pos[e]|=1<<o
            neg[o]|=1<<e
    pp=[(i,c,m) for i,(c,m) in enumerate(zip(conf,pos)) if m]
    nn=[(i,c,m) for i,(c,m) in enumerate(zip(conf,neg)) if m]
    print("P,D,threshold,allowed arcs:",P,D,threshold,sum(m.bit_count() for m in pos))
    F,R={a},{b}
    f=r=0
    layers=[]
    while f+r<L:
        forward=len(F)<=len(R)
        cur,arcs,target,depth=(F,pp,b,f+1) if forward else (R,nn,a,r+1)
        nxt=set()
        for s in cur:
            for i,c,m in arcs:
                h=s&c
                if h and not h&(h-1) and h&m:
                    t=(s^h)|(1<<i)
                    if (target&~t).bit_count()<=L-depth:
                        nxt.add(t)
        if forward:
            F=nxt
            f+=1
        else:
            R=nxt
            r+=1
        layers.append([int(forward),len(nxt)])
        print(f,r,len(F),len(R),flush=True)
        assert not F&R
        if not nxt:
            break
    assert layers==data["layers"]
    assert f+r==L or not F or not R
    upper=2*k-(2*(d+1)*k+n-1)//n
    print("Certified lower:",data["lower"],"general upper:",upper)
    if data["lower"]==upper:
        print("Exact diameter",upper)

if __name__=="__main__":
    with open(sys.argv[1],encoding="utf-8") as f:
        verify(json.load(f))
