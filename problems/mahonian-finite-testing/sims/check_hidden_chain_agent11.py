#!/usr/bin/env python3
"""Exact degree-ten Mahonian Q27 counterexample; auxiliary-bit chain."""
from collections import Counter
from fractions import Fraction as Q
from itertools import product
from math import comb
from random import Random

# Active four-state orbit: first coordinate is inv-1, second is weightless.
BITS={(1,3,2):(0,0),(2,1,3):(0,1),(2,3,1):(1,0),(3,1,2):(1,1)}
ORIENT={b:p for p,b in BITS.items()}
SYMS=[(r,s,t) for r in range(4) for s in range(r,4) for t in range(s,4)]
# A form code is a bitmask: 1=a, 2=b, 3=a xor b.
RULES={('B','F',0):(0,2),('F','B',0):(2,2),('B','F',1):(2,3),
       ('F','B',1):(3,3),('B','F',2):(3,1)}

def std(w):
    d={v:i+1 for i,v in enumerate(sorted(w))}
    assert len(d)==len(w)
    return tuple(d[v] for v in w)

def marker(w,i):
    return 0<i<len(w)-3 and max(w[i-1],w[i+3])<min(w[i:i+3])

def bits(w,i):
    return BITS.get(std(w[i:i+3])) if marker(w,i) else None

def sign(w,i):
    return 'F' if w[i-1]>w[i+3] else 'B'

def symbol(w,i):
    a=w[i:i+3]
    return SYMS.index(tuple(sum(x<y for x in a) for y in sorted(w[i+4:i+7])))

def row(w,i):
    j=i+4
    if bits(w,i) is None or bits(w,j) is None or not w[i-1]>w[j+3]:
        return (1,0)
    return RULES.get((sign(w,i),sign(w,j),symbol(w,i)),(1,0))

def ev(form,ab):
    a,b=ab
    return ((form&1)*a)^(((form>>1)&1)*b)

def correction(w,i):
    A,B=row(w,i)
    if B==0:return 0
    ab=bits(w,i); cd=bits(w,i+4)
    return (ev(A,ab)^ev(B,cd))-ab[0]

def inv(w):
    return sum(a>b for i,a in enumerate(w) for b in w[i+1:])

def statistic(w):
    return inv(w)+sum(correction(w,i) for i in range(1,len(w)-3) if marker(w,i))

def pattern_value(w):
    n=len(w); total=0
    for length in range(2,10):
        for start in range(n-length+1):
            z=w[start:start+length]
            c=int(z[0]>z[-1])
            if length==9:c+=correction(z,1)
            assert c in (0,1,2)
            total+=c
    total+=sum(w[i]>w[j] for i in range(n) for j in range(i+9,n))
    return total

def active(w):return [i for i in range(1,len(w)-3) if bits(w,i) is not None]

def matrix(w):
    ms=active(w); pos={i:j for j,i in enumerate(ms)}; rows=[]
    for i in ms:
        A,B=row(w,i)
        z=A<<(2*pos[i])
        if B:z|=B<<(2*pos[i+4])
        rows.append(z)
    return ms,rows

def dependency_sets(rows):
    result=[]
    for s in range(1<<len(rows)):
        z=0
        for i,r in enumerate(rows):
            if s>>i&1:z^=r
        if z==0:result.append(s)
    return result

def choose_gap(lo,hi,n,used):
    if not n:return []
    d=2
    while True:
        v=[lo+(hi-lo)*Q(k,d) for k in range(1,d) if lo+(hi-lo)*Q(k,d) not in used]
        if len(v)>=n:return v[:n]
        d*=2

def make_chain(symbols,first='B'):
    triples=[(Q(3),Q(4),Q(5))];used=set(triples[0]); n=len(symbols)+1
    for code in symbols:
        a,b,c=triples[-1]; cuts=[Q(2),a,b,c,c+1]; target=SYMS[code]
        z=[]
        for j in range(4):z+=choose_gap(cuts[j],cuts[j+1],target.count(j),used)
        assert len(z)==3 and z==sorted(z);used.update(z);triples.append(tuple(z))
    guards=[Q(-4*(i//2)+(1 if i%2 else 0)) for i in range(n+1)]
    if first=='F':guards=[Q(-4*((i+1)//2)+(1 if not i%2 else 0)) for i in range(n+1)]
    w=[]
    for g,t in zip(guards,triples):w.extend((g,t[0],t[2],t[1]))
    w.append(guards[-1]);return std(w)

def witness():return make_chain([0,0,1,1,2])

def set_bits(w,ms,choices):
    z=list(w)
    for i,ab in zip(ms,choices):
        t=sorted(z[i:i+3]);z[i:i+3]=[t[k-1] for k in ORIENT[ab]]
    return tuple(z)

def main():
    w=witness();ms,rows=matrix(w)
    print('witness:',','.join(map(str,w)))
    print('marker starts:',ms,'forms:',[row(w,i) for i in ms])
    assert len(w)==25 and ms==list(range(1,22,4))
    assert [row(w,i) for i in ms]==[(0,2),(2,2),(2,3),(3,3),(3,1),(1,0)]
    assert dependency_sets(rows)==[0,63]
    C=inv(w);assert all(bits(w,i)==(0,0) for i in ms)
    h0,h1=Counter(),Counter()
    for ab in product(BITS.values(),repeat=6):
        z=set_bits(w,ms,ab)
        assert matrix(z)==(ms,rows)
        a,b=inv(z),statistic(z)
        assert a==C+sum(x[0] for x in ab)
        assert pattern_value(z)==b
        h0[a-C]+=1;h1[b-C]+=1
    assert all(h0[k]==64*comb(6,k) and h1[k]-h0[k]==64*(-1)**k*comb(6,k) for k in range(7))
    print('fiber PASS: 4096 orientations, C =',C,', excess 64 q^C(1-q)^6')
    rng=Random(20261206)
    for _ in range(1000):
        n=rng.randrange(1,90);z=list(range(n));rng.shuffle(z)
        assert pattern_value(z)==statistic(z)
    for _ in range(3000):
        n=rng.randrange(1,12);z=make_chain([rng.randrange(20) for _ in range(n-1)],rng.choice(['B','F']))
        ms,rows=matrix(z);ds=dependency_sets(rows)
        assert all(s.bit_count()%6==0 for s in ds)
        assert all(len(z)>=25 or s==0 for s in ds)
        ab=[rng.choice(list(BITS.values())) for _ in ms];zz=set_bits(z,ms,ab)
        assert matrix(zz)==(ms,rows) and pattern_value(zz)==statistic(zz)
    print('1000 arbitrary permutations and 3000 typed chains PASS')

if __name__=='__main__':main()
