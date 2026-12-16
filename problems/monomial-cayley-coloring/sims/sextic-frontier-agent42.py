#!/usr/bin/env python3
"""Exact independent verifier for the sextic cutoff theorem and two finite witnesses."""
from itertools import product, chain
from fractions import Fraction
from pathlib import Path
import json

F = (1,0,-1,-1,-1,0,1)
def conv(a):
    c = [0]*(len(a)+6)
    for i,x in enumerate(a):
        for j,y in enumerate(F):
            c[i+j] += x*y
    return c
def norm(a): return sum(map(abs,conv(a)))
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def parse(s): return tuple({'+':1,'-':-1,'0':0}[x] for x in s)
def word(s): return ''.join('+' if x==1 else '-' for x in s)
def phase(n,a): return tuple(1 if (i-a)//4%2 else -1 for i in range(n))

UPPER = [
 (2,5,[1,1,-1,-1,-1,-1,1,1],'++'),
 (6,3,[1,-1,1,-1,-1,-1,1,1,1,-1,1,-1],'+++---'),
 (8,5,[0,2,-2,-2,1,0,2,2,0,1,-2,-2,2,0],'++----++'),
 (9,12,[1,5,-5,-4,3,-1,5,5,0,1,-5,-5,3,-2,5],'++----+++')
]
for n,d,x,s in UPPER:
    assert len(x)==n+6 and len(s)==n
    assert [dot(F,x[i:i+7]) for i in range(n)]==[d*y for y in parse(s)]
    assert max(map(abs,x)) in (1,2,5)
    print('upper',n,Fraction(2*d,d-max(map(abs,x))))

assert norm((1,))==5
R3=[(1,0,1),(1,-1,0),(0,1,-1)]
assert all(norm(l)==6 for l in R3)
assert all(any(abs(dot(l,s))>=2 for l in R3) for s in product((-1,1),repeat=3))
R5=[(0,1,-1,0,1),(1,-1,0,1,0),(1,-1,1,-1,1),(1,0,1,0,1)]
assert all(norm(l)==7 for l in R5)
allowed={word(s) for s in product((-1,1),repeat=5) if s[0]==1 and all(abs(dot(l,s))<3 for l in R5)}
assert allowed=={'+----','++---','+++--','++++-'}
D={
 7:[(1,-1,-1,0,-1,0,0),(0,1,-1,-1,0,-1,0),(1,0,1,-1,0,0,-1),(1,0,0,1,-1,0,-1)],
 9:[(0,1,0,1,1,-1,-1,0,-1),(0,1,-3,1,-2,-1,2,0,2),(2,0,2,-1,-2,1,-3,1,0),(1,0,1,1,-1,-1,0,-1,0)],
 10:[(0,1,0,1,1,-1,-1,0,-1,0),(0,0,1,0,1,1,-1,-1,0,-1),(1,0,1,-1,0,0,-1,1,0,1),(1,0,1,1,-1,-1,0,-1,0,0)]
}
for n,rows in D.items():
    exact={s for s in product((-1,1),repeat=n) if s[0]==1 and all(word(s[i:i+5] if s[i]==1 else [-x for x in s[i:i+5]]) in allowed for i in range(n-4))}
    assert exact=={phase(n,a) for a in range(1,5)}
    pairs=[(abs(dot(l,phase(n,a))),norm(l)) for a,l in enumerate(rows,1)]
    assert min(Fraction(a,b) for a,b in pairs)=={7:Fraction(2,5),9:Fraction(5,12),10:Fraction(3,7)}[n]
    print('lower',n,pairs)

ROWS=['+-+-+-+000','0+00+-+-+-','0+-+0+0+-+','00+-00+-0+','000+-0+000','+-+0+0+-+0','+00+-+-+-0','00+0+00+00','0+000+00+0','0+0++--0-0','+0++--0-00','00+0++--0-','+0+-00-+0+']
L=[parse(s) for s in ROWS]
assert [norm(l) for l in L]==[7]*9+[14]*4
left={(1,)+s for s in product((-1,1),repeat=9)}
new=[]
for l in L:
    hit={s for s in left if 7*abs(dot(l,s))>=3*norm(l)}
    new.append(len(hit)); left-=hit
assert not left and new==[232,128,60,37,23,12,7,5,3,2,1,1,1]
print('original norms/coverage',new)
P=[tuple(int(i==j) for j in range(6)) for i in range(6)]
for i in range(6,16):
    P.append(tuple(P[i-2][j]+P[i-3][j]+P[i-4][j]-P[i-6][j] for j in range(6)))
Z=(0,)*6
STEP={s*(i+1):tuple(s*x for x in p) for i,p in enumerate(P) for s in (-1,1)}
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def path(w,E):
    p=Z
    for s in w:
        q=add(p,STEP[s]); assert p!=q
        E.add(tuple(sorted((p,q))));p=q
    assert p==Z
def relation(i): return (i+1,-(i+3),-(i+4),-(i+5),i+7)
def inverse(w): return tuple(-s for s in reversed(w))
def cat(ws,order):
    return [s for i,a in order for s in (ws[i] if a==1 else inverse(ws[i]))]
U=(5,5,3,4,2,2,4,3)
assert all(sum(F[j]*U[(i+j)%8] for j in range(7))%7==0 for i in range(8))
def verify_edges(E,V,N):
    assert len(E)==N and len(set(chain.from_iterable(E)))==V
    assert all((dot(a,U)-dot(b,U))%7 in (2,3,4,5) for a,b in E)
    assert all(tuple(x-y for x,y in zip(a,b)) in STEP.values() for a,b in E)
def original():
    E=set();ws=[relation(i) for i in range(10)]
    for w in ws:path(w,E)
    sw=ca=0
    for l in L:
        w=cat(ws,[(i,a) for i,a in enumerate(l) if a]);path(w,E)
        for i in range(1,len(w)):
            j=i
            while j and abs(w[j])<abs(w[j-1]):
                w[j],w[j-1]=w[j-1],w[j];path(w,E);sw+=1;j-=1
        j=0
        while j+1<len(w):
            if w[j]==-w[j+1]:
                del w[j:j+2];path(w,E);ca+=1;j=max(0,j-1)
            else:j+=1
        assert len(w)==norm(l)
    verify_edges(E,324,783);assert (sw,ca)==(908,123)
    print('original witness',324,783,sw,ca)
def small():
    data=json.loads(Path(__file__).with_name('sextic-small-witness-agent42.json').read_text())
    ws=data['ws']; assert len(ws)==10
    E=set();sw=ca=0
    for i,w in enumerate(ws):
        assert sorted(w)==sorted(relation(i));path(w,E)
    assert sorted(x['l'] for x in data['records'])==sorted(ROWS)
    for rec in data['records']:
        l=parse(rec['l']);order=rec['order']
        assert all(0<=i<10 and a in (-1,1) for i,a in order)
        assert tuple(sum(a for j,a in order if j==i) for i in range(10))==l
        w=cat(ws,order);path(w,E)
        for k in rec['moves']:
            if k>=0:
                assert k+1<len(w)
                w[k],w[k+1]=w[k+1],w[k];sw+=1
            else:
                j=-k-1;assert j+1<len(w) and w[j]==-w[j+1]
                del w[j:j+2];ca+=1
            path(w,E)
        assert len(w)==norm(l)
    verify_edges(E,136,352);assert (sw,ca)==(354,123)
    print('smaller witness',136,352,sw,ca)
if __name__=='__main__':
    original();small()
