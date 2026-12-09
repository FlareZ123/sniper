#!/usr/bin/env python3
"""Exact arithmetic and literal small-field witnesses for the rank-three counting theorem."""
from collections import Counter
from functools import lru_cache
from itertools import combinations


def pg(q,d): return (q**d-1)//(q-1)


def count_bounds():
    n=0
    for q in range(2,21):
        for k in range(1,101):
            d=k+(3 if q==2 else 2)
            cap=min(d-1,k+1)
            pairs=[(t,s) for t in range(1,cap+1) for s in range(1,cap+1) if t+s<=d+1]
            cmax=max(pg(q,t)+pg(q,s)-1 for t,s in pairs)
            I=pg(q,d)-cmax
            upper=pg(q,k)*q*(q+1)
            assert I*(q-1)>=upper
            if I*(q-1)==upper:
                assert all(t>=2 and s>=2 for t,s in pairs if pg(q,t)+pg(q,s)-1==cmax)
                assert I*(q-1)>(pg(q,k)-1)*q*(q+1)
            n+=1
    print(f'{n} counting-threshold arithmetic cases PASS')


def span_binary(vecs):
    s={0}
    for x in vecs: s|={x^y for y in s}
    return frozenset(s)


def reduce_binary(x,R): return min(x^t for t in R)


def pure(r,a,b): return sum(b<<(r*i) for i in range(r) if a>>i&1)


def binary_rank(x,r):
    rows=[(x>>(r*i))&((1<<r)-1) for i in range(r)]
    return len(span_binary(rows)).bit_length()-1


def pure_subspaces(r,R):
    mp={reduce_binary(pure(r,a,b),R):(a,b) for a in range(1,1<<r) for b in range(1,1<<r)}
    assert len(mp)==((1<<r)-1)**2 and 0 not in mp
    S=set(mp)|{0}; layers={frozenset({0})}; mixed=Counter(); sizes=[]
    while layers:
        d=len(next(iter(layers))).bit_length()-1
        sizes.append(len(layers))
        nxt=set()
        for U in layers:
            pairs=[mp[x] for x in U if x]
            if pairs and len({a for a,b in pairs})>1 and len({b for a,b in pairs})>1:
                mixed[d]+=1
            for a in S-U:
                V={a^x for x in U}
                if V<=S: nxt.add(U|V)
        layers=nxt
    return mixed,sizes


class Field:
    def __init__(self,q,mod):
        self.q=q;self.mod=tuple(mod);self.n=len(mod);self.N=q**self.n
        self.ds=[tuple(x//q**i%q for i in range(self.n)) for x in range(self.N)]
    def enc(self,a):return sum(x*self.q**i for i,x in enumerate(a))
    @lru_cache(None)
    def add(self,a,b):return self.enc((x+y)%self.q for x,y in zip(self.ds[a],self.ds[b]))
    @lru_cache(None)
    def mul(self,a,b):
        q=self.q;n=self.n;c=[0]*(2*n-1)
        for i,x in enumerate(self.ds[a]):
            if x:
                for j,y in enumerate(self.ds[b]):c[i+j]=(c[i+j]+x*y)%q
        for k in range(2*n-2,n-1,-1):
            if c[k]:
                for i,x in enumerate(self.mod):c[k-n+i]=(c[k-n+i]-c[k]*x)%q
        return self.enc(c[:n])
    @lru_cache(None)
    def pow(self,a,k):
        y=1
        while k:
            if k&1:y=self.mul(y,a)
            a=self.mul(a,a);k//=2
        return y
    @lru_cache(None)
    def trace(self,a,n):
        y=0
        for _ in range(n):y=self.add(y,a);a=self.pow(a,self.q)
        assert y<self.q
        return y
    def basis(self,S):
        U={0};bs=[]
        for a in sorted(S):
            if a not in U:
                bs.append(a);U={self.add(x,self.mul(c,a)) for x in U for c in range(self.q)}
        assert S<=U
        return bs


def mr_code_test():
    E=Field(2,[1,1,0])
    matrices=[]
    for a in range(1,8):
        cols=[E.mul(a,1<<i) for i in range(3)]
        matrices.append(sum(((cols[j]>>i)&1)<<(3*i+j) for i in range(3) for j in range(3)))
    codes={span_binary(bs) for j in range(4) for bs in combinations(matrices,j)}
    totals=Counter();maxdim=Counter();tested=0
    for R in codes:
        k=len(R).bit_length()-1
        assert all(binary_rank(t,3)==3 for t in R if t)
        mixed,sizes=pure_subspaces(3,R)
        assert all(d<=k+2 for d in mixed)
        if k<=1:assert all(d<=2 for d in mixed)
        totals[k]+=sum(mixed.values());maxdim[k]=max(maxdim[k],max(mixed,default=0));tested+=1
    print(f'{tested} binary 3x3 constant-rank kernel subspaces: mixed-space counts {dict(sorted(totals.items()))}, maxima {dict(sorted(maxdim.items()))} PASS')


def fano_test():
    # The binary [7,4,3] Hamming code on the diagonal has thin pairwise
    # rank-three support intersections but creates a full mixed projective plane.
    diag=lambda mask:sum(1<<(8*i) for i in range(7) if mask>>i&1)
    def syndrome(mask):
        s=0
        for i in range(7):
            if mask>>i&1:s^=i+1
        return s
    R={diag(mask) for mask in range(128) if syndrome(mask)==0}
    assert len(R)==16 and min(binary_rank(t,7) for t in R if t)==3
    rank3=[t for t in R if binary_rank(t,7)==3]
    assert len(rank3)==7 and all(binary_rank(a&b,7)==1 for a,b in combinations(rank3,2))
    points={reduce_binary(diag(1<<i),R) for i in range(7)}
    assert len(points)==7 and 0 not in points and span_binary(points)==points|{0}
    print('Hamming-diagonal thin-intersection example: seven mixed rank-three lines form a full binary plane PASS')


def field_counterexample(q,mod):
    K=Field(q,mod);r=3;N=K.N
    E={a for a in range(N) if K.pow(a,q**r)==a};assert len(E)==q**r
    alpha=next(a for a in range(N) if a not in E and K.add(a,K.pow(a,q**r))!=0)
    eb=K.basis(E);assert len(eb)==r
    kb=[q**i for i in range(K.n)]
    trace_dual={tuple(K.trace(K.mul(w,x),K.n) for x in kb):w for w in range(N)}
    assert len(trace_dual)==N
    inv={a:K.pow(a,N-2) for a in range(1,N)}
    assert all(K.mul(a,inv[a])==1 for a in inv)
    maps=[];cones=[];hist=[]
    def weights(f):
        w=Counter(K.mul(x,inv[y]) for x,y in enumerate(f) if y)
        assert all((c+1) in {q**i for i in range(1,r+1)} for c in w.values())
        return w
    for s in (1,2):
        z=lambda x:K.add(x,K.mul(alpha,K.pow(x,q**s)))
        B={z(x) for x in E};assert len(B)==q**r
        cone={K.mul(y,b) for y in E-{0} for b in B-{0}}
        assert len(cone)==pg(q,r)**2*(q-1) and len(K.basis(cone|{0}))==2*r
        cones.append(cone)
        vals={tuple(K.trace(K.mul(y,x),r) for x in eb):y for y in E}
        f=tuple(vals[tuple(K.trace(K.mul(w,z(x)),K.n) for x in eb)] for w in range(N))
        adj=tuple(trace_dual[tuple(K.trace(K.mul(w,f[x]),K.n) for x in kb)] for w in range(N))
        assert set(f)==E and set(adj)==B
        maps.extend([f,adj]);hist.extend([weights(f),weights(adj)])
    assert cones[0]==cones[1] and all(h==hist[0] for h in hist)
    for f,g in combinations(maps,2):
        assert not any(all(K.mul(c,f[K.mul(inv[c],x)])==g[x] for x in kb) for c in range(1,N))
    counts=Counter(hist[0].values());counts[0]=N-len(hist[0]);byweight={i:counts[q**i-1] for i in range(r+1)}
    print(f'q={q} n=6 r=3 literal subfield obstruction: cone={len(cones[0])}, k=3, four inequivalent scalar classes with identical weights {byweight} PASS')


if __name__=='__main__':
    count_bounds();mr_code_test();fano_test()
    field_counterexample(2,[1,1,0,0,0,0])
    field_counterexample(3,[2,1,0,0,0,0])
