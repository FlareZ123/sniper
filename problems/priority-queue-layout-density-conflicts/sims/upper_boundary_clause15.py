"""Universal cactus clause family and upper-ideal indispensable pin family."""
from itertools import product

C=(0,1,2)

def edge_set(H,A,R):
    return {(u,v) for u in A for v in A if A[u]<A[v]<=R[u] and H[u]<H[v]}

def cactus(k):
    A,H,R,E={},{},{},set()
    for i in range(k):
        a,l,x,y,w,z=((s,i) for s in 'alxywz')
        A.update({a:3*(k-i),l:3*(k-i)+1,x:3*(k-i)+2,y:3*k+4+4*i,w:3*k+6+4*i,z:3*k+7+4*i})
        H.update({a:i,l:k+i,x:6*k+2*i+2,y:2*k+i,w:3*k+i,z:6*k+2*i+3})
        R.update({a:A[x],l:A[l],x:A[z],y:A[w],w:A[z],z:A[z]})
        E.update({(a,l),(a,x),(x,z),(y,w),(y,('r',i+1)),(('r',i+1),z),(w,z)})
    for j in range(k+2):
        r=('r',j)
        A[r]=3*k+3 if j==0 else 3*k+1+4*j
        H[r]=4*k+j
        R[r]=3*k+1+4*(j+1) if j<k+1 else A[r]
        if j<k+1:E.add((r,('r',j+1)))
    assert len(set(A.values()))==len(A)==len(set(H.values()))
    assert all(A[v]<=R[v] for v in A)
    assert edge_set(H,A,R)==E
    return E

def wire(l,r):
    return [(a,x,z,w,y) for a,x,z,w,y in product((0,1),(1,2),(1,2),(1,2),(1,2))
            if a!=l and a!=x and x!=z and z!=w and w!=y and r!=y and r!=z]

def rword(k,i):
    # i in 1..k, only interior position i uses color 1
    return tuple(2*(j%2) if j<i else 1 if j==i else 2*(1-j%2) for j in range(k+2))

def complete(bits,word,E):
    k=len(bits)
    col={('r',j):v for j,v in enumerate(word)}
    for i,l in enumerate(bits):
        col['l',i]=l
        choices=wire(l,word[i+1])
        if not choices:return False
        col.update({(s,i):c for s,c in zip('axzwy',choices[0])})
    return all(col[u]!=col[v] for u,v in E)

def path_dp(bits):
    feasible={0}
    for l in bits:
        feasible={r for r in C if wire(l,r) and any(p!=r for p in feasible)}
    end=2*(1-((len(bits)+1)%2))
    return any(p!=end for p in feasible)

def upper_ideal(k):
    # Input blocks in reverse i, suffix y_i,r_i in increasing i.
    A,H,R,E={},{},{},set()
    for i in range(k):
        a,l,x,y,r=((s,i) for s in 'alxyr')
        A.update({a:3*(k-1-i),l:3*(k-1-i)+1,x:3*(k-1-i)+2,y:3*k+2*i,r:3*k+2*i+1})
        H.update({a:4*i+1,x:4*i+2,y:4*i+3,l:4*k+2*i+1,r:4*k+2*i+2})
        R.update({a:A[x],l:A[l],x:A[y],y:A[r],r:A[r]})
        E.update({(a,l),(a,x),(x,y),(y,r)})
        for j in range(i):E.update({(x,('l',j)),(x,('r',j))})
    assert len(set(A.values()))==len(A)==len(set(H.values()))
    assert edge_set(H,A,R)==E
    P={v for v in A if v[0] in 'lr'}
    assert all(H[p]>H[b] for p in P for b in A if b not in P)
    assert not any(u in P and v in P for u,v in E)
    return E

def pin_witness(k,flip,E):
    col={}
    for j in range(k):
        q=int(j==flip)
        col.update({('l',j):q,('a',j):1-q,('x',j):2-q,('y',j):1+q,('r',j):q})
    assert all(col[u]!=col[v] for u,v in E)

def main():
    for k in range(1,101):
        E=cactus(k)
        F=upper_ideal(k)
        pin_witness(k,-1,F)
        for i in range(k):pin_witness(k,i,F)
    for l,r in product((0,1),C):assert bool(wire(l,r))==(l==1 or r!=1)
    n=0
    for k in range(1,13):
        E=cactus(k)
        for bits in product((0,1),repeat=k):
            assert path_dp(bits)==any(bits)
            if any(bits):assert complete(bits,rword(k,bits.index(1)+1),E)
            for i in range(k):assert complete(bits,rword(k,i+1),E)==bool(bits[i])
            n+=1
    print(f'PASS: exact geometry k=1..100 for both families; {n} complete prefix patterns with OR and every suffix distinguishing witness; 5050 upper-ideal indispensable pin witnesses')
if __name__=='__main__':main()
