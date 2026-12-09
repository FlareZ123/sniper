"""Independent non-isomorphism certificate from pair-cycle types."""
from collections import defaultdict
from itertools import combinations
from pathlib import Path
import sys

def decode(s):
    assert len(s)==105
    q=[[i if i==j else -1 for j in range(15)] for i in range(15)]
    t=0
    for j in range(1,15):
        for i in range(j):
            q[i][j]=q[j][i]=ord(s[t])-97;t+=1
    assert all(0<=q[i][j]<15 and q[i][q[i][j]]==j for i in range(15) for j in range(15))
    return q

def profile(q):
    M=[[() for j in range(15)] for i in range(15)]
    for a,b in combinations(range(15),2):
        unseen=set(range(15))-{a,b,q[a][b]}
        lens=[]
        while unseen:
            x=min(unseen);l=0
            while x in unseen:
                unseen.remove(x);x=q[a][q[b][x]];l+=1
            lens.append(l)
        M[a][b]=M[b][a]=tuple(sorted(lens))
    return tuple(sorted(tuple(sorted(M[a])) for a in range(15)))

if __name__=='__main__':
    rows=[l.split() for l in Path(sys.argv[1] if len(sys.argv)>1 else 'quotient.txt').read_text().splitlines()]
    signatures=defaultdict(list)
    for r in rows:signatures[profile(decode(r[1]))].append(int(r[0]))
    assert len(rows)==len(signatures)==80
    print('80 valid representatives with 80 distinct pointwise pair-cycle profiles')
