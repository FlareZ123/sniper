"""Exact certificate of the six-element inverse theorem. Python 3, stdlib only."""
from collections import Counter
from itertools import combinations

E = tuple(combinations(range(5), 2))
V = tuple(tuple(2*(i in e)-1 for i in range(5)) for e in E)
def sign(i,j):
    return -1 if set(E[i]) & set(E[j]) else 1

def blocks():
    for k in (1,2,3):
        for b in combinations(range(10),k):
            s = (1,) + tuple(sign(b[0],j) for j in b[1:])
            if all(s[i]*s[j]==sign(b[i],b[j]) for i,j in combinations(range(k),2)):
                yield b

B = tuple(blocks())
BY = {i:tuple(b for b in B if b[0]==i) for i in range(10)}
def parts(R=frozenset(range(10)),k=5):
    if not R:
        if not k: yield ()
        return
    if not k<=len(R)<=3*k: return
    for b in BY[min(R)]:
        if set(b)<=R:
            for tail in parts(R.difference(b),k-1):
                yield (b,)+tail

def matrix(P):
    return tuple(tuple((V[b[0]][i]-sign(b[0],j)*V[j][i])//2 for i in range(5))
                 for b in P for j in b[1:])

def unit(n):
    n=abs(n)
    if not n:return False
    for p in (2,3,5,7):
        while n%p==0:n//=p
    return n==1

def det(M):
    # Fraction-free Bareiss elimination.
    a=[list(r) for r in M]; n=len(a)
    if not n:return 1
    s,prev=1,1
    for j in range(n-1):
        r=next((r for r in range(j,n) if a[r][j]),None)
        if r is None:return 0
        if r!=j:a[r],a[j]=a[j],a[r];s=-s
        p=a[j][j]
        for i in range(j+1,n):
            for k in range(j+1,n):
                z=a[i][k]*p-a[i][j]*a[j][k]
                assert z%prev==0
                a[i][k]=z//prev
            a[i][j]=0
        prev=p
    return s*a[-1][-1]

def minor(M,R,C):
    return det(tuple(tuple(M[i][j] for j in C) for i in R))

def basis(M):
    for k in (4,3,2,1):
        for R in combinations(range(5),k):
            for C in combinations(range(5),k):
                d=minor(M,R,C)
                if unit(d):return R,C,d
    raise AssertionError('no unit minor')

def forms(M,R,C,d):
    # Cramer's rule, without division in G.
    F=tuple(j for j in range(5) if j not in C)
    N=[[0]*len(F) for i in range(5)]
    for k,j in enumerate(F):
        N[j][k]=d
        for l,c in enumerate(C):
            N[c][k]=det(tuple(tuple(-M[i][j] if z==l else M[i][v]
                                    for z,v in enumerate(C)) for i in R))
    return F,tuple(map(tuple,N))+((0,)*len(F),)

def classify(M):
    D=det(M)
    if unit(D):return 'unit determinant'
    R,C,d=basis(M); F,N=forms(M,R,C,d)
    if D==0:
        if len(set(N))!=6:return 'forced collision'
        assert len(F)==1
        a=sorted(x[0] for x in N); g=a[1]-a[0]
        assert g>0 and a==[a[0]+i*g for i in range(6)]
        return 'arithmetic progression'
    assert abs(D)==11 and len(F)==1
    A={x[0]*pow(d,-1,11)%11 for x in N}
    assert len(A)==6 and len({sum(t)%11 for t in combinations(A,3)})==10
    assert min(tuple(sorted((d*x+c)%11 for x in A)) for d in range(1,11)
               for c in range(11))==(0,1,2,4,5,7)
    return 'order-11 exception'

def main():
    assert Counter(map(len,B))=={1:10,2:45,3:60}
    P=tuple(parts())
    assert len(P)==len(set(P))==10305
    counts=Counter(classify(matrix(p)) for p in P)
    expected={'unit determinant':8940,'forced collision':861,
              'arithmetic progression':360,'order-11 exception':144}
    assert counts==expected,counts
    print('admissible partitions:',len(P))
    for k in expected:print(f'{k}: {counts[k]}')
    A={0,1,2,4,5,7}
    sums=Counter(sum(t)%11 for t in combinations(A,3))
    assert sums=={s:2 for s in range(11) if s!=4}
    assert all(len(A&{(a+d)%11 for a in A})==3 for d in range(1,11))
    print('PASS: full classification for groups with no orders 2,3,5,7')

if __name__=='__main__':main()
