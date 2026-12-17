"""Finite seed and reset checks for the all-depth binary Mahler density theorem."""
from fractions import Fraction
from random import Random
from verify_binary_mahler141 import (add, mul, gp, red, artin_hasse, witt, normalized)


def mat_setup(D):
    m = 1 << D
    M = 2*D
    v = witt(1,D,150)[-1]
    E = [red((x,0),m) for x in artin_hasse(2*M-1)]
    W = [[[mul(gp((1,1),d,m),mul(gp(v,l,m),E[l],m),m)
           if (l := b+2*d-c) >= 0 else (0,0)
           for d in range(M)] for c in range(M)] for b in (0,1)]
    def step(row,b):
        out = [(0,0)]*M
        for c in range(M):
            for d in range(M):
                out[d] = add(out[d],mul(row[c],W[b][c][d],m),m)
        return out
    def zeros(row):
        for _ in range(M): row = step(row,0)
        return row
    base = [[(int(c==d),0) for d in range(M)] for c in range(M)]
    V = zeros(base[0])
    assert V[0] == (1,0) and all(zeros(row)==[(0,0)]*M for row in base[1:])
    assert step(V,0) == V
    def motif(n):
        row=V
        for j in range(6): row=step(row,(n>>j)&1)
        return row[0]
    return [motif(n) for n in (3,5,9,17,33)]


def inv(x,m):
    a,b=x
    t=pow(a*a+b*b,-1,m)
    return (a*t%m,-b*t%m)


def generated(gs,m):
    seen={(1,0)}; todo=[(1,0)]
    while todo:
        x=todo.pop()
        for g in gs:
            y=mul(x,g,m)
            if y not in seen: seen.add(y); todo.append(y)
    return seen


def main():
    assert artin_hasse(6)==[Fraction(x) for x in (1,1,1,Fraction(2,3),Fraction(2,3),Fraction(7,15),Fraction(16,45))]
    seed=mat_setup(3)
    assert seed==[(6,5),(5,6),(7,6),(1,4),(1,0)]
    for D in range(3,8):
        m=1<<D; gs=mat_setup(D)
        assert [(a%8,b%8) for a,b in gs]==seed
        ratios=[mul(x,inv(gs[-1],m),m) for x in gs]
        assert len(generated(ratios,m))==2**(2*D-1)
        print('reset and generation mod',m,'passed',flush=True)
    rng=Random(141)
    D=3; m=1<<D; M=2*D; J=24
    gs=mat_setup(D)
    for k in (0,1,2,13):
        for _ in range(5):
            lo=rng.randrange(1<<(J-M)); hi=rng.randrange(1<<10)
            old=lo+(33<<J)+(hi<<(J+6+M))
            u=normalized(k,old,D)
            for n,g in zip((3,5,9,17,33),gs):
                new=lo+(n<<J)+(hi<<(J+6+M))
                assert normalized(k,new,D)==mul(u,mul(g,inv(gs[-1],m),m),m)
    print('100 separated-motif replacement identities passed',flush=True)

if __name__=='__main__':main()
