"""Independent exact verifier. Usage: python3 verify_alternating_symmetric_agent10.py [certificate path].
Group elements are lexicographic ranks in permutations, restricted to even ones for A_d.
No random search or C++ code is used for verification.
"""
from itertools import permutations, combinations
from pathlib import Path
import sys


def mul(p,q): return tuple(p[i] for i in q)
def inv(p): return tuple(p.index(i) for i in range(len(p)))
def even(p): return sum(p[i]>p[j] for i,j in combinations(range(len(p)),2))%2==0

def group(d,alt):
    return [p for p in permutations(range(d)) if not alt or even(p)]

def maximal(G,A,B):
    U={mul(a,b) for a in A for b in B}
    assert len(U)==len(A)*len(B)
    assert all(any(mul(a,g) in U for a in A) for g in G)

def cyclic6(G,alt):
    h=list(G[0]);h[:3]=[1,2,0];h[3],h[4]=h[4],h[3]
    if alt:h[5],h[6]=h[6],h[5]
    h=tuple(h);H=[G[0]]
    for _ in range(5):H.append(mul(H[-1],h))
    assert len(set(H))==6 and mul(H[-1],h)==G[0] and set(H)<=set(G)
    return H

def completion(G,A,H):
    """Check every left H coset can contain A in a consecutive pair."""
    seen=set();A=set(A)
    for x in G:
        if x in seen:continue
        block=[mul(x,h) for h in H];seen.update(block)
        present=A.intersection(block)
        assert any(present<={block[j],block[(j+1)%6]} for j in range(6))
    assert seen==set(G)

def adj(x,y):
    a,b=x;c,d=y
    return (b==c and a!=d) or (d==a and c!=b)

def matching(d,edges):
    V={(a,b) for a in range(d) for b in range(d) if a!=b}; used=set()
    for x,y in edges:
        assert x in V and y in V and x not in used and y not in used and adj(x,y)
        used.update([x,y])
    assert all(not adj(x,y) for x,y in combinations(V-used,2))
    return len(edges)

# Vertex transitive perfect matching theorem and Sumner also give these matching gaps.
# Direct finite examples avoid reliance on them for the alternating/symmetric theorem.
M6=[('01','14'),('02','21'),('03','32'),('04','43'),('05','54'),('10','51'),('12','20'),('13','30'),('15','53'),('23','31'),('24','41'),('25','42'),('34','40'),('35','52'),('45','50')]
N6=[('23','52'),('25','50'),('20','32'),('04','10'),('03','35'),('01','15'),('24','43'),('13','34'),('14','31'),('05','30'),('12','41'),('42','54'),('02','40'),('45','51')]
M7=[('01','50'),('02','21'),('03','32'),('04','43'),('05','40'),('06','65'),('10','61'),('12','20'),('13','30'),('14','42'),('15','53'),('16','64'),('23','31'),('24','41'),('25','51'),('26','63'),('34','45'),('35','52'),('36','62'),('46','54'),('56','60')]
N7=[('05','53'),('46','62'),('40','64'),('16','63'),('01','60'),('03','36'),('25','32'),('21','52'),('51','65'),('35','50'),('04','30'),('12','31'),('14','43'),('56','61'),('34','41'),('20','42'),('02','24'),('15','54'),('06','10')]
def edges(ls):return [(tuple(map(int,x)),tuple(map(int,y))) for x,y in ls]
assert (matching(6,edges(M6)),matching(6,edges(N6)))==(15,14)
assert (matching(7,edges(M7)),matching(7,edges(N7)))==(21,19)
print('ordered-pair graph: d=6 maximal sizes 14,15; d=7 sizes 19,21')

path=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('alternating_symmetric_agent10.cert')
groups={};counts=set()
for line in path.read_text().splitlines():
    ls=[s.strip().split() for s in line.split('|')];tag,k=ls[0];k=int(k)
    d=int(tag[1]);alt=tag[0]=='a'
    G=groups.setdefault((d,alt),group(d,alt)) if (d,alt) not in groups else groups[d,alt]
    def decode(row):
        indices=list(map(int,row));assert all(0<=i<len(G) for i in indices) and len(indices)==len(set(indices));return [G[i] for i in indices]
    A=decode(ls[1]);assert len(A)==k
    assert (tag,k) not in counts;counts.add((tag,k))
    if tag=='s5f':
        t=(1,0,2,3,4);assert not set(A).intersection(mul(a,t) for a in A)
        assert {mul(a,inv(b)) for a in A for b in A}==set(G)
        continue
    if tag=='s5':
        B,C=map(decode,ls[2:]);assert len(B)!=len(C)
        maximal(G,A,B);maximal(G,A,C)
        if k<14:continue
    H=cyclic6(G,alt);completion(G,A,H)
    maximal(G,A,[H[0],H[3]])
    B3=[H[0],H[2],H[4]]
    assert len({mul(a,b) for a in A for b in B3})==3*k
assert counts=={('s5',k) for k in range(2,15)}|{('s6',48),('a7',120),('a8',840),('s5f',41)}
print('13 S5 R witnesses (k=2..14), 3 bridge witnesses, S5 F upper witness: PASS')
