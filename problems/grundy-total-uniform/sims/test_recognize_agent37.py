"""Independent exact regression for recognize_agent37.py (no dependencies)."""
from functools import lru_cache
from itertools import combinations, product
from random import Random
from recognize_agent37 import recognize, recognize_open

def brute(A):
    n = len(A)
    if not n or any(not any(r) for r in A):
        return None
    masks = [sum(b << i for i,b in enumerate(r)) for r in A]
    full = (1 << n)-1
    @lru_cache(None)
    def dp(c):
        if c == full:
            return 0,0
        tails = [dp(c|r) for r in masks if c|r != c]
        return 1+min(x for x,y in tails),1+max(y for x,y in tails)
    x,y=dp(0)
    return x if x==y else None

def brute_open(A):
    n = len(A)
    if not n or any(not any(r) for r in A):
        return None
    masks = [sum(b << i for i,b in enumerate(r)) for r in A]
    full = (1 << n)-1
    lengths = set()
    seen = set()
    def visit(s,c):
        if (s,c) in seen: return
        seen.add((s,c))
        if s|c == full: lengths.add(s.bit_count())
        for i,r in enumerate(masks):
            if c|r != c: visit(s|(1<<i),c|r)
    visit(0,0)
    return next(iter(lengths)) if len(lengths)==1 else None

def matrix(n, edges):
    A = [bytearray(n) for _ in range(n)]
    for i,j in edges:
        A[i][j]=A[j][i]=1
    return A

def field(p, coeff):
    d=len(coeff)
    q=p**d
    def digits(a):
        out=[]
        for _ in range(d):
            a,r=divmod(a,p); out.append(r)
        return out
    def encode(v):
        z=0
        for x in reversed(v):
            z=z*p+x
        return z
    ds=[digits(a) for a in range(q)]
    A=[[encode([(x+y)%p for x,y in zip(ds[a],ds[b])]) for b in range(q)] for a in range(q)]
    M=[]
    for a in range(q):
        row=[]
        for b in range(q):
            v=[0]*(2*d-1)
            for i,x in enumerate(ds[a]):
                for j,y in enumerate(ds[b]):
                    v[i+j]=(v[i+j]+x*y)%p
            for i in range(2*d-2,d-1,-1):
                for j,c in enumerate(coeff):
                    v[i-d+j]=(v[i-d+j]-v[i]*c)%p
            row.append(encode(v[:d]))
        M.append(row)
    assert all(1 in M[a] for a in range(1,q))
    return A,M

def points(q,s):
    return [(0,)*i+(1,)+z for i in range(s) for z in product(range(q),repeat=s-i-1)]

def projective(A,M,s):
    P=points(len(A),s)
    def dot(x,y):
        z=0
        for a,b in zip(x,y): z=A[z][M[a][b]]
        return z
    return [bytearray(dot(x,y)==0 for y in P) for x in P]

def nonincidence(B):
    n=len(B)
    return [bytearray(n)+bytearray(1-b for b in r) for r in B]+[bytearray(1-B[p][h] for p in range(n))+bytearray(n) for h in range(n)]

def symplectic(A,M,s):
    P=points(len(A),s)
    neg=[row.index(0) for row in A]
    def pairing(x,y):
        z=0
        for j in range(0,s,2):
            plus=M[x[j]][y[j+1]]; minus=M[x[j+1]][y[j]]; z=A[z][A[plus][neg[minus]]]
        return z
    return [bytearray(pairing(x,y)!=0 for y in P) for x in P]

def permute(B,rng):
    order=list(range(len(B)));rng.shuffle(order)
    return [bytearray(B[i][j] for j in order) for i in order]

def switch_incidence(B,rng):
    n=len(B)
    for _ in range(1000):
        a,b=rng.sample(range(n),2)
        x,y=rng.sample(range(n),2)
        if B[a][x]==B[b][y] and B[a][y]==B[b][x] and B[a][x]!=B[a][y]:
            C=[row[:] for row in B]
            for i,j in ((a,x),(a,y),(b,x),(b,y)): C[i][j]^=1
            return C
    raise AssertionError('no switch')

def nearfield_plane():
    A,M=field(3,[1,0]);q=9
    squares={M[a][a] for a in range(1,q)}
    def nm(a,b):
        return M[M[M[a][a]][a] if b not in squares else a][b]
    # Right distributivity and group property (not relying on name).
    for a,b,c in product(range(q),repeat=3):
        assert nm(A[a][b],c)==A[nm(a,c)][nm(b,c)]
        assert nm(nm(a,b),c)==nm(a,nm(b,c))
    assert all(sorted(nm(a,b) for b in range(q))==list(range(q)) for a in range(1,q))
    n=q*q+q+1
    B=[bytearray(n) for _ in range(n)]
    for x,y in product(range(q),repeat=2):
        p=q*x+y
        for m,b in product(range(q),repeat=2):
            B[p][q*m+b]=(y==A[nm(x,m)][b])
        B[p][q*q+x]=1
    for m in range(q):
        p=q*q+m
        for b in range(q): B[p][q*m+b]=1
        B[p][-1]=1
    p=n-1
    for x in range(q): B[p][q*q+x]=1
    B[p][-1]=1
    return B

def desargues_failure(B,rng):
    n=len(B)
    lines=[[i for i in range(n) if B[p][i]] for p in range(n)]
    pts=[[p for p in range(n) if B[p][i]] for i in range(n)]
    def line(p,q):
        return next(i for i in lines[p] if B[q][i])
    def meet(i,j):
        return next(p for p in pts[i] if B[p][j])
    for _ in range(10000):
        o,a,b,c=rng.sample(range(n),4)
        if len({line(o,a),line(o,b),line(o,c)})<3 or B[c][line(a,b)]:continue
        aa,bb,cc=[rng.choice([x for x in pts[line(o,p)] if x not in (o,p)]) for p in (a,b,c)]
        if B[cc][line(aa,bb)]:continue
        sides=[(line(a,b),line(aa,bb)),(line(b,c),line(bb,cc)),(line(c,a),line(cc,aa))]
        if any(i==j for i,j in sides):continue
        x,y,z=[meet(i,j) for i,j in sides]
        if len({x,y,z})==3 and not B[z][line(x,y)]:
            return o,(a,b,c),(aa,bb,cc),(x,y,z)
    return None

def run():
    rng=Random(370617)
    small=0
    for n in range(1,7):
        pairs=list(combinations(range(n),2))
        for mask in range(1<<len(pairs)):
            A=matrix(n,(e for i,e in enumerate(pairs) if mask>>i&1))
            assert recognize(A)==brute(A),(n,mask)
            assert recognize_open(A)==brute_open(A),(n,mask,"open")
            small+=1
    print('PASS all labelled graphs (total and ordinary-open) n<=6:',small,flush=True)
    for n in (7,8,9,10):
        pairs=list(combinations(range(n),2))
        for _ in range(100):
            d=rng.random(); B=matrix(n,(e for e in pairs if rng.random()<d))
            assert recognize(B)==brute(B)
    print('PASS 400 random larger brute graphs',flush=True)
    cases=[]
    for p,coeff,ranks in [(2,[0],[3,4,5,6,8]),(3,[0],[3,4,5]),(2,[1,1],[3,4,5]),(5,[0],[3,4]),(7,[0],[3,4]),(2,[1,1,0],[3,4]),(3,[1,0],[3,4])]:
        A,M=field(p,coeff);q=len(A)
        for s in ranks:
            B=projective(A,M,s)
            assert recognize(permute(nonincidence(B),rng))==2*s,(q,s,'bipartite')
            C=switch_incidence(B,rng)
            assert recognize(nonincidence(C)) is None,(q,s,'switch')
            if s%2==0:
                G=symplectic(A,M,s)
                assert recognize(permute(G,rng))==s,(q,s,'symplectic')
                # Arbitrary false-twin blowup and component sum, on small cases.
                if len(G)<=100:
                    reps=[i for i in range(len(G)) for _ in range(1+rng.randrange(3))]
                    D=[bytearray(G[i][j] for j in reps)+bytearray(2) for i in reps]
                    D.extend([bytearray(len(reps))+bytearray([0,1]),bytearray(len(reps))+bytearray([1,0])])
                    assert recognize(permute(D,rng))==s+2
            cases.append((q,s,len(B)))
            print('PASS PG',q,s,len(B),flush=True)
    B=nearfield_plane(); witness=desargues_failure(B,rng)
    assert witness is not None
    assert recognize(permute(nonincidence(B),rng))==6
    print('PASS non-Desarguesian plane (order 9), Desargues failure:',witness,flush=True)
    for a,b in ((2,2),(2,5),(5,7),(10,10)):
        K=matrix(a+b,product(range(a),range(a,a+b)))
        assert recognize(K)==2
        for i,j in product(range(a),range(a,a+b)):
            K[i][j]=K[j][i]=0
            assert recognize(K) is None
            K[i][j]=K[j][i]=1
    print('PASS all 149 single-edge-deletion tests of complete bipartite graphs',flush=True)
    print('PASS',len(cases),'geometry parameter cases',flush=True)

if __name__=='__main__':run()
