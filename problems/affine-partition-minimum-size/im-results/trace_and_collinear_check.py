from itertools import product

def field(p,h,mod):
    q=p**h
    def digits(a,n=h):return [(a//p**i)%p for i in range(n)]
    def pack(a):return sum((x%p)*p**i for i,x in enumerate(a))
    def add(a,b):return pack([x+y for x,y in zip(digits(a),digits(b))])
    def mul(a,b):
        c=[0]*(2*h-1)
        for i,x in enumerate(digits(a)):
            for j,y in enumerate(digits(b)):c[i+j]=(c[i+j]+x*y)%p
        for i in range(2*h-2,h-1,-1):
            for j in range(h):c[i-h+j]=(c[i-h+j]-c[i]*mod[j])%p
        return pack(c[:h])
    A=[[add(a,b) for b in range(q)] for a in range(q)]
    M=[[mul(a,b) for b in range(q)] for a in range(q)]
    def pw(a,n):
        v=1
        while n:
            if n&1:v=M[v][a]
            a=M[a][a];n>>=1
        return v
    assert all(pw(a,q-1)==1 for a in range(1,q))
    return q,A,M,pw

def check(p,h,mod):
    q,A,M,pw=field(p,h,mod)
    Z=range(q); pts=list(product(Z,repeat=2))
    def tr(a):
        b=0
        for _ in range(h):b=A[b][a];a=pw(a,p)
        assert b<p
        return b
    # Companion of irreducible x^2+b*x+c over F_p.
    b,c=next((b,c) for b in range(p) for c in range(1,p) if all((t*t+b*t+c)%p for t in range(p)))
    def T(v):
        x,y=map(tr,v)
        return (-c*y)%p,(x-b*y)%p
    K=[v for v in pts if T(v)==(0,0)]
    assert len(K)==(q//p)**2
    for t in Z:
        image={(A[x][M[t][T((x,y))[0]]],A[y][M[t][T((x,y))[1]]]) for x,y in pts}
        assert len(image)==q*q
    assert all(any(tr(M[t][d]) for t in Z) for d in range(1,q))
    # Collinear construction: explicitly partition all points, then count directions.
    lines=[]
    for y in range(1,q):lines.append(tuple((0,y,z) for z in Z))
    for t in range(1,q):
        inv=pw(t,q-2)
        for b in range(1,q):lines.append(tuple((t,y,A[M[inv][y]][b]) for y in Z))
    for a in Z:lines.append(tuple((t,M[a][t],a) for t in Z))
    assert len(lines)==q*q and len(set(v for L in lines for v in L))==q**3
    from collections import Counter
    def neg(a):return next(b for b in Z if A[a][b]==0)
    def direction(L):
        d=tuple(A[y][neg(x)] for x,y in zip(L[0],L[1]))
        inv=pw(next(x for x in d if x),q-2)
        return tuple(M[x][inv] for x in d)
    assert max(Counter(map(direction,lines)).values())==q-1
    print('q=',q,'trace anchors=',len(K),'collinear anchors=',q-1,'PASS')
for p,h,mod in [(2,1,[1]),(3,1,[1]),(5,1,[1]),(2,2,[1,1]),(2,3,[1,1,0]),(3,2,[1,0]),(2,4,[1,1,0,0]),(3,3,[2,2,0])]:check(p,h,mod)
