"""T11-guided exact attaining graph search, O(J^6) arithmetic operations.
Preserves the original T9 algorithm as an independent comparison.
"""
from collections import defaultdict
from rank2_exact_bit_algorithm import D,Q,envelope,s,v2,classes,products,digit_min,exact_min,permanent
from rank2_closed_profile import profile


def attaining(n):
    assert n>=2
    h,eps=divmod(n,2); J=h.bit_length()-1
    M,X=envelope(h); floor=n-M
    g=profile(n); excess=g-floor; K=excess+1; mod=1<<K
    assert 0<=excess<=2
    U0=min((h-eps)//3,2*(J+1)-M+excess)
    layers=[u for u in range(U0+1) if D(h-u)-Q(u)>=M-excess]
    assert layers
    U=max(layers)
    A,C=classes(h,U,K)
    buckets=defaultdict(list)
    for i,a in enumerate(A): buckets[a[0]%C].append(i)
    fp=[(0,1)]
    for d in range(1,2*U+eps+1):
        a,b=fp[-1]; v=v2(d); fp.append((a+v,b*(d>>v)%mod))
    hp=products(h,U,mod)
    den={}
    for u in layers:
        v,w=fp[2*u+eps]; vh,wh=hp[u]
        den[u]=(2*u-v-vh,pow((w*wh)%mod,-1,mod))
    target=h-eps
    for aidx,a in enumerate(A):
        for bidx in range(aidx,len(A)):
            b=A[bidx]
            if a[0]+b[0]>target: continue
            for cidx in buckets[(target-a[0]-b[0])%C]:
                if cidx<bidx: continue
                c=A[cidx]
                if a[0]+b[0]+c[0]>target or a[2]+b[2]+c[2]<target: continue
                terms=[]
                for u in layers:
                    p,q,r=a[3][u],b[3][u],c[3][u]
                    if p is None or q is None or r is None: continue
                    dv,dw=den[u]
                    terms.append((dv+p[0]+q[0]+r[0],dw*p[1]*q[1]*r[1]%mod))
                if not terms:continue
                rho=min(t[0] for t in terms)
                W=sum(w<<(v-rho) for v,w in terms if v-rho<K)%mod
                if not W:continue
                z=digit_min(h,target,(a,b,c))
                if z is None:continue
                cost,nums=z
                V0=n+2*eps-s(h)+cost
                assert V0+rho>=floor
                val=V0+rho+v2(W)
                if val<=g:
                    assert val==g
                    return g,tuple(h-i for i in nums)
    raise AssertionError('no attaining witness',n,g)


def replay(n,parts,g):
    """Direct term valuation and odd-unit sum modulo 2^(g-floor+1)."""
    h,eps=divmod(n,2); M,_=envelope(h); floor=n-M
    a,b,c=parts
    assert min(parts)>=0 and max(parts)<=h and sum(parts)==n
    i,j,k=h-a,h-b,h-c
    K=g-floor+1; mod=1<<K
    U=min((h-eps)//3,2*h.bit_length()-M+g-floor,i,j,k)
    pp=[products(z,U,mod) for z in (h,i,j,k)]
    V0=n+2*eps-s(h)+sum(s(z)-s(h-z) for z in (i,j,k))
    contributions=[]; fv=0; fw=1; last=0
    for u in range(U+1):
        d=2*u+eps
        for f in range(last+1,d+1):
            v=v2(f);fv+=v;fw=fw*(f>>v)%mod
        last=d
        if D(h-u)-Q(u)<M-(g-floor):continue
        hv,hw=pp[0][u]
        vals=[p[u] for p in pp[1:]]
        v=V0+2*u-fv-hv+sum(x[0] for x in vals)
        assert v>=floor
        if v>g:continue
        unit=pow(hw*fw%mod,-1,mod)
        for _,w in vals:unit=unit*w%mod
        contributions.append(unit<<(v-floor))
    assert sum(contributions)%mod==1<<(g-floor),(n,parts,g)


def check():
    for n in range(2,2048):
        g,p=attaining(n)
        assert g==exact_min(n)[0]
        replay(n,p,g)
        if n<=200:assert v2(permanent(*p))==g
    big=[]
    for J in [30,60,100,250,500,1000,2200]:
        for eps in (0,1):
            big.append(2*((1<<J)+4)+eps)
    for n in big:
        g,p=attaining(n);replay(n,p,g)
    print(f'PASS 2046 T9 comparisons and modular witness replays, 199 exact graph permanents, {len(big)} huge-order attaining witnesses')

if __name__=='__main__':
    import sys
    if len(sys.argv)>1:
        for v in sys.argv[1:]:
            n=int(v);g,p=attaining(n);replay(n,p,g);print(n,g,p)
    else:check()
