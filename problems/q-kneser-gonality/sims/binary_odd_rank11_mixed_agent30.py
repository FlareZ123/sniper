#!/usr/bin/env python3
"""Exact scalar-shear balancing checker, including stabilizers two and four.

Input: base64(zlib(text)), first line seed denominator D, then rows
Gstar_code C2 C4 C8 C16 E1 E2 E4 E8 E16 orbit_length stabilizer numerator.
No optimization or enumeration assumptions; reconstruct all field incidences.
"""
from base64 import b64decode
from zlib import decompress
from pathlib import Path
from sys import argv
from collections import Counter

def mul(a,b):
    z=0
    while b:
        if b&1:z^=a
        b>>=1;a<<=1
        if a&64:a^=67
    return z
M=[[mul(a,b) for b in range(64)] for a in range(64)]
S=[M[a][a] for a in range(64)];R=[S.index(a) for a in range(64)]
INV=[0]+[M[a].index(1) for a in range(1,64)]
def trace(x):
    t=0
    for _ in range(6):t^=x;x=S[x]
    return t
TR=[trace(a) for a in range(64)]
assert TR==[a>>5 for a in range(64)]
Q=[sum(TR[M[a][1<<j]]<<j for j in range(5)) for a in range(64)]
assert sorted(Counter(Q).values())==[2]*32 and Q[0]==Q[1]==0
PAR=[[(a&b).bit_count()%2 for b in range(32)] for a in range(32)]
DS=[sum(PAR[R[1<<i]][z]<<i for i in range(5)) for z in range(32)]
assert all(DS[Q[z]]==Q[S[z]] for z in range(64))
def lin(c,i):
    v=0
    for j in range(5):
        if i>>j&1:v^=c[j]
    return v

def unpack(p):
    assert len(p)==10 and 0<=p[0]<1<<30
    g=tuple((p[0]>>(6*i))&63 for i in range(5));c=(0,*p[1:5]);e=tuple(p[5:10])
    assert all(0<=a<64 for a in c) and all(0<=a<32 for a in e)
    return g,c,e

def dual(p):
    g,c,e=p
    return c,g,tuple(sum(((e[j]>>i)&1)<<j for j in range(5)) for i in range(5))

def frob(p):
    g,c,e=p;idx=[R[1<<i] for i in range(5)]
    return tuple(S[lin(g,x)] for x in idx),tuple(S[lin(c,x)] for x in idx),tuple(DS[lin(e,x)] for x in idx)

def defect(p,stab):
    g,c,e=p
    assert len({lin(e,x) for x in range(32)})==32
    gb=[sum(TR[M[g[j]][b]]<<j for j in range(5)) for b in range(64)]
    actual=[t for t in range(64) if all(gb[M[t][1<<j]]==Q[M[t][c[j]]^M[S[t]][1<<j]] for j in range(5))]
    assert len(actual)==stab and all(t^u in actual for t in actual for u in actual)
    rows=[]
    for x in range(1,32):
        cx,ex=lin(c,x),lin(e,x);hist=[0]*32
        for b in range(64):hist[gb[b]^ex^Q[M[M[b][b^cx]][INV[x]]]]+=1
        assert hist[0]==0 and sum(hist)==64
        rows.append(tuple(hist[1:]))
    return tuple(rows)

def orbit(p,stab):
    seen=set();cur=p
    for _ in range(6):
        for h in (cur,dual(cur)):seen.add(defect(h,stab))
        cur=frob(cur)
    assert cur==p
    return seen

def main():
    data=decompress(b64decode(Path(argv[1] if len(argv)>1 else Path(__file__).with_suffix('.txt')).read_text())).decode().splitlines();D=int(data[0]);assert D>0 and D%2==0
    rows=[tuple(map(int,s.split())) for s in data[1:] if s.strip()];assert all(len(p)==13 for p in rows)
    tally=[[0]*31 for _ in range(31)];mass=0;room=D;slopes=0;parts=0;profiles=set();counts=Counter();orbits=Counter()
    # Pack order-two profiles first. Both their numerators and D are even;
    # every piece cut during this stage is even, including the final one.
    for p in sorted(rows,key=lambda a:a[-2]):
        length,stab,w=p[-3:];assert stab in (2,4) and w>0 and w*stab%4==0
        O=orbit(unpack(p[:10]),stab);assert len(O)==length and not profiles.intersection(O);profiles.update(O);counts[stab]+=length;orbits[stab]+=1
        for H in O:
            mass+=w
            for i,line in enumerate(H):
                for j,v in enumerate(line):tally[i][j]+=w*v
            rem=w
            while rem:
                piece=min(rem,room);assert piece*stab%4==0
                rem-=piece;room-=piece;parts+=1
                if room==0:slopes+=1;room=D
    assert mass==62*D and slopes==62 and room==D
    assert all(v==128*D for row in tally for v in row)
    print(f'PASS: {len(rows)} exact orbit rows {dict(orbits)}, {len(profiles)} distinct profiles {dict(counts)}, 961 direct defect bins, mass {mass}, {parts} parity-preserving slope parts; full-cover denominator divides {32*D}')
if __name__=='__main__':main()
