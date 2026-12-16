#!/usr/bin/env python3
"""Exact exponent-arithmetic checks for odd-order cross-product semifields.
No external packages; independently enumerate allowed monomial input lifts
and small quotient orbit graphs. Larger cases use exact fixed-point formulas.
"""
from collections import Counter, deque
from math import gcd, isqrt


def divisors(n):
    ds=[]
    for a in range(1,isqrt(n)+1):
        if n%a==0:
            ds.append(a)
            if a*a!=n: ds.append(n//a)
    return sorted(ds)


def phi(n):
    ans,r,a=n,n,2
    while a*a<=r:
        if r%a==0:
            ans-=ans//a
            while r%a==0:r//=a
        a+=1
    if r>1:ans-=ans//r
    return ans


def order_bounded(a,n,bound):
    assert gcd(a,n)==1 and pow(a,bound,n)==1%n
    return next(d for d in divisors(bound) if pow(a,d,n)==1%n)


def d_orbit_distribution(d,J,P,M):
    """Orbits of x -> P*x+(P-1)/d mod J, by length."""
    assert d>1 and (P-1)%d==0 and pow(P,M,d*J)==1%(d*J)
    out=Counter()
    for g in divisors(J):
        if gcd(g,d)!=1:continue
        n=d*J//g; L=order_bounded(P,n,M); num,den=phi(n),phi(d)*L
        assert num%den==0
        out[L]+=num//den
    assert sum(L*c for L,c in out.items())==J
    return out


def fixed_affine(mult,const,modulus):
    e=gcd(mult-1,modulus)
    return e if const%e==0 else 0


def brute_cyclic_orbits(modulus,mult,const):
    visited=bytearray(modulus);out=Counter()
    for x in range(modulus):
        if visited[x]:continue
        y,n=x,0
        while not visited[y]:
            visited[y]=1;n+=1;y=(mult*y+const)%modulus
        assert y==x;out[n]+=1
    return out


def nonsplit(p,k,m,t,B,brute=False,divisor=True):
    s=p**k; assert m>=3 and m%2==1 and m%3!=0 and gcd(t,m)==1
    v=s*s+s+1; d=v//gcd(B,v); assert d>1
    o=order_bounded(p,d,3*k); P,M=p**o,3*k*m//o
    Q=s**(3*m)-1; D=Q//(s**m-1); assert D%v==0;J=D//v
    r=next(r for r in range(0,3*m,3) if r%m==t%m);S=s**r
    assert gcd(S-1,D)==v
    C=((P-1)*B//v)*pow((S-1)//v,-1,J)%J
    assert ((S-1)*C-(P-1)*B)%D==0
    assert (pow(P,M,J)-1)%J==0 and C*((P**M-1)//(P-1))%J==0
    total=sum(fixed_affine(P**j,C*((P**j-1)//(P-1)),J) for j in range(M));assert total%M==0
    dist=d_orbit_distribution(d,J,P,M) if divisor else None
    if dist is not None:assert sum(dist.values())==total//M
    if brute:assert brute_cyclic_orbits(J,P,C)==dist
    kernel=(s**m-1)*(s**3-1)//(s-1)
    # Count the lift-congruence solutions over all field companions.
    lifts=sum(v*(Q//D) for e in range(3*k*m) if ((pow(p,e,D)-1)*B)%v==0)
    assert lifts==M*kernel
    return {'d':d,'o':o,'strong':M*kernel,'ordinary':M*kernel*(s-1),'unit_types':total//M,
            'orbit_length_counts':dict(sorted(dist.items())) if dist is not None else None,'J':J}


def matvec(M,x):
    return (M[0][0]*x[0]+M[0][1]*x[1],M[1][0]*x[0]+M[1][1]*x[1])


def matmul(A,B):
    return tuple(tuple(sum(A[i][r]*B[r][j] for r in range(2)) for j in range(2)) for i in range(2))


def affine_comp(f,g,Q):
    M,c=f;N,d=g;L=matmul(M,N);z=matvec(M,d)
    return (tuple(tuple(a%Q for a in row) for row in L),tuple((z[i]+c[i])%Q for i in range(2)))


I2=((1,0),(0,1)); R=((0,-1),(1,-1))
def scalar_mat(a,M):return tuple(tuple(a*x for x in row) for row in M)


def rep_quotient(x,Q,N,S):return (x[0]%N,(x[1]-(S+1)*x[0])%Q)
def lift_quotient(x,Q,N,S):return (x[0],(x[1]+(S+1)*x[0])%Q)


def apply_quotient(f,x,Q,N,S):
    z=matvec(f[0],lift_quotient(x,Q,N,S))
    return rep_quotient((z[0]+f[1][0],z[1]+f[1][1]),Q,N,S)


def fixed_lattice(f,Q,N,S):
    """Independent gcd-of-minors lattice formula on full support."""
    M,c=f;cols=[(M[0][0]-1,M[1][0]),(M[0][1],M[1][1]-1),(N,N*(S+1)),(Q,0),(0,Q)]
    def index(cols):
        g=0
        for i in range(len(cols)):
            for j in range(i):g=gcd(g,cols[i][0]*cols[j][1]-cols[i][1]*cols[j][0])
        return g
    D=index(cols);assert D>0
    return D if index(cols+[c])==D else 0


def brute_full_orbits(A,L,Q,N,S):
    visited=bytearray(Q*N);dist=Counter()
    for u in range(N):
        for v in range(Q):
            x=(u,v)
            if visited[u*Q+v]:continue
            todo=deque([x]);visited[u*Q+v]=1;n=0
            while todo:
                y=todo.popleft();n+=1
                for f in (A,L):
                    z=apply_quotient(f,y,Q,N,S);idx=z[0]*Q+z[1]
                    if not visited[idx]:visited[idx]=1;todo.append(z)
            dist[n]+=1
    return dist


def brute_monomial_lifts(p,k,m,t,B):
    """Enumerate all companions, permutations, C0 and lambda; compare
    coefficients of A*L and g^lambda L*A, independently of h criterion."""
    s=p**k;Q=s**m-1;S=pow(s,t,Q);b=(B%Q,0,0);count=0;companions=Counter()
    for ell in range(k*m):
        P=pow(p,ell,Q)
        for delta in range(3):
            cc=[(b[i]-P*b[(i+delta)%3])%Q for i in range(3)]
            for C0 in range(Q):
                for Lam in range(Q):
                    C1=(cc[1]+S*C0-Lam)%Q;C2=(cc[2]+S*C1-Lam)%Q
                    if (cc[0]+S*C2-C0-Lam)%Q==0:count+=1;companions[(ell,delta)]+=1
    return count,companions


def split(p,k,m,t,B,brute=False,brute_lifts=False,divisor=True):
    s=p**k;assert m>=3 and m%2==1 and m%3==0 and gcd(t,m)==1
    Q=s**m-1;v=s*s+s+1;N=Q//v;assert N*v==Q
    d=v//gcd(B,v);assert d>1;o=order_bounded(p,d,3*k);P=p**o;n0=k*m//o;assert n0*o==k*m
    S=s**t;S0=1+S+S*S;assert gcd(S0,Q)==v
    Lam=(-(P-1)*B//v)*pow(S0//v,-1,N)%N if N>1 else 0
    assert (S0*Lam+(P-1)*B)%Q==0
    A=(scalar_mat(S,R),(-B,-B));L=(scalar_mat(P,I2),(-Lam,-(S+1)*Lam))
    Lp=(I2,(0,0));sums=[0,0,0]
    for j in range(n0):
        z=P**j;T=(z-1)//(P-1);lj=Lam*T
        f0=fixed_affine(z,-lj,N)*gcd(z-1,Q)
        mu=S*z;c1=(S*(S+1)*lj-B,S*S*lj-B);D1=gcd(gcd(Q,mu*mu+mu+1),N*(mu+S+1))
        f1=D1 if (mu*c1[0]+c1[1])%D1==0 else 0
        mu2=S*S*z;c2=(B*(S-1)-S**3*lj,-B+S*S*lj);D2=gcd(gcd(Q,mu2*mu2+mu2+1),N*(1+mu2*(S+1)))
        f2=D2 if (c2[0]+mu2*c2[1])%D2==0 else 0
        maps=[Lp,affine_comp(A,Lp,Q),affine_comp(A,affine_comp(A,Lp,Q),Q)]
        for a,(f,expected) in enumerate(zip(maps,(f0,f1,f2))):
            assert fixed_lattice(f,Q,N,S)==expected,(p,k,m,t,B,j,a)
            if brute and Q*N<=40000:
                exact=sum(apply_quotient(f,(u,w),Q,N,S)==(u,w) for u in range(N) for w in range(Q))
                assert exact==expected,(p,k,m,t,B,j,a,exact,expected)
            sums[a]+=expected
        Lp=affine_comp(L,Lp,Q)
    for x in ((0,0),(1%N,0),(0,1)):assert apply_quotient(Lp,x,Q,N,S)==x
    total=sum(sums);assert total%(3*n0)==0;full=total//(3*n0)
    pair_burnside=sum(fixed_affine(P**j,-Lam*((P**j-1)//(P-1)),N) for j in range(n0));assert pair_burnside%n0==0
    pair_dist=d_orbit_distribution(d,N,P,n0) if divisor else None
    if pair_dist is not None:assert pair_burnside==n0*sum(pair_dist.values())
    full_dist=None
    if brute:
        assert brute_cyclic_orbits(N,P,-Lam)==pair_dist
        full_dist=brute_full_orbits(A,L,Q,N,S);assert sum(full_dist.values())==full
        assert all((3*n0)%r==0 for r in full_dist) and sum(r*c for r,c in full_dist.items())==N*Q
    kernel=Q*(s**3-1)//(s-1);strong=3*n0*kernel
    if brute_lifts:
        exact,comp=brute_monomial_lifts(p,k,m,t,B)
        assert exact==strong,(p,k,m,t,B,exact,strong)
        assert len(comp)==3*n0 and set(comp.values())=={kernel}
    Ssum=(P**n0-1)//(P-1);assert (Lam*Ssum)%N==0;rho=(Lam*Ssum//N)%v;assert (P-1)*rho%v==0
    return {'d':d,'o':o,'strong':strong,'ordinary':strong*(s-1),'singleton_types':1,'singleton_aut':v*n0,
            'singleton_rho':rho,'pair_types':pair_burnside//n0,'full_types':full,'unit_types':1+pair_burnside//n0+full,
            'pair_orbit_length_counts':dict(sorted(pair_dist.items())) if pair_dist is not None else None,
            'full_orbit_length_counts':dict(sorted(full_dist.items())) if full_dist is not None else None,'fixed_sums':sums,'N':N}


def checks():
    # Small split models, including nonprimitive h and a nontrivial prime twist.
    split_cases=[(3,1,3,1,1),(3,1,3,2,1),(5,1,3,1,1),(7,1,3,1,1),(7,1,3,1,19),(7,1,3,2,19),
                 (3,2,3,1,1),(3,2,3,2,7),(3,2,3,1,13),(5,2,3,1,1)]
    for p,k,m,t,B in split_cases:
        out=split(p,k,m,t,B,True,p**(k*m)<=729);canonical=(p**(2*k)+p**k+1)//out['d']
        alt=split(p,k,m,1,canonical)
        keys=('strong','ordinary','singleton_aut','pair_types','full_types')
        assert tuple(out[z] for z in keys)==tuple(alt[z] for z in keys)
        print('split',p,k,m,t,B,out,flush=True)
    for p,k,m,t,B in [(3,1,5,1,1),(3,1,5,2,2),(3,1,5,4,5),(3,1,7,3,1),(5,1,5,2,1),
                      (7,1,5,1,19),(3,2,5,3,7),(3,2,5,4,13)]:
        v=p**(2*k)+p**k+1;J=(p**(2*k*m)+p**(k*m)+1)//v
        use=J<=1500000;out=nonsplit(p,k,m,t,B,use,use);alt=nonsplit(p,k,m,1,v//out['d'],False,use)
        assert out==alt;print('nonsplit',p,k,m,t,B,out,flush=True)
    for p,k,m,t,B in [(3,1,9,1,1),(3,1,9,2,3),(7,1,9,2,19),(3,2,9,4,7),(3,2,15,2,13)]:
        out=split(p,k,m,t,B,divisor=False);alt=split(p,k,m,1,(p**(2*k)+p**k+1)//out['d'],divisor=False)
        keys=('strong','ordinary','singleton_aut','pair_types','full_types')
        assert tuple(out[z] for z in keys)==tuple(alt[z] for z in keys)
        print('split-large',p,k,m,t,B,out,flush=True)
    print('PASS: independent lift enumeration, quotient orbit enumeration, Burnside and divisor/lattice formulas',flush=True)


if __name__=='__main__':checks()
