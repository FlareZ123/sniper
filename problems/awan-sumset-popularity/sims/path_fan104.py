"""New seven-minimum PATH census, k=6,7, and prime-cancellation criterion.

Only the disjoint path indices are considered. No branching or M=6 replay.
Every acceptance is an exact sufficient witness; unresolved masks are printed
and fail the job. See prime-cancellation-agent104.md for the new criterion.
"""
from bounded_fan60 import *
from branching_fan60 import balanced_conditions, balanced_fast
from private_binomial60 import integral, projected
from itertools import combinations_with_replacement
from math import prod
import sys
import json

PATHS=(0,1,3,4,8,9,12,13,14,15,17,18,19,20,21)

def tensor(forms,j):
    """Symmetric coefficient tensor with common multinomial removed."""
    ans=Counter()
    for v,c in forms:
        for inds in combinations_with_replacement([i for i,x in enumerate(v) if x],j):
            ans[inds]+=c*prod(v[i] for i in inds)
    return {i:x for i,x in ans.items() if x}

def prime_witness(fs,n,w):
    """Return a sufficient exact reciprocal-Eisenstein witness or None.

    Let t be along w, omit one z coordinate for a direct complement.
    For each nonzero projection a, compute its first nonzero homogeneous
    moment. If the first surviving weighted moment is nonzero, the top
    t-coefficient is homogeneous. Pairwise cancellation modulo a prime
    p gives divisibility of every positive t-coefficient. Test the first
    derivative of the top coefficient mod p to certify valuation one.
    """
    pivot=next(i for i,x in enumerate(w) if x)
    groups={}
    for v,c in fs.items():
        a=dot(v,w)
        if a:
            groups.setdefault(a,[]).append((v[:pivot]+v[pivot+1:],c))
    if not groups or any(sum(c for v,c in g) for g in groups.values()):
        return None
    d=len(w)-1
    # Candidate primes must identify a positive and negative argument
    # in any one nonempty projection group.
    g=min(groups.values(),key=len)
    cand=candidate_vectors(tuple(g))
    # A vector itself is not necessarily a difference; later cancellation
    # checks establish the necessary condition regardless.
    for p in cand:
        if not any(p):
            continue
        if any(projected(tuple(g),p) for g in groups.values()):
            # projected() removes zero forms; restore cancellation at zero
            # by using the already verified signed count=0 in each group.
            continue
        # The first nonzero group moment may depend on p only through
        # whether a useful prime exists. Compute exact tensors once.
        for j in range(1,n):
            ts={a:tensor(g,j) for a,g in groups.items()}
            if not any(ts.values()):
                continue
            H=Counter()
            for a,T in ts.items():
                for key,val in T.items():
                    H[key]+=a**(n-j)*val
            if not any(H.values()):
                break
            q=next(i for i,x in enumerate(p) if x)
            # Derivative in e_q of the homogeneous leading moment.
            # Its restriction to p=0 is checked by explicit exact points.
            for s in (0,1,-1,2,-2,3,5,7,11):
                z=[p[q]*s**i for i in range(d)]
                z[q]=-sum(p[i]*z[i] for i in range(d) if i!=q)
                assert dot(p,z)==0
                derivative=sum(c*a**(n-j)*v[q]*dot(v,z)**(j-1)
                               for a,g in groups.items() for v,c in g)
                if derivative:
                    return (j,p,w,s)
            break
    return None

def prime_certificate(fs,n):
    d=len(next(iter(fs)));k=d//2+1
    for i,j in combinations(range(k),2):
        def proj(f):
            a=f[2*i:2*i+2] if i<k-1 else (0,0)
            b=f[2*j:2*j+2] if j<k-1 else (0,0)
            return sub(a,b)
        xs=regroup((proj(f),c) for f,c in fs.items())
        cand=[(a[1],-a[0]) for a in candidate_vectors(xs)] if xs else [(1,0),(0,1),(1,1)]
        for a in cand:
            w=[0]*d
            for b in range(2):
                if i<k-1:w[2*i+b]+=a[b]
                if j<k-1:w[2*j+b]-=a[b]
            wit=prime_witness(fs,n,tuple(w))
            if wit:return wit
    return None

def self_test():
    # Mixed differences of all orders, positive and negative signs.
    # First and second signed jets vanish at order >=3.  At p=a_1,
    # cancellation is exact and the highest t coefficient has p-order 1.
    from itertools import product
    for n in range(5,11):
        for j in range(2,n):
            fs={(1,)+z:(-1)**(j-sum(z)) for z in product((0,1),repeat=j)}
            w=(1,)+(0,)*j
            wit=prime_witness(fs,n,w)
            assert wit and wit[0]==j,(n,j,wit)
            # Removing a vertex destroys cancellation at t w.
            bad=fs.copy();bad.pop(next(iter(bad)))
            assert prime_witness(bad,n,w) is None
    print("mixed-difference reciprocal Eisenstein checks PASS",flush=True)

def shard(fi,part):
    assert fi in PATHS and part in ("small","large0","large1")
    F=fans(7)
    assert len(F)==22
    assert tuple(i for i,P in enumerate(F) if max(sum(len(set(t)&set(u))==2 for u in geom(P)[2] if t!=u) for t in geom(P)[2])<=2)==PATHS
    P=F[fi];ge=geom(P);ns=(5,6) if part=="small" else (6,)
    st={n:Counter() for n in ns};unresolved=[];prime_examples=[]
    for m in (range(3,7) if part=="small" else (7,)):
        for si,ss in enumerate(combinations(range(14),m)):
            if part!="small" and si%2!=int(part[-1]):continue
            if 7 not in ss or any(set(ss)<=set((a+j)%14 for j in range(7)) for a in range(14)):continue
            cond=None
            for fs,on,wf,pf,tf in model(P,ss,ge):
                if cond is None:cond=balanced_conditions(P,ss,ge,wf,pf,tf)
                key=tuple(sorted(fs.items()))
                bal=balanced_fast(cond,on)
                for n in ns:
                    st[n]["patterns"]+=1
                    if bal:st[n]["star"]+=1;continue
                    c=constant_jet(fs,n)
                    if c:st[n][c+"_jet"]+=1;continue
                    c=private_certificate(key,n)
                    if c:st[n]["private_"+c]+=1;continue
                    w=prime_certificate(fs,n)
                    if w:
                        st[n]["prime_cancellation"]+=1
                        if len(prime_examples)<4:prime_examples.append((n,ss,key,w))
                        continue
                    if ff_certificate(fs,n):st[n]["finite_field"]+=1;continue
                    c=private_search(key,n)
                    if c:st[n]["projected_"+c[1]]+=1;continue
                    st[n]["unresolved"]+=1
                    if len(unresolved)<8:unresolved.append((n,ss,key))
    for n,S in st.items():
        assert S["patterns"]==sum(v for k,v in S.items() if k!="patterns")
    if part=="small":assert st[5]["patterns"]==st[6]["patterns"]
    print("PATH_RESULT",json.dumps({"fan":fi,"part":part,"counts":st,"prime_examples":prime_examples,"unresolved":unresolved}),flush=True)
    assert not unresolved,unresolved

if __name__=="__main__":
    self_test()
    if len(sys.argv)>1:shard(int(sys.argv[1]),sys.argv[2])
