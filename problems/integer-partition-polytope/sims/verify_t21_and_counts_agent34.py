from fractions import Fraction as F
from itertools import combinations

w=(7,17,20,25,31)
x=(1,)*5
v=((1,0,0,0,3),(1,4,0,1,0),(0,0,0,4,0),(0,0,5,0,0),(9,1,1,0,0))
z=(3,2,1,1,0)

def fiber(w,n):
    def rec(i,r,tail):
        if i==0:
            if r%w[0]==0:
                yield (r//w[0],)+tail
        else:
            for j in range(r//w[i]+1):
                yield from rec(i-1,r-j*w[i],(j,)+tail)
    return set(rec(len(w)-1,n,()))

def solve(vs,y):
    # Independent columns only; sufficient by minimality of a shortest representation.
    m=[[F(v[i]) for v in vs]+[F(y[i])] for i in range(len(y))]
    r=0
    for j in range(len(vs)):
        k=next((k for k in range(r,len(m)) if m[k][j]),None)
        if k is None:
            return None
        m[k],m[r]=m[r],m[k]
        d=m[r][j];m[r]=[a/d for a in m[r]]
        for k in range(len(m)):
            if k!=r and m[k][j]:
                d=m[k][j];m[k]=[a-d*b for a,b in zip(m[k],m[r])]
        r+=1
    if any(row[-1] for row in m[r:]):
        return None
    return tuple(row[-1] for row in m[:r])

def inside(vs,y):
    a=solve(vs,y)
    return a is not None and min(a)>=0 and sum(a)==1

def main():
    Y=fiber(w,100)
    assert len(Y)==12
    assert set(v)|{x,z} <= Y
    assert tuple(sum(q*a[i] for q,a in zip((7,5,4,4,1),v)) for i in range(5))==(21,)*5
    assert tuple(6-2*v[0][i]-v[1][i]-v[2][i]-v[3][i] for i in range(5))==z
    assert {y for y in Y if inside(v,y)}==set(v)|{x,z}
    assert {y for y in Y if inside(v[:4]+(z,),y)}==set(v[:4])|{x,z}
    assert solve(v[:4]+(z,),x)==(F(1,3),F(1,6),F(1,6),F(1,6),F(1,6))
    for k in range(1,5):
        for vs in combinations(sorted(Y-{x}),k):
            assert not inside(vs,x)
    g=[1]
    b=[1]*502
    for n in range(1,501):
        g.append(sum(g[:(n-1)//2+1]))
    for n in range(1,502):
        b[n]=b[n-1]+(b[n//2] if n%2==0 else 0)
    assert all(2*g[n]==b[n+1] for n in range(1,501))
    print("PASS: t21 exact fiber, clean replacement, no <=4 representation; binary count recurrence through 500")

if __name__=="__main__":
    main()
