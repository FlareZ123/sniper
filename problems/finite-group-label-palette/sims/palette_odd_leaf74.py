"""Exact one-direction leaf interpolation, for one connected complementary group.
No bound on actual degrees: group capacities are truncated at 3 and a modulo 8.
Direct bundle words are exhausted by finite monoid closure.
"""
from collections import deque, Counter

def mask(pts):
    return sum(1 << (8*a+b) for a,b in set((a%8,b%8) for a,b in pts))
def points(m):
    while m:
        x=(m&-m).bit_length()-1
        m &= m-1
        yield divmod(x,8)
def add(m,n):
    return mask((x+u,y+v) for x,y in points(m) for u,v in points(n))
def pairadd(a,b):
    return tuple(add(x,y) for x,y in zip(a,b))
def includes(m,x,y):
    return bool(m>>(8*(x%8)+y%8)&1)
P=mask([(1,1),(-1,-1)])
N=mask([(1,-1),(-1,1)])
F=mask([(-1,-1)])
gens=[(P,P),(N,N),(F,P),(P,F)]
# Direct-bundle mandatory genuine P; flags record every additional generator
# kind; count is capped at 4 to certify the necessary lower bound.
base=((P,P),0,1)
D={base};q=deque([base])
while q:
    st,fl,n=q.popleft()
    for i,g in enumerate(gens):
        nxt=(pairadd(st,g),fl|1<<i,min(4,n+1))
        if nxt not in D:
            D.add(nxt);q.append(nxt)
# b is 1 or 2, a+b is even >=4. For a>=6, at least one of the
# unsafe capacities a-d0,a-d1 is >=3; capacities >=3 have all
# residues modulo 4. Every capped pair is realized at the congruent
# a0 in [6,13], because its two capacities can sum to >=a0.
G=set()
for a in range(2,14):
    b=2 if a%2==0 else 1
    for k in range(2):
        for d0 in range(a+1):
            for d1 in range(a-d0+1):
                g=tuple(mask((2*i-a,2*j-b) for i in range(a-d+1)
                     for j in range(b+1) if (i+j)%2==k) for d in (d0,d1))
                G.add((g,b))
loops=[mask([(0,0)]),mask([(2,0),(6,0)]),mask([(0,0),(4,0)])]
print('direct closure',len(D),'group profiles',len(G))
ct=Counter();eligible=0;bad=0
for g,b in G:
    for d,fl,n in D:
        r,s=pairadd(g,d)
        for l,L in enumerate(loops):
            m,t=add(r,L),add(s,L)
            x,y=next(points(m))
            if x%2!=1 or y%2!=1 or (x+y)%4!=2:
                continue
            eligible+=1
            for same in (0,1):
                if not (includes(m,1,1+4*same) or includes(t,5,5-4*same)):
                    bad+=1
                    # Every failure is a singleton opposite boundary,
                    # at least four direct pairs, no positive center loop,
                    # and all extra direct pairs positive dangerous in one sector.
                    assert b==1 and fl in (4,8) and n==4 and l==0, (g,b,d,fl,n,l,same)
                    ct[b,fl,same]+=1
print('eligible',eligible,'localized failures',bad,'types',sorted(ct.items()))
