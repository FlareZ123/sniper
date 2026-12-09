#!/usr/bin/env python3
"""Linear decision for same-lane positive-word reachability (low-to-high)."""

def linear(K,w,v,history=False):
    L,J=len(w),len(v)
    if J==0:return (L==0) if not history else [(0,0,None)]
    D=K-1
    S=[0]
    for a in w:S.append(S[-1]+a)
    T=0;m=0;A=None;j=0
    rows=[(0,0,None)]
    for t in v:
        T+=t;A=T-m if A is None else max(A,T-m)
        while j<=L:
            lo=max(m,(S[j]-A+K-1)//K)
            hi=(S[j]-T)//D
            if lo<=hi:break
            j+=1
        if j>L:
            return False if not history else rows
        m=lo
        rows.append((j,m,A))
    if history:return rows
    return S[-1]>=T and (S[-1]-T)%D==0 and (S[-1]-T)//D>=m


def streaming(K,w,v):
    """Decision: two forward iterators, O(1) auxiliary integer words."""
    D=K-1; it=iter(w); S=T=m=0; A=None
    for t in v:
        T+=t; A=T-m if A is None else max(A,T-m)
        while True:
            lo=max(m,(S-A+K-1)//K)
            if lo <= (S-T)//D:
                m=lo;break
            try:S+=next(it)
            except StopIteration:return False
    S+=sum(it)
    return S==0 if A is None else S>=T and (S-T)%D==0 and (S-T)//D>=m


def certificate(K,w,v):
    """Linear-time compressed prefix certificate; None if unreachable.

    Return per-row tuple (j,p,k,q,kind,h_or_g) using the P/F convention.
    """
    D=K-1;L=len(w);J=len(v)
    if J==0:return [] if L==0 else None
    S=[0];T=[0]
    for a in w:S.append(S[-1]+a)
    for t in v:T.append(T[-1]+t)
    j=m=0;A=None;h=0
    js=[0];ms=[0];owners=[0]
    for i in range(1,J+1):
        if A is None or T[i]-m>A:A=T[i]-m;h=i
        while j<=L:
            lo=max(m,(S[j]-A+K-1)//K)
            if lo <= (S[j]-T[i])//D:break
            j+=1
        if j>L:return None
        m=lo;js.append(j);ms.append(m);owners.append(h)
    C,r=divmod(S[-1]-T[-1],D)
    if r or C<m:return None
    # Each block backtracks to the earliest minimum-carry predecessor
    # of the full step whose contribution attained the envelope.
    k=L;c=C;i=J;back=[]
    while i:
        h=owners[i]
        for b in range(i,h,-1):
            q=S[k]-T[b]-D*c;p=q+v[b-1]
            assert q>=0
            back.append((k,p,k,q,'P',0))
        q=S[k]-T[h]-D*c
        j=js[h-1];a=ms[h-1];p=S[j]-T[h-1]-D*a
        g=c-a-q
        assert j<=k and q>=0 and p>=0 and g>=0
        assert p+S[k]-S[j]==v[h-1]+K*q+D*g
        back.append((j,p,k,q,'F',g))
        k=j;c=a;i=h-1
    assert k==c==0
    back.reverse()
    return back


def word_moves(K,w,v,cert):
    """Emit all literal adjacent rewrite indices in linear arithmetic work.

    No list insertion/deletion in the whole residual word: each prefix
    collapse works on a local active stack; emitted ones stay implicit.
    """
    out=[]
    for i,(j,p,k,q,kind,h) in enumerate(cert):
        if kind=='P':active=[1]*(p-q);f=0
        else:active=[1]*p+list(w[j:k]);f=q
        assert active
        while len(active)>1:
            z=i+len(active)-2
            s=active.pop()+active.pop()
            out.append(z)
            if s<K:active.append(s)
            elif f:
                if s>K:active.append(s-K)
                f-=1
            else:
                if s>K:out.append(z);active.append(s-K+1)
                else:active.append(1)
                h-=1
        assert f==h==0 and active==[v[i]]
    assert len(out)<=max(0,2*len(w)-2)
    return out


def test():
    import itertools,random,time
    from same_lane_loss8 import old_frontier,explicit_rows,replay,loss_dp
    pairs=layers=states=witnesses=moves=0
    for K,maxL in [(2,10),(3,6),(4,4),(5,3),(6,3)]:
        D=K-1
        for L in range(1,maxL+1):
            for w in itertools.product(range(1,K),repeat=L):
                for J in range(1,L+1):
                    for v in itertools.product(range(1,K),repeat=J):
                        assert linear(K,w,v)==old_frontier(K,w,v),(K,w,v)
                        assert streaming(K,iter(w),iter(v))==linear(K,w,v)
                        cert=certificate(K,w,v)
                        assert (cert is not None)==linear(K,w,v)
                        if cert is not None:
                            mv=word_moves(K,w,v,cert)
                            assert replay(K,w,mv)==v
                            witnesses+=1;moves+=len(mv)
                        pairs+=1
                        hist=linear(K,w,v,True)
                        for i,(R,S,T) in enumerate(explicit_rows(K,w,v)):
                            layers+=1;states+=len(R)
                            if not R:
                                assert i>=len(hist);continue
                            assert i<len(hist)
                            if i==0:continue
                            j,m,A=hist[i]
                            assert j==min(k for k,p in R)
                            assert m==min((S[k]-T-p)//D for k,p in R)
                            exp=set()
                            for k,s in enumerate(S):
                                for c in range(m,(s-T)//D+1):
                                    if s<=K*c+A:exp.add((k,s-T-D*c))
                            assert exp==R,(K,w,v,i,exp,R)
    rng=random.Random(93859029)
    for K in [2,3,4,5,8,17,100,10**40+7]:
        for trial in range(250):
            L=rng.randrange(1,150);J=rng.randrange(1,L+1)
            w=[rng.randrange(1,K) for _ in range(L)]
            v=[rng.randrange(1,K) for _ in range(J)]
            if trial%3==0:
                v=w.copy()
                for _ in range(rng.randrange(L)):
                    if len(v)<2:break
                    j=rng.randrange(len(v)-1);s=v[j]+v[j+1]
                    v[j:j+2]=[s] if s<K else [1] if s==K else [s-K,1]
            assert linear(K,w,v)==old_frontier(K,w,v),(K,w,v)
            assert streaming(K,iter(w),iter(v))==linear(K,w,v)
            cert=certificate(K,w,v)
            assert (cert is not None)==linear(K,w,v)
            if cert is not None:
                mv=word_moves(K,w,v,cert)
                assert replay(K,w,mv)==tuple(v)
                witnesses+=1;moves+=len(mv)
            pairs+=1
    print('PASS pairs=%d exact_layers=%d explicit_states=%d witnesses=%d literal_moves=%d'%(pairs,layers,states,witnesses,moves))
if __name__=='__main__':test()
