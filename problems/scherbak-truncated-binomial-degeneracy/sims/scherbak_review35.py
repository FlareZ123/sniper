"""Independent exact Wronskian review: direct Leibniz determinant, no CAS.
All coefficient lists are in ascending powers of x. Also checks the source
question's regular point by direct scaled derivative evaluation.
"""
from itertools import permutations
from math import comb, prod


def derivative(p, r=1):
    for _ in range(r):
        p = [i*a for i, a in enumerate(p) if i]
    return p


def multiply(a,b):
    if not a or not b:
        return []
    out = [0]*(len(a)+len(b)-1)
    for i, ai in enumerate(a):
        for j, bj in enumerate(b):
            out[i+j] += ai*bj
    return out


def add(a,b,sgn=1):
    out=[0]*max(len(a),len(b))
    for i,v in enumerate(a): out[i]+=v
    for i,v in enumerate(b): out[i]+=sgn*v
    while out and out[-1]==0: out.pop()
    return out


def wronskian(d,degrees):
    cols=[[comb(d,j) for j in range(m+1)] for m in degrees]
    k=len(cols)
    M=[[derivative(p,r) for p in cols] for r in range(k)]
    result=[]
    for perm in permutations(range(k)):
        parity=sum(perm[i]>perm[j] for i in range(k) for j in range(i+1,k))
        term=[1]
        for i,j in enumerate(perm): term=multiply(term,M[i][j])
        result=add(result,term,(-1)**parity)
    return result


def scaled_at_minus_third(p):
    if not p: return 0
    d=len(p)-1
    return sum(a*(-1)**j*3**(d-j) for j,a in enumerate(p))


def main():
    w3=wronskian(9,[1,2,3]);w4=wronskian(9,[1,2,3,5]);w5=wronskian(9,[1,2,3,5,9]);
    assert w3==[0,0,18144,54432]
    assert w4==[0,0,0,18289152,109734912,164602368]
    assert w5==[0]*5+[221225582592*comb(5,i) for i in range(6)]
    assert scaled_at_minus_third(w3)==scaled_at_minus_third(w4)==scaled_at_minus_third(derivative(w4))==0
    assert scaled_at_minus_third(derivative(w3))!=0 and scaled_at_minus_third(derivative(w4,2))!=0
    assert scaled_at_minus_third(w5)!=0
    for q in range(7):
        for m in (1,2,3,5,9):
            lhs=derivative([comb(9+q,j) for j in range(m+q+1)],q)
            rhs=[prod(range(10,10+q))*comb(9,j) for j in range(m+1)]
            assert lhs==rhs
    print('PASS: independent exact W3/W4/W5 coefficients; W3 simple, W4 exactly double, W5 regular; derivative lifts q=0..6')

if __name__=='__main__': main()
