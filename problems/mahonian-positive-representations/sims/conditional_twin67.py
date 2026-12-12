#!/usr/bin/env python3
"""Exact narrow-MAK conditional-mean and paired-second-moment certificates.
No external dependencies. Uses the universal A104 pivot basis (rank 34).
"""
from itertools import permutations
from fractions import Fraction

PIV = [0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30]
TYPES = {p:i for i,p in enumerate(permutations(range(3)))}
def typ(a,b,c):
    return TYPES[(int(b<a)+int(c<a),int(a<b)+int(c<b),int(a<c)+int(b<c))]

def raw(w):
    n=len(w); a,b=w[:2]; c,d=w[-2:]; f=[0]*50
    f[typ(a,b,w[2])]+=1; f[6+typ(w[-3],c,d)]+=1
    for i in range(1,n-3): f[12+typ(*w[i:i+3])]+=1
    for y in w[1:-1]: f[18+typ(a,y,d)]+=1
    for y in w[2:]: f[24+typ(a,b,y)]+=1
    for i in range(1,n-1): f[30+typ(a,w[i],w[i+1])]+=1
    for y in w[:-2]: f[36+typ(y,c,d)]+=1
    for i in range(n-2): f[42+typ(w[i],w[i+1],d)]+=1
    f[48+int(a>d)]+=1
    return f

def append(v,t):
    return tuple(x+int(x>t) for x in v)+(t+1,)

def mak(w):
    return sum(z+sum(z<y<u for y in w[i+2:])
               for i,(u,z) in enumerate(zip(w,w[1:])) if u>z)

def hrow(m,a,c,t):
    return (2*t-m, (2*t-a+1) if t<a else 0,
            (2*t-m-a) if t>=a else 0, (2*t-c+1) if t<c else 0,
            (2*t-m-c) if t>=c else 0)

def increments(v):
    m=len(v); c=v[-1]; tops=[a for a,b in zip(v,v[1:]) if a>b]
    return [sum(s>t for s in tops)+(t+1)*(t<c) for t in range(m+1)]

def modrank(rows,p=1009):
    B={}
    for row in rows:
        r=[x%p for x in row]
        for j in range(len(r)):
            if not r[j]: continue
            if j in B:
                c=r[j]; r=[(x-c*y)%p for x,y in zip(r,B[j])]
            else:
                c=pow(r[j],-1,p); B[j]=[(c*x)%p for x in r]; break
    return len(B)

def dot(x,y): return sum(a*b for a,b in zip(x,y))
def det(rows):
    A=[list(map(Fraction,r)) for r in rows]; n=len(A); d=Fraction(1)
    for j in range(n):
        i=next((i for i in range(j,n) if A[i][j]),None)
        if i is None: return 0
        if i!=j: A[i],A[j]=A[j],A[i]; d=-d
        q=A[j][j]; d*=q
        for i in range(j+1,n):
            c=A[i][j]/q; A[i]=[x-c*y for x,y in zip(A[i],A[j])]
    return d

def main():
    rows=[]; checks=0
    for m in (3,4,5,6):
        for v in permutations(range(1,m+1)):
            xs=[]; hs=[]; M=mak(v); gs=increments(v)
            for t in range(m+1):
                w=append(v,t); f=raw(w); xs.append([f[i] for i in PIV]); h=hrow(m,v[0],v[-1],t); hs.append(h)
                R=sum(1 if y<w[-1] else -1 for y in w[:-1]); E=f[18:24]; RA=f[36:42]
                assert h==(R,E[4]-E[5],E[0]-E[1],RA[1]-RA[3],RA[2]-RA[4])
                assert mak(w)==M+gs[t]; checks+=1
            assert all(sum(x)==0 for x in zip(*hs))
            if m<=5: rows.append([sum(x) for x in zip(*xs)])
        if m<=5:
            rank=modrank(rows); assert rank=={3:6,4:21,5:29}[m]; print('prefix length',m,'mean-row rank mod 1009',rank)
    pairs=[((1,2,3,4),(1,3,2,4)),((1,3,4,2),(1,4,3,2)),((2,1,3,4),(2,3,1,4)),((2,1,4,3),(2,4,1,3)),((3,1,2,4),(3,2,1,4))]
    A=[]
    for u,v in pairs:
        assert (u[0],u[-1])==(v[0],v[-1]); hs=list(zip(*(hrow(len(u),u[0],u[-1],t) for t in range(len(u)+1))))
        delta=[y-x for x,y in zip(increments(u),increments(v))]; A.append([dot(delta,h) for h in hs])
    assert A==[[-6,0,-4,-3,0],[-6,0,-4,0,-2],[0,0,-2,1,0],[6,0,0,2,0],[-6,-2,0,-4,0]]
    assert det(A)==144
    print('paired rows determinant',det(A),'literal lift checks',checks,'PASS')

if __name__=='__main__': main()
