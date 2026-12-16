#!/usr/bin/env python3
"""Exact obstruction to universal even-preserving parity completion."""
from collections import Counter
from itertools import combinations
rows=[
[4,1,2,6,5,3,7],[7,5,4,6,2,0,3],[3,5,6,0,7,4,1],[1,0,2,5,4,6,7],
[6,3,2,1,7,5,0],[3,4,0,6,1,2,7],[1,2,7,5,4,0,3],[1,0,4,2,5,6,3]]
C=['0134','0135','0146','0156','0347','0356','0367','0456','0457','0567',
   '1235','1236','1256','1346','2357','2367','2567','3456','3457']
C=[tuple(map(int,q)) for q in C]
n=len(rows)
assert all(sorted(row)==[j for j in range(n) if i!=j] for i,row in enumerate(rows))
pos=[{a:j for j,a in enumerate(row)} for row in rows]
def rho(i,a,b):return 1 if pos[i][a]<pos[i][b] else -1
def mask(q):
    ans=[]
    for j,i in enumerate(q):
        a,b,c=[v for v in q if v!=i]
        ans.append((-1)**j*(rho(i,a,b)+rho(i,b,c)+rho(i,c,a)))
    assert all(x in (-1,1) for x in ans)
    return ans
def kind(q):
    s=mask(q)
    return 'o' if s.count(-1)%2 else ('p' if len(set(s))==1 else 'e')
def main():
    allcounts=Counter(kind(q) for q in combinations(range(n),4))
    assert allcounts=={'p':12,'e':24,'o':34}
    counts=Counter(kind(q) for q in C)
    assert counts=={'p':5,'e':14}
    incidences=Counter(t for q in C for t in combinations(q,3))
    assert Counter(incidences.values())=={2:36,4:1}
    assert len(set(C))==19 and len(C)%2!=counts['e']%2
    print('full counts',dict(allcounts),'cycle counts',dict(counts))
    print('triple incidences',dict(Counter(incidences.values())))
    print('even-preserving completion impossible: 19 mod 2 != 14 mod 2')
if __name__=='__main__':main()
