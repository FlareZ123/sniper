# Random exact feasibility stress test of generalized matching lemma.
# Group sizes >=3, binary/ unary constraints form a matching on occurrences.
from itertools import product
import random, sys
R=random.Random(492102)
L=(1,2,3)
patterns={n:[x for x in product(L,repeat=n) if not __import__('functools').reduce(int.__xor__,x,0)] for n in range(3,8)}

def feasible(sizes, fixed, unary, binary):
    groups=[];off=0
    for n in sizes:
        inds=range(off,off+n); off+=n
        arr=[]
        for p in patterns[n]:
            v=dict(zip(inds,p))
            if any(i in v and v[i]!=x for i,x in fixed.items()):continue
            if any(i in v and v[i]==x for i,x in unary.items()):continue
            if any(i in v and j in v and v[i]==v[j] for i,j in binary):continue
            arr.append(v)
        if not arr:return False
        groups.append(arr)
    groups.sort(key=len)
    def rec(k,vs):
        if k==len(groups):return True
        for w in groups[k]:
            v=vs|w
            if any(i in v and j in v and v[i]==v[j] for i,j in binary):continue
            if rec(k+1,v):return True
        return False
    return rec(0,{})

cases={'f0u0':0,'f0u1':0,'f0u2':0,'f0u3':0,'f1u0':0,'f1u1':0,'f1u2':0,'f2u0':0}
for t in range(int(sys.argv[1]) if len(sys.argv)>1 else 10000):
    sizes=[R.randrange(3,8) for _ in range(R.randrange(1,6))];N=sum(sizes)
    f,u=R.choice([(0,0),(0,1),(0,2),(0,3),(1,0),(1,1),(1,2),(2,0)])
    if f+u>N:continue
    V=list(range(N));R.shuffle(V)
    fs=V[:f];us=V[f:f+u];A=V[f+u:]
    if f==2:fl=R.sample(L,2)
    else:fl=[R.choice(L) for _ in fs]
    ul=[R.choice(L) for _ in us]
    # Exclude precisely the conservative exceptions of the lemma.
    if f==0 and u==3 and len(set(ul))==1:continue
    if f==1 and u==2 and len(set(ul))==1:continue
    fixed=dict(zip(fs,fl)); unary=dict(zip(us,ul))
    binary=[]
    for i,j in zip(A[::2],A[1::2]):
        if R.random()<0.9:binary.append((i,j))
    if not feasible(sizes,fixed,unary,binary):
        print('FAIL',sizes,fixed,unary,binary);sys.exit(1)
    cases[f'f{f}u{u}']+=1
print('PASS',sum(cases.values()),cases)
