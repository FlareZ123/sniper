#!/usr/bin/env python3
"""Independent-column capacity lower bounds for the endpoint-only P3 model.
Generate exact bounded-column CNF for fixed left endpoint table.
Usage: python p3_column_agent42.py c cap output.cnf [seed_file [shore_size]]
Seed file has left row codes on first line (second line not needed).
Default seed A69, K4,4. For this seed replay cap=(7,6,6,6,7,6,6,6).
"""
import sys,itertools as I
from p3_k44_repair42 import F,decode_seed,SEED
Q=range(8)

def build(L,c,cap,shore=4,free_left=False):
    f=F()
    r={(b,h):f.var() for b in Q for h in Q if b!=h and b!=c and h!=c}
    l={}
    if free_left:
        for b,h in r:
            xs=[a for a in Q if a!=b and a!=h]
            for a in xs:l[b,h,a]=f.var()
            f.one([l[b,h,a] for a in xs])
    for a in Q:
        sel={b:f.var() for b in Q if b not in (a,c)}
        for h in Q:
            if h in (a,c):continue
            for b,d in I.combinations([b for b in sel if b!=h and (free_left or L[b][h]!=a)],2):
                z=-1 if h<shore else 1
                ls=[z*sel[b],z*sel[d],r[b,h],r[d,h]]
                if free_left:ls.extend((l[b,h,a],l[d,h,a]))
                f.add(*ls)
    f.atmost(list(r.values()),cap)
    if free_left:
        for h in range(shore):
            for k in range(shore,8):
                if c not in (h,k):
                    f.add(*(r[b,g] for b in Q if b not in (c,h,k) for g in (h,k)))
    return f,r

if __name__=='__main__':
    c,cap=int(sys.argv[1]),int(sys.argv[2])
    rows=SEED
    if len(sys.argv)>4 and sys.argv[4]!='free':
        rows=[list(map(int,open(sys.argv[4]).readline().split())),SEED[1]]
    shore=int(sys.argv[5]) if len(sys.argv)>5 else 4
    L=decode_seed(rows)[0]
    f,r=build(L,c,cap,shore,len(sys.argv)>4 and sys.argv[4]=='free')
    f.write(sys.argv[3])
    print(f.n,len(f.cl))
