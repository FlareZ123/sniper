"""All-block adjacency quotient inverse and exact four-block certificate.
Only Python standard library. Polynomials are lists in ascending powers.
The manuscript proves the general inverse; these are finite cross-checks.
"""
from itertools import product
from math import prod


def norm(a):
    a=list(a)
    while a and a[-1]==0:a.pop()
    return a


def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a):c[i]+=x
    for i,x in enumerate(b):c[i]+=x
    return norm(c)


def scale(a,k):return norm([k*x for x in a])


def mul(a,b):
    if not a or not b:return []
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return norm(c)


def divy(a):
    assert not a or a[0]==0
    return a[1:]


def decompose(f):
    # Horner in x, using x^2=y-x. Output C,B with f=C(y)-x B(y).
    C,D=[],[]
    for v in reversed(f):
        C,D=add([v],[0]+D),add(C,scale(D,-1))
    return C,scale(D,-1)


def compose(C,B):
    y=[0,1,1]
    def sub(a):
        p=[]
        for v in reversed(a):p=add([v],mul(y,p))
        return p
    return add(sub(C),[0]+scale(sub(B),-1))


def forward(a,b):
    assert len(a)==len(b)>=1 and min(a+b)>=1
    A,B=[1],[b[0]]
    for alpha,beta in zip(a[:-1],b[1:]):
        A=add([0]+A,scale(B,-alpha))
        B=add([0]+B,scale(A,beta))
    return compose(add([0]+A,scale(B,-a[-1])),B)


def inverse(f):
    assert len(f)>=3 and len(f)%2==1 and f[-1]==1
    m=(len(f)-1)//2;C,B=decompose(f)
    def posdiv(x,y):
        if not y or x%y or x//y<=0:raise ValueError('not positive integral')
        return x//y
    try:
        a=[posdiv(-C[0],B[0])];b=[]
        A=divy(add(C,scale(B,a[0])))
        for _ in range(m-1):
            b.append(posdiv(B[0],A[0]))
            B=divy(add(B,scale(A,-b[-1])))
            a.append(posdiv(-A[0],B[0]))
            A=divy(add(A,scale(B,a[-1])))
        if A!=[1] or len(B)!=1 or B[0]<=0:return None
        b.append(B[0])
        return tuple(a[::-1]),tuple(b[::-1])
    except (ValueError,IndexError):return None


def quotient(a,b):
    m=len(a);M=[[0]*(2*m) for _ in range(2*m)]
    for i in range(m):
        for j in range(m):
            M[i][m+j]=b[j] if j<=i else 0
            M[m+j][i]=a[i] if j<=i else 0
            M[m+i][m+j]=b[j]-(i==j)
    return M


def charpoly(M):
    # Faddeev-LeVerrier, exact integers, independent of recurrences.
    n=len(M);B=[[int(i==j) for j in range(n)] for i in range(n)];c=[1]
    for k in range(1,n+1):
        B=[[sum(M[i][l]*B[l][j] for l in range(n)) for j in range(n)] for i in range(n)]
        t=-sum(B[i][i] for i in range(n));assert t%k==0
        z=t//k;c.append(z)
        for i in range(n):B[i][i]+=z
    return c[::-1]


def roots(vals):
    f=[1]
    for z in vals:f=mul(f,[-z,1])
    return f


def four_blocks(p,q,r,s):
    # creation order 0^a 1^b 0^c 1^d; roots p,q,-r,-s
    t=p+q-r-s+2
    e2=p*q+r*s-(p+q)*(r+s)
    e3=(p+q)*r*s-p*q*(r+s)
    e4=p*q*r*s
    A=1-t-e2;B=A-e3
    if B<=0 or e4%B:return None
    a=e4//B;cd=A-a*t
    if cd<=0 or B%cd:return None
    b=B//cd;d=t-b
    if d<=0 or cd%d:return None
    c=cd//d
    if min(a,b,c,d)<=0:return None
    return a,b,c,d


if __name__=='__main__':
    nchecked=0
    for m in range(1,5):
        for v in product(range(1,4),repeat=2*m):
            a,b=v[:m],v[m:]
            f=forward(a,b)
            assert f==charpoly(quotient(a,b))
            assert inverse(f)==(a,b)
            nchecked+=1
    print('all-block forward/inverse checked',nchecked)
    sols=[]
    for q in range(1,27):
        for p in range(1,q):
            for r in range(2,q+1):
                for s in range(r+1,q+1):
                    v=four_blocks(p,q,r,s)
                    if v and v[0]>=2:
                        a,b,c,d=v
                        f=roots((p,q,-r,-s))
                        assert inverse(f)==((c,a),(d,b))
                        assert charpoly(quotient((c,a),(d,b)))==f
                        sols.append((sum(v),v,(p,q,r,s)))
    print('genuine four-block spectral radius <=26:',sorted(sols))
    assert min(x[0] for x in sols)==27
    assert [x[1] for x in sols if x[0]==27]==[(6,8,10,3)]
    for j in range(1,101):
        r=9*j*(4*j+1);m=24*j+3
        p=(4*r+1-m)//2;q=(4*r+1+m)//2
        v=(2*r+1,r-1,2*r*(2*r+1)//3,3)
        assert four_blocks(p,q,r,2*r+1)==v
        a,b,c,d=v
        assert charpoly(quotient((c,a),(d,b)))==roots((p,q,-r,-2*r-1))
    print('infinite family first 100 exact checks passed')
