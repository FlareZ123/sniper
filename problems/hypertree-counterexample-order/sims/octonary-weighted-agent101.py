"""Exact finite arithmetic in the octonary weighted-support reduction."""
from fractions import Fraction as F

for v in range(39,44):
    delta=43-v
    T=2*v-64
    M=v-36
    for degree in range(2,6):
        a=v-1-7*degree
        assert degree+7*F(a,8+a)>6
    a=M+1
    lower=min(F(degree-6)+7*F(max(a,v-1-7*degree),
              8+max(a,v-1-7*degree)) for degree in range(2,7))
    assert (8+a)*lower>T
    coef=7-F(8+M,7-delta)
    assert coef>0
    cap=F(T)/coef
    assert cap<5
    print(v,"A cap",cap)
    if v>=41:
        assert 4<v-36
        for A in range(2,T//7+1):
            assert delta+A<5
            assert v-(T-7*A)>v-8-A
        b0=v-9
        T1=T-7
        gaps=[]
        for g in range(v-T1,b0+1):
            h=2*(v-g)-T1
            U=F(g*delta**2+9*(2*delta+1),5)
            gaps.append(6*h-U-(b0-g)*(14+delta))
        assert min(gaps)>0
        print(v,"A=1 Schur gap",min(gaps))
assert 38-5>30
assert 24+7>28
assert 39-18//2>29
print("PASS")
