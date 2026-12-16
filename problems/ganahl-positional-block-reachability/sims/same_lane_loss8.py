#!/usr/bin/env python3
"""Exact loss-parameterized same-lane decision and literal certificate replay.

Standalone Python 3, no dependencies. Run as script for deterministic checks.
Digits are low-to-high and nonzero. See same-lane-length-loss-agent8.md.
"""
from bisect import bisect_left, bisect_right
from itertools import product
import random


def equal_length(K, w, v, witness=False):
    """Right-to-left carry normal form. Return bool, or a list of move indices/None."""
    if len(w) != len(v):
        return None if witness else False
    a = list(w)
    moves = []
    for i in range(len(a)-1, 0, -1):
        if a[i] == v[i]:
            continue
        if v[i] != 1 or a[i-1]+a[i] <= K:
            return None if witness else False
        a[i-1] += a[i]-K
        a[i] = 1
        moves.append(i-1)
    if tuple(a) != tuple(v):
        return None if witness else False
    return moves if witness else True


def loss_dp(K, w, v, witness=False, rows=False):
    """Deterministic O((L+J*(L-J+1))*log(L+2)) arithmetic/comparison operations.

    Return bool, or a list of literal adjacent-pair move indices/None.
    rows=True returns loss-indexed row maxima instead (for diagnostics only).
    """
    assert K >= 2 and all(0<a<K for a in w) and all(0<t<K for t in v)
    L, J = len(w), len(v)
    e, D = L-J, K-1
    if e < 0:
        return None if witness else False
    if J == 0:
        return ([] if L == 0 else None) if witness else L == 0
    # The direct equal-length normal form avoids even the log factor.
    if e == 0 and not rows:
        return equal_length(K,w,v,witness)
    S = [0]
    for a in w:
        S.append(S[-1]+a)
    T = [0]
    for t in v:
        T.append(T[-1]+t)
    if not rows and (S[-1] < T[-1] or (S[-1]-T[-1]) % D):
        return None if witness else False
    U = [s-j for j,s in enumerate(S)]
    V = [K*j-s for j,s in enumerate(S)]
    # Sorted (residue, index) pairs give deterministic binary-search queries.
    keys = sorted((u%D,j) for j,u in enumerate(U))
    def first(r, lo):
        a = bisect_left(keys,(r,lo))
        return keys[a][1] if a < len(keys) and keys[a][0] == r else -1
    def last(r, hi):
        a = bisect_right(keys,(r,hi))-1
        return keys[a][1] if a >= 0 and keys[a][0] == r else -1
    M = [-1]*(e+1)
    M[0] = 0
    history = [M[:]] if rows else None
    choices = [] if witness else None
    for i,t in enumerate(v):
        Q = [-1]*(e+1)
        selection = [None]*(e+1) if witness else None
        # Cost minima among reachable predecessor losses a <= d.
        cost = None
        owner = None
        # Partial predecessor a <= d-t+1, in residue a=(d-t+1) mod D.
        # Never allocate storage proportional to a large numerical base K.
        part = [-1]*min(D,e+1)
        part_owner = [-1]*len(part) if witness else None
        for d in range(e+1):
            lo = i+1+d
            if M[d] >= 0:
                ja = first((T[i]-i-d)%D, i+d)
                assert 0 <= ja <= M[d]
                c = d+U[ja]
                if cost is None or c < cost:
                    cost,owner = c,(d,ja)
            a = d-t+1
            if a >= 0:
                r = a%D
                if M[a] > part[r]:
                    part[r] = M[a]
                    if witness: part_owner[r] = a
                if part[r] >= lo:
                    Q[d] = part[r]
                    if witness: selection[d] = ('P',part_owner[r],None)
            if cost is not None:
                bound = K*lo-t-i-cost
                hi = bisect_right(V,bound)-1
                k = last((T[i+1]-i-1-d)%D,hi)
                if k >= lo and k > Q[d]:
                    Q[d] = k
                    if witness: selection[d] = ('F',*owner)
        M=Q
        if rows: history.append(M[:])
        if witness: choices.append(selection)
    if rows: return history
    if M[e] != L: return None if witness else False
    if not witness: return True
    # Each stored choice supports every earlier index in the same residue,
    # not only the row maximum. A relaxed full step with j>k is a partial
    # step from the truncated predecessor (k,q+t), by the truncation lemma.
    k,d=L,e
    cert=[]
    for i in reversed(range(J)):
        t=v[i]
        q=k-i-1-d
        typ,a,j=choices[i][d]
        assert q>=0
        if typ=='P':
            j=k
            p=j-i-a
            g=(p-q-t)//D
            assert p==q+t+D*g and g>=0
            cert.append((j,p,k,q,'P',g))
        elif j>k:
            j=k
            p=q+t
            a=j-i-p
            assert 0<=a<=d
            cert.append((j,p,k,q,'P',0))
        else:
            p=j-i-a
            h=(p+S[k]-S[j]-t-K*q)//D
            assert p>=0 and h>=0 and p+S[k]-S[j]==t+K*q+D*h
            cert.append((j,p,k,q,'F',h))
        k,d=j,a
    assert (k,d)==(0,0)
    cert.reverse()
    return realize(K,w,v,cert)


def realize(K,w,v,cert):
    """Realize the compressed certificate by legal adjacent pair rewrites."""
    a=list(w); moves=[]
    def move(z):
        s=a[z]+a[z+1]
        a[z:z+2] = [s] if s<K else [1] if s==K else [s-K,1]
        moves.append(z)
    for i,(j,p,k,q,typ,h) in enumerate(cert):
        # Prefix of residual being collapsed; P uses f=0 and leaves p-u ones.
        if typ=='P':
            C=p-q; f=0
        else:
            C=p+k-j; f=q
        assert C>=1
        active=C
        # Inductive collapse of the rightmost active pair; emitted ones
        # stay just after the active region, so no move touches them.
        while active>1:
            z=i+active-2
            s=a[z]+a[z+1]
            if s<K:
                move(z); active-=1
            elif f:
                move(z); active-=2 if s==K else 1; f-=1
            else:
                move(z)
                if s>K: move(z)
                active-=1; h-=1
        assert f==h==0 and a[i]==v[i]
        assert a[i+1:]==[1]*q+list(w[k:])
    assert tuple(a)==tuple(v)
    assert len(moves)<=max(0,2*len(w)-2)
    return moves


def replay(K,w,moves):
    a=list(w)
    for z in moves:
        assert 0<=z<len(a)-1
        s=a[z]+a[z+1]
        a[z:z+2]=[s] if s<K else [1] if s==K else [s-K,1]
    return tuple(a)


def old_frontier(K,w,v):
    """Previous O(LJ) decision algorithm; comparator, not a proof premise."""
    L,J=len(w),len(v); D=K-1
    if J>L:return False
    S=[0]
    for a in w:S.append(S[-1]+a)
    P=[-1]*(L+1);P[0]=0;T=0
    for t in v:
        T+=t;Z=None;Q=[-1]*(L+1)
        for k in range(L+1):
            if P[k]>=0:
                z=P[k]-S[k]
                Z=z if Z is None else max(Z,z)
                if P[k]>=t:Q[k]=P[k]-t
            if Z is not None:
                A=Z+S[k]
                if A>=t:
                    U=(A-t)//K;r=(S[k]-T)%D
                    if U>=r:Q[k]=max(Q[k],U-(U-r)%D)
        P=Q
    return P[L]>=0 and (S[L]-T)%D==0


def explicit_rows(K,w,v):
    """Exact uncompressed certificate layers, used only for new lemma tests."""
    D=K-1;L=len(w);S=[0]
    for a in w:S.append(S[-1]+a)
    states={(0,0)};T=0
    yield states,S,T
    for t in v:
        T+=t;out=set()
        for j,p in states:
            for q in range(p-t,-1,-D):out.add((j,q))
            for k in range(j,L+1):
                A=p+S[k]-S[j]-t
                for q in range(A//K+1):
                    if (A-K*q)%D==0:out.add((k,q))
        states=out
        yield states,S,T


def test():
    rng=random.Random(0xA8D18)
    layer_cases=truncations=pairs=witnesses=moves=equal=0
    # Exhaustive short targets and sources; directly compare loss-indexed
    # rows and the stronger downward-left property, not merely acceptance.
    for K,limit in [(2,9),(3,6),(4,4),(5,3),(6,3)]:
        D=K-1
        for L in range(1,limit+1):
            for w in product(range(1,K),repeat=L):
                for J in range(1,L+1):
                    for v in product(range(1,K),repeat=J):
                        rows=loss_dp(K,w,v,rows=True)
                        e=L-J
                        for i,(states,S,T) in enumerate(explicit_rows(K,w,v)):
                            layer_cases+=1
                            mx=[-1]*(e+1)
                            for j,p in states:
                                d=j-i-p
                                assert d>=0
                                if d<=e:mx[d]=max(mx[d],j)
                                for k in range(j-p,j+1):
                                    # Test all possible smaller q in the
                                    # allowed residue, including same j.
                                    for q in range((S[k]-T)%D,p-j+k+1,D):
                                        truncations+=1
                                        assert (k,q) in states
                            assert mx==rows[i],(K,w,v,i,mx,rows[i])
                        actual=(L,0) in states
                        assert loss_dp(K,w,v)==actual
                        ws=loss_dp(K,w,v,witness=True)
                        assert (ws is not None)==actual
                        if actual:
                            assert replay(K,w,ws)==v
                            witnesses+=1;moves+=len(ws)
                        pairs+=1
                        if L==J:equal+=1
    # Near-equal longer positive paths generated by literal moves. Include
    # adversarial high digits and enormous K; independently compare the
    # old frontier for negative and positive instances of the new method.
    for K in [2,3,4,5,8,17,100,10**40+7]:
        for z in range(250):
            L=rng.randrange(1,100)
            w=tuple(K-1 if rng.random()<.45 else rng.randrange(1,K) for _ in range(L))
            a=list(w); budget=rng.randrange(min(9,L))
            # Keep length deficit small. Skip proposed length-decreasing
            # moves after the randomly selected budget has been exhausted.
            for _ in range(3*L):
                if len(a)<2:break
                k=rng.randrange(len(a)-1);s=a[k]+a[k+1]
                if s<=K and L-len(a)>=budget:continue
                a[k:k+2]=[s] if s<K else [1] if s==K else [s-K,1]
            v=tuple(a)
            assert loss_dp(K,w,v)
            ws=loss_dp(K,w,v,witness=True)
            assert ws is not None and replay(K,w,ws)==v
            assert old_frontier(K,w,v)
            pairs+=1;witnesses+=1;moves+=len(ws)
            # Arbitrary reorderings preserve length and digit sum, so the
            # comparison is not merely testing the obvious congruence gate.
            b=list(v);rng.shuffle(b);b=tuple(b)
            expected=old_frontier(K,w,b)
            assert loss_dp(K,w,b)==expected
            ws=loss_dp(K,w,b,witness=True)
            assert (ws is not None)==expected
            if expected:
                assert replay(K,w,ws)==b
                witnesses+=1;moves+=len(ws)
            pairs+=1
            if L==len(v):equal+=2
    # Strong truncation stress cases: large carry runs and random target
    # prefixes at small K, plus a few large K cases.
    for K in [3,5,11,101]:
        for _ in range(100):
            L=rng.randrange(5,24)
            w=[K-1 if rng.random()<.75 else rng.randrange(1,K) for _ in range(L)]
            v=[1 if rng.random()<.65 else rng.randrange(1,K) for _ in range(rng.randrange(1,L+1))]
            rows=loss_dp(K,w,v,rows=True);D=K-1;e=L-len(v)
            for i,(states,S,T) in enumerate(explicit_rows(K,w,v)):
                mx=[-1]*(e+1);layer_cases+=1
                for j,p in states:
                    d=j-i-p
                    if d<=e:mx[d]=max(mx[d],j)
                    for k in range(j-p,j+1):
                        for q in range((S[k]-T)%D,p-j+k+1,D):
                            truncations+=1;assert (k,q) in states
                assert mx==rows[i]
    print(f'PASS pairs={pairs} equal_length={equal} layer_cases={layer_cases} truncations={truncations} witnesses={witnesses} literal_moves={moves}')


if __name__=='__main__':test()
