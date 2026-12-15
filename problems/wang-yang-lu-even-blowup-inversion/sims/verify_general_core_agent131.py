"""Independent check of two relation masks, including duality and gap offsets."""
from collections import Counter
from itertools import permutations
from random import Random
import sys
def q(w):
    if w >> 8 & 1: w ^= 7 << 6
    if w >> 11 & 1: w ^= 7 << 9
    return (w & 255) | ((w >> 1) & 768)
def xor(xs):
    r=0
    for x in xs: r ^= x
    return r
def dot(a,b): return (a&b).bit_count()&1
rng=Random(131)
count=0; shapes=[]
for line in open(sys.argv[1] if len(sys.argv)>1 else 'shapes16.txt'):
    fields=line.split(); id=int(fields[0]); z=[int(x,16) for x in fields[-1]]
    hist=Counter(z)
    t=list(dict.fromkeys(x for x in z if x and hist[x]==3))
    if hist[0]!=6 or len(t)!=2: continue
    h=[0,*t,t[0]^t[1]]
    R=[i for i in range(16) if z[i] in h[:3]]
    if [z[i] for i in R]!=[0]*6+[t[0]]*3+[t[1]]*3: continue
    O=[i for i in range(16) if i not in R]
    def co(i):return min(z[i]^v for v in h)
    O=next(p for p in permutations(O) if co(p[0])==co(p[1]) and co(p[0]) and co(p[2]) and co(p[3]) and co(p[0])!=co(p[2]))
    triple=co(O[2])!=co(O[3]); relations=[(0,1),(0,2,3) if triple else (2,3)]
    shapes.append(id)
    for _ in range(200):
        U=[rng.randrange(16) for _ in z]
        C=[0]*4
        for i in range(4):
            for j in range(i,4):
                b=rng.randrange(2); C[i]|=b<<j; C[j]|=b<<i
        W=[]
        for j in O:
            w=0
            for k,i in enumerate(R):
                back=dot(z[i],U[j])^dot(U[i],z[j])^xor(dot(C[b],z[j]) for b in range(4) if z[i]>>b&1)
                w|=(back^(j<i))<<k
            W.append(w)
        dual=rng.randrange(2); A=list(range(6))[::-1] if dual else list(range(6)); B=list(range(6,9)); D=list(range(9,12)); rng.shuffle(B);rng.shuffle(D)
        p=A+B+D if rng.randrange(2)==0 else A+D+B
        def perm(w):return sum(((w>>i)&1)<<k for k,i in enumerate(p))
        wprime=[perm(w)^(4095 if dual else 0) for w in W]
        for rel in relations:
            zz=xor(z[O[j]] for j in rel); assert zz in h
            umask=sum(dot(U[i],zz)<<k for k,i in enumerate(R))
            gap=xor(sum((i>O[j])<<k for k,i in enumerate(R)) for j in rel)
            pred=q(perm(umask^gap))^(63 if dual and len(rel)%2 else 0)
            assert q(xor(wprime[j] for j in rel))==pred
            count+=1
assert len(shapes)==33
print('PASS',len(shapes),'shapes',count,'independent random full-matrix relation comparisons')
print('shape ids',','.join(map(str,shapes)))
