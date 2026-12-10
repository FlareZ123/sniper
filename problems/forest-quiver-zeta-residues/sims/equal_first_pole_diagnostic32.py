"""Exact finite-field isolation diagnostics; the proof is not bounded by these samples."""
from random import Random
from math import isqrt

rng = Random(324081)

def prime(n):
    return n >= 2 and all(n % j for j in range(2, isqrt(n)+1))

def factors(n):
    result=[]
    for i in range(2, isqrt(n)+1):
        if n%i==0:
            result.append(i)
            while n%i==0: n//=i
    if n>1: result.append(n)
    return result

def primitive_root_of_order(k):
    m=1
    while not prime(m*k+1): m+=1
    ell=m*k+1
    for a in range(2,ell):
        z=pow(a,m,ell)
        if all(pow(z,k//p,ell)!=1 for p in factors(k)):
            return ell,z
    raise AssertionError('no root')

def sample(Q):
    d=rng.randrange(2,30)
    # Odd or even d and B_Q must agree; keep all B_j near B_Q.
    B=2*d+2*Q+2*rng.randrange(4,20)+(d%2)
    if (B-d)%2: B+=1
    b=(B+d)//2
    lo=max(2*d+1,b+3)
    if B-lo<Q-1: return None
    cuts=sorted(rng.sample(range(lo,B),Q-1))+[B]
    s=sum(cuts); a=s+d-b
    f=(s+B)//d+1+rng.randrange(4)
    M=f*d; c=M-s-B
    assert c>0 and a>=b>d
    u_max=s-a-1; v_max=cuts[0]-b-1
    t=rng.randrange(1,min(u_max,v_max)+1)
    U={0,t,*rng.sample(range(1,u_max+1),min(u_max,rng.randrange(1,8)))}
    V={0,t,*rng.sample(range(1,v_max+1),min(v_max,rng.randrange(1,8)))}
    return d,M,s,c,a,b,cuts,sorted(U),sorted(V),t

def check(profile,t):
    d,M,s,c,a,b,Bs,U,V,_=profile
    B=Bs[-1]; r=M-s+a; k=r+t
    aa=[a+u for u in U]; bb=[b+v for v in V]
    i0=U.index(t); j0=V.index(t)
    right_hits=[(j,Beta) for j,v in enumerate(V) for Beta in Bs if v+B-Beta==t]
    if right_hits != [(j0,B)]: return False
    assert 2*M<3*k and k<M
    L0=[M+ai for ai in aa]+[s]
    R0=[M+bj for bj in bb]+Bs
    W=[ [aj-ai for j,aj in enumerate(aa) if i!=j] for i,ai in enumerate(aa)]
    Wp=[ [bi-bj for i,bi in enumerate(bb) if i!=j] for j,bj in enumerate(bb)]
    FL=[[M+ai,M-s+ai] for ai in aa]
    FR=[[M+bj]+[M-Beta+bj for Beta in Bs] for bj in bb]
    # (name, Laurent numerator exponent, sign, list of denominator exponents)
    terms=[('full-full',2*s,1,L0+R0+[2*M])]
    for i,ai in enumerate(aa): terms.append((('J_L',i),s,1,R0+W[i]+FL[i]+[M-ai]))
    for j,bj in enumerate(bb): terms.append((('J_R',j),s,1,L0+Wp[j]+FR[j]+[M-bj]))
    for i,ai in enumerate(aa):
        for j,bj in enumerate(bb):
            terms.append((('K',i,j),ai+bj,-1,W[i]+Wp[j]+FL[i]+FR[j]+[ai+bj]))
    ell,z=primitive_root_of_order(k)
    nonzero=[]
    for name,e,sign,den in terms:
        zeros=[q for q in den if q%k==0]
        assert len(zeros)<=2,(profile,t,name,zeros)
        if len(zeros)<2: continue
        assert zeros==[k,k],(name,zeros)
        num=sign*pow(z,e,ell)%ell
        for q in den:
            if q==k: continue
            denval=(1-pow(z,q,ell))%ell
            assert denval
            num=num*pow(denval,-1,ell)%ell
        nonzero.append((name,num))
    assert len(nonzero)==1 and nonzero[0][0]==('K',i0,j0) and nonzero[0][1]!=0
    return True

count0=count1=0
for _ in range(2000):
    profile=sample(rng.choice([1,3,5,7]))
    if profile is None: continue
    assert check(profile,0)
    count0+=1
    count1+=check(profile,profile[-1])

# First-off-lattice ratio lemma in Z[[X]] modulo X^(t+1).
# A and B have identical digit 1 at t and only H-aligned digits below t.
ratio_tests=0
for _ in range(2000):
    H=rng.randrange(2,25)
    t=rng.randrange(1,100)
    if t%H==0: continue
    A=[0]*(t+1); B=[0]*(t+1)
    A[0]=B[0]=A[t]=B[t]=1
    for k in range(H,t,H): A[k]=rng.randrange(2); B[k]=rng.randrange(2)
    # B(X) A(X^2) = A(X) B(X^2) R(X)
    def doubled(P): return [P[i//2] if i%2==0 else 0 for i in range(t+1)]
    def product(P,Q): return [sum(P[j]*Q[i-j] for j in range(i+1)) for i in range(t+1)]
    P=product(B,doubled(A)); Q=product(A,doubled(B)); R=[]
    for i in range(t+1): R.append(P[i]-sum(Q[j]*R[i-j] for j in range(1,i+1)))
    assert all(R[i]==0 for i in range(t+1) if i%H!=0)
    ratio_tests+=1
print(f'PASS {count0} base equal-first double poles, {count1} translated isolated double poles, {ratio_tests} first-off-lattice ratio identities')
