"""Exact batched second-moment polynomials, by shifted-geometric event CDQ.
All arithmetic in Z/prime.  Polynomial products use carry-free integer packing.
For p=a/b, prefix(a,b-a,N,P)[n] = b**(n+1)*E[Y_n**2] modulo P.
For fixed-cardinality coefficients, prefix(t,1,N,P)[n] = sum_S Y_n(S)**2*t**|S|.
No subset enumeration in the algorithm; small literal enumerations are tests only.
"""
from random import Random
from math import comb

def mul(a,b,p,cap=None):
    if not a or not b or cap==0:
        return []
    size=len(a)+len(b)-1
    if cap is not None:
        size=min(size,cap)
        a,b=a[:size],b[:size]
    if min(len(a),len(b))<=8:
        out=[0]*size
        for i,x in enumerate(a):
            for j,y in enumerate(b[:max(0,size-i)]):
                out[i+j]=(out[i+j]+x*y)%p
        return out
    # Carry-free nonnegative coefficients; byte-aligned chunks avoid quadratic
    # repeated big-int shifts in packing and unpacking.
    width=((min(len(a),len(b))*(p-1)**2).bit_length()+7)//8
    aa=int.from_bytes(b''.join(x.to_bytes(width,'little') for x in a),'little')
    bb=int.from_bytes(b''.join(x.to_bytes(width,'little') for x in b),'little')
    raw=(aa*bb).to_bytes(width*(len(a)+len(b)-1),'little')
    return [int.from_bytes(raw[i*width:(i+1)*width],'little')%p for i in range(size)]

def add(a,b,p):
    return [((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0))%p
            for i in range(max(len(a),len(b)))]

def inverse_series(q,n,p):
    if n==0:
        return []
    assert q and q[0]==1
    g=[1]
    while len(g)<n:
        m=min(2*len(g),n)
        t=mul(q[:m],g,p,m)+[0]*m
        t=t[:m]
        t=[(-x)%p for x in t]
        t[0]=(t[0]+2)%p
        g=mul(g,t,p,m)
        g+= [0]*(m-len(g))
    return g

def mixture(items,length,p):
    # items are (ratio, initial weight); return sum w*r**i for i<length.
    grouped={}
    for r,w in items:
        grouped[r]=(grouped.get(r,0)+w)%p
    terms=[([w],[1,-r%p]) for r,w in grouped.items() if w]
    if not terms:
        return [0]*length
    while len(terms)>1:
        nxt=[]
        for i in range(0,len(terms),2):
            if i+1==len(terms):
                nxt.append(terms[i]); continue
            a,b=terms[i]; c,d=terms[i+1]
            nxt.append((add(mul(a,d,p,length),mul(c,b,p,length),p),
                        mul(b,d,p,length)))
        terms=nxt
    a,b=terms[0]
    v=mul(a,inverse_series(b,length,p),p,length)
    return v+[0]*(length-len(v))

def accumulate(events,length,p):
    # Each event (t,r,w) adds w*r**(i-t) at all i>=t.
    buckets=[[] for _ in range(length)]
    for t,r,w in events:
        assert 0<=t<length
        buckets[t].append((r,w))
    out=[0]*length
    def rec(l,h):
        if h-l==1:
            out[l]=(out[l]+sum(w for r,w in buckets[l]))%p
            return
        m=(l+h)//2
        items=[(r,w*pow(r,m-t,p)%p) for t in range(l,m) for r,w in buckets[t]]
        for j,v in enumerate(mixture(items,h-m,p)):
            out[m+j]=(out[m+j]+v)%p
        rec(l,m)
        rec(m,h)
    if length:
        rec(0,length)
    return out

def path_weights(u,v,n,p):
    # occupied weight u, vacant weight v
    out=[1,(u+v)%p]
    for j in range(2,n+1):
        out.append((v*out[-1]+u*v*out[-2])%p)
    return out

def prefix(u,v,N,p):
    M=N+1
    a=path_weights(u,v,2*M+2,p)
    A=[a[2*k] for k in range(M+2)]
    B=[0]+[v*a[k-1]%p for k in range(1,M+2)]
    events=[[],[]]
    def event(s,r,w):
        if s<=M and w%p:
            events[s%2].append((s//2,r,w%p))
    for k in range(1,M+1):
        # Four monomials of (1+B[k+1]*z**(k+1))*(B[k]*z**k+A[k]*z**(2*k)).
        monomials=((k,B[k]),(2*k,A[k]),
                   (2*k+1,B[k]*B[k+1]%p),(3*k+1,A[k]*B[k+1]%p))
        if not A[k]:
            # One denominator remains.  An event of rate zero is a point impulse.
            # Thus even primes/evaluations where a path weight vanishes are valid.
            for s,w in monomials:
                for t in range(s,M+1,2*k+2):
                    event(t,0,w)
                    w=w*A[k+1]%p
            continue
        r=A[k+1]*pow(A[k],-1,p)%p
        for s,w in monomials:
            ww=w
            for t in range(s,M+1,2*k):
                event(t,r,ww)
                ww=ww*A[k]%p
            ww=-r*w%p
            for t in range(s+2,M+1,2*k+2):
                event(t,r,ww)
                ww=ww*A[k+1]%p
    par=[accumulate(events[e],(M-e)//2+1,p) for e in (0,1)]
    D=[0]*(M+1)
    for n in range(1,M+1):
        D[n]=(v*pow(A[1],(n-1)//2,p) if n%2 else pow(A[1],n//2,p))%p
    ans=[]
    cur=0
    for n in range(1,M+1):
        cur=((u+v)*cur+2*par[n%2][n//2]-D[n])%p
        ans.append(cur)
    return ans

def direct(u,v,N,p):
    a=path_weights(u,v,2*N+4,p)
    cur=0
    ans=[]
    for m in range(N+1):
        w=v*pow(a[2],m//2,p) if m%2==0 else pow(a[2],(m+1)//2,p)
        for n in range(m):
            d=m-n; k,x=divmod(m+1,d); y=d-x
            val=(pow(a[2*k+2],x//2,p)*pow(a[2*k],y//2,p)
                 *pow(v*a[k]%p,x%2,p)*pow(v*a[k-1]%p,y%2,p))%p
            w+=2*val
        cur=((u+v)*cur+w)%p
        ans.append(cur)
    return ans

def brute_coeff(N):
    out=[0]*(N+2)
    for mask in range(1<<(N+1)):
        S=[i for i in range(N+1) if mask>>i&1]
        Y=N+1-len({a+b for a in S for b in S if a+b<=N})
        out[len(S)]+=Y*Y
    return out

def eval_poly(a,x,p):
    v=0
    for c in reversed(a):
        v=(v*x+c)%p
    return v

def interpolate_consecutive(y,p):
    # Simple exact Newton differences, for small tests only.
    out=[0]*len(y); basis=[1]; yy=y[:]
    for j in range(len(y)):
        for i,b in enumerate(basis):
            out[i]=(out[i]+yy[0]*b)%p
        yy=[(yy[i+1]-yy[i])%p for i in range(len(yy)-1)]
        if j+1<len(y):
            basis=mul(basis,[-j%p,1],p)
            inv=pow(j+1,-1,p)
            basis=[v*inv%p for v in basis]
    return out


def primes_up_to(n):
    from math import isqrt
    a=bytearray(b'\x01')*(n+1)
    a[:2]=b'\x00\x00'
    for k in range(2,isqrt(n)+1):
        if a[k]:
            a[k*k:n+1:k]=b'\x00'*((n-k*k)//k+1)
    return [k for k in range(2,n+1) if a[k]]

def prime_batch(bound,lower=1):
    cap=max(16,2*lower)
    while True:
        ps=[]; product=1
        for p in primes_up_to(cap):
            if p>lower:
                ps.append(p); product*=p
                if product>bound:
                    return ps
        cap*=2

def crt_plan(ps):
    if len(ps)==1:
        return (ps[0],None,None,None)
    m=len(ps)//2
    l,r=crt_plan(ps[:m]),crt_plan(ps[m:])
    return (l[0]*r[0],l,r,pow(l[0],-1,r[0]))

def crt_value(plan,values):
    it=iter(values)
    def rec(t):
        mod,l,r,inv=t
        if l is None:
            return next(it)
        x,y=rec(l),rec(r)
        return x+l[0]*((y-x)*inv%r[0])
    x=rec(plan)
    assert next(it,None) is None
    return x

def prefix_integer(u,v,N):
    assert u>=0 and v>=0 and u+v>=1
    M=N+1
    ps=prime_batch(M*M*(u+v)**M)
    tables=[prefix(u%p,v%p,N,p) for p in ps]
    plan=crt_plan(ps)
    return [crt_value(plan,row) for row in zip(*tables)]

def interpolation_plan(M,p):
    # Interpolate at 0,1,...,M; prime p>M.
    assert p>M
    fac=[1]
    for j in range(1,M+1):
        fac.append(fac[-1]*j%p)
    invfac=[1]*(M+1)
    invfac[M]=pow(fac[M],-1,p)
    for j in range(M,0,-1):
        invfac[j-1]=invfac[j]*j%p
    weights=[(-1 if (M-j)%2 else 1)*invfac[j]*invfac[M-j]%p for j in range(M+1)]
    def tree(l,h):
        if h-l==1:
            return ([-l%p,1],l,None)
        mid=(l+h)//2
        L,R=tree(l,mid),tree(mid,h)
        return (mul(L[0],R[0],p),L,R)
    return weights,tree(0,M+1)

def interpolate_fast(plan,y,p):
    weights,tree=plan
    assert len(weights)==len(y)
    def rec(t):
        Q,L,R=t
        if R is None:
            return [weights[L]*y[L]%p]
        return add(mul(rec(L),R[0],p),mul(rec(R),L[0],p),p)
    return rec(tree)

def fixed_size_polynomials(N):
    """Integer coefficients for all cutoffs: row n, column j = sum_{|S|=j} Y_n(S)^2."""
    M=N+1
    ps=prime_batch(M*M*2**M,lower=M)
    tables=[]
    for p in ps:
        vals=[prefix(t,1,N,p) for t in range(M+1)]
        plan=interpolation_plan(M,p)
        table=[]
        for n,y in enumerate(zip(*vals)):
            c=interpolate_fast(plan,y,p)
            assert all(x==0 for x in c[n+2:])
            table.extend(c[:n+2])
        tables.append(table)
    plan=crt_plan(ps)
    values=iter(crt_value(plan,row) for row in zip(*tables))
    out=[[next(values) for _ in range(n+2)] for n in range(N+1)]
    assert next(values,None) is None
    return out

def regression():
    p=1000000007
    rng=Random(105)
    counts=[0,0,0,0,0]
    for n in (1,2,8,9,16,31,128,300):
        for _ in range(4):
            a=[rng.randrange(p) for _ in range(n)]
            b=[rng.randrange(p) for _ in range(n+1)]
            expected=[0]*(len(a)+len(b)-1)
            for i,x in enumerate(a):
                for j,y in enumerate(b):
                    expected[i+j]=(expected[i+j]+x*y)%p
            for cap in (None,1,n,n+1,2*n):
                assert mul(a,b,p,cap)==expected[:cap]
                counts[0]+=1
    for n in (1,2,7,16,31,64,127,256,1024):
        events=[(rng.randrange(n),rng.randrange(p),rng.randrange(p)) for _ in range(2*n)]
        expected=[0]*n
        for t,r,w in events:
            for i in range(t,n):
                expected[i]=(expected[i]+w)%p; w=w*r%p
        assert accumulate(events,n,p)==expected
        counts[1]+=1
    for u,v in ((0,1),(1,1),(2,3),(3,2),(4,9),(7,1),(123,456)):
        for n in (0,1,2,3,7,12,31,63,100,256):
            result=prefix(u,v,n,p)
            assert result==direct(u,v,n,p)
            counts[2]+=n+1
    for N in range(11):
        coeff=brute_coeff(N)
        vals=[prefix(t,1,N,p)[N] for t in range(N+2)]
        assert interpolate_consecutive(vals,p)==coeff
        for t in (0,1,2,7,123):
            assert prefix(t,1,N,p)[N]==eval_poly(coeff,t,p)
            counts[3]+=1
        assert coeff[0]==(N+1)**2 and coeff[-1]==0
        counts[4]+=len(coeff)
    # Include every small characteristic and weights producing vanishing A_k.
    degeneracy=0
    for p0 in (2,3,5,7,11,13,17,19):
        for u in range(p0):
            for v in range(p0):
                if p0>7 and (u+2*v)%5:
                    continue
                assert prefix(u,v,19,p0)==direct(u,v,19,p0)
                degeneracy+=20
    # True integer CRT, not a mere fixed-prime coincidence.
    polys=fixed_size_polynomials(12)
    for N,c in enumerate(polys):
        assert c==brute_coeff(N)
        assert sum(c)==prefix_integer(1,1,N)[N]
    for u,v in ((1,1),(2,3),(4,9),(0,1),(1,0)):
        tab=prefix_integer(u,v,12)
        for N,c in enumerate(polys):
            assert tab[N]==sum(x*u**j*v**(N+1-j) for j,x in enumerate(c))
    polys32=fixed_size_polynomials(32)
    for t in (0,1,2,7):
        assert [sum(c*t**j for j,c in enumerate(row)) for row in polys32]==prefix_integer(t,1,32)
    print("PASS small-prime degeneracy cutoffs",degeneracy,"integer CRT rows",len(polys)+len(polys32))
    # Large-size sanity: compare all cutoffs to quadratic path oracle at 1024.
    out=prefix(1,1,1024,p)
    assert out==direct(1,1,1024,p)
    counts[2]+=1025
    print("PASS packed multiplications, CDQ tests, prefix cutoffs, literal fugacity tests, exact coefficients:",counts)

if __name__=="__main__":
    regression()
