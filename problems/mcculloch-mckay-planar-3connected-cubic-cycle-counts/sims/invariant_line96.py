"""Run beside matched_poles96.py; exact graph and mixed-radix checks."""
from matched_poles96 import V, T, tri, state, independently_check, U0, U1

S4=tri(tri(T,V,V),V,V)
S7=tri(V,V,tri(V,T,T,(0,2,1)),(1,2,0))
S12=tri(V,V,tri(V,T,tri(V,V,T),(0,2,1)),(1,2,0))

def G0(p):
    p=(*p[:3],tuple(p[3][i] for i in (2,0,1)))
    p=tri(p,V,V,(2,0,1))
    p=tri(p,V,T,(2,1,0))
    return tri(p,V,V)

def G1(p):
    return tri(tri(tri(p,V,T,(2,0,1)),V,V),V,V)

assert state(S4)==(8,8,4,6)
assert state(S7)==(14,14,7,12)
assert state(S12)==(24,24,12,23)
for seed in (S4,S7,S12):
    independently_check(seed)
    a,b,t,d=state(seed)
    for bit,G in enumerate((G0,G1)):
        p=G(seed)
        assert state(p)==(2*(8*t+2),2*(8*t+2),8*t+2,d+(16+2*bit)*t+2)
        independently_check(p)

weights=[8,14,14,24];width=7;covered=set(range(width+1))
for i in range(100):
    assert weights[0]<=width+1
    assert weights[1]<=2*weights[0]
    assert weights[3]<=2*weights[0]+2*weights[1]
    assert sum(weights)>=7*weights[0]+4
    for w in weights:
        assert w<=width+1
        if i<5:
            covered |= {x+w for x in covered}
            assert len(covered)==width+w+1 and min(covered)==0 and max(covered)==width+w
        width+=w
    weights=[8*w+4 for w in weights]
print('PASS: literal pole graphs, macros, five explicit mixed-radix stages and 100 arithmetic stages')
