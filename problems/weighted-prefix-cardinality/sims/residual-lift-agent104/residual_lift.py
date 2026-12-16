from itertools import product, combinations
from collections import Counter
from math import comb
from random import Random


def prefmin(S):
    return {s for s in S if not any(s[:i] in S for i in range(len(s)))}


def diffs(C):
    return {w[i:] for w in C for i in range(1,len(w)) if w[:i] in C}


def sp(C):
    R = diffs(C)
    Q = list(R)
    while Q:
        r = Q.pop()
        for c in C:
            if r == c: return None
            z = r[len(c):] if r.startswith(c) else c[len(r):] if c.startswith(r) else None
            if z and z not in R:
                R.add(z); Q.append(z)
    return R


def typepoly(S):
    return Counter((w.count('a'),w.count('b')) for w in S)


def stock(F,K):
    out = {}
    for k in range(K+1):
        for a in range(k+1):
            b = k-a
            out[a,b] = (1 if k==0 else out.get((a-1,b),0)+out.get((a,b-1),0))-F[a,b]
    return out


def compressed(C):
    P,T = prefmin(C),prefmin(diffs(C))
    prefixes = {w[:i] for w in C for i in range(1,len(w)+1)}
    pending = list(P); seen=set(); N=set(); holes=Counter()
    while pending:
        w=pending.pop()
        assert w not in seen; seen.add(w)
        opts = T if w in C else ('a','b')
        if w not in C: N.add(w)
        for t in opts:
            if w+t in prefixes: pending.append(w+t)
            else: holes[(w+t).count('a'),(w+t).count('b')]+=1
    assert C <= seen
    assert len(T) <= len(C)-len(P)
    if T: assert sum(map(len,P))+sum(map(len,T)) < sum(map(len,C))
    return P,T,N,holes


def verify(C):
    P,T,N,L=compressed(C)
    K=max(map(len,C))
    # Validate beyond the source degree, so hole terms beyond K are also checked.
    K*=2
    FC,FT,FP,FN=map(typepoly,(C,T,P,N))
    SC,SD,SL=stock(FC,K),stock(FP+FT,K),stock(-L,K)
    # Counter unary minus drops nonnegative inputs: use an explicit negative dict.
    SL=stock(Counter({x:-v for x,v in L.items()}),K)
    for a,b in SC:
        # SL includes the empty-word 1: subtract full stock to isolate L/(1-Z).
        rhs=SD[a,b]+FN[a,b]+SL[a,b]-comb(a+b,a)
        rhs+=sum(v*SC[a-i,b-j] for (i,j),v in FT.items() if i<=a and j<=b)
        assert SC[a,b]==rhs, (C,a,b,SC[a,b],rhs)
    goodD=all(v>=0 for v in SD.values())
    if goodD: assert min(SC.values())>=0
    terminal=all(not (p.startswith(t) or t.startswith(p)) for p in P for t in T)
    if terminal: assert goodD
    return P,T,goodD,terminal


def find_prefix(C):
    counts=typepoly(C); K=max(map(len,C)); chosen=[]
    def available(prefix,a,b):
        if any(prefix.startswith(w) for w in chosen): return 0
        A,B=a-prefix.count('a'),b-prefix.count('b')
        if min(A,B)<0: return 0
        ans=comb(A+B,A)
        for w in chosen:
            if w.startswith(prefix):
                i,j=a-w.count('a'),b-w.count('b')
                if min(i,j)>=0: ans-=comb(i+j,i)
        return ans
    for (a,b),m in sorted(counts.items(), key=lambda kv:(sum(kv[0]),kv[0])):
        for _ in range(m):
            assert available('',a,b)>0
            w=''
            while len(w)<a+b:
                w += 'a' if available(w+'a',a,b)>0 else 'b'
            assert available(w,a,b)==1
            chosen.append(w)
    assert typepoly(chosen)==counts and len(prefmin(set(chosen)))==len(C)
    return chosen


def is_power_family(R):
    if not R: return True
    w=min(R,key=len)
    return any(all(len(r)%d==0 and w[:d]*(len(r)//d)==r for r in R) for d in range(1,len(w)+1))


def main():
    rng=Random(1045596)
    U=[''.join(w) for k in range(1,5) for w in product('ab',repeat=k)]
    Csets=(set(C) for m in range(1,5) for C in combinations(U,m))
    N=0; terminalN=0; lifts=0; examples={}
    for C in Csets:
        R=sp(C)
        if R is None: continue
        P,T,good,terminal=verify(C)
        N+=1; terminalN+=terminal; lifts+=good
        if good:
            find_prefix(C)
        beyond=bool(R) and len(prefmin(R))<len(R) and not is_power_family(R)
        if beyond and good:
            key='terminal' if terminal else 'nonterminal'
            if key not in examples:
                examples[key]=(sorted(C),sorted(R),sorted(P),sorted(T),find_prefix(C))
    print('exhaustive UD',N,'terminal',terminalN,'lift',lifts,'examples',examples)
    U=[''.join(w) for k in range(1,9) for w in product('ab',repeat=k)]
    n=0
    for _ in range(3000):
        C=set(rng.sample(U,rng.randrange(1,14)))
        if sp(C) is None: continue
        P,T,good,terminal=verify(C); n+=1
        if good: find_prefix(C)
    print('seeded UD',n)

if __name__=='__main__': main()
