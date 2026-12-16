from itertools import product, combinations
from math import isqrt
from random import Random

def F(m): return 1+(m+1)**2//4
def s(q): return isqrt(q-1)
def A(q,m): return max([a for a in range(m) if q*F(a)<F(m)]+[-1])
def b(m): return m-1-isqrt(2*F(m)-1)
for m in range(27,34):
    assert 125<F(m) and b(m)>=7 and m-A(2,m)>=9
    assert m>12+s(125)-1
    assert m>4+A(25,m)+3*s(25)-1
    assert m-17>=10
print('seven remaining scalar sizes PASS')
for m in range(34,201):
    for d in range(1,8):
        if 5**d>=F(m):continue
        assert b(m)>=2*d+3 and m-A(2,m)>4*(d-1)
        assert m>4*d+s(5**d)-1
        for r in range(1,d):
            q=5**(d-r)
            assert m>4*r+A(q,m)+3*s(q)-1
print('large-size scalar diagnostics PASS')

def comp(n,k):
    if k==1:
        yield (n,);return
    for a in range(n+1):
        for t in comp(n-a,k-1):yield (a,)+t
z=[v for v in comp(5,5) if sum(i*x for i,x in enumerate(v))%5==0]
cnt=0
for v in comp(9,5):
    assert any(all(x<=y for x,y in zip(w,v)) for w in z)
    cnt+=1
assert cnt==715
print('EGZ five-term length-nine profiles',cnt,'PASS')

# Exhaust the dense two-term lemma in F5^2 by checking only missing x=(1,0).
# For each of five x-lines, choose sign-symmetric envelope with no adjacent
# pair except +/-x/2 in origin. The nonorigin line pairs are negatives.
# Directly enumerate every 10-element subset of 24 nonzero labels, using
# a fixed missing x. No need to enumerate all x by GL symmetry.
V=list(product(range(5),repeat=2));idx={v:i for i,v in enumerate(V)}
x=(1,0); neg=lambda v:tuple(-a%5 for a in v)
add=lambda u,v:tuple((a+b)%5 for a,b in zip(u,v))
# A missing x forbids +/-x and every pair representing x. A maximum
# independent-set search with exact cardinality cutoff suffices.
W=[v for v in V if v!=(0,0) and v not in (x,neg(x))]
adj=[]
for u in W:
    mask=0
    for i,v in enumerate(W):
        if u!=v and any(add(a,b)==x for a in (u,neg(u)) for b in (v,neg(v))):mask|=1<<i
    adj.append(mask)
visited=0;best=0
def visit(mask,n):
    global visited,best
    visited+=1;best=max(best,n)
    assert n<10
    if n+mask.bit_count()<=best:return
    if not mask:return
    i=max((i for i in range(len(W)) if mask>>i&1),key=lambda j:(adj[j]&mask).bit_count())
    rest=mask&~(1<<i)
    visit(rest&~adj[i],n+1);visit(rest,n)
visit((1<<len(W))-1,0)
assert best==9
print('dense-cover sharp missing-direction independent set',best,visited,'PASS')

# Verify constructive neutral reserve on random colored, distinct projected sets.
def reserve(S,d):
    V=list(product(range(5),repeat=d));zero=(0,)*d
    def add(a,b):return tuple((x+y)%5 for x,y in zip(a,b))
    def mul(t,a):return tuple(t*x%5 for x in a)
    def neg(a):return mul(-1,a)
    def sumrep(rep):
        v=zero;bit=0
        for i,e in rep:v=add(v,mul(e,S[i][0]));bit^=S[i][1]
        return v,bit
    U={zero:[]};used=set();r=0
    while True:
        if len(U)==len(V):break
        cache={}
        for v in V:
            if v not in cache:
                cos=[add(v,u) for u in U]; rep=min(cos)
                for w in cos:cache[w]=rep
        unused=[i for i in range(len(S)) if i not in used]
        def D(inactive_only):
            out={}
            J=[i for i in unused if not inactive_only or not S[i][1]]
            def put(rep):
                v,bit=sumrep(rep);assert not bit
                q=cache[v]
                if q!=zero:out.setdefault(q,rep)
            for i in J:
                if not S[i][1]:
                    for e in (-1,1):put([(i,e)])
            for i,j in combinations(J,2):
                if S[i][1]==S[j][1]:
                    for e,f in product((-1,1),repeat=2):put([(i,e),(j,f)])
            return out
        ds=D(True) if r==0 else {}
        h=next((v for v in ds if cache[mul(2,v)] in ds),None)
        if h is None:
            ds=D(False);h=next((v for v in ds if cache[mul(2,v)] in ds),None)
        if h is None:
            # Terminal inactive packing, independent of R_b.
            xs={zero}|{cache[S[i][0]] for i in unused if not S[i][1]}
            assert len(xs)**2< len(V)//len(U)
            break
        a=ds[h];bb=ds[cache[mul(2,h)]];v=sumrep(a)[0]
        reps={0:[],1:a,2:bb,3:[(i,-e) for i,e in bb],4:[(i,-e) for i,e in a]}
        U2={}
        for t in range(5):
            vrep=sumrep(reps[t])[0]
            for u in U:
                target=add(u,mul(t,v));delta=add(target,neg(vrep))
                rep=U[delta]+reps[t]
                assert len({i for i,e in rep})==len(rep)
                assert sumrep(rep)==(target,0)
                U2[target]=rep
        used|={i for i,e in a+bb};r+=1;U=U2
        assert len(U)==5**r and len(used)<=4*r and max(map(len,U.values()))<=2*r
    return r
rng=Random(350527)
for d in range(1,4):
    V=[v for v in product(range(5),repeat=d) if any(v)]
    for _ in range(150):
        m=rng.randrange(1,min(35,len(V))+1)
        S=[(v,rng.randrange(2)) for v in rng.sample(V,m)]
        reserve(S,d)
print('450 constructive neutral-reserve diagnostics PASS')
