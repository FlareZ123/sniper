import itertools as it
import math, random


def tournament(n, mask):
    A = [0]*n
    for k,(i,j) in enumerate(it.combinations(range(n),2)):
        if mask>>k&1: A[i] |= 1<<j
        else: A[j] |= 1<<i
    return A


def rank(rows):
    piv = {}
    for r in rows:
        while r:
            j = r.bit_length()-1
            if j in piv: r ^= piv[j]
            else:
                piv[j] = r
                break
    return len(piv)


def transitive(A):
    return len({a.bit_count() for a in A}) == len(A)


def switched_transitive(A):
    n = len(A)
    s = [(a>>(n-1))&1 for a in A]
    C = [sum((((A[i]>>j)&1)^s[i]^s[j])<<j for j in range(n)) for i in range(n)]
    return transitive(C)


def exterior(A, target=0, b=0):
    n = len(A)
    cnt = [0]*(n+1)
    joint = [0]*(n+1)
    for x in range(1<<n):
        k=x.bit_count()
        if k%2 != b: continue
        out=[((A[i]&x).bit_count()^(target>>i))&1 for i in range(n) if not(x>>i&1)]
        zero=not any(out)
        one=all(out)
        cnt[k] += zero
        joint[k] += zero + one
    return cnt,joint


def scaled(C, q):
    n=len(C)-1
    return sum(c*q**(n-k) for k,c in enumerate(C))


def path(n):
    return [math.comb(n-j,j) if k%2==0 else 0 for k in range(n+1) for j in [k//2]]


def cycle(n):
    if n==1: return [1,0]
    return [((math.comb(n-j,j)+ (math.comb(n-j-1,j-1) if j else 0)) if k%2==0 else 0) for k in range(n+1) for j in [k//2]]


def check(A, do_ranks=True, target_profiles=()):
    n=len(A)
    P,C=path(n),cycle(n)
    a,b=exterior(A)
    for q in (2,4):
        assert scaled(a,q)<=scaled(P,q),(A,a,P,q)
        assert scaled(b,q)<=scaled(C,q),(A,b,C,q)
        assert (scaled(b,q)==scaled(C,q))==switched_transitive(A),(A,b,C,q)
    assert (scaled(a,4)==scaled(P,4))==transitive(A)
    for target,par in target_profiles:
        a,b=exterior(A,target,par)
        for q in (2,4):
            assert scaled(a,q)<=scaled(P,q)
            assert scaled(b,q)<=scaled(C,q)
    if not do_ranks:return 0
    e,p=[0]*(n+1),[0]*(n+1)
    ones=(1<<n)-1
    for d in range(1<<n):
        B=[a^(((d>>i)&1)<<i) for i,a in enumerate(A)]
        de=n-rank(B+[ones])
        dp=n-1-rank([(B[i]^B[-1])&((1<<(n-1))-1) ^ (((1<<(n-1))-1) if ((B[i]^B[-1])>>(n-1))&1 else 0) for i in range(n-1)])
        # Same projective nullity from the literal equations in n variables.
        assert dp==n-rank([B[i]^B[-1] for i in range(n-1)]+[ones])
        e[de]+=1;p[dp]+=1
    for j in range(n+1):
        assert sum(e[j:])<=sum(math.comb(n,h) for h in range(2*j,n+1))
        assert sum(p[j:])<=2*sum(math.comb(n-1,h) for h in range(max(0,2*j-1),n))
    if transitive(A):assert all(e[j]==(math.comb(n+1,2*j+1) if 2*j+1<=n+1 else 0) for j in range(n+1))
    if switched_transitive(A):assert all(p[j]==(2*math.comb(n,2*j) if 2*j<=n else 0) for j in range(n+1))
    return 1<<n


rng=random.Random(10220261214)
hosts=states=targets=0
for n in range(1,7):
    for mask in range(1<<(n*(n-1)//2)):
        A=tournament(n,mask)
        t=[(rng.randrange(1<<n),rng.randrange(2))] if n<=5 else []
        states+=check(A,True,t); hosts+=1;targets+=len(t)
for n in (7,8,9):
    for _ in range(200):
        A=tournament(n,rng.randrange(1<<(n*(n-1)//2)))
        t=[(rng.randrange(1<<n),rng.randrange(2)) for _ in range(3)]
        states+=check(A,True,t);hosts+=1;targets+=len(t)
# Coefficientwise obstruction: n=5 mask 5, five four-sets vs path three.
assert exterior(tournament(5,5))[0][4]==5 and path(5)[4]==3
# Literal clone-pair affine fibres, every successful host through order five.
clone_hosts=clone_states=0
for n in (1,3,5):
    c=(n-1)//2%2
    for mask in range(1<<(n*(n-1)//2)):
        A=tournament(n,mask)
        if any(a.bit_count()%2!=c for a in A):continue
        # Fix a pair orientation b_i so A+diag(1+b) is nonsingular.
        diag=next(d for d in range(1<<n) if rank([a^(((d>>i)&1)<<i) for i,a in enumerate(A)])==n)
        b=((1<<n)-1)^diag
        T=[]
        for i in range(n):
            row=sum(3<<(2*j) for j in range(n) if A[i]>>j&1)
            T.extend([row|(((b>>i)&1)<<(2*i+1)),row|((1^((b>>i)&1))<<(2*i))])
        for d in range(1<<n):
            D=sum(((d>>i)&1)<<(2*i) | (c^((diag>>i)&1))<<(2*i+1) for i in range(n))
            B=[t^((((D>>i)&1)^c)<<i) for i,t in enumerate(T)]
            sols=[x for x in range(1<<(2*n)) if all(((a&x).bit_count()&1)==((D>>i)&1) for i,a in enumerate(B))]
            assert len(sols)==2**(n-(b^d^(((1<<n)-1) if c else 0)).bit_count())
            assert all(x.bit_count()==n and all(((x>>(2*i))&3) in (1,2) for i in range(n)) for x in sols)
            clone_states+=1
        clone_hosts+=1
print('PASS',hosts,'hosts',states,'diagonal states',targets,'arbitrary target checks',clone_hosts,'successful clone hosts',clone_states,'clone fibres')
