"""Batched high-quotient coefficient summation and deterministic CRT.

Proof: finite-moment-batched-bit-complexity-agent43.md.
Polynomial multiplication below uses integer Kronecker packing; replace
Python's bigint backend by fast integer arithmetic for soft-linear costs.
All transfers are exact; no numerical interpolation or floating roots.
"""
from fractions import Fraction
from math import gcd, factorial, isqrt
from finite_moment_modular43 import (
    Q, geom, low_pairs, integer_reference, brute, forbidden,
    scaled_mod_moment, safe_modulus,
)

def trim(a):
    while a and a[-1]==0:
        a.pop()
    return a

def pad(a,n,R):
    return (a[:n]+[R.coerce(0)]*max(0,n-len(a)))

def padd(a,b,R,sign=1):
    return trim([(a[i] if i<len(a) else 0)+sign*(b[i] if i<len(b) else 0)
                 for i in range(max(len(a),len(b)))])

def iconv(a,b,m):
    if not a or not b:
        return []
    if min(len(a),len(b))<=2:
        c=[0]*(len(a)+len(b)-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b):
                c[i+j]=(c[i+j]+x*y)%m
        return c
    W=(2*m.bit_length()+min(len(a),len(b)).bit_length()+7)//8
    aa=int.from_bytes(b"".join(x.to_bytes(W,"little") for x in a),"little")
    bb=int.from_bytes(b"".join(x.to_bytes(W,"little") for x in b),"little")
    raw=(aa*bb).to_bytes(W*(len(a)+len(b)-1),"little")
    return [int.from_bytes(raw[i:i+W],"little")%m for i in range(0,len(raw),W)]

def pmul(a,b,R):
    if not a or not b:
        return []
    a=[R.coerce(x) for x in a]
    b=[R.coerce(x) for x in b]
    ax,ay=[x.x for x in a],[x.y for x in a]
    bx,by=[x.x for x in b],[x.y for x in b]
    m=R.m
    xx=iconv(ax,bx,m)
    if not any(ay) and not any(by):
        return trim([R.coerce(x) for x in xx])
    yy=iconv(ay,by,m)
    zz=iconv([(x+y)%m for x,y in zip(ax,ay)],[(x+y)%m for x,y in zip(bx,by)],m)
    return trim([Q((x+R.D*y)%m,(z-x-y)%m,R.D,m)
                 for x,y,z in zip(xx,yy,zz)])

def ppow(a,n,R):
    out=[R.coerce(1)]
    while n:
        if n&1:
            out=pmul(out,a,R)
        n>>=1
        if n:
            a=pmul(a,a,R)
    return out

def pinv(a,n,R):
    if n==0:
        return []
    assert a
    b=[R.coerce(a[0]).inv()]
    while len(b)<n:
        h=min(2*len(b),n)
        c=pad(pmul(a[:h],b,R),h,R)
        c=[-z for z in c]
        c[0]+=2
        b=pad(pmul(b,c,R),h,R)
    return b[:n]

def prem(a,b,R):
    a=trim(a[:])
    b=trim(b[:])
    assert b and b[-1]==1
    if len(a)<len(b):
        return a
    k=len(a)-len(b)+1
    qrev=pad(pmul(list(reversed(a))[:k],pinv(list(reversed(b)),k,R),R),k,R)
    rem=padd(a,pmul(list(reversed(qrev)),b,R),R,-1)
    assert len(rem)<len(b)
    return rem

def horner(a,x,R):
    v=R.coerce(0)
    for c in reversed(a):
        v=v*x+c
    return v

def multi_eval(a,xs,R):
    if not xs:
        return []
    # Small leaves avoid excessive overhead. The fixed threshold is immaterial.
    if len(xs)<=8:
        return [horner(a,x,R) for x in xs]
    def tree(lo,hi):
        if hi-lo==1:
            return ([-xs[lo],R.coerce(1)],None,None)
        mid=(lo+hi)//2
        L,T=tree(lo,mid),tree(mid,hi)
        return (pmul(L[0],T[0],R),L,T)
    out=[]
    def visit(a,node):
        P,L,T=node
        a=prem(a,P,R)
        if L is None:
            out.append(a[0] if a else R.coerce(0))
        else:
            visit(a,L)
            visit(a,T)
    visit(a,tree(0,len(xs)))
    return out

# Bivariate polynomial = array of Z-coefficients, each polynomial in X.
def btrim(a):
    a=[trim(x[:]) for x in a]
    while a and not a[-1]:
        a.pop()
    return a

def badd(a,b,R):
    return btrim([padd(a[i] if i<len(a) else [],b[i] if i<len(b) else [],R)
                  for i in range(max(len(a),len(b)))])

def bmul(a,b,R):
    if not a or not b:
        return []
    width=max(map(len,a))+max(map(len,b))-1
    af=[x for row in a for x in pad(row,width,R)]
    bf=[x for row in b for x in pad(row,width,R)]
    # Truncate padding before the actual convolution.
    z=pmul(trim(af),trim(bf),R)
    return btrim([z[j:j+width] for j in range(0,len(z),width)])

def bscale(a,c):
    return btrim([[c*x for x in row] for row in a])

def blinear(a,b):
    return btrim([[a,b]])

def bmatmul(A,B,R):
    n=len(A)
    out=[[[] for _ in range(n)] for _ in range(n)]
    for i in range(n):
        for k in range(n):
            if A[i][k]:
                for j in range(n):
                    if B[k][j]:
                        out[i][j]=badd(out[i][j],bmul(A[i][k],B[k][j],R),R)
    return out

def rational_sum(pairs,R):
    if not pairs:
        return [],[R.coerce(1)]
    while len(pairs)>1:
        out=[]
        for i in range(0,len(pairs)-1,2):
            a,b=pairs[i]
            c,d=pairs[i+1]
            out.append((padd(pmul(a,d,R),pmul(c,b,R),R),pmul(b,d,R)))
        if len(pairs)%2:
            out.append(pairs[-1])
        pairs=out
    return pairs[0]

def progression(P,step,ratio,count,R):
    """P(step*t,ratio^t), 0<=t<count, by rational sequence summation."""
    if count==0:
        return []
    pairs=[]
    z=R.coerce(1)
    for row in P:
        if row:
            d=len(row)-1
            vals=multi_eval(row,[R.coerce(step*t) for t in range(d+1)],R)
            e=R.coerce(1)
            for t in range(len(vals)):
                vals[t]*=e
                e*=z
            den=ppow([R.coerce(1),-z],d+1,R)
            num=pmul(vals,den,R)[:d+1]
            pairs.append((trim(num),den))
        z*=ratio
    num,den=rational_sum(pairs,R)
    return pad(pmul(num,pinv(den,count,R),R),count,R)

def ceil_root(n,k):
    lo,hi=0,max(1,n)
    while hi-lo>1:
        t=(lo+hi)//2
        if t**k>=n:
            hi=t
        else:
            lo=t
    return hi

def block_transfer(steps,eta,c,mu,Xexp,Yexp,A,B,R):
    """Return numerator matrix polynomial and scalar denominator for block."""
    a0,a1=A
    b0,b1=B
    ic0=(a0*b0).inv()
    c1=a0*b1+a1*b0
    c2=a1*b1
    id0=(b0-a0).inv()
    d1=b1-a1
    def coeff(exp):
        e,f=exp
        return e*a1*b0+f*b1*a0,(e+f)*a1*b1
    x0,x1=coeff(Xexp)
    y0,y1=coeff(Yexp)
    v=[id0,-id0,-d1*mu*id0]
    def leaf(j,z):
        one_minus=[ [R.coerce(1)],[-c*z] ]
        i1=blinear(R.coerce(j+1),R.coerce(1))
        D=bmul(i1,one_minus,R)
        def xrec(e0,e1):
            a=bmul(blinear(mu*ic0*(e0-c1*j),-mu*ic0*c1),one_minus,R)
            b=bmul(blinear(mu*mu*ic0*(e1-c2*(j-1)),-mu*mu*ic0*c2),one_minus,R)
            return a,b
        A0,A1=xrec(x0,x1)
        B0,B1=xrec(y0,y1)
        out=[[[] for _ in range(6)] for _ in range(6)]
        out[0][0],out[0][1]=A0,A1
        out[1][0]=D
        out[2][2],out[2][3]=B0,B1
        out[3][2]=D
        for col,w in zip((0,2,4),v):
            out[4][col]=bscale(D,w)
            out[5][col]=bscale(i1,w)
        out[5][5]=D
        return out,D
    nodes=[]
    z=R.coerce(1)
    for j in range(steps):
        nodes.append(leaf(j,z))
        z*=eta
    while len(nodes)>1:
        out=[]
        for i in range(0,len(nodes)-1,2):
            L,D=nodes[i]
            T,E=nodes[i+1]
            out.append((bmatmul(T,L,R),bmul(D,E,R)))
        if len(nodes)%2:
            out.append(nodes[-1])
        nodes=out
    return nodes[0]

def batch_coefficient_sum(r,lo,hi,A,B,c,eta,mu,R,block=None):
    """Sum_i mu^i [T^i]sum A^j B^(r-j) / (1-c eta^i)."""
    Xexp=(lo,r-lo+1)
    Yexp=(hi+1,r-hi)
    a0,a1=A
    b0,b1=B
    X0=a0**Xexp[0]*b0**Xexp[1]
    Y0=a0**Yexp[0]*b0**Yexp[1]
    state=[X0,R.coerce(0),Y0,R.coerce(0),R.coerce(0),R.coerce(0)]
    n=r+1
    b=ceil_root(n,3) if block is None else block
    assert b>0
    count,tail=divmod(n,b)
    if count:
        mat,D=block_transfer(b,eta,c,mu,Xexp,Yexp,A,B,R)
        step=eta**b
        den=progression(D,b,step,count,R)
        vals=[[progression(mat[i][j],b,step,count,R) if mat[i][j] else None
               for j in range(6)] for i in range(6)]
        for t in range(count):
            inv=den[t].inv()
            state=[sum(vals[i][j][t]*state[j] for j in range(6) if vals[i][j] is not None)*inv
                   for i in range(6)]
    # Short remainder: direct recurrence with the same scaling.
    c0=a0*b0
    c1=a0*b1+a1*b0
    c2=a1*b1
    id0=(b0-a0).inv()
    d1=b1-a1
    dx0=Xexp[0]*a1*b0+Xexp[1]*b1*a0
    dx1=sum(Xexp)*a1*b1
    dy0=Yexp[0]*a1*b0+Yexp[1]*b1*a0
    dy1=sum(Yexp)*a1*b1
    z=eta**(count*b)
    for i in range(count*b,n):
        x,xp,y,yp,sp,acc=state
        si=(x-y-d1*mu*sp)*id0
        acc+=si/(1-c*z)
        inv=(c0*(i+1)).inv()
        xn=(mu*(dx0-c1*i)*x+mu*mu*(dx1-c2*(i-1))*xp)*inv
        yn=(mu*(dy0-c1*i)*y+mu*mu*(dy1-c2*(i-1))*yp)*inv
        state=[xn,x,yn,y,si,acc]
        z*=eta
    assert state[0]-state[2]==d1*mu*state[4]
    return state[5]

def batched_block(p,l,r,u,v,d,xlo,xhi,K,H,e):
    f=(d-e)%2
    lo=(xlo+((e-xlo)%2)-e)//2
    hi=(xhi-((xhi-e)%2)-e)//2
    if lo>hi:
        return p.coerce(0)
    R=p
    rr=(d-e-f)//2
    A=(u*l*l,v*r*r)
    B=(u,v)
    fac=[p.coerce(1)]
    if e:
        fac=pmul(fac,[u,v],R)
    if f:
        fac=pmul(fac,[u/l,v/r],R)
    rat=r/l
    eta=rat*rat
    muk,muh=eta**K,eta**(H+1)
    out=p.coerce(0)
    c=l**d
    for a,z in enumerate(fac):
        if z!=0:
            s0=batch_coefficient_sum(rr,lo,hi,A,B,c,eta,muk,R)
            s1=batch_coefficient_sum(rr,lo,hi,A,B,c,eta,muh,R)
            out+=z*(c**K*s0-c**(H+1)*s1)
        c*=rat
    return out*(1-p)**(e+f)

def choose_split(M):
    return max(2,ceil_root(M**5,8))

def batched_high(p,N,K):
    M=N+1
    q=1-p
    z=Q(0,1,p.D,p.m)
    l,r=(q+z)/2,(q-z)/2
    u,v=(1-r)/(l-r),(l-1)/(l-r)
    out=p.coerce(0)
    for d in range(1,M//K+1):
        H,s=divmod(M,d)
        for lo,hi,T in ((0,s,H),(s+1,d-1,H-1)):
            if lo<=hi and T>=K:
                for e in (0,1):
                    out+=batched_block(p,l,r,u,v,d,lo,hi,K,T,e)
    assert out.y==0
    return out

def batched_scaled(N,A,B,m,K=None):
    M=N+1
    S=A+B
    p0=A*pow(S,-1,m)%m
    q0=(1-p0)%m
    p=Q(p0,0,(q0*q0+4*p0*q0)%m,m)
    K=choose_split(M) if K is None else K
    t=1-p*p
    mean=(1-p)*geom(t,N//2+1)+t*geom(t,(N+1)//2)
    ans=mean+2*(low_pairs(p,N,K)+batched_high(p,N,K))
    assert ans.y==0
    return ans.x*pow(S,M,m)%m

def balanced_product(a):
    a=list(a)
    if not a:
        return 1
    while len(a)>1:
        a=[a[j]*a[j+1] for j in range(0,len(a)-1,2)]+(a[-1:] if len(a)%2 else [])
    return a[0]

def bad_product(N,A,B,K):
    """All scalar and geometric denominator prime factors are included."""
    M=N+1
    S=A+B
    D=M//K
    T=[2,B]
    SP=[1,S]
    AP=[1,-A*B]
    for j in range(2,D+1):
        T.append(B*T[-1]+A*B*T[-2])
        SP.append(SP[-1]*S)
        AP.append(AP[-1]*(-A*B))
    factors=[forbidden(A,B)*factorial(M+2)]
    for d in range(1,D+1):
        for j in range(d+1):
            trace=AP[min(j,d-j)]*T[abs(d-2*j)]
            val=SP[d]*SP[d]-SP[d]*trace+AP[d]
            assert val>0
            factors.append(val)
    return balanced_product(factors)

def sieve(n):
    a=bytearray(b"\1")*(n+1)
    a[:2]=b"\0\0"
    for p in range(2,isqrt(n)+1):
        if a[p]:
            a[p*p:n+1:p]=b"\0"*((n-p*p)//p+1)
    return [p for p in range(2,n+1) if a[p]]

def filter_primes(primes,bad):
    if not primes:
        return []
    # Remainder tree: no repeated division of the entire bad product.
    layers=[primes]
    while len(layers[-1])>1:
        a=layers[-1]
        layers.append([a[i]*a[i+1] for i in range(0,len(a)-1,2)]+(a[-1:] if len(a)%2 else []))
    remainders=[bad%layers[-1][0]]
    for layer in reversed(layers[:-1]):
        remainders=[remainders[i//2]%v for i,v in enumerate(layer)]
    return [p for p,r in zip(primes,remainders) if r]

def select_primes(bad,bound):
    cutoff=max(64,2*(bad.bit_length()+bound.bit_length()))
    while True:
        good=filter_primes(sieve(cutoff),bad)
        bits=0
        for j,p in enumerate(good):
            bits+=p.bit_length()-1
            if bits>=bound.bit_length():
                return good[:j+1]
        cutoff*=2

def crt(values,primes):
    pairs=list(zip(values,primes))
    assert pairs
    while len(pairs)>1:
        new=[]
        for i in range(0,len(pairs)-1,2):
            x,m=pairs[i]
            y,n=pairs[i+1]
            z=x+m*((y-x)*pow(m,-1,n)%n)
            new.append((z,m*n))
        if len(pairs)%2:
            new.append(pairs[-1])
        pairs=new
    return pairs[0]

def exact_batched(N,A,B,K=None):
    M=N+1
    assert N>=0 and min(A,B)>0 and gcd(A,B)==1
    K=choose_split(M) if K is None else K
    bad=bad_product(N,A,B,K)
    bound=M*M*(A+B)**M
    primes=select_primes(bad,bound)
    vals=[batched_scaled(N,A,B,p,K) for p in primes]
    x,m=crt(vals,primes)
    assert 0<=x<=bound<m
    return Fraction(x,(A+B)**M)

def regression():
    import random
    rng=random.Random(4343)
    p=1009
    R=Q(0,0,17,p)
    def rand():
        return Q(rng.randrange(p),rng.randrange(p),R.D,p)
    seqtests=0
    for s in (1,2,4,9,13):
        for cnt in (0,1,7,23,71):
            for ratio in (R.coerce(1),rand(),Q(2,1,R.D,p)):
                P=[[rand() for _ in range(rng.randrange(1,s+1))] for _ in range(s+1)]
                got=progression(P,3,ratio,cnt,R)
                ref=[sum(horner(row,R.coerce(3*t),R)*(ratio**(j*t))
                         for j,row in enumerate(P)) for t in range(cnt)]
                assert got==ref
                seqtests+=1
    # Finite composite moduli, including zero divisors, for progression lemma.
    for m in (8,12,25):
        T=Q(0,0,5,m)
        P=[[T.coerce(i+j) for i in range(5)] for j in range(5)]
        for r in (0,1,2,3):
            ratio=T.coerce(r)
            assert progression(P,2,ratio,17,T)==[
                sum(horner(row,T.coerce(2*t),T)*ratio**(j*t)
                    for j,row in enumerate(P)) for t in range(17)]
            seqtests+=1
    matrixtests=0
    for r in (0,1,2,3,5,8,12,17):
        for lo,hi in ((0,r),(r//2,r),(r//3,r//2)):
            A=(R.coerce(2),R.coerce(4))
            B=(R.coerce(7),R.coerce(3))
            c=R.coerce(5)
            eta=R.coerce(2)
            mu=R.coerce(19)
            if any(gcd((1-c*eta**i).x,p)!=1 for i in range(r+1)):
                continue
            P=[]
            for j in range(lo,hi+1):
                P=padd(P,pmul(ppow(list(A),j,R),ppow(list(B),r-j,R),R),R)
            ref=sum(v*mu**i/(1-c*eta**i) for i,v in enumerate(P))
            for block in (1,2,3,5):
                assert batch_coefficient_sum(r,lo,hi,A,B,c,eta,mu,R,block)==ref
                matrixtests+=1
    moments=crts=0
    for A,B in ((1,1),(1,2),(4,9)):
        for N,K in ((0,2),(3,2),(7,2),(12,3),(20,4),(25,3)):
            bad=bad_product(N,A,B,K)
            ref=integer_reference(N,A,B)
            for mod in (1009,1013,1019):
                if gcd(bad,mod)==1:
                    assert batched_scaled(N,A,B,mod,K)==ref%mod
                    assert scaled_mod_moment(N,A,B,mod,K)==ref%mod
                    moments+=1
            # One composite modulus is sufficient for a differential transfer test.
            mod=1+bad
            assert batched_scaled(N,A,B,mod,K)==ref%mod
            moments+=1
        for N in (0,3,7):
            assert exact_batched(N,A,B,2)==Fraction(brute(N,A,B),(A+B)**(N+1))
            crts+=1
    print(f"PASS: {seqtests} progression evaluations, {matrixtests} block transfers, "
          f"{moments} finite-moment modular checks, {crts} complete deterministic CRT checks")

if __name__=="__main__":
    regression()
