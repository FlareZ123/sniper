"""Integer diagnostics for the two-prime-power weighted slicing theorem.

The Fourier/trace/additive-rigidity arguments are analytic; these tests check
finite orbit inequalities, graph payments, and conductor-cut certificates.
"""
from itertools import combinations, product
from math import comb
from functools import lru_cache


def phi(p, i):
    return 1 if i == 0 else (p-1)*p**(i-1)


def antichains(a, b):
    for t in range(min(a,b)+1):
        for ii in combinations(range(1,a+1),t):
            for jj in combinations(range(1,b+1),t):
                yield tuple(zip(ii,reversed(jj)))


def prime_power_data(p,a):
    powers=[p**i for i in range(a+1)]
    phis=[phi(p,i) for i in range(a+1)]
    return powers,phis


def weighted_lower(P,Q,alpha,beta):
    """Four-factor no-mixed lower bound. P<Q; alpha,beta even positive.

    If the strict central chamber is reached, the analytic theorem is exact.
    Otherwise use unconditional weighted cross inequality + one mean mode;
    equality endpoint cases improve the coarse bound as in the manuscript.
    """
    alpha,beta=max(alpha,beta),min(alpha,beta)
    D=P+Q-2
    central=(alpha+1)*P+(beta+1)*Q-1
    if beta>=D and alpha<Q*beta:
        return central
    return min(alpha*P+beta*Q,alpha+beta*P*Q)+1


def frontier_certificate(P,Q,l,a,m,b,max_frontiers=500000):
    """Conditional on full XY pair forbidden or individually too costly.

    True certifies exact CRT rank XP+YQ-1 (X>=Y); False unresolved,
    never a counterexample. Every XY maximal mixed frontier is considered.
    """
    assert P<Q
    X,Y=l**a,m**b
    if X<Y:
        l,a,m,b=m,b,l,a
        X,Y=Y,X
    T=X*P+Y*Q-1
    count=comb(a+b,a)
    if count>max_frontiers:return None,0,[]
    if phi(l,a)*phi(m,b)<T:return False,0,[('full',T-phi(l,a)*phi(m,b))]
    L=[l**i for i in range(a+1)];M=[m**j for j in range(b+1)]
    f=[phi(l,i) for i in range(a+1)];g=[phi(m,j) for j in range(b+1)]
    W={(u,v):weighted_lower(P,Q,X-L[u],Y-M[v]) for u in range(a) for v in range(b)}
    bad=[];n=0
    for D in antichains(a,b):
        if D==((a,b),):continue
        n+=1
        raw=sum(f[i]*g[j] for i,j in D)
        best=raw
        if raw>=T:continue
        for (u,v),lb in W.items():
            if any(i>u and j>v for i,j in D):continue
            pay=sum(f[i]*g[j]-(f[i] if i>u else g[j] if j>v else 1) for i,j in D)
            best=max(best,lb+pay)
            if best>=T:break
        if best<T:bad.append((D,T-best))
    assert n==count-1
    return not bad,n,bad


def uniform_conditions(P,Q,l,a,m,b):
    """An explicit analytic region for XP+YQ-1, no frontier enumeration.

    The two orientations of the cut construction allow different payment
    inequalities. This version ensures X-k >= Y-h for every cut.
    """
    X,Y=l**a,m**b
    if X<Y:
        l,a,m,b=m,b,l,a
        X,Y=Y,X
    F,G=phi(l,a),phi(m,b)
    D=P+Q-2;T=X*P+Y*Q-1
    common=(F*G>=T and F>=Y-1 and G>=D and X-1<Q*G)
    forward=(G*(l-2)>=P*(l-1) and (l-1)*(m-2)>=Q*(m-1))
    reverse=(F*(m-2)>=Q*(m-1) and (m-1)*(l-2)>=P*(l-1))
    return common and (forward or reverse)


def masks(p,a):
    z=[phi(p,i) for i in range(a+1)]
    return [(tuple(i for i in range(a+1) if m>>i&1),sum(z[i] for i in range(a+1) if m>>i&1)) for m in range(1,1<<(a+1))]


def levelsum(p,a,S,T):
    # Exact support of sumsets of full conductor orbits for odd p.
    out=set()
    for i in S:
        for j in T:
            if i==j:out.update(range(i+1))
            else:out.add(max(i,j))
    return out


def check_transition():
    checks=0;shared=0
    for p,a in [(3,1),(3,2),(3,3),(3,4),(3,5),(5,1),(5,2),(5,3),(7,1),(7,2),(11,2)]:
        P=p**a; U=masks(p,a)
        for S,ns in U:
            for T,nt in U:
                if ns+nt!=P+1 or levelsum(p,a,S,T)!=set(range(a+1)):continue
                if a in S and a in T:
                    assert p==3 and a==1 and S==T==(1,)
                    shared+=1;continue
                assert (a in S)!=(a in T)
                L,c=(S,ns) if a not in S else (T,nt)
                k=p**max(L)
                assert k<=P//p and c<=k
                assert 2*(c-1)>=k-1
                for K_exp in range(max(L)+1,a+1):
                    K=p**K_exp
                    assert (4 if p==3 else 2)*(phi(p,K_exp)-k)>=K
                    checks+=1
                checks+=1
    return checks,shared


def check_graph():
    # Test the exact graph charging argument on full product-unit-invariant
    # support masks, independently of functions and Fourier cancellation.
    checks=0
    for p,a,q,b in [(3,1,5,1),(3,2,5,1),(3,1,5,2),(3,2,5,2),(5,2,7,2),(3,3,7,2)]:
        P,Q=p**a,q**b;cells=list(product(range(a+1),range(b+1)))
        for mask in range(1,1<<len(cells)):
            D=[d for idx,d in enumerate(cells) if mask>>idx&1]
            if not any(i and j for i,j in D):continue
            S={i for i,j in D};T={j for i,j in D}
            w=sum(phi(p,i)*phi(q,j) for i,j in D)
            u=sum(phi(p,i) for i in S);v=sum(phi(q,j) for j in T)
            assert w>=u+v
            for k in range(a+1):
                for h in range(b+1):
                    if not set(range(k+1,a+1))<=S or not set(range(h+1,b+1))<=T:continue
                    assert w>=P-p**k+Q-q**h+1
                    checks+=1
    return checks


def check_mean():
    # Analytic scalar payment across all actual low/high conductor orders.
    checks=0
    for p,q in product([3,5,7,11,13,17],repeat=2):
        if p==q:continue
        for a,b in product(range(1,5),repeat=2):
            P,Q=p**a,q**b
            if P>=Q:continue
            for i,j in product(range(a),range(b+1)):
                k,h=p**i,q**j
                E=2*(phi(q,j)-1) if j else 0
                assert E>=h-1
                if h==Q:
                    assert E>=Q-1+k-1
                else:
                    assert (P-k)*(Q-h)>=k-1
                assert (P-k+1)*(Q-h+1)+E>=P+Q-1
                for I in range(i+1,a+1):
                    K=p**I
                    extra=(4 if p==3 else 2)*(phi(p,I)-k)
                    assert extra>=K
                    assert (P-K+1)*(Q-h+1)+extra+E>=P+Q-1
                    assert P-K+Q-h+1+extra+E>=P+Q-1
                checks+=1
    return checks


def check_uniform():
    primes=[3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97]
    checks=0;profiles=0;ratio_profiles=0
    for p,q in combinations(primes[:5],2):
        for c,d in product(range(1,4),repeat=2):
            P,Q=sorted((p**c,q**d))
            for l,m in combinations([r for r in primes if r not in (p,q)],2):
                for a,b in product(range(1,5),repeat=2):
                    X,Y=l**a,m**b
                    L,A,M,B=(l,a,m,b) if X>=Y else (m,b,l,a)
                    X,Y=L**A,M**B
                    F,G=phi(L,A),phi(M,B)
                    if 2*Y<=X<=3*Y and Y>=2*(P+Q) and min(L,M)>=2*Q+1:
                        assert uniform_conditions(P,Q,L,A,M,B)
                        ratio_profiles+=1
                    if not uniform_conditions(P,Q,L,A,M,B):continue
                    profiles+=1
                    forward=G*(L-2)>=P*(L-1) and (L-1)*(M-2)>=Q*(M-1)
                    reverse=F*(M-2)>=Q*(M-1) and (M-1)*(L-2)>=P*(L-1)
                    for i,j in product(range(A),range(B)):
                        k,h=L**i,M**j
                        assert X-k>=Y-h and Y-h>=P+Q-2 and X-k<Q*(Y-h)
                        assert weighted_lower(P,Q,X-k,Y-h)==(X-k+1)*P+(Y-h+1)*Q-1
                        if forward:
                            U=G*(phi(L,i)-1);V=k*(L-1)*(phi(M,j)-1)
                        else:
                            assert reverse
                            U=h*(M-1)*(phi(L,i)-1);V=F*(phi(M,j)-1)
                        assert U>=P*(k-1) and V>=Q*(h-1)
                        assert weighted_lower(P,Q,X-k,Y-h)+U+V>=X*P+Y*Q-1
                        checks+=1
    return profiles,checks,ratio_profiles


def examples():
    # Mix all-repeated cases and cases certified by the finite frontier beyond
    # the explicit uniform conditions. The certificates are exact integers.
    found=[]
    for P,Q in [(9,25),(25,49),(9,49),(27,25),(27,125),(25,81),(49,81),(3,25)]:
        if P>=Q:continue
        p=next(x for x in range(2,P+1) if P%x==0)
        q=next(x for x in range(2,Q+1) if Q%x==0)
        for l,m in combinations([x for x in [3,5,7,11,13,17,19,23,29,31] if x not in (p,q)],2):
            for a,b in product(range(2,5),repeat=2):
                X,Y=sorted((l**a,m**b),reverse=True)
                if X>6*Y or Y<2*(P+Q) or Y<Q:continue
                if uniform_conditions(P,Q,l,a,m,b):continue
                ok,n,bad=frontier_certificate(P,Q,l,a,m,b)
                if ok:
                    found.append((P,Q,l,a,m,b,X*P+Y*Q-1,n))
    return found


if __name__=='__main__':
    print('transition checks and exceptional shared top',check_transition())
    print('graph checks',check_graph())
    print('mean checks',check_mean())
    print('uniform profiles, cuts, ratio family',check_uniform())
    ex=examples()
    print('additional nonuniform exact profiles',len(ex))
    for e in ex[:30]:print(e)
    print('PASS')
