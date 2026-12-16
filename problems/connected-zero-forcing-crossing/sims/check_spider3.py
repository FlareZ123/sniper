"""Exact three-leaf comparison replay. Python 3, no dependencies."""
from itertools import combinations
from random import Random

def poly(a):
    n=sum(a)+1
    f=[0]*n
    for i in range(a[0]+1):
        for j in range(a[1]+1):
            for k in range(a[2]+1):
                if sum(t==l for t,l in zip((i,j,k),a))<=1:
                    f[i+j+k]+=1
    return f

def poschoose2(t):
    return (t+1)*(t+2)//2 if t>=0 else 0

def box(v,e,C):
    return max(0,min(v+1,e,e+C-1-v))

def prefix(v,e,C):
    return poschoose2(v)-poschoose2(v-e)-poschoose2(v-C)+poschoose2(v-e-C)

def J(v,a,e,C):
    return prefix(v,e,C)-prefix(v-a,e,C)+box(v,e,C)

def Jmax(a,e,C):
    v=C-1 if e==1 else max(C,min(C+e-2,(e+C+a-2)//2))-1
    return J(v,a,e,C)

def oriented(A,B):
    a=A[0];d=B[0]-a;e=B[-1]-A[-1];b=B[1];c=A[-1]
    assert d>=1 and e>=1 and A==(a,b+d+e,c) and B==(a+d,b,c+e) and b>=a+d and c>=b+d+e
    return a,b,c,d,e

def compare(A,B):
    """Return -1 if F_A<=F_B strictly, +1 reverse, 0 equal, None incomparable."""
    A=tuple(sorted(A));B=tuple(sorted(B));assert sum(A)==sum(B)
    if A==B:return 0
    if A[0]<=B[0] and A[-1]>=B[-1]:return -1
    if A[0]>=B[0] and A[-1]<=B[-1]:return 1
    if A[0]>B[0]:
        c=compare(B,A);return None if c is None else -c
    a,b,c,d,e=oriented(A,B)
    return -1 if d*(b-a)>=Jmax(a,e,c-b-d) else None

def difference(A,B):
    a,b,c,d,e=oriented(A,B);L=sum(A);C=c-b-d;z=b+d-1;P=d*(b-a)
    def g(j):return box(j-a,d,b-a)-box(j-b-d,e,C)
    def S(j):return prefix(j-a,d,b-a)-prefix(j-b-d,e,C)
    D=[]
    for j in range(L+1):
        t=j-1;u=L-2-j
        val=S(t)+S(u)+g(u)-P+e*C
        val2=S(t) if t<z else S(u)+g(u) if u<z else P-J(u-b-d,a,e,C)
        assert val==val2,(A,B,j,val,val2)
        D.append(val)
    return D

def signs(d):return [1 if x>0 else -1 for x in d if x]

def replay(limit=60):
    count=0;cross=0;oriented_count=0;first=None
    for L in range(3,limit+1):
        trees=[(a,b,L-a-b) for a in range(1,L//3+1) for b in range(a,(L-a)//2+1)]
        polys={A:poly(A) for A in trees}
        for A,B in combinations(trees,2):
            D=[b-a for a,b in zip(polys[A],polys[B])]
            s=signs(D);sc=sum(a!=b for a,b in zip(s,s[1:]))
            ans=compare(A,B)
            assert s and sc in (0,2)
            if sc==2:
                assert ans is None;cross+=1
                first=L+1 if first is None else first
            else:assert ans == -s[0]
            if A[0]<B[0] and A[-1]<B[-1]:
                assert D==difference(A,B);oriented_count+=1
                a,b,c,d,e=oriented(A,B)
                C=c-b-d
                assert Jmax(a,e,C)==max(J(v,a,e,C) for v in range(C+e+a))
            count+=1
        if L>=9:
            A=(1,4,L-5);B=(2,2,L-4);D=[b-a for a,b in zip(poly(A),poly(B))]
            s=signs(D);assert sum(a!=b for a,b in zip(s,s[1:]))==2
            assert D.count(-1)==L-8 and min(D)==-1
    assert first==10
    print(f'Exhaustive: {count} distinct three-leaf pairs, {oriented_count} majorization-incomparable, {cross} crossing, first order {first}, through n={limit+1}')
    rng=Random(261202)
    for _ in range(100000):
        a=rng.randrange(1,10**18);e=rng.randrange(1,10**18);C=e+rng.randrange(10**18)
        v=C-1 if e==1 else max(C,min(C+e-2,(e+C+a-2)//2))-1
        mx=J(v,a,e,C)
        assert mx==Jmax(a,e,C) and mx>=J(v-1,a,e,C) and mx>=J(v+1,a,e,C)
        assert mx>=J(rng.randrange(C+e+a),a,e,C)
    print('100000 exact large-integer peak checks passed')

if __name__=='__main__':replay()
