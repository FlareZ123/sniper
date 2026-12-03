from collections import Counter
from itertools import product
from random import Random

def fiber(w,m):
    n=sum(a*b for a,b in zip(w,m)); d=len(w)
    def walk(i,b,p):
        if i==d-1:
            if b%w[i]==0: yield p+(b//w[i],)
            return
        for a in range(b//w[i]+1): yield from walk(i+1,b-a*w[i],p+(a,))
    return [tuple(a-b for a,b in zip(y,m)) for y in walk(0,n,()) if y!=m]

def check(w,m,alts=None,coeff=None):
    d=len(w); B=1<<(d-1); N=sum(a*b for a,b in zip(w,m))
    D=fiber(w,m); assert len(set(D))==len(D)
    assert not any(all(abs(a)<=b for a,b in zip(z,m)) for z in D)
    counted=set(); pair_counts=[]
    for i,wi in enumerate(w):
        others=[j for j in range(d) if i!=j]
        sums=[sum(w[j]*a for j,a in zip(others,bits)) for bits in product((0,1),repeat=d-1)]
        c=Counter(s%wi for s in sums)
        pairs=sum(a*(a-1)//2 for a in c.values()); pair_counts.append(pairs)
        Z=[z for z in D if z[i]>m[i] and all(abs(z[j])<=1 for j in others)]
        assert not counted.intersection(Z); counted.update(Z)
        assert pairs==sum(1<<sum(z[j]==0 for j in others) for z in Z)
        assert B-wi<=pairs and 2*wi*pairs>=B*B-B*wi
        for t in range(1,10): assert pairs>=t*B-t*(t+1)//2*wi
    if alts is not None:
        k=len(alts); assert len(set(alts))==k and all(z in D for z in alts)
        assert all(sum(a*z[j] for a,z in zip(coeff,alts))==0 for j in range(d))
        assert all(any(m[j]+z[j]+u[j]<0 for j in range(d)) for i,z in enumerate(alts) for u in alts[i+1:])
        q=sum(any(z[j]!=0 for z in alts) for j in range(d)); E=len(counted-set(alts))
        bound=(k-1)*(B//4)+(1<<(d-q)); C=sum(pair_counts)
        assert C<=bound+E*B//2
        assert N>=d*B-bound-E*B//2
        assert N*(d*B+2*bound+E*B)>=d*d*B*B
        return N,len(D),len(counted),E,q
    return len(D)

def one_hub(k):
    r=k-1; j=r-1; a=3*2**(r-1)-1-2**(j-1); b=2**r-1
    w=(a,)+tuple(a+(b-a+(b*2**(j-1) if i>=j else 0))//2**i for i in range(1,r))+(b,)
    edges=[set(range(1,k))]+[{0,1+i%(k-1)} for i in range(1,k)]
    edges[-1].add(j)
    mat=[[len(edges[i]) if i==l else -int(l in edges[i]) for l in range(k)] for i in range(k)]
    alts=list(zip(*mat)); assert all(sum(w[i]*z[i] for i in range(k))==0 for z in alts)
    out=check(w,(1,)*k,alts,[1]*k); assert out[1]==k and out[3]==0
    return out

if __name__=='__main__':
    for k in range(4,10): print('clean',k,one_hub(k))
    # Known exact witnesses, only used for residue diagnostic, not independent index proof.
    data=[((3,5,24,41,42,53),[(3,0,0,0,0,3),(0,0,0,0,4,0),(0,9,0,3,0,0),(1,0,0,3,1,0),(0,0,7,0,0,0),(0,4,0,0,1,2)],[5,3,1,6,3,3]),((21,27,62,64,74,75,134),[(1,0,1,0,1,4,0),(0,0,1,5,0,1,0),(0,1,0,0,4,0,1),(0,0,4,0,0,1,1),(9,0,0,0,0,0,2),(0,7,0,0,0,0,2),(3,0,1,1,0,0,2)],[8,7,9,5,1,5,9])]
    for w,Y,c in data:
        z=[tuple(a-1 for a in y) for y in Y]
        # These published certificates need not minimize coefficient sum; use only the general pair identity.
        print('known',sum(w),check(w,(1,)*len(w)))
        if all(any(a+b< -1 for a,b in zip(u,v)) for i,u in enumerate(z) for v in z[i+1:]): print('reduced checks',check(w,(1,)*len(w),z,c))
    rng=Random(48); cases=0; mixed=0
    for _ in range(6000):
        d=rng.randrange(3,7); w=tuple(sorted(rng.sample(range(3,81),d))); m=tuple(rng.randrange(1,3) for _ in w)
        sums={0}; ok=True
        for wi,mi in zip(w,m):
            a={s+j*wi for s in sums for j in range(mi+1)}
            if len(a)!=len(sums)*(mi+1): ok=False; break
            sums=a
        if not ok: continue
        check(w,m); cases+=1; mixed+=int(max(m)>1)
        if cases==500: break
    print('random exact collision identities',cases,'non-squarefree',mixed)
