"""Independent h=6 upper bound via necessary BFS clique-component partitions.
Uses Agent3's pinned earlier exact profile relaxation; no floating point."""
from fractions import Fraction as F
from itertools import combinations
from collections import Counter
from hashlib import sha1
from pathlib import Path
import runpy

source=Path(__file__).with_name('diameter-profile-agent3.py')
data=source.read_bytes()
assert sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()=='f3b892f192c885079b44548888679ebb8878f70d'
d=runpy.run_path(str(source))
anchor_matrices,profiles,CERTS=(d[k] for k in ('anchor_matrices','profiles','CERTS'))

def parts(seq):
    if not seq:
        yield [];return
    x,*rest=seq
    for p in parts(rest):
        yield [(x,),*p]
        for j in range(len(p)):
            yield [*p[:j],(x,*p[j]),*p[j+1:]]

def part_ok(D,x,q,P):
    n=len(D);layers=D[x]
    for C in P:
        ext=[i for i in range(n) if i not in C]
        for i,j in combinations(C,2):
            if D[i][j]>layers[i]+layers[j]-2*q+1:return False
            if any(abs(D[i][v]-layers[i]-D[j][v]+layers[j])>1 for v in ext):return False
        for i in C:
            for v,w in combinations(ext,2):
                if D[v][w]>D[i][v]+D[i][w]-2*(layers[i]-q)+1:return False
    return True

def layers_ok(D,x=0):
    for q in range(max(D[x])):
        high=[i for i,k in enumerate(D[x]) if k>q]
        if not any(part_ok(D,x,q,p) for p in parts(high)):return False
    return True

special={(5,2,3):(1099,(48,844,252)),(5,2,4):(961,(48,868,90))}
count=checks=0
before=Counter();after=Counter()
for D in anchor_matrices(6):
    n=len(D);key=tuple(D[0][1:]);rs=profiles(D,6);count+=1;checks+=len(rs)
    den,num=special.get(key,CERTS[6][key])
    assert F(sum(num),den)<=F(18,17) and min(num)>=0
    for row in rs:
        if key in special:
            before[key]+=1
            if row not in map(tuple,D) and not layers_ok([D[i]+[row[i]] for i in range(n)]+[list(row)+[0]]):continue
            after[key]+=1
        assert sum(a*2**v for a,v in zip(num,row[1:]))>=den*2**row[0],(D,row)
assert (count,checks)==(144,39213)
assert before=={(5,2,3):550,(5,2,4):621}
assert after=={(5,2,3):533,(5,2,4):611}
print('diameter-six exact upper 18/17 PASS', count,checks,before,after)
