"""Rational examples of the Vandermonde correction used in the proof."""
from fractions import Fraction as F

def solve(A,b):
    A=[list(map(F,row))+[F(y)] for row,y in zip(A,b)]
    n=len(A)
    for i in range(n):
        k=next(k for k in range(i,n) if A[k][i])
        A[i],A[k]=A[k],A[i]
        p=A[i][i]
        A[i]=[x/p for x in A[i]]
        for k in range(n):
            if k!=i:
                p=A[k][i]
                A[k]=[x-p*y for x,y in zip(A[k],A[i])]
    return [row[-1] for row in A]

def moment(mu,r):
    return sum((a*s**r for s,a in mu),F(0))

def check():
    k=F(1,100)
    theta=F(1,2)
    eps2=theta/(1/k**2-(1-theta))
    L=[(k**2,1/k**2)]
    H=[(F(1),1-theta),(eps2,theta/eps2)]
    assert [moment(L,r) for r in range(2)]==[moment(H,r) for r in range(2)]==[1/k**2,1]
    cases=0
    for m in range(2,9):
        cs=list(map(F,range(1,m+2)))
        V=[[c**r for c in cs] for r in range(m+1)]
        d=[moment(H,r)-moment(L,r) for r in range(m+1)]
        assert d[:2]==[0,0]
        columns=[solve(V,[int(i==j) for i in range(m+1)]) for j in range(m+1)]
        bounds=[sum((abs(columns[r][j]*d[r]) for r in range(2,m+1)),F(0)) for j in range(m+1)]
        for R in [10,100,1000]:
            a=solve(V,[d[r]/F(R)**(2*r) for r in range(m+1)])
            assert all(abs(x)*R**4<=B for x,B in zip(a,bounds))
            newL=L+[(R**2*c,x) for c,x in zip(cs,a) if x>0]
            newH=H+[(R**2*c,-x) for c,x in zip(cs,a) if x<0]
            assert all(moment(newL,r)==moment(newH,r) for r in range(m+1))
            assert all(w>0 and s>0 for s,w in newL+newH)
            derivative_correction=sum(abs(x)*R**2*c for x,c in zip(a,cs))
            assert derivative_correction*R**2<=sum(B*c for B,c in zip(bounds,cs))
            cases+=1
    print(f"PASS: {cases} exact Vandermonde moment-matching certificates (m=2..8)")

if __name__=="__main__":
    check()
