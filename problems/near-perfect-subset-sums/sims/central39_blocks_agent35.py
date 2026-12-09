#!/usr/bin/env python3
"""Exact first-incidence block packing exclusions for central radius 39."""
from math import comb, prod
from itertools import product
M,R,Q=78,39,22
N=comb(M,R)
ODD_MODULI=((5,25),(7,49),(23,23),(41,41),(43,43),(47,47),(53,53),(59,59),(61,61),(67,67),(71,71),(73,73))
assert N==16*11*prod(q for _,q in ODD_MODULI)
def idx(x,b): return 2*(x%11)+(b%2)
def add(i,j): return idx(i//2+j//2,i%2+j%2)
def neg(i): return idx(-(i//2),i%2)
def solve(rows,p,q,n):
    """Decide A*x=b mod q=p**e using unit pivots then divide the residual."""
    if q==1: return True
    a=[[x%q for x in row] for row in rows]
    k=0
    for j in range(n):
        t=next((i for i in range(k,len(a)) if a[i][j]%p),None)
        if t is None: continue
        a[k],a[t]=a[t],a[k]
        u=pow(a[k][j],-1,q)
        a[k]=[u*x%q for x in a[k]]
        for i in range(k+1,len(a)):
            c=a[i][j]
            if c: a[i]=[(x-c*y)%q for x,y in zip(a[i],a[k])]
        k+=1
    residual=a[k:]
    assert all(x%p==0 for row in residual for x in row[:-1])
    if any(row[-1]%p for row in residual): return False
    return solve([[x//p for x in row] for row in residual],p,q//p,n)
def incidence(n):
    P=[[0]*Q for _ in range(R+1)];P[0][0]=1
    k=0
    for i,c in enumerate(n):
        for _ in range(c):
            k+=1
            for j in range(min(R,k),0,-1):
                for y,w in enumerate(P[j-1]): P[j][add(y,i)]+=w
    assert k==M and set(P[R])=={N//Q}
    D=[[0]*Q for _ in range(Q)]
    for i,c in enumerate(n):
        if c==0: continue
        H=[0]*Q
        for j in range(R): H=[P[j][y]-H[add(y,neg(i))] for y in range(Q)]
        for y,w in enumerate(H):D[add(y,i)][i]=w
        assert sum(row[i] for row in D)==comb(M-1,R-1)
    assert all(sum(a*b for a,b in zip(row,n))==R*(N//Q) for row in D)
    return D
def profile(b0,b):
    n=[0]*Q;n[0]=8-b0;n[1]=b0
    xs=[pow(2,j,11) for j in range(5)]
    for x,c in zip(xs,b):
        n[idx(x,0)]=n[idx(-x,0)]=7-c
        n[idx(x,1)]=n[idx(-x,1)]=c
    return n,xs
def verify(b0,b,blocks):
    n,xs=profile(b0,b);D=incidence(n)
    occupied=[i for i,c in enumerate(n) if c]
    w=[sum(n[i] for i in B) for B in blocks]
    assert len(set(w))==1 and w[0]>0 and len(blocks)>=4 and 2*w[0]<=R
    assert len(set().union(*blocks))==sum(map(len,blocks))
    assert all(sum(n[i]*(i//2) for i in B)%11==0 for B in blocks)
    two=[]
    for y,row in enumerate(D):
        rhs=((8 if y%2==0 else 0)-sum(row[i]*(i%2)*n[i] for i in occupied))%16
        assert rhs%2==0
        two.append([row[i]%8 for i in occupied]+[rhs//2])
    assert solve(two,2,8,len(occupied))
    for B in blocks[1:]:
        v=[int(i in B)-int(i in blocks[0]) for i in occupied]
        for p,q in ODD_MODULI:
            assert solve([[D[y][i]%q for y in range(Q)]+[z%q] for i,z in zip(occupied,v)],p,q,Q),(b0,b,B,q)
        c=sum(z*(i%2)*n[i] for i,z in zip(occupied,v))
        assert c%2==0
        for t in range(8):
            if (c+2*t)%4:
                assert not solve(two+[[z%8 for z in v]+[t]],2,8,len(occupied)),(b0,b,B,t)
    print('EXCLUDED',b0,tuple(b),'blocks',len(blocks),'size',w[0])
if __name__=='__main__':
    for q,p in [(4,2),(8,2),(9,3)]:
        for a,b,c in product(range(q),repeat=3):
            assert solve([[a,b,c]],p,q,2)==any((a*x+b*y-c)%q==0 for x,y in product(range(q),repeat=2))
    for b0,b in [(1,[1,2,2,2,2]),(3,[2]*5),(3,[3,3,3,3,4]),(3,[3,3,4,4,4]),(3,[4]*5)]:
        n,xs=profile(b0,b)
        target=5 if max(b)<=2 else 3
        blocks=[{idx(x,s),idx(-x,s)} for x in xs for s in range(2) if n[idx(x,s)]==target]
        verify(b0,b,blocks)
    print('PASS: five explicit reflection-symmetric C22 marginal orbits excluded')
