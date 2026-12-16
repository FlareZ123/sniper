#!/usr/bin/env python3
"""Independent exact check of the census ledger and every passing PLRS."""
from collections import Counter
from hashlib import sha256
from pathlib import Path
import sys

# (L, period, multiset of nonzero deficit exponents, binary period numerator)
CERTS = [
 (15,12,[2,3,4,4,5,6,6,7,8,8,9,10,10,11,12],[2,3,4,7,8,9]),
 (33,32,list(range(2,31,2)),list(range(2,30,3))),
 (45,8,[2,4,6,11,13,15,20,22,24,29,31,33,38,40,42],[2,5]),
 (65,64,list(range(4,61,4)),list(range(4,60,5))),
 (75,24,[4,8,12,16,20,29,33,37,41,45,54,58,62,66,70],[4,9,14,19]),
 (45,40,[10,11,12,13,14,20,21,22,23,24,30,31,32,33,34],[10,11,12,13,14,25,26,27,28,29]),
 (75,72,[12,13,14,24,25,26,36,37,38,48,49,50,60,61,62],[12,13,14,27,28,29,42,43,44,57,58,59]),
 (225,224,list(range(14,211,14)),list(range(14,210,15))),
]

def check_identity(L,p,v,P):
    assert len(v)==15 and min(v)>=2 and max(v)<L
    assert len(P)==len(set(P)) and min(P)>=0 and max(P)<p
    # (1-z^L+(1-z)V) P = (1-z^p)V, all exact coefficients.
    prod=[i+j for i in v for j in P]
    assert Counter(P+prod+[p+i for i in v])==Counter([L+j for j in P]+[a+1 for a in prod]+v)
    # Reconstruct the literal PLRS coefficients and run its recurrence independently.
    vc=Counter(v); r=[1+vc[i] for i in range(L)]
    c=[2*r[i-1]-r[i] for i in range(1,L)]+[2*r[-1]]
    assert c[0]==1 and c[-1]>0 and min(c)>=0
    assert sum(cj*2**(L-j) for j,cj in enumerate(c,1))==2**L
    H=[1]; s=1
    assert 0==int(0 in P)
    # Check more than both the finite Brown test and one full period.
    for n in range(1,2*L+2*p+1):
        x=sum(c[j-1]*H[n-j] for j in range(1,min(n,L)+1)) + int(n<L)
        assert 1+s-x==int(n%p in P), (L,n)
        H.append(x); s+=x

def main(paths):
    rows={}; passes=[]
    for file in paths:
        for line in Path(file).read_text().splitlines():
            if line.startswith('K '):
                f=line.split(); k=int(f[1]); assert k not in rows; rows[k]=line
            elif line.startswith('PASS '):
                f=line.split(); assert f[1]=='E=15'; L=int(f[2].split('=')[1]); v=tuple(map(int,f[3].split('=')[1].strip(',').split(','))); passes.append((L,v))
    assert sorted(rows)==list(range(2,210))
    assert sha256(('\n'.join(rows[k] for k in sorted(rows))+'\n').encode()).hexdigest()=='9019265166e0ae848d3e12a169868c3a7c35a7d5b44ed808dedd722af61c53a2'
    data={k:dict(zip(rows[k].split()[2::2],map(int,rows[k].split()[3::2]))) for k in rows}
    for key,n in [('nodes',340050376),('profiles',200),('lengths',565),('passes',8),('spanprune',16567165)]: assert sum(d[key] for d in data.values())==n
    assert max(k for k in rows if data[k]['profiles'])==14
    assert max(d['maxL'] for d in data.values())==225
    assert sorted(passes)==sorted((L,tuple(v)) for L,p,v,P in CERTS)
    for L,p,v,P in CERTS: check_identity(L,p,v,P)
    print('PASS 208 k-values, 8 exact polynomial identities, literal recurrence and ledger')
if __name__=='__main__':
    if len(sys.argv)<2: raise SystemExit('usage: check_mass15_18.py census*.txt')
    main(sys.argv[1:])
