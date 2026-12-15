"""Mixed arithmetic-geometric matrix factorial and faster one-cutoff moment.
Exact modular regression model of the characteristic-zero algorithm.
The density roots are supplied in the test prime field; genuine characteristic-
zero denominators can vanish after reduction, so this one-cutoff implementation
can reject bad primes (unlike the all-cutoff event algorithm).
"""
from math import comb
from random import Random
from finite_moment_prefix105 import mul, add, inverse_series, path_weights, direct

def trim(a):
    while a and not a[-1]:
        a.pop()
    return a

def eval_poly(a,x,p):
    y=0
    for v in reversed(a):
        y=(y*x+v)%p
    return y

def rem(f,g,p):
    if len(f)<len(g):
        return f[:]
    k=len(f)-len(g)+1
    assert g[-1]==1
    qr=mul(f[::-1][:k],inverse_series(g[::-1],k,p),p,k)
    qr+= [0]*(k-len(qr))
    t=mul(qr[::-1],g,p,len(g)-1)
    return trim([(f[i]-(t[i] if i<len(t) else 0))%p for i in range(len(g)-1)])

def point_tree(points,p):
    if len(points)==1:
        return ([-points[0]%p,1],None,None)
    m=len(points)//2
    L,R=point_tree(points[:m],p),point_tree(points[m:],p)
    return (mul(L[0],R[0],p),L,R)

def eval_tree(f,tree,p):
    f=rem(f,tree[0],p)
    if tree[1] is None:
        return [f[0] if f else 0]
    return eval_tree(f,tree[1],p)+eval_tree(f,tree[2],p)

# Bivariate coefficient arrays: P[y_degree][x_degree], [] is zero.
def bp_trim(P):
    P=[trim(row) for row in P]
    while P and not P[-1]:
        P.pop()
    return P

def bp_add(P,Q,p):
    return bp_trim([add(P[j] if j<len(P) else [],Q[j] if j<len(Q) else [],p)
                    for j in range(max(len(P),len(Q)))])

def bp_mul(P,Q,p):
    if not P or not Q:
        return []
    wx=max(map(len,P)); wy=max(map(len,Q))
    stride=wx+wy-1
    if not stride:
        return []
    a=[v for row in P for v in row+[0]*(stride-len(row))]
    b=[v for row in Q for v in row+[0]*(stride-len(row))]
    size=(len(P)+len(Q)-1)*stride
    c=mul(a,b,p,size)
    c+=[0]*(size-len(c))
    return bp_trim([c[i:i+stride] for i in range(0,size,stride)])

def bp_shift(P,k,g,p):
    # P(X+k,gY).
    out=[]
    gy=1
    for row in P:
        a=[0]*len(row)
        for i,v in enumerate(row):
            for j in range(i+1):
                a[j]=(a[j]+v*comb(i,j)*pow(k,i-j,p)*gy)%p
        out.append(a)
        gy=gy*g%p
    return bp_trim(out)

def bp_eval(P,x,y,p):
    v=0
    for row in reversed(P):
        v=(v*y+eval_poly(row,x,p))%p
    return v

def mat_bp_mul(A,B,p):
    n=len(A)
    out=[[[] for _ in range(n)] for _ in range(n)]
    for i in range(n):
        for k in range(n):
            if A[i][k]:
                for j in range(n):
                    if B[k][j]:
                        out[i][j]=bp_add(out[i][j],bp_mul(A[i][k],B[k][j],p),p)
    return out

def mat_vec(A,v,p):
    return [sum(x*y for x,y in zip(row,v))%p for row in A]

def block_product(M,D,b,gamma,p):
    """Polynomial products M(X+b-1,gamma^(b-1)Y)...M(X,Y)."""
    def rec(l,h):
        if h-l==1:
            g=pow(gamma,l,p)
            return ([[bp_shift(v,l,g,p) for v in row] for row in M],
                    bp_shift(D,l,g,p))
        m=(l+h)//2
        L,U=rec(l,m); R,V=rec(m,h)
        return mat_bp_mul(R,L,p),bp_mul(V,U,p)
    return rec(0,b)

def poly_pow(a,n,p):
    b=[1]
    while n:
        if n&1:
            b=mul(b,a,p)
        n//=2
        if n:
            a=mul(a,a,p)
    return b

def eval_progression(P,b,g,count,p):
    """P(b*t,g^t), 0<=t<count, via rational generating-function sum."""
    if not P:
        return [0]*count
    if not count:
        return []
    I=max(map(len,P))-1
    points=[b*t%p for t in range(I+1)]
    tree=point_tree(points,p)
    terms=[]
    r=1
    for row in P:
        if row:
            vals=eval_tree(row,tree,p)
            rr=1
            for i in range(len(vals)):
                vals[i]=vals[i]*rr%p
                rr=rr*r%p
            D=poly_pow([1,-r%p],I+1,p)
            A=mul(vals,D,p,I+1)
            terms.append((A[:count],D[:count]))
        r=r*g%p
    if not terms:
        return [0]*count
    while len(terms)>1:
        nxt=[]
        for i in range(0,len(terms),2):
            if i+1==len(terms):
                nxt.append(terms[i]); continue
            A,B=terms[i]; C,D=terms[i+1]
            nxt.append((add(mul(A,D,p,count),mul(C,B,p,count),p),
                        mul(B,D,p,count)))
        terms=nxt
    A,D=terms[0]
    ans=mul(A,inverse_series(D,count,p),p,count)
    return ans+[0]*(count-len(ans))

def choose_block(n):
    lo,hi=0,max(1,n)
    while hi-lo>1:
        m=(lo+hi)//2
        if m**3>=n:
            hi=m
        else:
            lo=m
    return hi

def matrix_factorial(M,D,gamma,L,v,p,b=None):
    """Return product over j=0..L-1 of M(j,gamma^j)/D(j,gamma^j) applied to v."""
    if not L:
        return v
    b=choose_block(L) if b is None else b
    assert 1<=b<=L
    s=L//b
    P,Q=block_product(M,D,b,gamma,p)
    g=pow(gamma,b,p)
    matrices=[[eval_progression(x,b,g,s,p) for x in row] for row in P]
    den=eval_progression(Q,b,g,s,p)
    for t in range(s):
        A=[[x[t] for x in row] for row in matrices]
        inv=pow(den[t],-1,p)
        v=[x*inv%p for x in mat_vec(A,v,p)]
    for j in range(s*b,L):
        y=pow(gamma,j,p)
        A=[[bp_eval(x,j,y,p) for x in row] for row in M]
        inv=pow(bp_eval(D,j,y,p),-1,p)
        v=[x*inv%p for x in mat_vec(A,v,p)]
    return v

def linear_pair(x,y,p):
    return bp_trim([[a*b%p for a in x] for b in y])

def coefficient_sum(A,B,lo,hi,m,eta,C,gamma,p,block=None):
    """Sum [T^j]S(T) eta^j/(1-C gamma^j), S=sum_{i=lo}^hi A^i B^(m-i)."""
    a0,a1=A; b0,b1=B
    a1=a1*eta%p; b1=b1*eta%p
    c0=a0*b0%p; c1=(a0*b1+a1*b0)%p; c2=a1*b1%p
    d0=(b0-a0)%p; d1=(b1-a1)%p
    assert c0 and d0
    P=[[[] for _ in range(6)] for _ in range(6)]
    den=linear_pair([c0*d0,c0*d0],[1,-C],p)
    for row,al,be in ((0,lo,m-lo+1),(2,hi+1,m-hi)):
        dX0=(al*a1*b0+be*b1*a0)%p
        dX1=(al+be)*a1*b1%p
        P[row][row]=linear_pair([dX0,-c1],[d0,-d0*C],p)
        P[row][row+1]=linear_pair([dX1+c2,-c2],[d0,-d0*C],p)
        P[row+1][row]=den
    for col,sign in ((0,1),(2,-1),(4,-d1)):
        P[4][col]=linear_pair([sign*c0,sign*c0],[1,-C],p)
        P[5][col]=linear_pair([sign*c0,sign*c0],[1],p)
    P[5][5]=den
    x0=pow(a0,lo,p)*pow(b0,m-lo+1,p)%p
    y0=pow(a0,hi+1,p)*pow(b0,m-hi,p)%p
    v=matrix_factorial(P,den,gamma,m+1,[x0,0,y0,0,0,0],p,b=block)
    return v[5]

def geom(b,n,p):
    assert n>=0
    return n%p if b==1 else (1-pow(b,n,p))*pow((1-b)%p,-1,p)%p

def triangle(A,B,k,M,p):
    if M<0:
        return 0
    L,H=M//(k+1),M//k
    R=A*pow(B,-1,p)%p
    out=geom(B,L+1,p)-R*geom(A,L+1,p)
    if H>L:
        T=B*pow(pow(R,k,p),-1,p)%p
        out+=pow(B,L+1,p)*geom(B,H-L,p)-pow(R,M+1,p)*pow(T,L+1,p)*geom(T,H-L,p)
    return out*pow((1-R)%p,-1,p)%p

def low_pairs(u,N,K,p):
    q=(1-u)%p
    a=path_weights(u,q,2*min(K,N+2),p)
    ans=0
    for k in range(1,min(K,N+2)):
        A,B=a[2*k+2],a[2*k]
        for e in (0,1):
            for f in (0,1):
                i=int(k==1 and e==0); j=1-f
                h=(k+1)*(2*i+e)+k*(2*j+f)
                ans+=pow(q*a[k]%p,e,p)*pow(q*a[k-1]%p,f,p)*pow(A,i,p)*pow(B,j,p)*triangle(A,B,k,(N+1-h)//2,p)
    return ans%p

def high_pairs(u,N,K,l,r,p,block=None):
    q=(1-u)%p
    alpha=(1-r)*pow((l-r)%p,-1,p)%p
    beta=(1-alpha)%p
    ratio=r*pow(l,-1,p)%p
    gamma=ratio*ratio%p
    A=(alpha*l*l%p,beta*r*r%p); B=(alpha,beta)
    total=0; M=N+1
    for d in range(1,M//K+1):
        h,s=divmod(M,d)
        for xlo,xhi,H in ((0,s,h),(s+1,d-1,h-1)):
            if xlo>xhi or H<K:
                continue
            for e in (0,1):
                f=(d-e)%2
                lo=(xlo+((e-xlo)%2)-e)//2
                hi=(xhi-((xhi-e)%2)-e)//2
                if lo>hi:
                    continue
                m=(d-e-f)//2
                Q=[pow(q,e+f,p)]
                if e:
                    Q=mul(Q,[alpha,beta],p)
                if f:
                    Q=mul(Q,[alpha*pow(l,-1,p)%p,beta*pow(r,-1,p)%p],p)
                for i,c in enumerate(Q):
                    if not c:
                        continue
                    C=pow(l,d,p)*pow(ratio,i,p)%p
                    Ksum=coefficient_sum(A,B,lo,hi,m,pow(gamma,K,p),C,gamma,p,block)
                    Hsum=coefficient_sum(A,B,lo,hi,m,pow(gamma,H+1,p),C,gamma,p,block)
                    total+=c*(pow(C,K,p)*Ksum-pow(C,H+1,p)*Hsum)
    return total%p

def choose_split(M):
    lo,hi=0,max(2,M)
    while hi-lo>1:
        mid=(lo+hi)//2
        if mid**8>=M**5:
            hi=mid
        else:
            lo=mid
    return max(2,hi)

def second(u,N,l,r,p,K=None):
    q=(1-u)%p
    assert (l+r-q)%p==0 and (l*r+u*q)%p==0
    if N<0:
        return 0
    K=choose_split(N+1) if K is None else K
    t=(1-u*u)%p
    mean=(q*geom(t,N//2+1,p)+t*geom(t,(N+1)//2,p))%p
    return (mean+2*(low_pairs(u,N,K,p)+high_pairs(u,N,K,l,r,p)))%p

def test_matrix(p,rng):
    count=0
    for n in (1,2,7,17,60,101,300):
        for dim in (1,2,3):
            M=[[[[rng.randrange(p) for _ in range(2)] for _ in range(2)]
                for _ in range(dim)] for _ in range(dim)]
            D=[[7,2],[9,4]]
            gamma=3
            init=[rng.randrange(p) for _ in range(dim)]
            v=init[:]
            for j in range(n):
                y=pow(gamma,j,p)
                A=[[bp_eval(x,j,y,p) for x in row] for row in M]
                inv=pow(bp_eval(D,j,y,p),-1,p)
                v=[x*inv%p for x in mat_vec(A,v,p)]
            for b in set((1,choose_block(n),min(n,7))):
                assert matrix_factorial(M,D,gamma,n,init,p,b)==v,(n,dim,b)
                count+=1
    return count

def regression():
    p=1000000007
    rng=Random(105)
    counts=[test_matrix(p,rng),0,0]
    for m in (0,1,2,7,17,36,70,113,250):
        A=(3,11); B=(5,13); gamma=17; eta=19; C=23
        for lo,hi in ((0,m),(m//2,m),(0,m//2),(m//3,2*m//3)):
            # Independent explicit polynomial sum.
            S=[0]*(m+1)
            for i in range(lo,hi+1):
                Q=mul(poly_pow(list(A),i,p),poly_pow(list(B),m-i,p),p)
                S=add(S,Q,p)
            expected=sum(c*pow(eta,j,p)*pow((1-C*pow(gamma,j,p))%p,-1,p)
                         for j,c in enumerate(S))%p
            assert coefficient_sum(A,B,lo,hi,m,eta,C,gamma,p)==expected
            counts[1]+=1
    for num,den,l_num,r_num in ((2,3,2,-1),(4,13,12,-3)):
        u=num*pow(den,-1,p)%p
        l=l_num*pow(den,-1,p)%p
        r=r_num*pow(den,-1,p)%p
        expected=direct(u,(1-u)%p,128,p)
        for n in (0,1,2,3,7,11,17,29,53,81,128):
            for K in set((2,choose_split(n+1),n+2)):
                assert second(u,n,l,r,p,K)==expected[n],(num,den,n,K)
                counts[2]+=1
    print("PASS matrix factorials, coefficient sums, single moments:",counts)

if __name__=="__main__":
    regression()
