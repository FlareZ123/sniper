"""Arithmetic diagnostics for Agent 28's cyclic-source spectrum theorems.
No external dependencies. These checks complement, not replace, the proofs.
"""
from itertools import combinations
from math import gcd, lcm, prod, factorial, isqrt


def subsets(T):
    T=tuple(T)
    for i in range(len(T)+1):
        yield from map(frozenset, combinations(T,i))


def ordmod(a,p):
    x=a%p; f=1
    while x!=1:
        x=x*a%p; f+=1
    return f


def v2(a):
    assert a
    return (abs(a)&-abs(a)).bit_length()-1


def lines_mod(q,d,M):
    return (pow(q,d,M*(q-1))-1)//(q-1) % M


def alternating_tree(T):
    T=frozenset(T)
    if len(T)<=1: return (T,[])
    for I in subsets(T):
        O=T-I
        if not I or not O: continue
        edges=[(q,r) for q in I for r in O if ordmod(q,r)%2]
        reached={min(T)}; tree=[]
        while reached!=T:
            edge=next(((q,r) for q,r in edges if (q in reached)!=(r in reached)),None)
            if edge is None: break
            tree.append(edge); reached.update(edge)
        if reached==T: return (I,tree)
    return None


def log_mod2(n,T):
    T=frozenset(T)
    # Only the one- and two-block partition terms survive in F2.
    root=min(T)
    return (n[T]+sum(n[S]*n[T-S] for S in subsets(T) if root in S and S!=T))%2


def counts_to_hom(n,T,M):
    return {S:sum(prod(q-1 for q in U)*n[U] for U in subsets(S))%M for S in subsets(T)}


def interaction(h,T,M):
    T=frozenset(T)
    return prod(pow(h[S],(-1)**(len(T)-len(S)),M) for S in subsets(T))%M


def tree_counts(T,I,edges,M):
    T=frozenset(T); I=frozenset(I); O=T-I
    nbr={q:frozenset(r for a,r in edges if a==q) for q in I}
    degrees={q:lcm(*(ordmod(q,r) for r in nbr[q])) for q in I}
    n={}
    for S in subsets(T):
        J=S&O
        if any(nbr[q]&J for q in S&I):
            n[S]=0; continue
        n[S]=prod(pow(q,degrees[q],M) for q in I if nbr[q]&J)*prod(lines_mod(q,degrees[q],M) for q in S&I)%M
    return n


def cover_counts(q,r,M):
    f=ordmod(q,r)
    if f%2:
        return lines_mod(q,f,M),0,pow(q,f,M)
    d=r*q**(f-1)
    # Induced C_(q^2) obstruction on one orbit of q-lines in F_q^f.
    # K has dimension d, each allowed q-line acts freely on d cosets.
    a=(lines_mod(q,d,M)+(lines_mod(q,f,M)-r)*pow(q,(q-1)*(d//q),M))%M
    b=lines_mod(q,d//r,M)
    complement_count=pow(q,f+d-d//r,M)
    return a,b,complement_count


def star_counts(T,r,M):
    T=frozenset(T)
    data={q:cover_counts(q,r,M) for q in T-{r}}
    nr=prod(c for a,b,c in data.values())%M
    return {S:((nr*prod(data[q][1] for q in S-{r})) if r in S else prod(data[q][0] for q in S))%M for S in subsets(T)}


def isprime(n):
    return n>=2 and all(n%d for d in range(2,isqrt(n)+1))


def foreign_prime(T):
    Q=prod(T)
    n=1+Q
    while n%4!=3 or not isprime(n): n+=Q
    return n


def brute_regular_sum_zero(q,r):
    """Independent literal small-group check of a regular sum-zero module."""
    from itertools import product
    V=[v for v in product(range(q),repeat=r) if sum(v)%q==0]
    zero=(0,)*r
    def mul(g,h):
        v,b=g; w,c=h
        return tuple((v[i]+w[(i-b)%r])%q for i in range(r)),(b+c)%r
    def power(g,k):
        out=(zero,0)
        while k:
            if k&1: out=mul(out,g)
            k//=2;g=mul(g,g)
        return out
    H=[(v,b) for v in V for b in range(r)]
    hs={m:sum(power(g,m)==(zero,0) for g in H) for m in (q,r,q*r)}
    nq=(hs[q]-1)//(q-1);nr=(hs[r]-1)//(r-1)
    nqr=(hs[q*r]-hs[q]-hs[r]+1)//((q-1)*(r-1))
    assert nq==(q**(r-1)-1)//(q-1) and nr==q**(r-1) and nqr==0
    return len(H),(nq,nr,nqr)


def main():
    Sigma={3,5,7,11,19}
    checks=0;good=bad=0;foreign={}
    for T in subsets(Sigma):
        if len(T)<2:continue
        a=sum(v2(q-1) for q in T); k=a+4; M=2**k
        # All-prime unrestricted witness has exact lowest valuation.
        for r in T:
            n=star_counts(T,r,M)
            assert all((cover_counts(q,r,M)[0]-cover_counts(q,r,M)[1])%2 for q in T-{r})
            assert log_mod2(n,T)==1
            h=counts_to_hom(n,T,M); R=interaction(h,T,M)
            assert v2(R-1)==a
            checks+=1
        # Metabelian witness with one foreign prime saturates raised threshold.
        ell=foreign_prime(T);foreign[tuple(sorted(T))]=ell
        assert ell%4==3 and all((ell-1)%q==0 for q in T)
        n={S:ell if S else 1 for S in subsets(T)}
        h=counts_to_hom(n,T,M);R=interaction(h,T,M)
        assert log_mod2(n,T)==0 and v2(R-1)==a+1
        checks+=1
        tree=alternating_tree(T)
        if tree:
            I,edges=tree; n=tree_counts(T,I,edges,M)
            assert log_mod2(n,T)==1
            R=interaction(counts_to_hom(n,T,M),T,M)
            assert v2(R-1)==a
            good+=1;checks+=1
        else:bad+=1
    assert alternating_tree({3,5}) is None
    assert alternating_tree({3,5,19}) is None # only 5->19->3, no alternating cut
    assert alternating_tree({3,7}) is not None
    a,b,c=cover_counts(3,5,16)
    assert a%8==0 and b%2==1 and c%4==1
    n=star_counts({3,5},5,16); h=counts_to_hom(n,{3,5},16)
    # Multiply H by C5^3 to normalize its C5-coordinate to 1 mod 16.
    h={S:value*pow(5,3,16)%16 if 5 in S else value for S,value in h.items()}
    assert h[frozenset({3})]==h[frozenset({5})]==1 and h[frozenset({3,5})]==9
    print('Literal group checks:',brute_regular_sum_zero(3,5),brute_regular_sum_zero(3,7),brute_regular_sum_zero(5,3))
    print('Interaction witness checks:',checks,'alternating good subsets:',good,'obstructed subsets:',bad)
    print('Explicit q=3,r=5 induced-cover counts mod16:',n,'normalized Hom mod16:',h)
    print('PASS')


if __name__=='__main__': main()
