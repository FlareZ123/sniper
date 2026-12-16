"""Exact verification of the two-port graph, with no external dependencies."""
from fractions import Fraction
from itertools import product
from collections import Counter

EDGES = [(0,12),(0,11),(0,14),(1,16),(1,14),(1,19),(2,19),(2,18),(2,16),
 (3,18),(3,13),(3,17),(4,14),(4,17),(4,13),(5,15),(5,10),(6,10),(6,12),(6,11),
 (7,17),(7,19),(7,18),(8,11),(8,15),(8,10),(9,13),(9,16),(9,15)]
FACES = [[0,11,6,12],[0,14,1,16,9,15,8,11],[0,12,6,10,5,15,9,13,4,14],
 [11,8,10,6],[14,4,17,7,19,1],[1,19,2,16],[16,2,18,3,13,9],
 [19,7,18,2],[18,7,17,3],[3,17,4,13],[5,10,8,15]]
U = [-1,1,-1,-1,1,1,-1,1,1,-1,-1,1,1,1,-1,-1,1,-1,1,-1]
V = [0,0,0,0,0,1,0,0,-1,0,0,1,-1,0,0,0,0,0,0,0]
N=20; P=5; Q=12

def det(M):
    A=[list(map(Fraction,row)) for row in M];d=Fraction(1)
    for k in range(len(A)):
        p=next((i for i in range(k,len(A)) if A[i][k]),None)
        if p is None:return 0
        if p!=k:A[k],A[p]=A[p],A[k];d=-d
        q=A[k][k];d*=q
        for i in range(k+1,len(A)):
            c=A[i][k]/q
            for j in range(k,len(A)):A[i][j]-=c*A[k][j]
    return d

def main():
    E=set(EDGES); assert len(E)==29 and all(0<=a<10<=b<20 for a,b in E)
    adj=[set() for _ in range(N)]
    for a,b in E:adj[a].add(b);adj[b].add(a)
    assert all(len(adj[i])==(2 if i in (P,Q) else 3) for i in range(N))
    seen={0}
    while True:
        new=seen.union(*(adj[i] for i in seen))
        if new==seen:break
        seen=new
    assert len(seen)==N
    # Certify a cellular orientable sphere embedding by directed face cycles.
    darts=Counter();rotation=[{} for _ in range(N)]
    for F in FACES:
        for i,b in enumerate(F):
            a,c=F[i-1],F[(i+1)%len(F)]
            darts[(b,c)]+=1
            assert a not in rotation[b]
            rotation[b][a]=c
    assert darts==Counter([(a,b) for a,b in E]+[(b,a) for a,b in E])
    for i,R in enumerate(rotation):
        assert set(R)==set(R.values())==adj[i]
        start=next(iter(R));j=start;visited=set()
        while j not in visited:visited.add(j);j=R[j]
        assert j==start and visited==adj[i]
    assert N-len(E)+len(FACES)==2 and any(P in F and Q in F for F in FACES)
    M=[[int(i==j or j in adj[i]) for j in range(N)] for i in range(N)]
    assert det(M)==96
    def mult(z):return [sum(a*b for a,b in zip(row,z)) for row in M]
    assert mult(U)==[-int(i in (P,Q)) for i in range(N)]
    assert mult(V)==[int(i==P)-int(i==Q) for i in range(N)]
    valid=[]
    for a,b in product((-1,0,1),repeat=2):
        z=[Fraction(a+b,2)*u+Fraction(b-a,2)*v for u,v in zip(U,V)]
        assert mult(z)==[-(a if i==P else b if i==Q else 0) for i in range(N)]
        assert z[P]==b and z[Q]==a and z[0]==-Fraction(a+b,2)
        ok=all(t in (-1,0,1) for t in z)
        assert ok==((a==0)==(b==0))
        if ok:valid.append((a,b))
    print("PASS determinant 96, explicit sphere embedding, transfer identities, admissible pairs",valid)

if __name__=="__main__":main()
