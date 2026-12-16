from math import gcd


def check(P,r,offset=0):
    Q=P-1
    assert P%2==0 and gcd(P//2-r,P)==1 and r>=1
    assert P>16*r*r+4*r
    d=2*P*Q
    u=(0,Q,Q*(P-2*r),Q*(P+2*r-1))
    v=(P*(Q-1),P*Q,0,P)
    E=4*r*P+(4*r+2)*Q-3
    beta=(2*P-1,2*Q-1,4*r*Q-1,(4*r-2)*P-1)
    delta3=(2*P,0,0,-2*P)
    delta1=(0,-2*Q,4*r*Q,-(4*r-2)*Q)
    da=(d,d,0,0)
    db=(0,0,d,d)
    F=lambda s,t:tuple(s*x+t*y for x,y in zip(u,v))
    add=lambda a,b:tuple(x+y for x,y in zip(a,b))
    sub=lambda a,b:tuple(x-y for x,y in zip(a,b))
    mul=lambda n,a:tuple(n*x for x in a)
    i=P-2
    j=Q-4*r+2
    K=P+2*Q-4*r-2
    V=F(i,j+Q)
    B=sub(V,da)
    X=add(B,beta)
    X=add(X,mul(offset*d,(0,0,1,0)))
    k=K+offset
    assert sum(u)==sum(v)==d and sum(beta)==E-1
    assert sum(X)==d*k+E-1 and min(X)>=0
    slacks=[sub(beta,delta3),add(beta,delta1),add(sub(beta,delta1),mul(2*r-1,delta3)),add(beta,mul(2*r-1,delta3))]
    counts=[(i,j+Q-2),(0,j),(i-2,0),(i,0)]
    for l,((s,t),w) in enumerate(zip(counts,slacks)):
        assert w[l]==-1 and all(w[h]>=0 for h in range(4) if h!=l)
        pure=sub(sub(X,w),F(s,t))
        assert min(pure)>=0 and all(x%d==0 for x in pure)
        assert s+t+sum(pure)//d==k
    # literal membership/augmentation capacity, using only exact normalized states
    # each nonnegative pair outside the reduced region admits a nonnegative pure
    # replacement, hence these capacities are exact (including arbitrary pure factors).
    cap=[-1]*5
    for s in range(2*P):
        for t in range(2*Q):
            if s>=P and t>=Q: continue
            z=F(s,t)
            for l in range(5):
                diff=[X[h]+(l==h)-z[h] for h in range(4)]
                if min(diff)>=0:
                    cap[l]=max(cap[l],s+t+sum(a//d for a in diff))
    assert cap==[k]*4+[k-1], (P,r,offset,cap,k)
    return d,E,K,k,cap

if __name__=='__main__':
    for P,r in ((24,1),(40,1),(74,2),(90,2),(158,3),(220,3)):
        if gcd(P//2-r,P)!=1: continue
        for offset in (0,1,19):
            print(P,r,offset,check(P,r,offset))
