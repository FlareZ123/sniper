"""Run after PrimeTriangles30.cpp 10 and 15, using base10.txt/base15.txt.
Exact obstruction to the five-layer aligned shear ansatz in F25.
Elements of F25 are a+5*b, with i^2=2.
"""
from itertools import product
from pathlib import Path
p=5; q=25

def add(a,b): return (a%p+b%p)%p+p*((a//p+b//p)%p)
def mul(a,b): return (a%p*(b%p)+2*(a//p)*(b//p))%p+p*((a%p*(b//p)+(a//p)*(b%p))%p)
def sub(a,b): return add(a, (-(b%p))%p+p*((-(b//p))%p))
A=[[add(a,b) for b in range(q)] for a in range(q)]
M=[[mul(a,b) for b in range(q)] for a in range(q)]

bases=[]
for n,expected,aligned in [(10,324,6),(15,1248,166)]:
    start=len(bases)
    lines=Path(f'base{n}.txt').read_text().splitlines()
    assert len(lines)==expected
    for line in lines:
        v=list(map(int,line.split())); assert len(v)==4*n
        B=[]
        for x,y,X,Y in zip(v[::4],v[1::4],v[2::4],v[3::4]):
            B.append(((X+Y-x-y)%p,(x+y)%p,y,(-X)%p))
        good=True
        for t in range(p):
            cells=[(((1-t)*c0+t*c1+t*(1-t)*b)%p,(a+b*t)%p) for b,a,c0,c1 in B]
            assert len(set(cells))==n
            C=set(cells)
            if t==0 or t==1:
                target={(c,s) for c in range(p) for s in range(p) if (s if t==0 else (-s)%p)>=c}
                if n==10: target={x for x in target if x[0]!=0}
                good &= C==target
            else:
                good &= all(sum((c,s) in C for s in range(p)) in (0,p) for c in range(p))
        if good: bases.append(B)
    assert len(bases)-start==aligned

# Common imaginary affine translation normalizes f_0=0.
D={f:tuple((f[0]+f[1]*t+f[2]*t*t)%p for t in range(p)) for f in product(range(p),repeat=3)}
offsets=[]
def rec(cur,j):
    if j==p: offsets.append(cur);return
    for a,b in product(range(p),repeat=2):
        f=(a,b,-j%p)
        if all(all(x!=y for x,y in zip(D[f],D[g])) for g in cur): rec(cur+[f],j+1)
rec([(0,0,0)],1)
assert len(offsets)==30

# The within-layer test does not depend on the offset, since this is a
# common translation of all c values in each slice.
def cells(B,j,f):
    C=0
    for t in range(p,q):
        off=M[p][A[A[f[0]][M[f[1]][t]]][M[f[2]][M[t][t]]]]
        for b,a,c0,c1 in B:
            c=A[off][A[A[M[sub(1,t)][c0]][M[t][c1]]][M[M[t][sub(1,t)]][b]]]
            s=(a+M[b+p*j][t]%p)%p
            bit=1<<(((t-p)*q+c)*p+s)
            if C&bit: return None
            C|=bit
    return C

zero=(0,0,0)
# For a fixed layer index, imaginary offset does not affect internal collisions.
D0=[[k for k,B in enumerate(bases) if cells(B,j,zero) is not None] for j in range(p)]
assert [len(x) for x in D0]==[7]*p
for fs in offsets:
    dom=[{k:cells(bases[k],j,fs[j]) for k in D0[j]} for j in range(p)]
    changed=True
    while changed and all(dom):
        changed=False
        for j in range(p):
            for k in range(p):
                if j==k:continue
                bad=[a for a,C in dom[j].items() if not any(not(C&E) for E in dom[k].values())]
                for a in bad: del dom[j][a]
                changed |= bool(bad)
    assert not all(dom), (fs,dom)
print('PASS: 6 + 166 aligned bases, 30 normalized offsets, 7 internally disjoint bases per layer; all 30 excluded by pair arc consistency.')
