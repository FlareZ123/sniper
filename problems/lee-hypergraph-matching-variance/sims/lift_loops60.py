"""Exact Gaussian-to-nonbacktracking determinant replay, standard library."""
from fractions import Fraction as F
from itertools import combinations


def eye(n):return [[F(i==j) for j in range(n)] for i in range(n)]
def mm(A,B):return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]
def add(A,B):return [[x+y for x,y in zip(a,b)] for a,b in zip(A,B)]
def sub(A,B):return [[x-y for x,y in zip(a,b)] for a,b in zip(A,B)]
def transpose(A):return list(map(list,zip(*A)))
def det(A):
    A=[r[:] for r in A];n=len(A);out=F(1)
    for i in range(n):
        p=next((j for j in range(i,n) if A[j][i]),None)
        if p is None:return F(0)
        if p!=i:A[i],A[p]=A[p],A[i];out=-out
        z=A[i][i];out*=z
        for j in range(i+1,n):
            c=A[j][i]/z
            if c:
                for t in range(i,n):A[j][t]-=c*A[i][t]
    return out

def inv(A):
    n=len(A);B=[r+u for r,u in zip(A,eye(n))]
    for i in range(n):
        p=next(j for j in range(i,n) if B[j][i]);B[i],B[p]=B[p],B[i]
        z=B[i][i];B[i]=[x/z for x in B[i]]
        for j in range(n):
            if i!=j:
                c=B[j][i]
                if c:B[j]=[x-c*y for x,y in zip(B[j],B[i])]
    return [r[n:] for r in B]

def trace(A):return sum(A[i][i] for i in range(len(A)))

def check(base):
    m=len(base);states=[(a,e) for e,edge in enumerate(base) for a in edge];n=len(states)
    c=[F(1,10+i) for i in range(m)]
    P=[[F(e==f) for f in range(m)] for a,e in states];Pt=transpose(P)
    E=[[c[e]*c[f] if a==b and e!=f else F(0) for b,f in states] for a,e in states]
    R=add(eye(n),E);S=sub(mm(P,Pt),eye(n));B=mm(E,S)
    # Check every incidence transition against literal graph semantics.
    for i,(a,e) in enumerate(states):
        for j,(b,f) in enumerate(states):
            expected=c[e]*c[f] if a!=b and e!=f and a in base[f] else F(0)
            assert B[i][j]==expected
    K=add(eye(m),mm(mm(Pt,sub(inv(R),eye(n))),P))
    assert det(R)*det(K)==det(sub(eye(n),B))
    linear=all(len(set(a)&set(b))<=1 for a,b in combinations(base,2))
    B2=mm(B,B);B3=mm(B2,B)
    assert trace(B)==0
    if linear:
        assert trace(B2)==0
        # All triangles of distinct hyperedges with distinct intersection vertices.
        expected=F(0);count=0
        for i,j,k in combinations(range(m),3):
            p=set(base[i])&set(base[j]);q=set(base[j])&set(base[k]);r=set(base[k])&set(base[i])
            if p and q and r and len(p|q|r)==3:
                count+=1;expected+=6*c[i]**2*c[j]**2*c[k]**2
        assert trace(B3)==expected
    else:count=None;assert trace(B2)>0
    print('PASS',m,n,'linear',linear,'Berge triangles',count)

if __name__=='__main__':
    pairs=list(combinations(range(4),2));dual=[tuple(i for i,p in enumerate(pairs) if v in p) for v in range(4)]
    affine=[tuple(3*i+(a+i*b)%3 for i in range(3)) for a in range(3) for b in range(3)]
    for base in [[(0,1),(1,2),(2,0)],dual,affine,[(0,1),(1,2)],[(0,1,2),(0,1,3)]]:check(base)
