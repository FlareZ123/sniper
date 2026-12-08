"""Exact certificate for the cap-four planar unbalanced detector theorem.
Python 3 standard library only. Run: python3 planar_cap4_agent34.py
"""
from collections import Counter, defaultdict
from itertools import combinations
from math import factorial, gcd, isqrt, prod

F2 = [(0,1,4),(0,1,5),(0,3,4),(0,3,5),(1,2,4),(1,2,5),(2,3,4),(2,3,5)]
T3 = [(0,1,7),(0,1,8),(0,5,6),(0,5,7),(0,6,8),(1,2,7),(1,2,8),
      (2,3,4),(2,3,7),(2,4,8),(3,4,5),(3,5,7),(4,5,6),(4,6,8)]
F3 = [f for f in T3 if f not in [(0,5,7),(2,4,8)]]

def reachable(adj, start):
    seen={start}; stack=[start]
    while stack:
        for w in adj[stack.pop()]:
            if w not in seen:
                seen.add(w); stack.append(w)
    return seen

def sphere(n, faces):
    assert len(set(faces)) == len(faces)
    edges=Counter(); adj=defaultdict(set)
    links=[defaultdict(set) for _ in range(n)]
    for f in faces:
        assert len(f)==len(set(f))==3 and all(0<=u<n for u in f)
        for u,v in combinations(f,2):
            edges[tuple(sorted((u,v)))]+=1
            adj[u].add(v); adj[v].add(u)
        for u in f:
            v,w=[v for v in f if v!=u]
            links[u][v].add(w); links[u][w].add(v)
    assert set(adj)==set(range(n)) and len(reachable(adj,0))==n
    assert set(edges.values())=={2} and n-len(edges)+len(faces)==2
    for link in links:
        assert len(link)>=3 and all(len(v)==2 for v in link.values())
        assert len(reachable(link,next(iter(link))))==len(link)

def block(n, faces):
    assert Counter(u for f in faces for u in f)==Counter({u:4 for u in range(n)})
    adj=defaultdict(set)
    for i,f in enumerate(faces):
        assert len(f)==len(set(f))==3
        for u in f: adj[u].add(n+i); adj[n+i].add(u)
    assert len(reachable(adj,0))==n+len(faces)

def partitions(n):
    a=[0]*n
    def rec(i,r):
        if i==n:
            yield a,r; return
        for v in range(r+1):
            a[i]=v
            yield from rec(i+1,max(r,v+1))
    yield from rec(1,1)

def coefficients(n, faces, marks):
    # Restricted growth strings of the original-vertex colour partition.
    # Coefficient of z in (z)_r * product(z - #distinct colours).
    sums=[0]*(1+len(marks)); count=0
    for a,r in partitions(n):
        count+=1
        ds=[len({a[u] for u in f}) for f in faces]
        w=(-1)**(r-1)*factorial(r-1)*prod(-d for d in ds)
        sums[0]+=w
        for i,(fi,u) in enumerate(marks):
            t=len({a[v] for v in faces[fi] if v!=u})
            assert w%ds[fi]==0
            sums[i+1]+=w//ds[fi]*t
    return tuple(sums),count

def main():
    sphere(6,F2); sphere(9,T3); block(6,F2); block(9,F3)
    a,n2=coefficients(6,F2,[(0,0)])
    b,n3=coefficients(9,F3,[(0,0),(1,1),(1,0),(0,1)])
    assert a==(-48831,-26043) and b==(18387317,8492817,9562933,9885993,10156927)
    C,A=map(abs,a); B,*D=map(abs,b)
    M=[3*(A+C)*d-2*A*B for d in D]
    assert M==[949951746912,1190323343064,1262889726384,1323747463332]
    assert gcd(*M)==12 and -1104975250767368995965*M[0]+881838683478250304715*M[1]+M[3]==12
    assert A==3*8681 and all(8681%q for q in range(2,isqrt(8681)+1))
    assert gcd(A,C)==3 and gcd(A,D[1])==1
    assert B%3 and D[1]%3
    tests=0
    # Diagnostic checks, not the proof for all exponents (the exact identities are).
    primes=[q for q in range(2,10000) if all(q%d for d in range(2,isqrt(q)+1))]
    for p in primes:
        for k in range(1,6):
            j=p**k; mod=p**(2*k)
            if p==2:
                r=j//2; val=pow(A,r-1,mod)*(r*(A+C)-A)%mod
            elif p==3:
                r=j//3; d=D[1]; val=pow(d,r-1,mod)*(r*(d+B)-d)%mod
            elif A%p:
                r=(j-3)//2
                vals=[pow(A,r-1,mod)*(A*B+r*(A+C)*d)%mod for d in D]
                val=next(v for v in vals if v)
            else:
                s=1 if j%3==2 else 2; r=(j-2*s)//3; d=D[1]
                val=pow(d,r-1,mod)*pow(A,s-1,mod)*((r+s-1)*d*A+r*B*A+s*C*d)%mod
            assert val; tests+=1
    print(f'PASS: two sphere complexes; two biregular blocks; {n2+n3} partitions; exact gcd and prime checks; {tests} modular diagnostics')
if __name__=='__main__': main()
