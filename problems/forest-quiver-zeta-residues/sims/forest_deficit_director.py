"""Independent exact truncated-Laurent connected-ideal recursion.
Checks both pole order and coefficient, including cancellation of all higher
orders at multiples d*K. Stdlib only. No analytic proof premises depend on it.
"""
from functools import lru_cache
from random import Random
from math import isqrt, factorial


def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n)+1))


def root(D, lower):
    divisors = [d for d in range(2,D+1) if D%d==0 and prime(d)]
    c = max(1, lower//D+1)
    while not prime(c*D+1): c+=1
    p=c*D+1
    for a in range(2,p):
        x=pow(a,c,p)
        if all(pow(x,D//d,p)!=1 for d in divisors): return p,x
    raise AssertionError('no primitive root')


def submasks(I):
    J=I
    while True:
        yield J
        if not J: break
        J=(J-1)&I


def check(weights, edges, r, b, c):
    N=len(weights); full=(1<<N)-1; M=sum(weights); w=weights[-1]
    L=b+c; a=L-2; K=r*M+w; k=N-L
    assert sum(weights[k:])==a*w-(r-1)*M
    adj=[0]*N; preds=[0]*N; E=[m+r*M for m in weights]
    for u,v in edges:
        adj[u]|=1<<v; adj[v]|=1<<u; preds[v]|=1<<u; E[u]-=r*M
    @lru_cache(None)
    def exp(I):
        if not I: return 0
        z=I&-I; return E[z.bit_length()-1]+exp(I^z)
    @lru_cache(None)
    def comps(I):
        out=[]
        while I:
            S=I&-I; front=S
            while front:
                z=front&-front; front^=z
                new=adj[z.bit_length()-1]&I&~S
                S|=new; front|=new
            out.append(S); I^=S
        return tuple(out)
    ideals={I for I in range(1<<N) if all(not(I>>v&1) or not(preds[v]&~I) for v in range(N))}
    core=(1<<k)-1
    light=((1<<c)-1)<<k; maxes=((1<<b)-1)<<(k+c)
    singular={I for I in ideals-{0,full} if len(comps(I))==1 and exp(I)%K==0}
    expected={core|B for B in submasks(maxes)}
    assert singular==expected
    for I in expected: assert exp(I)==-(a-(I&maxes).bit_count())*K
    cutsets=[]
    for u,v in edges:
        if u>=k or v>=k: continue
        S=1<<u; front=S
        while front:
            z=front&-front; front^=z
            new=adj[z.bit_length()-1]&core&~S&~(1<<v)
            S|=new; front|=new
        cutsets.append(S)
    # Compare exact Laurent coefficients at every order d*K, including d=1.
    degree=N-2
    for d in range(1,a+1):
        D=d*K; p,x=root(D, max(abs(exp(I)) for I in ideals)+N+1)
        def mul(P,Q):
            R=[0]*(degree+1)
            for i,u in enumerate(P):
                if u:
                    for j,v in enumerate(Q[:degree+1-i]):
                        R[i+j]=(R[i+j]+u*v)%p
            return R
        @lru_cache(None)
        def factor(e):
            # U*z/(1-z), U=1-X^D, X=x*(1-U)^(1/D).
            z0=pow(x,-e,p); alpha=-e*pow(D,-1,p)%p
            z=[z0]
            for j in range(1,degree+2):
                z.append(-z[-1]*(alpha-j+1)*pow(j,-1,p)%p)
            den=[(1-z0)%p]+[(-u)%p for u in z[1:]]
            if z0==1:
                den=den[1:]; num=z[:degree+1]
            else: num=[0]+z[:degree]
            inv=pow(den[0],-1,p); Q=[]
            for j in range(degree+1):
                Q.append((num[j]-sum(den[i]*Q[j-i] for i in range(1,j+1)))*inv%p)
            return Q
        @lru_cache(None)
        def scaled(I):
            # U^(|I|-1) times normalized connected-ideal recursion.
            n=I.bit_count(); R=[0]*(degree+1)
            for J in submasks(I):
                if J==I or J not in ideals: continue
                P=[1]+[0]*degree
                for C in comps(J): P=mul(P,mul(scaled(C),factor(exp(C))))
                shift=n-1-J.bit_count()
                for j,u in enumerate(P[:degree+1-shift]):
                    R[j+shift]=(R[j+shift]+u)%p
            return R
        R=scaled(full)
        def invfactor(e): return pow((1-pow(x,-e,p))%p,-1,p)
        expected_res=(1-pow(x,-(r+1)*M,p))%p
        if d==1:
            expected_res=expected_res*factorial(b)*factorial(c-3)*pow(factorial(a),-1,p)%p
            for S in cutsets: expected_res=expected_res*invfactor(exp(S))%p
            for v in range(k,k+c): expected_res=expected_res*invfactor(E[v])%p
            ix=N-1-(b+1)
        else:
            for v in range(k,N): expected_res=expected_res*invfactor(E[v])%p
            tot=0
            for B in submasks(maxes):
                j=a-B.bit_count()
                if j%d: continue
                z=(-1)**B.bit_count()*pow(x,-exp(B),p)*pow(j//d,-1,p)%p
                for S in cutsets:
                    selected=sum(1<<v for u,v in edges if v>=k and S>>u&1 and B>>v&1)
                    z=z*invfactor(exp(S|selected))%p
                tot=(tot+z)%p
            expected_res=expected_res*tot%p; ix=N-2
        assert all(t==0 for t in R[:ix]), (weights,edges,r,b,c,d,R,ix)
        assert R[ix]==expected_res, (weights,edges,r,b,c,d,R[ix],expected_res)
        if d in (1,a): assert R[ix]!=0
    return len(singular),a


def composition(s,n,rng):
    if n==1: return [s]
    p=[0]+sorted(rng.sample(range(1,s),n-1))+[s]
    return [v-u for u,v in zip(p,p[1:])]


def main():
    rng=Random(202612120032); counts={}; sing=orders=0
    for r in range(1,5):
        done=0
        while done<12:
            b=rng.randrange(1,4) if r==1 else rng.randrange(1,3)
            c=rng.randrange(3,8) if r<=2 else rng.randrange(5,9)
            w=rng.randrange(10,32)
            k=rng.randrange(1,4)
            if r==1:
                if c>=2*w: continue
                ds=composition(2*w,c,rng)
                if max(ds)>=w: continue
                lights=[w-z for z in ds]; internal=rng.randrange(k,k+10)
            else:
                lights=[rng.randrange(1,max(2,w//4)) for _ in range(c)]
                S=sum(lights)+b*w; num=(c+b-2)*w-S
                if num%(r-1): continue
                internal=num//(r-1)-S
                if internal<k: continue
            weights=composition(internal,k,rng)+lights+[w]*b
            edges=[(i,i+1) if rng.randrange(2) else (i+1,i) for i in range(k-1)]
            parents=[0,k-1]+[rng.randrange(k) for _ in range(b+c-2)]
            rng.shuffle(parents)
            edges += [(u,k+i) for i,u in enumerate(parents)]
            s,o=check(weights,edges,r,b,c); sing+=s; orders+=o; done+=1
        counts[r]=done
    print(f'PASS ranks {counts}; {sing} exact singular-ideal classifications; {orders} exact truncated Laurent expansions at d*K, all higher orders and predicted residues agree')

if __name__=='__main__': main()
