"""Exact rational spectral brackets for a fractional threshold witness."""
from fractions import Fraction as F

def quotient(m, C, d, s):
    m=list(map(F,m));b=sum(m);n=len(m)
    Q=[[F(0) for _ in range(n+1)] for _ in range(n+1)]
    Q[0][0]=F(d)
    for i in range(n):
        Q[0][i+1]=s*s*m[i]/b;Q[i+1][0]=F(1)
        for j in range(n):Q[i+1][j+1]=m[j]*C[i][j]-(C[i][i] if i==j else 0)
    return Q

def upper(Q,z):
    # Symmetrizable by a positive diagonal. Leading principal minors of zI-Q
    # equal those of the symmetric similar matrix; use Schur pivots.
    a=[[F(z)*(i==j)-x for j,x in enumerate(row)] for i,row in enumerate(Q)]
    n=len(a)
    for k in range(n):
        p=a[k][k]
        if p<=0:return False
        for i in range(k+1,n):
            c=a[i][k]/p
            for j in range(k+1,n):a[i][j]-=c*a[k][j]
    return True

def bracket(Q,hi=20,den=2**24):
    l=0;r=hi*den
    assert not upper(Q,F(l,den)) and upper(Q,F(r,den))
    while r-l>1:
        m=(l+r)//2
        if upper(Q,F(m,den)):r=m
        else:l=m
    return F(l,den),F(r,den)

def threshold(n,code):
    C=[[0]*n for _ in range(n)]
    for i in range(1,n):
        for j in range(i):C[i][j]=C[j][i]=(code>>(i-1))&1
    return C

def total(m,C,d,s):
    D=[[1-x for x in row] for row in C]
    a=bracket(quotient(m,C,d,s));b=bracket(quotient(m,D,1-d,s))
    return a[0]+b[0],a[1]+b[1]

def main():
    n=7;s=F(21,10)
    frac=total([5,F(1,2),F(3,2)],[[1,1,0],[1,0,0],[0,0,0]],0,s)
    census=[(total([1]*n,threshold(n,code),0,s),code) for code in range(1<<(n-1))]
    best=max(census,key=lambda x:x[0][1]);gap=frac[0]-best[0][1]
    print('fractional bracket',frac,tuple(map(float,frac)))
    print('best integer upper',best,tuple(map(float,best[0])))
    print('gap',gap,float(gap))
    assert gap>F(4,100)
if __name__=='__main__':main()
