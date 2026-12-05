"""Polynomial central-interval construction for arbitrary antichain exceptions.
The numerical engine is independent of lattice representation. schedule(a)
uses the Antichain lifting interface of nci_weighted_exception_agent3.py.
Run this file for deterministic exact numerical tests (stdlib only).
"""
from random import Random
from itertools import combinations


def bits(s):
    while s:
        bit = s & -s
        yield bit.bit_length()-1
        s ^= bit


def weight(v, s):
    return sum(v[i] for i in bits(s))


def interval_mask(base, v, lo, hi):
    """Find a subset sum in [lo,hi], when all increments fit its width."""
    assert base <= hi and base + sum(v) >= lo
    assert all(0 <= z <= hi-lo for z in v)
    s = 0
    for i, z in enumerate(v):
        if base >= lo:
            break
        base += z
        s |= 1 << i
    assert lo <= base <= hi
    return s


def central_blocks(v, l, Q, L, base, s, t):
    """At most Hamming distance flips; each block ends centrally."""
    assert L <= base + weight(v,s) <= Q-L
    assert L <= base + weight(v,t) <= Q-L
    while s != t:
        R = base + weight(v,s)
        for i in bits(s^t):
            end = R + (-v[i] if s>>i&1 else v[i])
            if L <= end <= Q-L:
                block = (i,)
                break
        else:
            i = next(bits(s & ~t))
            j = next(bits(t & ~s))
            M = max(l[i], l[j])
            assert L <= R-v[i]+v[j] <= Q-L
            if R-v[i] >= M:
                block = (i,j)
            else:
                assert R+v[j] <= Q-M
                block = (j,i)
        for i in block:
            end = R + (-v[i] if s>>i&1 else v[i])
            assert l[i] <= min(R,end) <= max(R,end) <= Q-l[i]
            s ^= 1<<i
            R = end
        assert L <= R <= Q-L
        yield block


def bridge(K, C, alpha, beta, r, J):
    """Last coordinate is an atom; r = C + present atom-only weight.
    Return old/new transformed endpoint masks, old/new connector lists
    from endpoint to center, and case label. Assumes effective bridge and
    at least one max-margin exceptional direction in each layer.
    """
    n = len(alpha)-1
    assert n > 0 and len(beta)==n+1
    Q = K+C
    w = [a-b for a,b in zip(alpha,beta)]
    v = list(map(abs,w))
    l = list(map(min,zip(alpha,beta)))
    L = max(l[:n]); D = Q-2*L
    neg = sum(1<<i for i in range(n) if w[i]<0)
    base0 = r + sum(w[i] for i in bits(neg))
    base = [base0, base0+w[n]-weight(w,J)]
    forced = [neg&J, J^(neg&J)]
    low = int(w[n]<0); high = 1-low
    N = [i for i in range(n) if not(J>>i&1)]
    vn = [v[i] for i in N]
    p = base[low]+weight(v,forced[low])
    assert base[high]+weight(v,forced[high]) == p+v[n]
    S = sum(vn)
    def expand(s, layer):
        return forced[layer] | sum(1<<N[i] for i in bits(s))
    def pack(s0, s1, c0, c1, case):
        assert l[n] <= p+weight(vn,s0) <= Q-l[n]-v[n]
        assert s0==s1
        s = [None,None]; c = [None,None]
        s[low]=expand(s0,low); s[high]=expand(s1,high)
        c[low]=c0; c[high]=c1
        for layer in (0,1):
            state=s[layer]; R=base[layer]+weight(v,state)
            for i in c[layer]:
                end=R+(-v[i] if state>>i&1 else v[i])
                assert l[i] <= min(R,end) <= max(R,end) <= Q-l[i]
                state^=1<<i; R=end
            assert L <= R <= Q-L
        return s[0],s[1],c[0],c[1],case
    if l[n]>=L:
        z=interval_mask(p,vn,l[n],Q-l[n]-v[n])
        return pack(z,z,[],[],'wide')
    assert v[n] <= D
    def to_center(state,layer,add):
        R=base[layer]+weight(v,state)
        out=[]
        for i in bits(J & (~state if add else state)):
            if L <= R <= Q-L: break
            out.append(i); R+=v[i] if add else -v[i]
        assert L <= R <= Q-L
        return out
    if p+S<L:
        z=(1<<len(N))-1
        return pack(z,z,to_center(expand(z,low),low,True),
                    to_center(expand(z,high),high,True),'low')
    if p+v[n]>Q-L:
        z=0
        return pack(z,z,to_center(expand(z,low),low,False),
                    to_center(expand(z,high),high,False),'high')
    # Central vertices in the two constrained faces; cross in a central block.
    f=len(N); localv=vn+[v[n]]; locall=[l[i] for i in N]+[l[n]]
    start=interval_mask(p,vn,L,Q-L)
    target=interval_mask(p+v[n],vn,L,Q-L)|(1<<f)
    s=start
    for block in central_blocks(localv,locall,Q,L,p,start,target):
        if f in block:
            k=block.index(f)
            for i in block[:k]: s^=1<<i
            return pack(s,s,[N[i] for i in reversed(block[:k])],
                        [N[i] for i in block[k+1:]],'central')
        for i in block: s^=1<<i
    raise AssertionError('no bridge')


def schedule(a):
    """Construct full literal winning word using Agent3's lifting engine."""
    q,g=a.q,a.g
    A=set(bits(a.A)); Y=list(bits(a.Y)); n=len(Y)
    r=q.C; K=q.K; C=q.C; Q=K+C
    alpha=[q.I[y] for y in Y]; beta=[q.d[y]-1 for y in Y]
    w=[x-y for x,y in zip(alpha,beta)]; v=list(map(abs,w))
    l=list(map(min,zip(alpha,beta))); L=max(l,default=0)
    neg=sum(1<<i for i in range(n) if w[i]<0)
    shift=weight(w,neg); s=neg
    compressed=0
    def flip(i):
        nonlocal s,compressed
        a.set_y(Y[i],not bool((s^neg)>>i&1)); s^=1<<i; compressed+=1
    def connect(t):
        for block in central_blocks(v,l,Q,L,r+shift,s,t):
            for i in block: flip(i)
    while A:
        pos={x for x in A if q.w[x]>0}; minus={x for x in A if q.w[x]<0}
        zero=A-pos-minus
        x=min(zero or ((pos if r<=C else minus) if pos and minus else A))
        J=sum(1<<i for i,y in enumerate(Y) if g.up[x]>>y&1)
        if n:
            old,new,co,cn,_=bridge(K,C,alpha+[q.I[x]],beta+[q.d[x]-1],r,J)
            connect(old ^ sum(1<<i for i in co))
            for i in reversed(co): flip(i)
            assert s==old and not ((s^neg)&J)
            a.add_atom(x); s=new; r+=q.w[x]
            for i in cn: flip(i)
        else:
            a.add_atom(x); r+=q.w[x]
        assert q.W(g.state)==r-C+weight(w,s^neg)
        A.remove(x)
    connect(((1<<n)-1)^neg)
    a.finish()
    return len(g.word),compressed


def strong(K,C,alpha,beta,i,j):
    return (alpha[i]+alpha[j]<=K+min(beta[i],beta[j]) and
            beta[i]+beta[j]<=C+min(alpha[i],alpha[j]))


def test():
    rng=Random(431205); counts={}; large=0; cases=0; attempts=0
    while cases<30000 or large<100:
        attempts+=1
        K,C=rng.randrange(1,51),rng.randrange(1,51); Q=K+C
        n=rng.randrange(1,10) if cases<30000 else rng.randrange(20,101)
        alpha=[];beta=[]
        for _ in range(n):
            for _ in range(50):
                a,b=rng.randrange(K+1),rng.randrange(C+1)
                if a!=b and all(strong(K,C,alpha+[a],beta+[b],i,len(alpha)) for i in range(len(alpha))):
                    alpha.append(a);beta.append(b);break
            else: break
        if len(alpha)!=n:continue
        A,B=rng.randrange(K+1),rng.randrange(C+1)
        if any(not strong(K,C,alpha+[A],beta+[B],i,n) and not(alpha[i]<=A and beta[i]<=B) for i in range(n)):continue
        J=0
        for i in range(n):
            if alpha[i]<=A and beta[i]<=B and (not strong(K,C,alpha+[A],beta+[B],i,n) or rng.randrange(2)):
                J|=1<<i
        w=[a-b for a,b in zip(alpha,beta)];v=list(map(abs,w));l=list(map(min,zip(alpha,beta)));L=max(l);neg=sum(1<<i for i in range(n) if w[i]<0)
        m=l.index(L);delta=A-B-weight(w,J);shift=weight(w,neg)
        r=rng.randint(-sum(v)-abs(delta),Q+abs(delta))-shift
        p=r+shift+weight(v,neg&J); S=sum(v[i] for i in range(n) if not J>>i&1)
        if p>Q-A or p+S<B:continue
        # All directions represented is stronger than needed. Check maximum margin.
        if any(b>Q-L-v[m] or b+sum(v)-v[m]<L for b in (r+shift,r+shift+delta)):continue
        if n<10:
            assert any(B<=r+weight(w,s)<=Q-A for s in range(1<<n) if not s&J)
            assert all(any(L<=b+weight(v,s)<=Q-L-v[m] for s in range(1<<n) if not s>>m&1) for b in (r+shift,r+shift+delta))
        old,new,co,cn,case=bridge(K,C,alpha+[A],beta+[B],r,J)
        assert (old^neg)&J==0 and (new^neg)&J==J and (old^new)==J
        assert B<=r+weight(w,old^neg)<=Q-A
        for base,s,conn in ((r+shift,old,co),(r+shift+delta,new,cn)):
            t=s^sum(1<<i for i in conn)
            assert L<=base+weight(v,t)<=Q-L
            target=interval_mask(base,v,L,Q-L)
            blocks=list(central_blocks(v,l,Q,L,base,t,target))
            assert sum(map(len,blocks))==(t^target).bit_count()
        counts[case]=counts.get(case,0)+1;cases+=1;large+=n>=20
    print('PASS',cases,'bridge cases;',large,'large (20..100 exceptions);',counts,'attempts',attempts)

if __name__=='__main__':test()
