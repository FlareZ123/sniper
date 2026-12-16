"""Finite corroboration of the fan-center theorem (not used in proof)."""
from itertools import combinations
from math import comb
from collections import Counter

def bits(S):
    while S:
        b=S&-S; S^=b
        yield b.bit_length()-1

def cross(a,b):
    if set(a)&set(b): return False
    z=sorted([(x,0) for x in a]+[(x,1) for x in b])
    return all(z[i][1]!=z[i+1][1] for i in range(len(z)-1))

def unique(A,B,C):
    assert not A&B
    while A:
        for i in bits(B):
            m=C[i]&A
            if m and m&(m-1)==0:
                A^=m; B^=1<<i; break
        else: return False
    assert B==0
    return True

def verify(n,d):
    if n==2*d+1: return (1,1,0,0)
    F=[a for a in combinations(range(n),d+1)
       if min([a[i+1]-a[i] for i in range(d)]+[n+a[0]-a[-1]])>=2]
    I={a:i for i,a in enumerate(F)}
    C=[sum(1<<j for j,b in enumerate(F) if cross(a,b)) for a in F]
    shift=[[1<<I[tuple(sorted((x+s)%n for x in a))] for a in F] for s in (1,-1)]
    g=[sum(z>2 for z in [a[i+1]-a[i] for i in range(d)]+[n+a[0]-a[-1]]) for a in F]
    fans={sum(1<<i for i,a in enumerate(F) if v in a) for v in range(n)}
    k=comb(n-d-2,d); assert all(A.bit_count()==k for A in fans)
    mask=(1<<len(F))-1
    states=[next(iter(fans))]; seen=set(states)
    for A in states:
        for i in bits(mask^A):
            m=C[i]&A
            if m and m&(m-1)==0:
                B=A^m^(1<<i)
                if B not in seen: seen.add(B); states.append(B)
    counts=Counter()
    for A in states:
        assert A.bit_count()==k
        B=sum(shift[0][i] for i in bits(A)); assert B in seen and not A&B
        if A in fans:
            assert unique(A,B,C); counts['fan']+=1; continue
        if not unique(A,B,C): counts['shift']+=1; continue
        for s in shift:
            for a in bits(A):
                if g[a]<2 or C[s[a].bit_length()-1]&A!=1<<a: continue
                T1=A^(1<<a)^s[a]; assert T1 in seen
                B=sum(s[i] for i in bits(T1)); assert B in seen and not A&B
                assert not unique(A,B,C)
                counts['shift-one-flip']+=1; break
            else: continue
            break
        else: raise AssertionError(('nonfan without local witness',n,d,[F[i] for i in bits(A)]))
    assert sum(counts.values())==len(states)
    return (len(states),counts['fan'],counts['shift'],counts['shift-one-flip'])
if __name__=='__main__':
    for n,d in [(5,1),(6,1),(7,1),(8,1),(9,1),(6,2),(7,2),(8,2),(9,2),(10,2),(11,2),(8,3),(9,3),(10,3),(11,3),(12,3),(12,4),(13,4)]:
        print(n,d,*verify(n,d),flush=True)
