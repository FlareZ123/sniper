import itertools as it
import random
from collections import defaultdict
import math

rng = random.Random(20261130)

def sample(k, q=4):
    z=1<<k; types=[b for b in range(z) for _ in range(q)];t=len(types)
    x=[[0]*t for _ in range(t)]
    for b in range(z):
        for c in range(b,z):
            es=[(i,j) for i in range(t) for j in range(i+1,t) if sorted([types[i],types[j]])==[b,c]]
            assert len(es)%2==0
            plus=set(rng.sample(es,len(es)//2))
            for i,j in es:x[i][j]=x[j][i]=1 if (i,j) in plus else -1
    return types,x

def class_sums(types,x):
    a=defaultdict(int);w=defaultdict(int);tri=defaultdict(int)
    for i,j in it.permutations(range(len(types)),2): a[types[i],types[j]]+=x[i][j]
    for i,j,l in it.permutations(range(len(types)),3):
        key=types[i],types[j],types[l]
        w[key]+=x[i][j]*x[i][l];tri[key]+=x[i][j]*x[i][l]*x[j][l]
    assert all(v==0 for v in a.values())
    return w,tri

def check_exact(types,x,w,tri):
    t=len(types); groups=[[i for i in range(t) if types[i]==b] for b in sorted(set(types))]
    if len(groups)>2:return 0
    maps=[]
    for p in it.product(*(it.permutations(g) for g in groups)):
        maps.append(dict(zip(it.chain.from_iterable(groups),it.chain.from_iterable(p))))
    cases=0
    for i,j,l in it.permutations(range(t),3):
        ww=sum(x[m[i]][m[j]]*x[m[i]][m[l]] for m in maps)
        tt=sum(x[m[i]][m[j]]*x[m[i]][m[l]]*x[m[j]][m[l]] for m in maps)
        bs=types[i],types[j],types[l]
        f=1
        for b,g in enumerate(groups):f*=math.factorial(len(g)-bs.count(b))
        assert ww==w[bs]*f and tt==tri[bs]*f
        cases+=2
    return cases

def walsh(b,s):return (-1)**((b&s).bit_count())

def tensor_check(k,arr):
    z=1<<k;triples=list(it.product(range(z),repeat=3))
    # K(B,C,D)=z^3 A(B,C,D); Fourier coefficient is sum A times Walsh.
    coef={s:sum(arr[b]*walsh(b[0],s[0])*walsh(b[1],s[1])*walsh(b[2],s[2]) for b in triples) for s in triples}
    for b in triples:
        v=sum(coef[s]*walsh(b[0],s[0])*walsh(b[1],s[1])*walsh(b[2],s[2]) for s in triples)
        assert v==z**3*arr[b]
    return len(triples)

cases=0
for k in (1,2):
    for _ in range(5):
        types,x=sample(k);w,tri=class_sums(types,x)
        cases+=check_exact(types,x,w,tri)
        cases+=tensor_check(k,w)+tensor_check(k,tri)
        z=1<<k;q=len(types)//z
        for b,c,d in it.product(range(z),repeat=3):
            v=0
            for i in range(len(types)):
                if types[i]!=b:continue
                dc=sum(x[i][j] for j in range(len(types)) if types[j]==c)
                dd=sum(x[i][j] for j in range(len(types)) if types[j]==d)
                v+=dc*dd
            if c==d:v-=q*(q-int(b==c))
            assert v==w[b,c,d]
            cases+=1
print(f'passed {cases} exact coefficient, tensor, and signed-degree identities')
