"""Exact finite certificate for the three-index-stable finite-group theorem.
Python 3.10+; no dependencies, no group database or network.
All packing witnesses are checked for independence AND maximality.
"""
from itertools import combinations, permutations, product

def table(n, mul):
    return [[mul(a,b) for b in range(n)] for a in range(n)]

def cyclic(n):
    return table(n, lambda a,b:(a+b)%n)

def direct(T,S):
    m=len(S)
    return table(len(T)*m,lambda a,b:T[a//m][b//m]*m+S[a%m][b%m])

def metacyclic(n,m,r,t=0):
    return table(n*m,lambda a,b:((a//m+pow(r,a%m,n)*(b//m)+(t if a%m+b%m>=m else 0))%n)*m+(a+b)%m)

def inverses(T):
    return [row.index(0) for row in T]

def validate_group(T):
    n=len(T)
    assert T[0]==list(range(n)) and all(T[x][0]==x for x in range(n))
    iv=inverses(T)
    assert all(T[iv[x]][x]==0 for x in range(n))
    assert all(T[T[a][b]][c]==T[a][T[b][c]] for a,b,c in product(range(n),repeat=3))

def ordered_pair_code(T,x,y):
    n=len(T); L=[0]; pos=[-1]*n; pos[0]=0
    for a in L:
        for b in (x,y):
            c=T[a][b]
            if pos[c]<0:
                pos[c]=len(L);L.append(c)
    if len(L)!=n:return None
    return tuple(pos[T[a][b]] for a in L for b in (x,y))

def canonical(T):
    codes=(ordered_pair_code(T,x,y) for x,y in permutations(range(1,len(T)),2))
    return min((c for c in codes if c is not None),default=None)

def gf2_insert(v,basis):
    while v:
        p=v.bit_length()-1
        if p in basis:v^=basis[p]
        else:
            basis[p]=v
            return True
    return False

def central_extensions(H):
    """All central C2-extensions of H, modulo change of normalized section."""
    n=len(H); m=(n-1)**2
    def w(a,b):
        return 0 if a==0 or b==0 else 1<<((a-1)*(n-1)+b-1)
    equations={}
    for a,b,c in product(range(1,n),repeat=3):
        gf2_insert(w(a,b)^w(H[a][b],c)^w(b,c)^w(a,H[b][c]),equations)
    null=[]
    for i in range(m):
        if i in equations:continue
        v=1<<i
        for p,row in sorted(equations.items()):
            if (v&row).bit_count()%2:v^=1<<p
        assert all((v&row).bit_count()%2==0 for row in equations.values())
        null.append(v)
    assert len(null)+len(equations)==m
    basis={}
    for s in range(1,n):
        v=0
        for a,b in product(range(1,n),repeat=2):
            if (int(a==s)+int(b==s)+int(H[a][b]==s))%2:v|=w(a,b)
        assert all((v&row).bit_count()%2==0 for row in equations.values())
        gf2_insert(v,basis)
    cob=len(basis); quotient=[]
    for v in null:
        if gf2_insert(v,basis):quotient.append(v)
    assert cob+len(quotient)==len(null)==len(basis)
    for mask in range(1<<len(quotient)):
        f=0
        for i,v in enumerate(quotient):
            if mask>>i&1:f^=v
        yield table(2*n,lambda x,y:2*H[x//2][y//2]+((x+y+int(bool(f&w(x//2,y//2))))%2))

def differences(T,A):
    iv=inverses(T)
    return frozenset(T[iv[a]][b] for a in A for b in A)

def neighborhoods(T,D):
    return [sum(1<<T[d][v] for d in D) for v in range(len(T))]

def verify_packing(N,B):
    covered=0
    for v,row in enumerate(N):
        if B>>v&1:
            assert row&B==1<<v
            covered|=row
    assert covered==(1<<len(N))-1
    return B.bit_count()

def exact_sizes_small(N):
    # Every possible size occurs with identity chosen by right translation.
    F=(1<<len(N))-1; avail=F^N[0]; S=avail; out=set()
    while True:
        B=S|1; covered=N[0]; good=True; todo=S
        while todo:
            b=todo&-todo;v=b.bit_length()-1;todo^=b
            if N[v]&B!=b:
                good=False;break
            covered|=N[v]
        if good and covered==F:out.add(B.bit_count())
        if not S:break
        S=(S-1)&avail
    assert out
    return out

def shuffled(n,seed):
    # Fixed, language-independent 64-bit LCG/Fisher-Yates witness order.
    L=list(range(n));x=seed
    for i in range(n-1,0,-1):
        x=(6364136223846793005*x+1442695040888963407)&((1<<64)-1)
        j=(x>>32)%(i+1)
        L[i],L[j]=L[j],L[i]
    return L

def greedy_mask(N,seed):
    B=covered=0
    for v in shuffled(len(N),seed):
        if not (covered>>v&1):
            B|=1<<v;covered|=N[v]
    verify_packing(N,B)
    return B

def small_group_stable(T):
    iv=inverses(T); cache={}
    for x,y in combinations(range(1,len(T)),2):
        Ds=(differences(T,(0,x,y)),differences(T,(0,iv[x],iv[y])))
        sizes=[]
        for D in Ds:
            if D not in cache:cache[D]=exact_sizes_small(neighborhoods(T,D))
            if len(cache[D])!=1:return False
            sizes.append(next(iter(cache[D])))
        if sizes[0]!=sizes[1]:return False
    return True

def instability_witness(T):
    seen=set()
    for x,y in combinations(range(1,len(T)),2):
        D=differences(T,(0,x,y))
        if D in seen:continue
        seen.add(D);N=neighborhoods(T,D); sizes={}
        for seed in range(64):
            B=greedy_mask(N,seed);sizes[B.bit_count()]=B
            if len(sizes)>1:
                return (x,y,tuple(sorted(sizes)))
    raise AssertionError('No verified instability witness found')

def verify_2groups():
    L=[direct(cyclic(2),cyclic(2))]
    H8=[direct(cyclic(4),cyclic(2)),metacyclic(4,2,3),metacyclic(4,2,3,2)]
    semidirect=table(16,lambda x,y:((x//4)^((y//4) if x%2==0 else ((y//4)&1)*2+(y//4)//2))*4+(x+y)%4)
    H16=[metacyclic(4,4,3),semidirect,metacyclic(8,2,3)]
    for n,expected,known in [(8,(8,3,3),H8),(16,(20,8,3),H16),(32,(28,12,0),[])]:
        C={};total=0
        for H in L:
            for T in central_extensions(H):
                total+=1;validate_group(T);c=canonical(T)
                if c is not None:C[c]=T
        L=[]
        for c,T in C.items():
            if n<=16:
                if small_group_stable(T):L.append(T)
                else:print('order%d excluded'%n,instability_witness(T))
            else:
                print('order32 excluded',instability_witness(T))
        counts=(total,len(C),len(L));assert counts==expected,(n,counts)
        assert {canonical(T) for T in L}=={canonical(T) for T in known}
        print('central extensions',n,counts)
    print('2-group classification PASS')

def explicit_witness(T,A,B,C):
    iv=inverses(T)
    for AA in (A,tuple(iv[a] for a in A)):
        D=differences(T,AA);N=neighborhoods(T,D)
        masks=[sum(1<<b for b in X) for X in (B,C)]
        if all(len(X)==len(set(X)) for X in (B,C)):
            try:
                s,t=[verify_packing(N,M) for M in masks]
                assert s!=t
            except AssertionError:continue
            print('explicit',len(T),AA,s,t);return
    raise AssertionError('bad explicit witness')

def verify_small_mixed():
    UT=table(27,lambda i,j:9*((i//9+j//9)%3)+3*((i//3+j//3)%3)+(i%3+j%3+(i//9)*(j//3%3))%3)
    validate_group(UT)
    explicit_witness(UT,(0,3,9),[2,4,13,18,25,26],[3,17,20,22,24])
    explicit_witness(metacyclic(3,4,2),(0,1,4),[1,3,8,10],[4,10])
    explicit_witness(direct(cyclic(3),metacyclic(3,2,2)),(0,1,8),[1,4,7,10,13,16],[0,5,11,12,14])
    V=list(product(range(3),repeat=2))
    def rot(v,k):
        a,b=v
        for _ in range(k):a,b=(-b)%3,a
        return a,b
    W=table(36,lambda i,j:4*V.index(tuple((x+y)%3 for x,y in zip(V[i//4],rot(V[j//4],i%4))))+(i+j)%4)
    validate_group(W)
    explicit_witness(W,(0,1,4),[3,5,8,15,21,22,28,29,35],[2,4,7,9,12,13,23,27,30,33])
    print('small nonabelian obstructions PASS')

def multiplicative_order(r,p):
    d=1;t=r%p
    while t!=1:t=t*r%p;d+=1
    return d

def root_action(r,p):
    """Find monic degree ord_p(r) factor of cyclotomic polynomial Phi_p."""
    d=multiplicative_order(r,p);n=r**d
    def digits(v):
        L=[]
        for _ in range(d):L.append(v%r);v//=r
        return L
    for v in range(1,n):
        f=digits(v)
        if f[0]==0 or (sum(f)+1)%r==0:continue
        def tx(a):
            L=digits(a);c=L.pop();L.insert(0,0)
            return sum(((x-c*y)%r)*r**i for i,(x,y) in enumerate(zip(L,f)))
        a=1
        for _ in range(p):a=tx(a)
        if a==1 and tx(1)!=1:
            return f,tx
    raise AssertionError('root action missing')

def frobenius_neighborhoods(r,p):
    f,tx=root_action(r,p);d=len(f);n=r**d
    def add(a,b):
        c=0;m=1
        for _ in range(d):
            c+=((a%r+b%r)%r)*m;m*=r;a//=r;b//=r
        return c
    def neg(a):return sum((-((a//r**i)%r)%r)*r**i for i in range(d))
    powers=[list(range(n))]
    for _ in range(1,p):powers.append([tx(a) for a in powers[-1]])
    assert all(tx(powers[-1][a])==a for a in range(n))
    def mul(x,y):
        a,i=divmod(x,p);b,j=divmod(y,p)
        return add(a,powers[i][b])*p+(i+j)%p
    def inv(x):
        a,i=divmod(x,p);return neg(powers[-i%p][a])*p+(-i)%p
    A=(0,p,1);D={mul(inv(x),y) for x in A for y in A}
    assert all(inv(x) in D for x in D)
    N=[tuple(mul(d,v) for d in sorted(D)) for v in range(n*p)]
    return f,N

def sparse_certificate(N,seed):
    covered=set();B=set()
    for v in shuffled(len(N),seed):
        if v not in covered:B.add(v);covered.update(N[v])
    assert all(set(N[v])&B=={v} for v in B)
    assert set().union(*(set(N[v]) for v in B))==set(range(len(N)))
    return len(B)

def verify_frobenius():
    cases=[(2,3),(7,3),(11,5)]+[(r,p) for r in (2,3) for p in (5,7,11)]
    for r,p in cases:
        f,N=frobenius_neighborhoods(r,p)
        sizes=set()
        for seed in range(64):
            sizes.add(sparse_certificate(N,seed))
            if len(sizes)>1:break
        assert len(sizes)>1
        print('Frobenius',r,p,'poly',f,'order',len(N),'sizes',sorted(sizes),'last seed',seed)
    print('Frobenius obstructions PASS')

if __name__=='__main__':
    verify_2groups()
    verify_small_mixed()
    verify_frobenius()
    print('ALL PASS')
