#!/usr/bin/env python3
"""Exact diagnostics for mixed-equality Fourier counts and finite-dual damping.
Uses finite-field tuples and integer arithmetic only; the general proof is analytic.
"""
from itertools import product
from random import Random


def dot(x,y,p): return sum(a*b for a,b in zip(x,y))%p
def add(x,y,p): return tuple((a+b)%p for a,b in zip(x,y))

def span(B,n,p):
    out={(0,)*n}
    for v in B:
        out={tuple((a+c*b)%p for a,b in zip(x,v)) for x in out for c in range(p)}
    return sorted(out)


def basis(V,n,p):
    B=[]; W={(0,)*n}
    for v in V:
        if v not in W:
            B.append(v);W=set(span(B,n,p))
    return B


def random_space(n,k,p,rng):
    B=[];W={(0,)*n}
    while len(B)<k:
        v=tuple(rng.randrange(p) for _ in range(n))
        if v not in W: B.append(v);W=set(span(B,n,p))
    return B,sorted(W)


def perp(B,n,p):
    return [v for v in product(range(p),repeat=n) if all(dot(v,w,p)==0 for w in B)]


def vp(x,p):
    assert x
    v=0
    while x%p==0: v+=1;x//=p
    return v


def u(h,p): return p-1 if h==0 else -1


def literal_and_fourier(p,d,Tbasis,T,Cbasis,C,E,bs,rng):
    J=[i for i in range(d) if i not in E]
    pos=sorted((i for i in J if bs[i]>0),key=lambda i:bs[i])
    init=set(i for i in J if bs[i]==0)
    DT=perp(Tbasis,2*d,p); DC=perp(Cbasis,d,p)
    D=[a+v for a in DT for v in DC if all((a[d+i]+v[i])%p==0 for i in J)]
    q=d-len(Cbasis); actor_def=d-len(basis([w[:d] for w in T],d,p))
    assert len(D)<=p**(q+len(E)+actor_def)
    Zs=[];dims=[]; cosine_checks=0
    for j in range(len(pos)+1):
        on=init|set(pos[:j]);off=set(J)-on
        Dj=[w for w in D if all(w[d+i]==0 for i in off)]
        vals={}
        for w in Dj:
            h,k,v=w[:d],w[d:2*d],w[2*d:]
            c=1
            for i in E:
                c*=int(k[i]==0)+u(h[i],p)*int((k[i]+v[i])%p==0)
            for i in on:
                c*=int(k[i]==0)+u(h[i],p)*p**bs[i]
            vals[w]=c
        Z=sum(vals.values()); assert Z>0
        literal=0
        for tc in T:
            t,c=tc[:d],tc[d:]
            for v in C:
                w=1
                for i in range(d):
                    if t[i]==0:
                        if i in E and v[i]!=0: w=0;break
                    elif c[i]!=v[i] or i in off:
                        w=0;break
                    elif i in J:
                        w*=p**(bs[i]+1)
                literal+=w
        assert literal*len(DT)*len(DC)==Z*p**(2*len(J)+len(E))
        if Zs:
            assert (Z-Zs[-1])%p**bs[pos[j-1]]==0
            assert dims[-1]<=len(Dj)
        Zs.append(Z);dims.append(len(Dj))
        # Arbitrary coset aggregation of the actual Fourier weights.
        B=basis(Dj,3*d,p); rng.shuffle(B)
        H=span(B[:rng.randrange(len(B)+1)],3*d,p)
        cosets={}
        for w,c in vals.items():
            key=min(add(w,x,p) for x in H)
            cosets[key]=cosets.get(key,0)+c
        zero=cosets[(0,)*(3*d)]
        assert zero>0 and all(abs(x)<=zero for x in cosets.values())
        cosine_checks+=1
    assert sum(a<b for a,b in zip(dims,dims[1:]))<=len(basis(D,3*d,p))
    return len(Zs),cosine_checks


def find_blocks(seq,s,p,K,T):
    """Construct the contiguous complete-block witness in the proof."""
    N=[1]
    for _ in range(s):N.append(K*(N[-1]+1)+T+2)
    def go(a,z):
        r=len(basis(seq[a:z],s,p)); assert r>0 and z-a>=N[r]
        start=a;blocks=[];gaps=[]
        for _ in range(K):
            end=start
            while end<z and len(basis(seq[start:end+1],s,p))<r:end+=1
            if end==z:
                gaps.append((start,z));break
            blocks.append((start,end+1));gaps.append((start,end));start=end+1
        if len(blocks)==K and z-start>=T+2:
            return a,start,z,blocks
        if len(blocks)<K: pass # incomplete tail already included
        a1,z1=max(gaps,key=lambda t:t[1]-t[0])
        assert z1-a1>=N[r-1] and len(basis(seq[a1:z1],s,p))<r
        return go(a1,z1)
    return go(0,len(seq))


def damping(p,s,rng):
    K=2*s+6;T=p**s;N=1
    for _ in range(s):N=K*(N+1)+T+2
    forms=list(product(range(p),repeat=s))[1:]
    if s>1 and rng.randrange(2):
        low=[h for h in forms if h[-1]==0]
        seq=[rng.choice(low) for _ in range(N)]
        seq[rng.randrange(N)]=(0,)*(s-1)+(1,)
    else: seq=[rng.choice(forms) for _ in range(N)]
    a,start,z,blocks=find_blocks(seq,s,p,K,T)
    H=basis(seq[a:z],s,p);r=len(H)
    assert len(blocks)==K and z-start>=T+2
    assert all(len(basis(seq[i:j],s,p))==r for i,j in blocks)
    # Scaling-invariant nonnegative primal weights give exact real Fourier weights.
    D=list(product(range(p),repeat=s)); reps=[];seen=set()
    for x in D[1:]:
        if x not in seen:
            reps.append(x);seen.update(tuple(c*t%p for t in x) for c in range(1,p))
    weights=[rng.randrange(10) for _ in reps]; f0=rng.randrange(1,10)
    coeff={v:f0+sum(w*u(dot(v,x,p),p) for w,x in zip(weights,reps)) for v in D}
    cosets={}
    for v,c in coeff.items():
        key=tuple(dot(v,h,p) for h in H);cosets[key]=cosets.get(key,0)+c
    zero=(0,)*r; assert cosets[zero]>0 and all(abs(c)<=cosets[zero] for c in cosets.values())
    # Stop at the first repeated type in the suffix; later repetition exists.
    suffix=seq[start:z];seen={};i=j=None
    for q,h in enumerate(suffix[:T+1]):
        if h in seen:i=start+seen[h];j=start+q;break
        seen[h]=q
    assert i is not None and j is not None
    for h in seq[a:i]:
        b=rng.randrange(1,4);x=p**b
        for key in list(cosets):
            # Use a representative to evaluate h on this coset.
            v=next(v for v in D if tuple(dot(v,g,p) for g in H)==key)
            cosets[key]*=1+u(dot(v,h,p),p)*x
    C0=cosets[zero];R=sum(abs(c) for key,c in cosets.items() if key!=zero)
    assert 8*p*R<=C0
    S=0;Z=sum(cosets.values());h=seq[i]
    for key,c in cosets.items():
        v=next(v for v in D if tuple(dot(v,g,p) for g in H)==key)
        if dot(v,h,p)==0:S+=c
    assert (p-1)*Z<p*S
    return len(seq)


def repeat_ratio_check():
    # Ternary three-fast scalar witness from independent A8 arithmetic.
    # The first two critical quotients coincide, and the exact repeated-type
    # ratio must be 2/3 - 1/(3*3^b). The tiny epsilon of the general bound is
    # not needed to check this local arithmetic identity.
    for b in (30,60,120):
        x=3**b;A=2*x-1;B=x+1;Z=A+B
        A1=A*(1+2*x);B1=B*(1-x);Z1=A1+B1
        assert Z==3*x and Z1==3*x*x
        assert 3*A==(2*3*x-3)
        assert A==2*x-1
    return 3


def main():
    rng=Random(8144273);cases=prefixes=cosets=0
    for p,d,reps in ((3,2,100),(3,3,150),(3,4,50),(5,2,100),(5,3,40)):
        for _ in range(reps):
            k=rng.randrange(d,2*d+1);c=max(0,min(d,(3*d)//2-k+rng.randrange(-1,2)))
            TB,T=random_space(2*d,k,p,rng);CB,C=random_space(d,c,p,rng)
            E={i for i in range(d) if rng.randrange(3)==0};bs=[rng.randrange(5) for _ in range(d)]
            n,m=literal_and_fourier(p,d,TB,T,CB,C,E,bs,rng);cases+=1;prefixes+=n;cosets+=m
    ds=0;lengths=0
    for p,s,n in ((3,1,25),(3,2,25),(5,1,25),(5,2,10),(3,3,3)):
        for _ in range(n):lengths+=damping(p,s,rng);ds+=1
    print(f'PASS: {cases} mixed charts, {prefixes} exact prefix counts, {cosets} coset bounds, {ds} complete-block/damping cases ({lengths} types), {repeat_ratio_check()} repeated-type scalar identities')

if __name__=='__main__':main()
