#!/usr/bin/env python3
"""Independent characteristic-free polynomial certificates for Elsholtz Q9.8.
Uses only the Python standard library. All polynomial coefficients are integers.
Print the compact certificate used by Q98Direct92.lean; no field-size cutoff.
"""
from itertools import product, combinations_with_replacement
from collections import Counter

L=12
Z=(0,)*L
def p(*c):
    assert len(c)<=L
    return tuple(c)+(0,)*(L-len(c))
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def scale(a,c): return tuple(c*x for x in a)
def mul(a,b):
    c=[0]*L
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                if y:
                    assert i+j<L
                    c[i+j]+=x*y
    return tuple(c)
def mm(a,b):
    return tuple(add(mul(a[2*i],b[j]),mul(a[2*i+1],b[2+j])) for i in range(2) for j in range(2))
I=(p(1),Z,Z,p(1));A=(Z,p(-1),p(1),p(-1));B=(p(0,1),p(-1,-1,-1),p(1),p(-1,-1))
As=[I,A,mm(A,A)];Bs=[I,B,mm(B,B)]
reps=[I]+[mm(Bs[i],As[j]) for i in [1,2] for j in [1,2]]
base=(p(0,1),p(1,0,1),p(2,0,1),p(3,0,1))
D={}
for es in product(range(5),range(3),range(3),range(3)):
    if es[0]+2*sum(es[1:])>=L:continue
    q=p(1)
    for e,f in zip(es,base):
        for _ in range(e):q=mul(q,f)
    for sign in [-1,1]: D[scale(q,sign)]=''.join(map(str,es))+('+' if sign==1 else '-')

def cases():
    for i in range(5):
        for j in range(i,5):
            for r,s in product(range(3),repeat=2):
                if i==j and r==s==0:continue
                M=mm(mm(As[r],reps[j]),Bs[s])
                for sign in [1,-1]:
                    yield (i,j,r,s,sign),tuple(add(a,scale(b,-sign)) for a,b in zip(reps[i],M))

def cert(P):
    terms=[scale(mul(a,p(*([0]*shift+[1]))),s) for a in P for shift in range(3) for s in [-1,1]]
    for n in range(1,5):
        for ids in combinations_with_replacement(range(len(terms)),n):
            q=tuple(sum(col) for col in zip(*(terms[i] for i in ids)))
            if q in D:return D[q]+''.join(chr(65+i) for i in ids)
    raise AssertionError('no certificate')

def main():
    rows=list(cases()); assert len(rows)==260
    certificates=[cert(P) for _,P in rows]
    def pack(s):
        a,b,c,d=map(int,s[:4])
        v=2*(a+5*b+25*c+125*d)+(s[4]=='+')
        return v+1024*sum((ord(t)-64)*32**i for i,t in enumerate(s[5:]))
    print(', '.join(map(str,map(pack,certificates))))
    print('certificate sizes:',dict(sorted(Counter(len(s)-5 for s in certificates).items())))
    # Verify explicit converse collisions via divisibility in Z[x].
    tests=[((0,0,1,2,1),base[0]),((0,1,1,1,-1),base[1]),((0,2,2,1,-1),base[2]),((2,3,1,2,1),base[3])]
    dd=dict(rows)
    def degree(q):return max((i for i,c in enumerate(q) if c),default=-1)
    def divides(f,g):
        assert f[degree(f)]==1
        while degree(g)>=degree(f):
            d=degree(g)-degree(f);c=g[degree(g)]
            g=add(g,scale(mul(f,p(*([0]*d+[1]))),-c))
        return g==Z
    for k,f in tests:
        assert all(divides(f,g) for g in dd[k]), k
    print('PASS: all four exceptional factors give explicit collisions')
if __name__=='__main__':main()
