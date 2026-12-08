"""Independent exact beta-set replay; symbolic proof in odd-prime-corner-agent23.md."""
from collections import Counter, defaultdict
from itertools import permutations, product, combinations_with_replacement

def bit(B,c):
    P,H=B
    return c in P if c>=0 else c not in H

def boundary(B):
    Q=B[0]+B[1]
    return {0,*Q,*(x+1 for x in Q)}

def move(B,c):
    P,H=map(set,B)
    if c-1>=0: P.remove(c-1)
    else: H.add(c-1)
    if c>=0: P.add(c)
    else: H.remove(c)
    return tuple(sorted(P)),tuple(sorted(H))

def extend(B,r,p):
    for c in sorted(boundary(B)):
        if c%p!=r or not bit(B,c-1) or bit(B,c): continue
        C=move(B,c)
        d=sum(int(bit(C,z-1))-int(bit(C,z)) for z in boundary(C) if z<c and z%p==r)
        yield C,d,c

def paths(p,w):
    rows=[(((),()),0,())]
    sizes=[1]
    for r in w:
        rows=[(C,d+q,x+(c,)) for B,d,x in rows for C,q,c in extend(B,r,p)]
        sizes.append(len(rows))
    return rows,sizes

def partition(B):
    P,H=B
    M=max([-1,*map(abs,H)])+2
    beads=sorted((*P,*(i for i in range(-M,0) if i not in H)),reverse=True)
    return tuple(x+i for i,x in enumerate(beads,1) if x+i>0)

def corner(rows):
    S=defaultdict(Counter)
    for B,d,x in rows: S[B][d]+=1
    H=Counter()
    for v in S.values():
        for a,x in v.items():
            for b,y in v.items(): H[a+b]+=x*y
    return H

def word(p):
    return (0,*range(p-1,0,-1),0,*range(p-1,4,-1),2,3,4,1,0,*range(p-1,1,-1),3)

def check_family(p):
    w=word(p)
    assert len(w)==3*p
    rows,sizes=paths(p,w)
    assert len(rows)==4 and corner(rows)=={0:2,2:2}
    target={((4,)+(2,)*(p-2)+(1,)*p,0),((4,)+(2,)*(p-1)+(1,)*(p-2),1),((5,5)+(3,)*(p-4)+(2,),0),((6,5)+(3,)*(p-5)+(2,2),1)}
    assert {(partition(B),d) for B,d,x in rows}==target
    return rows,sizes

def det(M):
    return sum((-1)**sum(s[i]>s[j] for i in range(len(s)) for j in range(i+1,len(s))) * prod(M[i][j] for i,j in enumerate(s)) for s in permutations(range(len(M))))

def prod(X):
    r=1
    for x in X:r*=x
    return r

def dual(p,w,L,monomials,order,degree):
    rows,_=paths(p,w)
    points=[tuple((c-r)//p for c,r in zip(x,w)) for B,d,x in rows]
    if order is not None:
        assert len(set(points))==len(points)==len(order) and set(points)==set(order)
        points=[points[points.index(x)] for x in order]
    def pair(l,indices):return sum(a*prod(x[i-1] for i in indices) for a,x in zip(l,points))
    for k in range(degree):
        for ind in combinations_with_replacement(range(1,len(w)+1),k):
            assert all(pair(l,ind)==0 for l in L)
    mat=[[pair(l,m) for m in monomials] for l in L]
    return mat,det(mat),corner(rows)

def main():
    for p in range(5,101):check_family(p)
    rows,sizes=check_family(5)
    assert sizes==[1,1,1,1,1,2,2,1,1,2,4,5,7,8,8,4]
    print('3e family: exact independent replay e=5..100 PASS')
    w=(0,1,2,0,1,2,0,1,0,2,0,1,2,0,1,0)
    rows,sizes=paths(3,w)
    assert sizes==[1,1,1,2,2,2,4,5,7,4,12,4,8,24,12,24,2]
    assert len(rows)==2 and corner(rows)=={0:4}
    print('p3 n16 scalar corner PASS',[(partition(B),d) for B,d,x in rows])
    w=(0,1,2,0,1,2,0,1,0,2,1,0,1)
    P=[(0,0,0,1,1,-1,0,-1,-1,1,0,2,2),(0,0,0,1,1,-1,0,-1,-1,-1,0,0,-1),(0,0,0,1,1,-1,0,-1,-1,-2,-2,-2,0),(0,0,-1,0,-1,0,1,1,-1,1,0,2,2),(0,0,-1,0,-1,0,1,1,-1,-1,0,0,-1),(0,0,-1,0,-1,0,1,1,-1,-2,-2,-2,0),(0,0,-1,0,-1,0,1,0,-1,-1,1,0,-1),(0,0,-1,0,-1,0,1,0,-1,-1,-1,0,1),(0,0,-1,0,-1,0,1,0,-1,-2,-2,-2,1),(0,0,-1,0,-1,0,-1,0,1,-1,1,0,-1),(0,0,-1,0,-1,0,-1,0,1,-1,-1,0,1),(0,0,-1,0,-1,0,-1,0,1,-2,-2,-2,1)]
    L=[(-1,1,0,1,-1,0,0,0,0,0,0,0),(-1,0,1,1,0,-1,0,0,0,0,0,0),(0,-2,2,0,0,0,1,1,-2,0,0,0),(0,0,0,0,0,0,-1,1,0,1,-1,0),(0,-2,2,0,0,0,-1,1,0,2,0,-2)]
    m,d,H=dual(3,w,L,[(3,10),(3,11),(7,10),(7,11),(8,10)],P,2)
    assert d==128 and H=={-2:4,0:24,2:24,4:4}
    print('p3 n13 five quadratic duals PASS',m,d)
    w=(0,1,2,4,0,3,3,1,4,4,0,1,2,3,1,0,2,1,2,3,4,0,0,1,3)
    tails=[(0,0,0,1,1,1,2,-1,2,0),(0,0,0,1,1,1,-1,2,2,0),(0,0,0,1,0,0,1,-1,1,1),(0,0,0,1,0,0,-1,1,1,1),(0,0,0,-1,0,-1,0,-1,-1,-1),(0,0,0,-1,0,-1,-1,0,-1,-1),(-1,-1,-1,0,0,-2,0,-1,0,-2),(-1,-1,-1,0,0,-2,-1,0,0,-2)]
    P=[(0,0,0,-1,0,x,-1-x,0,z,-1-z,1,1,-1,-1,-1)+t for x,z,t in product((0,-1),(0,-1),tails)]
    L=[[a*b*v for a,b,v in product((1,-1),(1,-1),row)] for row in [(2,-2,-3,3,0,0,0,0),(1,-1,0,0,-3,3,0,0),(1,-1,0,0,0,0,-3,3)]]
    m,d,H=dual(5,w,L,[(6,9,16,22),(6,9,19,22),(6,9,20,22)],P,4)
    assert d==-108 and H[8]==2
    print('p5 n25 tensor duals PASS',m,d)

if __name__=='__main__':main()
