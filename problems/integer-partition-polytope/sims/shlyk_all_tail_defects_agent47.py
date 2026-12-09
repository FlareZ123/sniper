"""Exact diagnostics for all-defects and normalized-tail compression.

Not a partition census; the theorem uses an analytic proof.
"""
from fractions import Fraction
from random import Random
from math import gcd


def step(state, b):
    out = []
    for s in state:
        if s % 2 == 0:
            out.extend((s//2,s//2))
        elif b > s:
            return None
        else:
            out.append((s+b)//2)
            if s > b:
                out.append((s-b)//2)
    return tuple(sorted(out))


def sums(weights):
    out = [0]
    for c in weights:
        out += [x+c for x in out]
    return out


def in_module(t, weights, modulus):
    return t >= 0 and any(x <= t and (t-x) % modulus == 0 for x in sums(weights))


def check_core(g, seq):
    a=len(seq); P=2**a
    c=[2**i*b for i,b in enumerate(seq)]
    h=sum(c)-P+1
    assert seq[-1] >= 3 and h >= P
    state=(g,); mult=[]; exceptions=[]
    for i,b in enumerate(seq):
        s=min(state)
        nxt=step(state,b)
        assert nxt is not None
        if s%2==0:
            d=s//2
        elif s==b:
            d=s
        else:
            d=(s-b)//2
        m=2*d//gcd(d,b)
        tail_h=sum(2**j*(seq[j]-1) for j in range(i+1,a))//2**(i+1)
        m=min(m,2*max(1,(tail_h+b-1)//b))
        if i==a-1: m=2
        assert in_module(m*c[i], c[i+1:],P)
        if 2*m>g: exceptions.append(i)
        mult.append(m); state=nxt
    assert len(exceptions)<=1
    L=sum((m-1)*v for m,v in zip(mult,c))
    assert 2*(L-h)<=g*h
    assert 2*max(m*v+1 for m,v in zip(mult,c))<=g*h+10
    if g==4: assert P<=4
    if g==5: assert 2*P<=h+4


def check_tail(g, defects, h):
    r=len(defects); X=2**r
    e=[]; total=0
    for d in defects:
        e.append(total+d);total+=e[-1]
    E=total; H=h+E; p=g*X//2; delta=E-p
    assert p+delta==E and delta>=0
    m=max(Fraction(e[j],2**j) for j in range(r))
    assert X*m<=E+max(p,delta)
    if r>=2 and defects[1]==0:
        assert max(Fraction(e[j],2**j) for j in range(1,r))*X<=E+delta
        assert 2*e[0]-e[1]==g
        cmax=Fraction(g*h,2)+delta+Fraction(g,2)+1
    else:
        if r>=2: assert delta>=X
        cmax=Fraction(g*h,2)+max(p,delta)+1
    assert 2*X*cmax<=Fraction(H*H,2)+5*H
    assert 2*X*(Fraction(g*h,2)+5)<=Fraction(H*H,2)+5*H
    assert 2*X*(g+1)<=5*H


def main():
    rng=Random(4713078); core_count=0; tail_count=0
    for g in range(4,101):
        for _ in range(250):
            seq=[]; state=(g,)
            for i in range(rng.randint(1,9)):
                odds=[s for s in state if s%2]
                cap=min(odds) if odds else 2*g+1
                b=rng.randrange(1,cap+1,2)
                state=step(state,b)
                seq.append(b)
            while seq and seq[-1]==1: seq.pop()
            if seq:
                check_core(g,seq);core_count+=1
        for _ in range(250):
            defects=[g]+[rng.choice([0,0,4,rng.randint(4,200)]) for _ in range(rng.randrange(0,12))]
            check_tail(g,defects,rng.randint(2,10000));tail_count+=1
    print(f'PASS {core_count} accepted nonpure cores; {tail_count} exact tail budgets')


if __name__=='__main__': main()
