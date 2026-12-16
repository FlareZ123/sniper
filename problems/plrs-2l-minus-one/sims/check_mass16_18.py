#!/usr/bin/env python3
"""Independent exact check of the census ledger and every passing PLRS."""
from collections import Counter
from hashlib import sha256
from pathlib import Path
import sys

# (L, period, multiset of nonzero deficit exponents, nonnegative period numerator)
CERTS = [
 (64, 60, [12, 13, 14, 15, 24, 25, 26, 27, 36, 37, 38, 39, 48, 49, 50, 51], [12, 13, 14, 15, 28, 29, 30, 31, 44, 45, 46, 47]),
 (128, 126, [14, 15, 28, 29, 42, 43, 56, 57, 70, 71, 84, 85, 98, 99, 112, 113], [14, 15, 30, 31, 46, 47, 62, 63, 78, 79, 94, 95, 110, 111]),
 (256, 255, [15, 30, 45, 60, 75, 90, 105, 120, 135, 150, 165, 180, 195, 210, 225, 240], [15, 31, 47, 63, 79, 95, 111, 127, 143, 159, 175, 191, 207, 223, 239]),
 (14, 30, [2, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 11], [2, 3, 4, 5, 8, 9, 14, 14, 15, 15, 20, 21, 24, 25, 26, 27]),
 (20, 18, [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17], [2, 3, 6, 7, 10, 11, 14, 15]),
 (24, 10, [2, 3, 4, 5, 6, 7, 8, 9, 14, 15, 16, 17, 18, 19, 20, 21], [2, 3, 6, 7]),
 (32, 6, [2, 3, 4, 5, 10, 11, 12, 13, 18, 19, 20, 21, 26, 27, 28, 29], [2, 3]),
 (12, 7, [2, 3, 3, 4, 4, 5, 5, 5, 6, 6, 6, 7, 7, 8, 8, 9], [2, 3, 3, 4]),
 (32, 30, [2, 4, 6, 8, 10, 12, 14, 15, 16, 17, 19, 21, 23, 25, 27, 29], [2, 5, 8, 11, 14, 15, 18, 21, 24, 27]),
 (24, 20, [3, 4, 6, 7, 9, 10, 10, 11, 12, 13, 13, 14, 16, 17, 19, 20], [3, 4, 8, 9, 10, 11, 15, 16]),
 (52, 51, [3, 6, 9, 12, 15, 18, 21, 24, 27, 30, 33, 36, 39, 42, 45, 48], [3, 7, 11, 15, 19, 23, 27, 31, 35, 39, 43, 47]),
 (56, 27, [3, 6, 9, 12, 15, 18, 21, 24, 31, 34, 37, 40, 43, 46, 49, 52], [3, 7, 11, 15, 19, 23]),
 (64, 15, [3, 6, 9, 12, 19, 22, 25, 28, 35, 38, 41, 44, 51, 54, 57, 60], [3, 7, 11]),
 (24, 20, [4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19], [4, 5, 6, 7, 12, 13, 14, 15]),
 (32, 12, [4, 5, 6, 7, 8, 9, 10, 11, 20, 21, 22, 23, 24, 25, 26, 27], [4, 5, 6, 7]),
 (64, 30, [4, 8, 12, 15, 16, 19, 23, 27, 36, 40, 44, 47, 48, 51, 55, 59], [4, 9, 14, 15, 20, 25]),
 (56, 54, [6, 7, 12, 13, 18, 19, 24, 25, 30, 31, 36, 37, 42, 43, 48, 49], [6, 7, 14, 15, 22, 23, 30, 31, 38, 39, 46, 47]),
 (64, 30, [6, 7, 12, 13, 18, 19, 24, 25, 38, 39, 44, 45, 50, 51, 56, 57], [6, 7, 14, 15, 22, 23]),
 (120, 119, [7, 14, 21, 28, 35, 42, 49, 56, 63, 70, 77, 84, 91, 98, 105, 112], [7, 15, 23, 31, 39, 47, 55, 63, 71, 79, 87, 95, 103, 111]),
 (128, 63, [7, 14, 21, 28, 35, 42, 49, 56, 71, 78, 85, 92, 99, 106, 113, 120], [7, 15, 23, 31, 39, 47, 55]),
 (32, 24, [8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23], [8, 9, 10, 11, 12, 13, 14, 15]),
 (64, 60, [8, 9, 16, 17, 24, 25, 30, 31, 32, 33, 38, 39, 46, 47, 54, 55], [8, 9, 18, 19, 28, 29, 30, 31, 40, 41, 50, 51]),
 (128, 126, [8, 16, 24, 32, 40, 48, 56, 63, 64, 71, 79, 87, 95, 103, 111, 119], [8, 17, 26, 35, 44, 53, 62, 63, 72, 81, 90, 99, 108, 117]),
]
DELAYED = (20, [2, 3, 4, 5, 10, 11, 12, 12, 13, 13, 14, 14, 15, 15, 16, 17])

def check_identity(L,p,v,P):
    assert len(v)==16 and min(v)>=2 and max(v)<L
    assert min(P)>=0 and max(P)<p
    # (1-z^L+(1-z)V) P = (1-z^p)V, all exact coefficients.
    prod=[i+j for i in v for j in P]
    assert Counter(P+prod+[p+i for i in v])==Counter([L+j for j in P]+[a+1 for a in prod]+v)
    # Reconstruct the literal PLRS coefficients and run its recurrence independently.
    vc=Counter(v); r=[1+vc[i] for i in range(L)]
    c=[2*r[i-1]-r[i] for i in range(1,L)]+[2*r[-1]]
    assert c[0]==1 and c[-1]>0 and min(c)>=0
    assert sum(cj*2**(L-j) for j,cj in enumerate(c,1))==2**L
    H=[1]; s=1
    pc=Counter(P)
    assert pc[0]==0
    # Check more than both the finite Brown test and one full period.
    for n in range(1,2*L+2*p+1):
        x=sum(c[j-1]*H[n-j] for j in range(1,min(n,L)+1)) + int(n<L)
        assert 1+s-x==pc[n%p], (L,n)
        H.append(x); s+=x

def check_delayed(L,v):
    vc=Counter(v); r=[1+vc[i] for i in range(L)]
    c=[2*r[i-1]-r[i] for i in range(1,L)]+[2*r[-1]]
    assert c == [1,0,2,2,2,3,1,1,1,0,2,1,3,3,3,4,2,3,1,2]
    assert c[0]==1 and min(c)>=0 and c[-1]>0
    assert sum(cj*2**(L-j) for j,cj in enumerate(c,1))==2**L
    H=[1]; s=1; gaps=[0]
    for n in range(1,41):
        x=sum(c[j-1]*H[n-j] for j in range(1,min(n,L)+1)) + int(n<L)
        gaps.append(1+s-x); H.append(x); s+=x
    assert min(gaps[:40])>=0 and gaps[40]==-2
    assert H[40]==889877164620
    assert gaps == [0,0,1,1,0,0,0,0,1,1,0,0,1,1,1,1,0,0,1,1,0,0,0,0,0,0,0,0,1,1,0,0,2,2,1,1,0,0,2,2,-2]

def main(paths):
    rows={}; passes=[]
    for file in paths:
        for line in Path(file).read_text().splitlines():
            if line.startswith('K '):
                f=line.split(); k=int(f[1]); assert k not in rows; rows[k]=line
            elif line.startswith('PASS '):
                f=line.split(); assert f[1]=='E=16'; L=int(f[2].split('=')[1]); v=tuple(map(int,f[3].split('=')[1].strip(',').split(','))); passes.append((L,v))
    assert sorted(rows)==list(range(2,240))
    assert sha256(('\n'.join(rows[k] for k in sorted(rows))+'\n').encode()).hexdigest()=='ea2b27b2ff8940789bba50024d1ffd0f0f07ce119b1f6c62b3c1b2b12ac08be7'
    data={k:dict(zip(rows[k].split()[2::2],map(int,rows[k].split()[3::2]))) for k in rows}
    for key,n in [('nodes',1438338534),('profiles',350),('lengths',1042),('passes',24),('spanprune',81275400)]: assert sum(d[key] for d in data.values())==n
    assert max(k for k in rows if data[k]['profiles'])==15
    assert max(d['maxL'] for d in data.values())==256
    assert sorted(passes)==sorted([(L,tuple(v)) for L,p,v,P in CERTS]+[(DELAYED[0],tuple(DELAYED[1]))])
    for L,p,v,P in CERTS: check_identity(L,p,v,P)
    check_delayed(*DELAYED)
    print('PASS 238 k-values, 23 exact infinite identities, literal delayed witness at n=40, ledger')
if __name__=='__main__':
    if len(sys.argv)<2: raise SystemExit('usage: check_mass16_18.py census*.txt')
    main(sys.argv[1:])
