#!/usr/bin/env python3
"""Direct invariant-mask check for disconnected-orbit transfer (Agent72)."""
from itertools import combinations

def graph(n, edges):
    a = [0]*n
    for i,j in edges:
        assert i != j
        a[i] |= 1<<j
        a[j] |= 1<<i
    return a

def connected(a,S):
    if not S: return False
    seen = todo = S & -S
    while todo:
        b=todo & -todo
        todo ^= b
        z=a[b.bit_length()-1] & S & ~seen
        todo |= z
        seen |= z
    return seen == S

def cds(a,S):
    if not S: return False
    cover=z=S
    while z:
        b=z & -z
        z ^= b
        cover |= a[b.bit_length()-1]
    return cover == (1<<len(a))-1 and connected(a,S)

def prod(a,b):
    n,m=len(a),len(b)
    return graph(n*m, [(i*m+j,k*m+j) for i in range(n) for k in range(i+1,n)
                       if a[i]>>k&1 for j in range(m)] +
                      [(i*m+j,i*m+l) for j in range(m) for l in range(j+1,m)
                       if b[j]>>l&1 for i in range(n)])

def graphs(n):
    edges=list(combinations(range(n),2))
    for m in range(1<<len(edges)):
        a=graph(n,[e for i,e in enumerate(edges) if m>>i&1])
        if connected(a,(1<<n)-1): yield a

def subdivision_bipartite(k):
    e=[(i,k+j) for i in range(k) for j in range(k)]
    n=2*k
    return graph(n+len(e),[(x,n+i) for i,edge in enumerate(e) for x in edge]), [list(range(n)),list(range(n,n+len(e)))]

def subdivision_prime(p):
    e=[(i,(i+d)%p) for d in range(1,(p+1)//2) for i in range(p)]
    return graph(p+len(e),[(x,p+i) for i,edge in enumerate(e) for x in edge]), [list(range(p))]+[list(range(p+d*p,p+(d+1)*p)) for d in range((p-1)//2)]

def alternating():
    sizes=[2,2,4,4,2,2,4,4]
    O=[]
    for s in sizes:
        start=sum(map(len,O))
        O.append(list(range(start,start+s)))
    e=[]
    for i in range(8):
        A,B=O[i],O[(i+1)%8]
        e += list(zip(A,B)) if i%2==0 else [(a,b) for a in A for b in B]
    return graph(sum(sizes),e),O

def quotient(H,O):
    return graph(len(O),[(i,j) for i,j in combinations(range(len(O)),2)
                        if any(H[x]>>y&1 for x in O[i] for y in O[j])])

def mask(O): return sum(1<<i for i in O)

def test_formula(G,H,O):
    n,m,h=len(G),len(O),len(H)
    Q=quotient(H,O)
    A,B=prod(G,Q),prod(G,H)
    U=[j for j in range(m) if not connected(H,mask(O[j])) and Q[j].bit_count()==m-1]
    extra={sum(1<<(g*m+j) for g in range(n)) for j in U}
    lift=[mask([g*h+x for x in O[j]]) for g in range(n) for j in range(m)]
    L=[0]*(1<<(n*m))
    for S in range(1,len(L)):
        b=S & -S
        L[S]=L[S^b] | lift[b.bit_length()-1]
    for S,T in enumerate(L):
        assert (not cds(B,T)) == (not cds(A,S) or S in extra),(n,m,S)
    return len(L)

if __name__=="__main__":
    total=0
    for H,O in [subdivision_bipartite(4),subdivision_prime(5)]:
        k=sum(test_formula(G,H,O) for n in range(1,5) for G in graphs(n))
        total+=k
        print(len(H),len(O),k,"PASS")
    H,O=alternating()
    k=sum(test_formula(G,H,O) for n in range(1,3) for G in graphs(n))
    total+=k
    print(len(H),len(O),k,"PASS")
    assert total==233564
    print("TOTAL",total,"PASS")
