#!/usr/bin/env python3
"""Exact rank of the ternary trace-line-sum system, k=1,...,6.
No external packages. Two integer bitplanes encode rows over F_3.
"""
import sys
MODULI = {1:(1,),2:(1,0),3:(1,0,2),4:(1,0,1,1),5:(1,0,0,0,2),6:(1,0,0,0,1,1)}

def check(k):
    n=3**k; modulus=MODULI[k]; powers=[3**i for i in range(k)]
    digits=[tuple(a//p%3 for p in powers) for a in range(n)]
    def add(a,b):
        return sum(((x+y)%3)*p for x,y,p in zip(digits[a],digits[b],powers))
    def neg(a):
        return sum((-x%3)*p for x,p in zip(digits[a],powers))
    def mul(a,b):
        v=[0]*(2*k-1)
        for i,x in enumerate(digits[a]):
            for j,y in enumerate(digits[b]): v[i+j]+=x*y
        for i in range(2*k-2,k-1,-1):
            c=v[i]%3
            for j,x in enumerate(modulus):v[i-k+j]-=c*x
        return sum(v[i]%3*powers[i] for i in range(k))
    def power(a,e):
        z=1
        while e:
            if e&1:z=mul(z,a)
            a=mul(a,a);e//=2
        return z
    def trace(a):
        s=0
        for _ in range(k):s=add(s,a);a=power(a,3)
        assert s<3
        return s
    negs=[neg(a) for a in range(n)]
    trace_table=[trace(a) for a in range(n)]
    # Every nonzero element invertible: independently certifies the field.
    inv=[0]+[power(a,n-2) for a in range(1,n)]
    assert all(mul(a,inv[a])==1 for a in range(1,n))
    full=(1<<(k*n))-1; pivots={}; equations=0
    def plus(u,v):
        a,b=u;c,d=v
        z=full^(a|b);w=full^(c|d)
        return ((a&w)|(z&c)|(b&d),(b&w)|(z&d)|(a&c))
    for c in range(1,n):
        if c>negs[c]:continue
        coeffs=[trace_table[mul(p,inv[c])] for p in powers]
        one=sum(1<<i for i,u in enumerate(coeffs) if u==1)
        two=sum(1<<i for i,u in enumerate(coeffs) if u==2)
        seen=set()
        for a in range(n):
            if a in seen:continue
            line=(a,add(a,c),add(a,negs[c]));seen.update(line)
            assert len(set(line))==3
            row=(sum(one<<(k*x) for x in line),sum(two<<(k*x) for x in line))
            equations+=1
            while row[0]|row[1]:
                bit=(row[0]|row[1])&-(row[0]|row[1])
                is_two=bool(row[1]&bit)
                if bit not in pivots:
                    pivots[bit]=row[::-1] if is_two else row;break
                row=plus(row,pivots[bit] if is_two else pivots[bit][::-1])
    nullity=k*n-len(pivots)
    expected=(5*k*k-k)//2
    print(f'k={k} q=3 size={n} equations={equations} variables={k*n} rank={len(pivots)} nullity={nullity} expected={expected}',flush=True)
    assert nullity==expected

if __name__=='__main__':
    for k in map(int,sys.argv[1:] or ['1','2','3','4','5']):check(k)
