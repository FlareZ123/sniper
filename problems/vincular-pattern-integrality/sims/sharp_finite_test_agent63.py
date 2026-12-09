from itertools import combinations, permutations
from collections import Counter

def order(v):
    return tuple(sorted(range(len(v)),key=v.__getitem__))

def counts(w,D):
    out=Counter()
    for k in range(1,min(D,len(w))+1):
        for I in combinations(range(len(w)),k):
            p=order([w[i] for i in I])
            a=sum(1<<j for j in range(k-1) if I[j+1]==I[j]+1)
            b=a
            while True:
                out[k,p,b]+=1
                if b==0:break
                b=(b-1)&a
    return out

def diff(w,V,D):
    out=Counter()
    for m in range(1<<D):
        rem={i for j,i in enumerate(V) if not m>>j&1}
        sign=(-1)**len(rem)
        for k,c in counts(tuple(x for i,x in enumerate(w) if i not in rem),D).items():
            out[k]+=sign*c
    return {k:c for k,c in out.items() if c}

checks=0
for D in (1,2,3):
    for n in range(2*D-1, min(6,2*D+1)+1):
        Vs=[V for V in combinations(range(n),D) if all(b-a>=2 for a,b in zip(V,V[1:]))]
        for w in permutations(range(n)):
            for V in Vs:
                assert diff(w,V,D)=={(D,order([w[i] for i in V]),0):1}
                checks+=1
print('mixed-difference vector checks:', checks)
for D in range(2,9):
    for n in range(D,2*D):
        s=sum(1<<(sum(I[j+1]==I[j]+1 for j in range(D-1))) for I in combinations(range(n),D))
        assert s%2==int(n==2*D-1)
print('sharp half-integrality tests: D=2..8 PASS')
