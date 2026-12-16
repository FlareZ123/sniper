#!/usr/bin/env python3
"""Exact variable-period hexagon count and partial-injection checks (stdlib only).
Run with optional --full to compare the live general automaton for length-two
periods of representative patterns. The algebraic proof is in the manuscript.
"""
from collections import Counter, deque
from itertools import combinations, product
import sys
P = tuple(combinations(range(3), 2))
DEAD = 3

def ring_maps(I, shift):
    O = tuple(v for v in range(6) if v not in I)
    ans = set()
    for bits in product(range(2), repeat=3):
        n = {}
        for i,v in enumerate(I):
            nbr = ((v-1)%6,(v+1)%6)[::(-1 if bits[i] else 1)]
            for k,u in zip((k for k,p in enumerate(P) if i in p),nbr):
                n[i,k] = u
        f = []
        for k,(i,j) in enumerate(P):
            x,y = n[i,k],n[j,k]
            if (I[i]-I[j])%6 in (1,5):
                if (x,y) != (I[j],I[i]): break
                f.append(DEAD)
            elif x in O and y in O and x != y:
                f.append(P.index(tuple(sorted(((O.index(x)+shift)%3,
                                               (O.index(y)+shift)%3)))))
            else: break
        else:
            live = [x for x in f if x != DEAD]
            assert len(live) == len(set(live))
            ans.add(tuple(f))
    assert ans
    return tuple(sorted(ans))

def compose(g,f):
    return tuple(DEAD if i == DEAD else g[i] for i in f)

def nilpotent(f):
    return compose(f,compose(f,f)) == (DEAD,)*3

def rank(f): return sum(i != DEAD for i in f)

def mat(f,k):
    if k==1:
        return tuple(tuple(int(f[i]==j) for i in range(3)) for j in range(3))
    return tuple(tuple(int((f[a],f[b])==(c,d))-int((f[a],f[b])==(d,c))
                       for a,b in P) for c,d in P)

def mm(A,B):
    return tuple(tuple(sum(A[j][k]*B[k][i] for k in range(3))
                       for i in range(3)) for j in range(3))

def trace(A): return sum(A[i][i] for i in range(3))

def msum(C,k):
    return tuple(tuple(sum(n*mat(f,k)[j][i] for f,n in C.items())
                       for i in range(3)) for j in range(3))

def subset_accept(word):
    q=deque([(0,7)]); seen={(0,7)}
    while q:
        i,S=q.popleft()
        for f in word[i]:
            T=sum(1<<f[j] for j in range(3) if S>>j&1 and f[j]!=DEAD)
            if not T: return True
            t=((i+1)%len(word),T)
            if t not in seen: seen.add(t);q.append(t)
    return False

def single_accept(word):
    n=len(word)
    # Reverse reachability to death, with all phase/pair vertices explicit.
    pre={ (i,j):[] for i in range(n) for j in range(3) }
    dead=set()
    for i,fs in enumerate(word):
        for j in range(3):
            for f in fs:
                x=f[j]
                if x==DEAD: dead.add((i,j))
                else: pre[((i+1)%n,x)].append((i,j))
    q=deque(dead)
    while q:
        for x in pre[q.popleft()]:
            if x not in dead: dead.add(x);q.append(x)
    return len(dead)==3*n

def main():
    alphabet=Counter(ring_maps(I,s) for I in combinations(range(6),3) for s in range(3))
    A=Counter({fs:n for fs,n in alphabet.items() if len(fs)>1})
    C=Counter({fs[0]:n for fs,n in alphabet.items() if len(fs)==1 and rank(fs[0])==1})
    M=Counter({fs[0]:n for fs,n in alphabet.items() if len(fs)==1 and rank(fs[0])==2})
    assert (sum(A.values()),sum(C.values()),sum(M.values()))==(6,18,36)
    for fs in A:
        assert all(rank(f)==3 for f in fs)
        assert all({f[i] for f in fs}=={0,1,2} for i in range(3))
    assert msum(C,1)==((1,4,1),)*3
    assert msum(M,1)==((7,10,7),)*3
    assert msum(C,2)==((0,0,0),)*3
    assert msum(M,2)==((-5,2,-5),(5,-2,5),(-5,2,-5))
    allmaps=[f for f in product(range(4),repeat=3)
             if len(set(i for i in f if i!=DEAD))==rank(f)]
    assert len(allmaps)==34
    for f in allmaps:
        if rank(f)<3:
            assert int(nilpotent(f))==1-trace(mat(f,1))+trace(mat(f,2))
        for g in allmaps:
            for k in (1,2): assert mat(compose(g,f),k)==mm(mat(g,k),mat(f,k))
    # All compressed period words through length 4; multiplicities preserve
    # all 60^p literal parameter words. Compare two independent reachability tests.
    literal=0; compressed=0
    for p in range(1,5):
        good=total=0
        for word in product(alphabet,repeat=p):
            n=1
            for fs in word:n*=alphabet[fs]
            a=subset_accept(word); b=single_accept(word)
            assert a==b
            good+=n*a; total+=n; compressed+=1
        assert total==60**p
        assert good==60**p-6**p-30**p+(-12)**p
        literal+=total
        print('period',p,'extendable',good,'total',total)
    # Independent deterministic-product DP for substantially larger periods.
    D=C+M; dist=Counter({(0,1,2):1})
    for p in range(1,31):
        out=Counter()
        for f,a in dist.items():
            for g,b in D.items():out[compose(g,f)]+=a*b
        dist=out
        assert sum(dist.values())==54**p
        assert sum(n for f,n in dist.items() if not nilpotent(f))==30**p-(-12)**p
    print('PASS:',compressed,'compressed words;',literal,'literal words; 30 DP orders; 1156 map products')
    if '--full' in sys.argv:
        from periodic_cdc import cap, ring, periodic_decide
        reps=[(0,2,4),(0,1,2),(0,1,3)]
        count=0
        for I,J in product(reps,repeat=2):
            for s,t in product(range(3),repeat=2):
                word=(ring_maps(I,s),ring_maps(J,t))
                ans,_=periodic_decide([cap(3,True,I)], [ring(3,I,J,True,s),ring(3,J,I,True,t)])
                assert ans==subset_accept(word),(I,J,s,t)
                count+=1
        print('PASS:',count,'general automaton variable-period regressions')

if __name__=='__main__':main()
