"""Exact regression of affine unit-gap derivatives and macro-gap criterion."""
from itertools import product, combinations
from random import Random
from check_nested_critical56 import F, B, S, add, sub, mul
from check_unit_runs56 import gaps, unfold, H, unim


def host(a,b):
    return tuple(x for j,k in enumerate(a) for x in ((b[j-1],) if j else ())+(1,)*k)


def aux(w,i):
    G,Q,_=unfold(w,i)
    return G,add(G,sub(Q,(0,)+Q))


def coeff(a,n): return a[n] if 0<=n<len(a) else 0


def check(w,all_pairs=True):
    aa,bb=gaps(w); R=sum(w); m=max(w,default=1); n=0
    if not bb: return n
    for i,a in enumerate(aa):
        G,A=aux(w,i)
        for p in (m,m+1):
            K=add((1,-1),mul(sub(S(p),(1,)),A))
            assert min(K)>=0
            d=B(p,w)
            assert all(coeff(d,j)>=coeff(d,j-1) for j in range(1,a+2))
        # Slope of A in every other unit gap, or one sampled gap.
        js=[j for j in range(len(aa)) if j!=i]
        if not all_pairs: js=js[:1]
        for j in js:
            a0=aa.copy(); a0[j]=0; a1=a0.copy(); a1[j]=1
            A0=aux(host(a0,bb),i)[1]; A1=aux(host(a1,bb),i)[1]
            diff=sub(A1,A0); assert diff[0]==0
            D=diff[1:] or (0,)
            assert min(D)>=0 and D[-1]==1
            assert len(D)-1==R-a-aa[j]
            C=sub(A0,D); assert C==(0,) or len(C)-1<R-a-aa[j]
            assert A==add(C,mul(H(aa[j]),D))
            assert all(coeff(A,k)>=coeff(A,k+1) for k in range(R-a-aa[j],R-a+1))
            if aa[j]>=R-2*a-1:
                assert unim(F(w)); n+=1
    return n


def subsets(T):
    for k in range(len(T)+1): yield from combinations(T,k)


def mixed(a,b,T):
    # Mixed coefficient at all marked H_i=1, via exact finite difference
    # H_i(1)-H_i(0)=x. No symbolic maximum-tree recurrence is used.
    a0=a.copy()
    for i in T: a0[i]=0
    vals={}
    for U in subsets(T):
        x=a0.copy()
        for i in U:x[i]=1
        vals[U]=F(host(x,b))
    ds={}
    for U in subsets(T):
        d=(0,)
        for V in subsets(U):
            sign=(-1)**(len(U)-len(V))
            d=add(d,tuple(sign*x for x in vals[V]))
        assert all(x==0 for x in d[:len(U)])
        ds[U]=d[len(U):] or (0,)
    f=(0,); R=sum(b)+sum(a[i] for i in range(len(a)) if i not in T)
    for U,d in ds.items():
        assert len(d)-1<=R
        v=d
        for i in U:v=mul(v,(0,)+(1,)*a[i] if a[i] else (0,))
        f=add(f,v)
        val=sum(d); assert val>0
        assert sum(abs(x) for x in d)<=3**max(0,len(U)-1)*val
        for j in T:
            if j not in U: assert val<=4*sum(ds[tuple(sorted(U+(j,)))])
    assert f==F(host(a,b))


def main():
    n=d=0
    for l in range(7):
        for w in product(range(1,5),repeat=l):d+=check(w);n+=1
    rng=Random(565656)
    for _ in range(350):
        r=rng.randint(2,7); a=[rng.randint(0,20) for _ in range(r)]
        b=[rng.randint(2,10) for _ in range(r-1)]
        if rng.randrange(2)==0:
            i=rng.randrange(r); rest=sum(a)-a[i]+sum(b)
            a[i]=max(1,rest-rng.randint(0,max(a[j] for j in range(r) if j!=i)+1))
        w=host(a,b); d+=check(w,False);n+=1
        T=tuple(sorted(rng.sample(range(r),rng.randint(1,min(4,r)))))
        mixed(a,b,T)
    print(f'{n} hosts, {d} exact near-dominant pair instances, 350 mixed derivative profiles PASS')

if __name__=='__main__':main()
