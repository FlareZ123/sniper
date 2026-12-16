"""Independent F_512 equal-height-4 obstruction, no logarithms or scalar-orbit normalization.
Python 3 standard library only. Run with assertions enabled.
"""
from collections import Counter
from itertools import combinations

N=512
P=0b1000010001  # X^9+X^4+1, selected below an independent alternative

def rem(a,b):
    while a.bit_length() >= b.bit_length():
        a ^= b << (a.bit_length()-b.bit_length())
    return a

def irreducible(p):
    d=p.bit_length()-1
    return all(rem(p,f) for k in range(1,d//2+1) for f in range(1<<k,1<<(k+1)))

# Choose a different irreducible polynomial, not A20's x^9+x^4+1.
P=next(p for p in range(513,1024,2) if p!=529 and irreducible(p))
assert P.bit_length()==10 and P!=529 and irreducible(P)

def mul(a,b):
    v=0
    while b:
        if b&1:v^=a
        b>>=1; a<<=1
        if a&N:a^=P
    return v

def powf(a,k):
    v=1
    while k:
        if k&1:v=mul(v,a)
        a=mul(a,a);k>>=1
    return v

inv=[0]+[powf(a,N-2) for a in range(1,N)]
assert all(mul(a,inv[a])==1 for a in range(1,N))
# A two-dimensional binary line has nonzero set {1,x,x+1} after normalization.
# Directly partition x != 0,1 by normalized lines; no logarithm.
def mobius(x):
    return frozenset((x,x^1,inv[x],inv[x]^1,inv[x^1],inv[x^1]^1))
classes=sorted(set(mobius(x) for x in range(2,N)),key=min)
assert len(classes)==85 and all(len(c)==6 for c in classes)
ctype={x:i for i,c in enumerate(classes) for x in c}
assert len(ctype)==510
pair=[[0]*N for _ in range(N)]
for a in range(1,N):
    for b in range(a+1,N):
        pair[a][b]=pair[b][a]=1<<ctype[mul(b,inv[a])]

# Frobenius permutation on the 85 line classes.
frob=[ctype[mul(min(c),min(c))] for c in classes]
assert sorted(frob)==list(range(85))

def apply(mask,perm):
    out=0
    while mask:
        low=mask&-mask;i=low.bit_length()-1;mask^=low
        out|=1<<perm[i]
    return out

def canonical_frob(mask):
    m=mask
    for _ in range(8):
        m=apply(m,frob);mask=min(mask,m)
    return mask

# Highest-pivot echelon enumeration. All normalized 4-spaces contain 1.
# Every new row has a higher leading bit; its lower bits at old pivot positions vanish.
def subspaces():
    for p,q,r in combinations(range(1,9),3):
        for a in range(1<<p,1<<(p+1),2):
            for b in range(1<<q,1<<(q+1),2):
                if b&(1<<p):continue
                for c in range(1<<r,1<<(r+1),2):
                    if c&((1<<p)|(1<<q)):continue
                    yield (1,a,b,c)

def span(basis):
    S=[0]
    for a in basis:S += [x^a for x in S]
    return sorted(S[1:])

def line_mask(S):
    R=0; lines=0
    for i,a in enumerate(S):
        for b in S[i+1:]:
            if b<(a^b):
                R|=pair[a][b];lines+=1
    assert lines==35
    return R

def direct_ratios(S):
    return {mul(a,inv[b]) for a in S for b in S}

# Dedup only by line spectrum, not by scalar orbit. Retain independent witnesses.
witness={}; multiplicity=Counter(); n=0
for basis in subspaces():
    n+=1;R=line_mask(span(basis));multiplicity[R]+=1;witness.setdefault(R,basis)
assert n==97155 and len(witness)==6477
assert set(multiplicity.values())=={15}
R=sorted(witness)
reps=[i for i,r in enumerate(R) if r==canonical_frob(r)]
# No pair enumeration: each posting lists the spectra containing one particular line class.
posts=[0]*85
for i,r in enumerate(R):
    for t in range(85):
        if (r>>t)&1:posts[t]|=1<<i
full=(1<<len(R))-1
sharp=None
for i in reps:
    r=R[i];covered=0;multiple=0
    for t in range(85):
        if (r>>t)&1:
            multiple |= covered&posts[t]
            covered |= posts[t]
    assert covered==full,(i,r)
    # Exactly one line class in common iff covered and not multiple.
    if sharp is None and (covered^multiple):
        j=((covered^multiple)&-(covered^multiple)).bit_length()-1
        sharp=(witness[r],witness[R[j]])
assert sharp is not None
S,T=map(span,sharp)
ratio_intersection=direct_ratios(S)&direct_ratios(T)
assert len(ratio_intersection)==7
assert sum(1 for r in R if canonical_frob(r)==r)==len(reps)
print('modulus',P,'normalized spaces',n,'distinct line spectra',len(R),'Frobenius reps',len(reps))
print('line spectra size histogram',sorted(Counter(r.bit_count() for r in R).items()))
print('one-line sharp pair',sharp,'shared ratios',sorted(ratio_intersection))
print('PASS: every Frobenius representative covers all spectra via posting union')
