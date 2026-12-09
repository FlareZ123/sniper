#!/usr/bin/env python3
"""Exact independent replay of Agent60's eight-state compiler and two clocks.

No author code or external packages. The unbounded theorem is analytic.
"""
from collections import Counter
from itertools import product
from math import gcd, prod

ID = tuple(range(8))
ALPHA = (1, 0, 3, 2, 5, 4, 7, 6)
P = (2, 1, 3, 4, 5, 6, 7, 0)
Q = (0, 2, 4, 6, 1, 3, 5, 7)


def inverse(p):
    out = [0]*len(p)
    for i, x in enumerate(p):
        out[x] = i
    return tuple(out)


def compose(p, q):
    return tuple(p[q[i]] for i in range(len(p)))


def eval_word(word):
    out = ID
    for gate in word:
        out = compose(gate, out)
    return out


def invert_word(word):
    return [inverse(gate) for gate in reversed(word)]


def negate(word):
    return invert_word(word)+[ALPHA]


def and_words(a, b):
    return ([inverse(Q)]+a+[inverse(P)]+b+[P]+invert_word(a)
            +[inverse(P)]+invert_word(b)+[P, Q])


def truth(m, table, quantifiers, i=0, prefix=0):
    if i == m:
        return (table >> prefix) & 1
    a = truth(m, table, quantifiers, i+1, prefix)
    b = truth(m, table, quantifiers, i+1, prefix | (1 << i))
    return (a & b) if quantifiers[i] else (a | b)


def expanded(m, table, quantifiers, i=0, prefix=0):
    if i == m:
        return [ALPHA if (table >> prefix) & 1 else ID]
    a = expanded(m, table, quantifiers, i+1, prefix)
    b = expanded(m, table, quantifiers, i+1, prefix | (1 << i))
    return and_words(a,b) if quantifiers[i] else negate(and_words(negate(a),negate(b)))


class Indexed:
    def __init__(self, m, table, quantifiers):
        self.m, self.table, self.qs = m, table, quantifiers
        self.length = [0]*(m+1)
        self.length[m] = 1
        for i in range(m-1,-1,-1):
            self.length[i] = 4*self.length[i+1]+(6 if quantifiers[i] else 11)

    def gate(self,i,prefix,j):
        assert 0 <= j < self.length[i]
        if i == self.m:
            return ALPHA if (self.table >> prefix) & 1 else ID
        if self.qs[i]:
            return self.agate(i,prefix,j,False)
        if j == self.length[i]-1:
            return ALPHA
        return inverse(self.agate(i,prefix,self.length[i]-2-j,True))

    def cgate(self,i,prefix,branch,j,negated,rev):
        child = self.length[i+1]
        size = child+int(negated)
        if rev:
            return inverse(self.cgate(i,prefix,branch,size-1-j,negated,False))
        if negated:
            if j == child:
                return ALPHA
            return inverse(self.gate(i+1,prefix | (branch<<i),child-1-j))
        return self.gate(i+1,prefix | (branch<<i),j)

    def agate(self,i,prefix,j,negated):
        child = self.length[i+1]+int(negated)
        segments=[inverse(Q),(0,False),inverse(P),(1,False),P,
                  (0,True),inverse(P),(1,True),P,Q]
        for segment in segments:
            if len(segment)==8:
                if j==0:
                    return segment
                j-=1
            else:
                if j<child:
                    return self.cgate(i,prefix,segment[0],j,negated,segment[1])
                j-=child
        raise AssertionError('missing segment')


def odd_primes():
    n=3
    while True:
        if all(n%d for d in range(2,int(n**.5)+1)):
            yield n
        n+=2


def exact_clock_parameters(m):
    iterator=odd_primes()
    u=v=1
    pu=[]
    pv=[]
    while u<=m:
        p=next(iterator);pu.append(p);u*=p
    while v<=m:
        p=next(iterator);pv.append(p);v*=p
    period=u*v
    bits=(period-1).bit_length()
    total=1<<bits
    b=(total*pow(v,-1,u))%u
    a=(total-b*v)//u
    assert gcd(u,v)==1 and u%2 and v%2
    assert a>=1 and b>=1 and a*u+b*v==total
    assert u>m and v>m and prod(pu+pv)==period
    return u,v,period,bits,a,b


def permutation_power(p, n):
    answer=list(range(len(p)))
    current=list(p)
    while n:
        if n&1:
            answer=[current[x] for x in answer]
        n//=2
        if n:
            current=[current[x] for x in current]
    return answer


def cycle_spectrum(p):
    seen=bytearray(len(p))
    result=Counter()
    for start in range(len(p)):
        if seen[start]:
            continue
        current=start
        size=0
        while not seen[current]:
            seen[current]=1
            size+=1
            current=p[current]
        assert current==start
        result[size]+=1
    return result


def exact_clock(word,is_true):
    u,v,period,bits,a,b=exact_clock_parameters(len(word))
    total=1<<bits
    boundary=a*u
    substep=[0]*(8*total)
    for clock in range(total):
        origin=0 if clock<boundary else boundary
        length=u if clock<boundary else v
        phase=(clock-origin)%length
        base=clock-phase
        next_clock=base+(phase+1)%length
        assert 0<=next_clock<total
        gate=word[phase] if phase<len(word) else ID
        for payload in range(8):
            substep[8*clock+payload]=8*next_clock+gate[payload]
    assert len(set(substep))==len(substep)
    expected=Counter({u:8*a,v:8*b}) if is_true else Counter({2*u:4*a,2*v:4*b})
    assert cycle_spectrum(substep)==expected
    full=permutation_power(substep,period)
    fixed=sum(i==x for i,x in enumerate(full))
    assert fixed==(8*total if is_true else 0)
    assert all(full[full[i]]==i for i in range(len(full)))
    return len(full),period,bits


def tiled_clock(word,is_true,s):
    period=1
    for p in odd_primes():
        period*=p
        if period>len(word):
            break
    bits=(period-1).bit_length()+s
    total=1<<bits
    cycles=total//period
    covered=cycles*period
    rem=total-covered
    assert 0<rem<period and (s==0 or rem*(1<<s)<total)
    substep=list(range(8*total))
    for clock in range(covered):
        phase=clock%period
        base=clock-phase
        next_clock=base+(phase+1)%period
        gate=word[phase] if phase<len(word) else ID
        for payload in range(8):
            substep[8*clock+payload]=8*next_clock+gate[payload]
    assert len(set(substep))==len(substep)
    expected=Counter({1:8*rem,period:8*cycles}) if is_true else Counter({1:8*rem,2*period:4*cycles})
    assert cycle_spectrum(substep)==expected
    full=permutation_power(substep,period)
    fixed=sum(i==x for i,x in enumerate(full))
    assert fixed==(8*total if is_true else 8*rem)
    assert all(full[full[i]]==i for i in range(len(full)))
    return len(full)


def main():
    beta=compose(P,compose(ALPHA,inverse(P)))
    w=eval_word([ALPHA,beta,inverse(ALPHA),inverse(beta)])
    assert beta==(7,2,1,4,3,6,5,0)
    assert w==(4,5,6,7,0,1,2,3)
    assert compose(Q,compose(w,inverse(Q)))==ALPHA
    assert compose(ALPHA,ALPHA)==ID
    assert all(ALPHA[i]!=i for i in range(8))
    for a,b in product(range(2),repeat=2):
        assert eval_word(and_words([ALPHA if a else ID],[ALPHA if b else ID]))==(ALPHA if a and b else ID)
    cases=gates=exact_cases=exact_states=tiled_cases=tiled_states=0
    periods=set()
    for m in range(4):
        for qs in product(range(2),repeat=m):
            for table in range(1<<(1<<m)):
                t=truth(m,table,qs)
                word=expanded(m,table,qs)
                indexed=Indexed(m,table,qs)
                assert len(word)==indexed.length[0]
                for j,gate in enumerate(word):
                    assert indexed.gate(0,0,j)==gate
                    gates+=1
                assert eval_word(word)==(ALPHA if t else ID)
                word=negate(word)
                assert eval_word(word)==(ID if t else ALPHA)
                cases+=1
                if m<=2:
                    count,period,_=exact_clock(word,t)
                    exact_cases+=1;exact_states+=count;periods.add(period)
                if m<=1 or (m==2 and table in (0,15,6,8)):
                    for s in (0,1,3):
                        tiled_states+=tiled_clock(word,t,s)
                        tiled_cases+=1
    print('PASS exact A8 commutator, all Boolean gates, fixed-point-free involution')
    print(f'PASS QBF cases={cases}, exact indexed gates={gates}')
    print(f'PASS exact-cover full permutations: cases={exact_cases}, states={exact_states}, periods={sorted(periods)}')
    print(f'PASS tiled positive-count full permutations: cases={tiled_cases}, states={tiled_states}')


if __name__=='__main__':
    main()
