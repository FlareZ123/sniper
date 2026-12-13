from compressed_bearing93 import *
import random
rng=random.Random(931213)
# Connected atlas-like random weighted kernels, including loops/parallel segments.
counts=Counter();saved=[]
def check(n,E):
    try:U=literal_deck(n,E)
    except NotGeodetic:U=None
    try:V=deck(n,E)
    except NotGeodetic:V=None
    assert (U is None)==(V is None),(n,E,U,V)
    if U is not None:
        assert expand_families(V)==U,(n,E,expand_families(V),U)
        saved.append((n,E,U,V));counts['geodetic']+=1
    else:counts['nongedetic']+=1
    counts['total']+=1
for n in range(1,8):
    for i in range(150):
        E=[(rng.randrange(v),v,rng.randrange(1,9)) for v in range(1,n)]
        for _ in range(rng.randrange(0,5)):
            u=rng.randrange(n);v=rng.randrange(n);l=rng.randrange(3 if u==v else 2,9);E.append((u,v,l))
        check(n,E)
for i in range(1000):
    a,b=rng.choice(saved),rng.choice(saved)
    z=sum((a[2][k]-b[2][k])**2 for k in a[2].keys()|b[2].keys())
    assert difference_square(a[3],b[3])==z
print('PASS random kernels',dict(counts),'pair norm comparisons',1000,flush=True)
# Rank-two split / concentrated compressed four-leaf families, 100-digit lengths.
def pair(h,k,a,b,d):
    A=[(0,0,2*h+1),(1,1,2*k+1),(0,4,a),(1,2,b),(2,4,d),(2,6,a),(3,6,h),(4,8,b),(5,8,k),(6,7,h),(8,9,k)]
    B=[(0,0,2*h+1),(1,1,2*k+1),(0,2,a),(1,2,b),(2,6,d),(3,4,h),(4,5,h),(4,6,a),(6,8,b),(7,8,k),(8,9,k)]
    return A,B
for i in range(25):
    h,k,a,b,d=(rng.randrange(1,10**100) for _ in range(5));A,B=pair(h,k,a,b,d)
    D=deck(10,A);F=deck(10,B);assert difference_square(D,F)==0
    assert sum(P.size() for P in D)==4*(h+k)+2*(a+b)+d+1
print('PASS 25 100-digit-length split/concentrated families',len(D),len(F),'families',flush=True)
