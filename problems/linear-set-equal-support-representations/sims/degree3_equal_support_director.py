from itertools import product
from collections import defaultdict, Counter

# GF(8) = GF(2)[z]/(z^3+z+1)
def mul(a,b):
    z=0
    while b:
        if b&1: z^=a
        b>>=1; a<<=1
        if a&8:a^=11
    return z
M=[[mul(a,b) for b in range(8)] for a in range(8)]
def power(a,n):
    z=1
    while n:
        if n&1:z=M[z][a]
        a=M[a][a];n>>=1
    return z
P=[[power(a,s) for s in range(8)] for a in range(8)]
D=[(1,z) for z in range(8)]+[(0,1)]

# f(x,y) = a*x^2+b*y^2+c*x^4+d*y^4; linear part omitted.
def coefficients(f,x):
    a,b,c,d=f;u,v=x
    return M[a][P[u][2]]^M[b][P[v][2]], M[c][P[u][4]]^M[d][P[v][4]]
def signature(f):
    sig=[]
    for x in D:
        a,b=coefficients(f,x)
        sig.append(sum(1<<z for z in {M[a][t]^M[b][P[t][3]] for t in range(1,8)}))
    return tuple(sig)
def scale(f,l):
    return tuple(M[x][P[l][6 if i<2 else 4]] for i,x in enumerate(f))
def core(f):
    return {x for x in D if coefficients(f,x)==(0,0)}
def adjoint_on_quotient(f,g):
    x=next(x for x in D if x not in core(f));a,b=coefficients(f,x);c,d=coefficients(g,x)
    adj=(P[b][2],P[a][4])
    return any(c==M[adj[0]][P[l][6]] and d==M[adj[1]][P[l][4]] for l in range(1,8))

buckets=defaultdict(list)
for f in product(range(8),repeat=4): buckets[signature(f)].append(f)
non_scalar=0; pairs=0; hist=Counter(); ex=None
for B in buckets.values():
    hist[len(B)]+=1
    for i,f in enumerate(B):
        orbit={scale(f,l) for l in range(1,8)}
        for g in B[i+1:]:
            pairs+=1
            if g in orbit:continue
            non_scalar+=1
            assert core(f)==core(g) and len(core(f))==1,(f,g)
            assert adjoint_on_quotient(f,g),(f,g)
            if ex is None:ex=(f,g)
assert len(buckets)==577 and pairs==12726 and non_scalar==441
print('maps',4096,'support signatures',len(buckets),'bucket size histogram',sorted(hist.items()))
print('unordered same-support distinct pairs',pairs,'nonscalar pairs',non_scalar,'example',ex)
print('PASS: every nonscalar pair has a common K-line core and quotient adjoint')
