#!/usr/bin/env python3
"""Generate every three-seven-fiber orbit; independently verify the terminal rejects.

Usage: python3 three_high_replay77.py ./three_high77
The C++ executable must be built from three_high77.cpp. Python uses actual
F2^4 x F5^4 sums and full four-variable truncated products, not the C++ CRT
box masks or its reduced tensor product.
"""
import itertools as I
import collections as C
import subprocess
import sys
from pathlib import Path

G=tuple(range(4,16))

def patterns():
    def pack(v): return sum(x << (2*i) for i,x in enumerate(v))
    def unpack(x): return tuple((x >> (2*i)) & 3 for i in range(12))
    raw=set()
    for high in I.combinations(range(12),3):
        if G[high[0]]^G[high[1]]^G[high[2]]==0: continue
        for act in I.combinations([i for i in range(12) if i not in high],4):
            v=[0]*12
            for i in high:v[i]=3
            for i in act:v[i]=1
            raw.add(pack(v))
    assert len(raw)==25704
    autom=[]
    for A in I.permutations([1,2,3]):
        for B in I.permutations([1,2,3]):
            for s,t in I.product(range(4),repeat=2):
                hi=(0,*A);lo=(0,*B);shift=(0,s,t,s^t)
                autom.append(tuple(((hi[g>>2]<<2)|(lo[g&3]^shift[g>>2]))-4 for g in G))
    assert len(set(autom))==576
    out=[]
    while raw:
        v=unpack(min(raw));out.append(''.join(map(str,v)))
        raw.difference_update(sum(v[i]<<(2*j) for i,j in enumerate(a)) for a in autom)
    assert len(out)==69
    return out

V=[tuple(i//5**j%5 for j in range(4)) for i in range(625)]
enc=lambda v:sum(v[j]*5**j for j in range(4))
ADD=[[enc(tuple((a[j]+b[j])%5 for j in range(4))) for b in V] for a in V]
NEG=[enc(tuple(-a%5 for a in v)) for v in V]
D=[sum((((w&g).bit_count()&1)<<j) for j,g in enumerate(G)) for w in range(16)]
CL=C.defaultdict(list)
for m in range(4096):
    if m.bit_count()==3:CL[min(m^d for d in D)].append(tuple(i for i in range(12) if m>>i&1))
assert len(CL)==116
TR=list(CL.values())

def tensor(m,Y):
    F={(0,0,0,0):1}
    for g,a in enumerate(m):
        for _ in range(a):
            H=C.defaultdict(int)
            for b,c in F.items():
                for j,u in enumerate(Y[g]):
                    if b[j]<4 and u:
                        e=list(b);e[j]+=1;e=tuple(e)
                        H[e]=(H[e]+2*c*u)%5
            F={b:c for b,c in H.items() if c}
    T={}
    for i,j,k in I.product(range(4),repeat=3):
        e=[4]*4
        for x in (i,j,k):e[x]-=1
        T[i,j,k]=F.get(tuple(e),0)
    def ev(a,b,c):
        return sum(t*a[i]*b[j]*c[k] for (i,j,k),t in T.items())%5
    return ev


def check_record(record):
    _,pat,g,pure,*labels=record.split();m=tuple(map(int,pat));g=int(g)-4
    y=list(map(int,labels));Y=[V[a] for a in y];active={i for i in range(12) if m[i]}
    assert len(y)==12 and g not in active and all(y[i] for i in active)
    # Full actual active positions, with group elements encoded as binary*1024+odd.
    S={0}
    for i in active:
        row=ADD[y[i]];b=G[i]<<10;neg=b|NEG[y[i]]
        for _ in range(2*m[i]+1):
            assert neg not in S, ('active not zero free',pat)
            S|={((z^b)&~1023)|row[z&1023] for z in S}
    ev=tensor(m,Y)
    eqs=[]
    for cl in TR:
        used={i for triple in cl for i in triple}
        if used<=active:
            assert sum(ev(*(Y[i] for i in tr)) for tr in cl)%5==1
        elif used<=active|{g}:
            eqs.append(cl)
    missing=0
    for a in range(1,625):
        if (G[g]<<10)|NEG[a] in S:continue
        missing+=1;Y[g]=V[a]
        assert any(sum(ev(*(Y[i] for i in tr)) for tr in cl)%5!=1 for cl in eqs), (pat,g,a)
    assert missing==int(pure),(missing,pure)
    return missing

if __name__=='__main__':
    ps=patterns();path=Path('three_high_patterns_all77.txt');path.write_text('\n'.join(ps)+'\n')
    if len(sys.argv)>1:
        p=subprocess.run([sys.argv[1],str(path)],capture_output=True,text=True,check=True)
        print(p.stderr.splitlines()[-1]);Path('three_high_dead77.txt').write_text(p.stdout)
        assert 'patterns 69 excluded 69 ' in p.stderr.splitlines()[-1]
        assert 'top pass 160 no domain 160 ' in p.stderr.splitlines()[-1]
    records=Path('three_high_dead77.txt').read_text().splitlines();assert len(records)==160 and all(x.startswith('DEAD ') for x in records)
    pure=[check_record(x) for x in records]
    assert pure.count(0)==33
    print('Independent terminal verification: 160/160, including 33 pure subset-sum empty domains.')
