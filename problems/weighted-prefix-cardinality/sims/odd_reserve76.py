#!/usr/bin/env python3
"""Exact histogram diagnostics for Agent 76's protected-reserve theorem.
Standard library only. The proof is in odd-protected-reserve-agent76.md.
"""
from itertools import combinations
from random import Random


def expand(c):
    return [(c[r] if r<len(c) else 0)+(c[r-1] if r else 0) for r in range(len(c)+1)]


def mass(c):
    return sum(x << r for r,x in enumerate(c))


def lows(c):
    s=0; ret=[]
    for r,x in enumerate(c):
        s+=x<<r; ret.append(s)
    return ret


def low(c):
    return next(i for i,x in enumerate(c) if x)


def high(c):
    return max(i for i,x in enumerate(c) if x)


def interval(c):
    return all(c[low(c):high(c)+1])


def greedy(c, W):
    c=list(c)
    for r in range(len(c)-1,-1,-1):
        k=min(c[r],W>>r); c[r]-=k; W-=k<<r
    return None if W else c


def floor_ratio_log(n,d):
    return max(0,(n//d).bit_length()-1)


def thresholds(W):
    """T[j][r] is the saturation budget after depth j, for ranks r<=j."""
    K=len(W)
    T=[None]*(K+1); T[K]=[0]*(K+1)
    for j in range(K,0,-1):
        S=[T[j][r]+W[j-1]%(1<<(r+1)) for r in range(j+1)]
        T[j-1]=[max(S[r],(S[r+1]+1)//2) for r in range(j)]
    return T


def scalar(W):
    R=1;D=0;Rs=[]
    for j,w in enumerate(W,1):
        R=3*R-w
        if R<=0: raise ValueError('positive residual required')
        Rs.append(R);D=max(D,j-(R.bit_length()-1))
    return D,Rs


def protected(W, adaptive=False):
    """Returns a certified feasible histogram and attained b-count.
    Checks every low-rank saturation invariant and the exact residue identity.
    """
    K=len(W); D,Rs=scalar(W); m=sum(w>0 for w in W)
    M=[0]*(K+1)
    for j in range(K-1,-1,-1): M[j]=M[j+1]+int(W[j]>0)
    T=thresholds(W) if adaptive else [[M[j]*(1<<(r+1)) for r in range(j+1)] for j in range(K+1)]
    assert all(T[j][r]<=M[j]*(1<<(r+1)) for j in range(K+1) for r in range(j+1))
    G=H=[1]; h=0
    for j,w in enumerate(W,1):
        g=expand(G); a=expand(H); R=Rs[j-1]
        G=greedy(g,w)
        if G is None: raise ValueError('infeasible profile')
        assert interval(g) and interval(a) and interval(G)
        assert mass(a)==mass(g)==R+w
        l=low(a); top=high(a)
        assert w%(1<<l)==0
        cap=top
        if adaptive:
            # Scan a running minimum of exact protected-cap constraints.
            # At k>l, total P=2^(k+1)-2^(l+1), and P_{>r}
            # =2^(k+1)-2^(max(l,r)+1) for r<k.
            h=l
            limit=R+(1<<(l+1))
            for r in range(l+1):
                limit=min(limit,R+(1<<(l+1))-T[j][r])
            for k in range(l+1,cap+1):
                if (1<<(k+1))>limit:break
                h=k
                limit=min(limit,R+(1<<(k+1))-T[j][k])
        else:
            h=min(cap,floor_ratio_log(R,M[j]+2))
        P=[int(l<r<=h) for r in range(j+1)]
        outside=[x-y for x,y in zip(a,P)]
        assert min(outside)>=0 and interval(outside)
        assert low(outside)==l and mass(outside)>=w
        out=greedy(outside,w); assert out is not None
        H=[x+y for x,y in zip(out,P)]
        assert interval(H) and high(H)>=h and mass(H)==mass(G)==R
        A=lows(a); Gexp=lows(g); Glo=lows(G); Hlo=lows(H); Plo=lows(P); Pm=mass(P)
        for r in range(j+1):
            d=w%(1<<(r+1))
            assert Glo[r]==min(Gexp[r]-d,R)
            assert Hlo[r]==min(A[r]-d,R-Pm+Plo[r])
            assert Hlo[r]>=min(Glo[r],T[j][r]),(W,adaptive,j,r,G,H,T[j])
        loss=(m+1).bit_length() # ceil(log2(m+2))
        assert h>=max(0,j-D-loss),(W,adaptive,j,h,D,loss)
    return K-high(H),H


def marked(W, bs):
    c=[0]; a=0
    for k,w in enumerate(W,1):
        c=expand(c)
        if k in bs: c[a+1]+=1
        else: c[a]+=1; a+=1
        c=greedy(c,w)
        if c is None: return False
    return True


def exact_d(W):
    K=len(W)
    for d in range(K+1):
        for bs in combinations(range(1,K+1),d):
            if marked(W,bs): return d
    raise AssertionError('infeasible')


def feasible_profiles(K):
    # Greedy feasibility plus contiguous stock. All profiles with positive residual.
    def go(j,c,W):
        if j==K: yield tuple(W); return
        a=expand(c); step=1<<low(a)
        for w in range(0,mass(a),step):
            g=greedy(a,w)
            assert g is not None
            yield from go(j+1,g,W+[w])
    yield from go(0,[1],[])


def random_profile(rng,K):
    c=[1]; W=[]
    for j in range(K):
        a=expand(c);s=1<<low(a); n=mass(a)//s
        mode=rng.randrange(6)
        if mode==0: i=rng.randrange(n)
        elif mode==1:i=max(0,n-rng.randrange(1,min(n,256)+1))
        elif mode==2:i=rng.randrange(min(n,256))
        elif mode==3:i=0
        elif mode==4:i=min(n-1,1<<rng.randrange(max(1,n.bit_length())))
        else:i=max(0,n-(1<<rng.randrange(max(1,n.bit_length()))))
        w=s*i;W.append(w);c=greedy(a,w); assert c is not None and any(c)
    return tuple(W)


def literal_capped_barrier(h):
    assert h>=4
    W=[0]*(2*h-1); W[1]=4; W[h-1]=5*3**(h-2)-2*h
    W[h:]=[2]*(h-1)
    assert W[h-1]&1
    assert 1<=W[h-1]<=3**h-(1<<h)
    H=[1]
    for j,w in enumerate(W,1):
        H=expand(H)
        if j==2: H[2]-=1
        elif j==h:
            assert H[1]==h
            H=[0,h]+[0]*(h-1)
        elif j>h: H[1]-=1
    assert high(H)==h and len(W)-high(H)==h-1
    assert mass(H)==scalar(W)[1][-1]
    return tuple(W)


def main():
    count=exact=improved=0
    for W in feasible_profiles(5):
        d,_=protected(W); a,_=protected(W,True);count+=1
        if a<d:improved+=1
        if count%100000==0: print('depth 5 census progress',count,flush=True)
    for W in feasible_profiles(4):
        d,_=protected(W); a,_=protected(W,True); o=exact_d(W);D,_=scalar(W)
        assert D<=o<=min(a,d);exact+=1
    print('depth5 profiles',count,'adaptive improved',improved,'depth4 exact marked comparisons',exact,flush=True)
    rng=Random(76076);improved=0
    for i in range(5000):
        W=random_profile(rng,rng.randrange(1,36)); d,_=protected(W);a,_=protected(W,True)
        improved+=a<d
        if len(W)<=8:assert exact_d(W)<=min(a,d)
    print('random 5000 profiles; adaptive improved',improved,flush=True)
    W=(0,1,10,26,4,4,4)
    print('seven-level barrier',W,'D,R',scalar(W),'optimal d',exact_d(W),'protected',protected(W)[0],protected(W,True)[0],flush=True)
    assert exact_d(W)==2 and scalar(W)[0]==0
    for h in range(4,81):
        W=literal_capped_barrier(h);D,_=scalar(W)
        assert D==h-(2*h).bit_length()+1
        d,_=protected(W);a,_=protected(W,True)
        assert min(d,a)>=h-1
        if h<=7: assert exact_d(W)==h-1
    print('literal-capped barriers h=4..80; proved d*=h-1; logarithmic gap floor(log2 h)',flush=True)
    reject_literal_small()

def reject_literal_small():
    from itertools import product
    from functools import lru_cache
    from atomic_gap_pressure76 import ud
    W=(0,1,10,26,4,4,4)
    @lru_cache(None)
    def choices(k,w):
        pool={a:[''.join(x) for x in product('ab',repeat=k) if x.count('a')==a] for a in range(1,k)}
        def go(a,left,sofar):
            if a==0:
                if left==0:yield tuple(sofar)
                return
            for m in range(min(left//(1<<a),len(pool[a]))+1):
                for ls in combinations(pool[a],m):yield from go(a-1,left-m*(1<<a),sofar+list(ls))
        return list(go(k-1,w,[]))
    states=[('bb',)]; counts=[]
    for k in range(3,8):
        states=[C+v for C in states for v in choices(k,W[k-1]) if ud(C+v)]
        counts.append(len(states))
        if not states:break
    assert counts==[9,14,0],counts
    print('small barrier: exhaustive UD mixed literal heads by depth 3,4,5:',counts,flush=True)


if __name__=='__main__':main()
