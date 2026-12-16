#!/usr/bin/env python3
"""Exact level-transfer and generation diagnostics for the solvable spectrum.
The modular formulas count cyclic lifts of explicit groups, not random formal
profiles. Literal enumeration of the small nonsplit cover corroborates them.
The proof of general necessity and sufficiency is analytic.
"""
from itertools import product
from math import gcd, prod
from collections import deque

def vp(n,p):
    if n==0: return float("inf")
    j=0
    while n%p==0:
        n//=p; j+=1
    return j

def order(q,m):
    if m==1: return 1
    x=q%m; j=1
    while x!=1:
        x=x*q%m; j+=1
    return j

def divvec(caps):
    return product(*(range(c+1) for c in caps))

def phi(qs,a):
    return prod((q-1)*q**(j-1) for q,j in zip(qs,a) if j)

def line(q,d,M):
    # Compute the geometric sum with exact integer division, not division
    # by q-1 in the residue ring.
    return (pow(q,d,M*(q-1))-1)//(q-1)%M

def H_B_counts(q,qs,j,cut,M):
    """Cover and base counts; q first, j is base q-height, others cutoffs."""
    m=prod(r**a for r,a in zip(qs,cut))
    f=order(q,m); D=m*q**(j*(f-1))
    orbit=m//gcd(m,q-1)
    B={}; H={}
    caps=(j+1,)+tuple(cut)
    for a in divvec(caps):
        b=a[0]; n=prod(r**i for r,i in zip(qs,a[1:]))
        if n==1:
            B[a]=1 if b==0 else (pow(q,(b-1)*(f-1),M)*line(q,f,M)%M if b<=j else 0)
            H[a]=1 if b==0 else (line(q,D,M) if b==1 else 0)
        else:
            B[a]=pow(q,j*f,M) if b==0 else 0
            sections=pow(q,j*f+D-D//n,M)
            H[a]=sections if b==0 else (sections*line(q,D//n,M)%M if b==1 else 0)
    for b in range(1,j+1):
        tot_exact=q**((b-1)*(f-1))*((q**f-1)//(q-1))
        blk_exact=orbit*q**((b-1)*(f-1))
        ok=tot_exact-blk_exact
        if ok:
            assert D%q**b==0
            same=pow(q,D-D//q**b,M)
        else:
            same=0
        # Every blocked generator shifts. Every unblocked generator has
        # 'same' same-order lifts; all other lifts shift. q is invertible.
        shifted=(tot_exact*pow(q,D,M)-ok*same)*pow(q,-1,M)%M
        low=(b,)+(0,)*len(qs); high=(b+1,)+(0,)*len(qs)
        H[low]=(H[low]+ok*same)%M
        H[high]=(H[high]+shifted)%M
    return H,B

def h_from_c(c,qs,caps,M):
    return {a:sum(phi(qs,b)*c.get(b,0) for b in divvec(a))%M for a in divvec(caps)}

def interaction(h,a,M):
    t=[i for i,b in enumerate(a) if b]
    x=1
    for bits in product((0,1),repeat=len(t)):
        z=list(a)
        for i,k in zip(t,bits): z[i]-=1-k
        v=h[tuple(z)]
        x=x*(v if (len(t)-sum(bits))%2==0 else pow(v,-1,M))%M
    return x

def transfer(qs,qi,j,other_caps,full_caps,M):
    # Difference H/B at complement cutoffs, finite-differenced to isolate
    # the specified other levels at the first nonzero interaction digit.
    q=qs[qi]; rs=tuple(r for i,r in enumerate(qs) if i!=qi)
    perm=(qi,)+tuple(i for i in range(len(qs)) if i!=qi)
    vec={a:1 for a in divvec(full_caps) if all(a)}
    for bits in product((0,1),repeat=len(rs)):
        cut=tuple(a-1+b for a,b in zip(other_caps,bits))
        if not all(cut):
            # This target omits a support prime; its top interactions are 1.
            continue
        H,B=H_B_counts(q,rs,j,cut,M)
        caps=tuple(full_caps[i] for i in perm)
        hs=h_from_c(H,(q,)+rs,caps,M)
        bs=h_from_c(B,(q,)+rs,caps,M)
        sign=(-1)**(len(rs)-sum(bits))
        for a in vec:
            b=tuple(a[i] for i in perm)
            ratio=interaction(hs,b,M)*pow(interaction(bs,b,M),-1,M)%M
            vec[a]=vec[a]*pow(ratio,sign,M)%M
    return vec

def isprime(n):
    if n<2:return False
    i=2
    while i*i<=n:
        if n%i==0:return False
        i+=1
    return True

def shared_scalar_anchor(qs,p,M):
    n=prod(qs)
    s=1+n
    while not (s%p==1 and (s-1)%(p*p)!=0 and isprime(s)):
        s+=n
    h={a:(1+s*(prod(q**i for q,i in zip(qs,a))-1))%M
       for a in divvec((1,)*len(qs))}
    return interaction(h,(1,)*len(qs),M),s

def top_depth(qs,p):
    return sum(vp(q-1,p) for q in qs)

def transfer_checks():
    count=0
    for p,qs in [(2,(3,5)),(2,(3,5,7)),(2,(7,3,5)),(3,(7,19)),(3,(7,13,19)),(5,(11,31))]:
        a=top_depth(qs,p)
        M=p**(a+3)
        caps=(2,)*len(qs)
        for qi in range(len(qs)):
            for cut in product((1,2),repeat=len(qs)-1):
                v=transfer(qs,qi,1,cut,caps,M)
                expected={}
                for b in v:
                    if tuple(b[i] for i in range(len(qs)) if i!=qi)!=cut:continue
                    expected[b]=1 if b[qi]==1 else -1
                u=prod(q-1 for q in qs)//p**a
                # A28 log difference sign at the low level is (-1)^|T|.
                for b,x in v.items():
                    assert (x-1)%p**a==0
                    assert ((x-1)//p**a-(-1)**len(qs)*u*expected.get(b,0))%p==0
                    count+=1
                c=min(1,min(vp(order(q,r),p) for q in qs for r in qs if q!=r))
                assert (prod(v.values())-1)%p**(a+c)==0
    return count

def subgroup(gens,M,n):
    start=(1,)*n; seen={start}; todo=deque([start])
    while todo:
        a=todo.popleft()
        for g in gens:
            b=tuple(x*y%M for x,y in zip(a,g))
            if b not in seen:
                seen.add(b);todo.append(b)
    return seen

def exact_finite_cases():
    checked=[]
    for p,qs,caps,k in [(2,(3,5),(2,2),5),(2,(3,5),(2,2),6),
                          (2,(3,5),(2,2),7),(3,(7,19),(2,2),4),
                          (3,(7,19),(2,2),5),(2,(3,5,7),(2,1,1),6)]:
        M=p**k; a=top_depth(qs,p)
        c=min(1,min(vp(order(q,r),p) for q in qs for r in qs if q!=r))
        levels=[b for b in divvec(caps) if all(b)]
        gens=[]
        if c==1:
            anchor,s=shared_scalar_anchor(qs,p,M)
            assert vp((anchor-1)%M,p)==a+1 or k<=a+1
        else:
            # Previously literal-checked A53 ordered-pair group, bit order
            # 7,3,5. Re-index its exact subgroup counts to 3,5,7.
            vals=(1,2801,123970,91385,194481,194481,0,0)
            c0={b:vals[b[2]+2*b[0]+4*b[1]] for b in divvec((1,1,1))}
            h0=h_from_c(c0,qs,(1,)*len(qs),M)
            anchor=interaction(h0,(1,)*len(qs),M)
            assert vp((anchor-1)%M,p)==a
        gens.append(tuple(anchor if b==(1,)*len(qs) else 1 for b in levels))
        for qi,cap in enumerate(caps):
            for j in range(1,cap):
                for cuts in product(*(range(1,e+1) for i,e in enumerate(caps) if i!=qi)):
                    v=transfer(qs,qi,j,cuts,caps,M)
                    gens.append(tuple(v[b] for b in levels))
        seen=subgroup(gens,M,len(levels))
        U=range(1,M,p**a)
        target={x for x in product(U,repeat=len(levels))
                if (prod(x)-1)%p**min(k,a+c)==0}
        assert seen==target
        checked.append((p,qs,caps,k,len(seen)))
    return checked

def literal_cover():
    # q=7, m=3, f=1, j=1. C=V, so cosets are complement coordinates.
    # B=C7 semidirect C3, eta=2 (order 3 mod7).
    q=7;m=3;j=1;eta=2;mod=q*q
    identity=((0,)*m,0,0)
    def enc(k,v,a):
        w=tuple((pow(eta,-x,q)*v)%q+q*k[x] for x in range(m))
        return w,v,a
    def mul(X,Y):
        w,v,a=X; z,u,b=Y
        return tuple((w[x]+z[(x-a)%m])%mod for x in range(m)),(v+pow(eta,a,q)*u)%q,(a+b)%m
    def power(X,n):
        y=identity
        while n:
            if n&1:y=mul(y,X)
            X=mul(X,X);n//=2
        return y
    elems=[enc(k,v,a) for k in product(range(q),repeat=m) for v in range(q) for a in range(m)]
    H,B=H_B_counts(q,(3,),j,(1,),2**20)
    h=h_from_c(H,(q,3),(2,1),2**20)
    for b,c in divvec((2,1)):
        assert sum(power(X,q**b*3**c)==identity for X in elems)==h[b,c]
    return len(elems),h

if __name__=="__main__":
    print("first-digit transfer checks:",transfer_checks())
    print("exhaustive finite group profile spans:",exact_finite_cases())
    print("literal nonsplit cover:",literal_cover())
    print("PASS")
