"""Independent exact determinant and endpoint reserve certificate; no float arithmetic."""
from collections import Counter
from itertools import permutations
from math import factorial, prod

def mul_linear(a,b,c):
    out=[0]*(len(a)+1)
    for i,x in enumerate(a):
        out[i]+=b*x
        out[i+1]+=c*x
    return out

def determinant(d,m,C):
    N=4*m
    q=(2*d,d,d,0)
    fac=[factorial(i) for i in range(m+2*d+4)]
    nf=factorial(N)
    terms=[]
    for p in permutations(range(4)):
        v=[(i-p[i],m+q[i]-q[p[i]]) for i in range(4)]
        assert all(b>=a for a,b in v) and sum(b-a for a,b in v)==N
        den=prod(fac[b-a] for a,b in v)
        a,r=divmod(nf,den)
        assert r==0
        sign=(-1)**sum(p[i]>p[j] for i in range(4) for j in range(i+1,4))
        count=Counter(h for a,b in v for h in range(a,b))
        terms.append((sign*a,count))
    common=terms[0][1].copy()
    for _,c in terms:
        common&=c
    D=N-common.total()
    out=[0]*(D+1)
    for a,c in terms:
        v=[a]
        for h,e in sorted((c-common).items()):
            for _ in range(e):
                v=mul_linear(v,C-h,h)
        assert len(v)==D+1
        for i,x in enumerate(v):
            out[i]+=x
    for h,e in sorted(common.items()):
        for _ in range(e):
            out=mul_linear(out,C-h,h)
    assert len(out)==N+1
    return out,D

def test_case(d,m,C):
    N=4*m
    b,D=determinant(d,m,C)
    neg=[j for j,x in enumerate(b) if x<0]
    assert b[-1]==0
    # Opposite endpoint exact derivative, independent of the Schur expression.
    L=m+2*d
    assert b[-2]*prod(L+i for i in range(4))==factorial(N)*C*6
    zeros=[j for j,x in enumerate(b) if x==0]
    if neg:
        return neg,zeros,False
    lo=next(j for j,x in enumerate(b) if x)
    hi=max(j for j,x in enumerate(b) if x)
    degree=N-lo-(N-hi)
    # Strip t and (t+Cs) powers, which preserve the remaining endpoint coordinates.
    # Top coefficient of the quotient need not have the uniform reserve.
    good=all(x>=degree*(C-1)*C**N for x in b[lo:hi])
    return neg,zeros,good

if __name__=="__main__":
    # Independent reproduction of already established cap 147, not a new cap.
    assert test_case(9,145,146)[0]==[1,2]
    neg,zeros,good=test_case(9,145,147)
    assert not neg and zeros==[580] and good
    print("d=9,m=145: exact cap 147, including integer reserve; reproduced",flush=True)
    for d,m in [(13,50),(13,100),(14,80),(15,100),(20,100)]:
        for C in range(m,m+2*d):
            neg,zeros,good=test_case(d,m,C)
            if not neg:
                print("d,m,C,zeros,integer_reserve",d,m,C,zeros,good,flush=True)
                break
        else:
            raise AssertionError((d,m,"no cap within range"))
