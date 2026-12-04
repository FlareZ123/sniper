from itertools import product, combinations_with_replacement, permutations
from collections import Counter
C=(2,4,13,14,16,21,25,26,35,36,39,41,50,51,58,61,65,71,72,73,79,80,90,94,97,98,102,105,112,118,119,124,127,129,130,131,136,149,155,156,158,159,163,164,166,168,181,182,187,188,198,199,200,206,208,213,215,219,232,237,238,239,241,250,251,253)
assert len(C)==len(set(C))==66 and all(0<=c<256 for c in C)
# Coordinate fibers, not pairwise distance enumeration.
words=[tuple((v>>s)&3 for s in (6,4,2,0)) for v in range(256)]
lines=[Counter(w[:i]+w[i+1:] for w in [words[c] for c in C]) for i in range(4)]
occ=[sum(lines[i][w[:i]+w[i+1:]] for i in range(4))-3*(v in C) for v,w in enumerate(words)]
assert max(occ)==4 and min(occ)>=0 and sum(occ)==858
print('66-word witness PASS',sorted(Counter(occ).items()))

def layers(q,lam=3):
    n=q*q; cap=lam*q*q//(2*q-1)
    for t in range(cap+1):
        for c in combinations_with_replacement(range(n),t):
            v=[0]*n
            for i in c:v[i]+=1
            r=[sum(v[q*i:q*i+q]) for i in range(q)]; col=[sum(v[j::q]) for j in range(q)]
            if all(r[i//q]+col[i%q]-v[i]<=lam for i in range(n)):
                u=tuple(lam-r[i//q]-col[i%q]+2*v[i] for i in range(n))
                yield tuple(v),u,t

def canon(v,q):
    # Row and column permutation plus transposition are automorphisms.
    a=tuple(tuple(v[q*i+j] for j in range(q)) for i in range(q))
    p=list(permutations(range(q)))
    # Fix column permutation; sort rows lexicographically.
    return min(tuple(z for row in sorted(tuple(m[i][j] for j in b) for i in range(q)) for z in row) for m in (a,tuple(zip(*a))) for b in p)

def test(q):
    ls=list(layers(q));T=q*q+1
    highs={};skipped=0
    for v,u,t in ls:
        if t<=q:continue
        if sum(u)<T:skipped+=1;continue
        k=canon(v,q)
        if k not in highs: highs[k]=(v,u,t)
    print('q',q,'layer sizes',sorted(Counter(t for _,_,t in ls).items()),'high cap eliminated',skipped,'high orbits',len(highs))
    numF=0;counts=Counter(); details=[]
    for v,u,t in highs.values():
        slack=sum(u)-T
        assert slack<=1
        fs=[u]
        if slack==1:
            fs.extend(tuple(a-(j==i) for j,a in enumerate(u)) for i in range(q*q) if u[i]>v[i])
        for F in fs:
            if not all(a>=b for a,b in zip(F,v)):continue
            numF+=1;rem=tuple(a-b for a,b in zip(F,v))
            # max layer assumption t >= each other layer mass.
            allowed=[w for w,U,s in ls if s<=t and all(a<=b for a,b in zip(w,rem)) and all(a<=b for a,b in zip(F,U))]
            allowed.sort();counts[len(allowed)]+=1
            S=set(allowed)
            if q==3:
                ok=any(tuple(a-b for a,b in zip(rem,w)) in S for w in allowed)
            else:
                ok=False
                for i,w in enumerate(allowed):
                    for z in allowed[i:]:
                        rest=tuple(a-b-c for a,b,c in zip(rem,w,z))
                        if rest in S:ok=True;break
                    if ok:break
            assert not ok,(q,v,F,rem)
            details.append((t,sum(F),len(allowed)))
    print('q',q,'F cases',numF,'allowed histogram',sorted(counts.items()),'all excluded')
    print('high profiles',[(v,u,t) for v,u,t in highs.values()])
if __name__=='__main__':
    for q in (3,4):test(q)
