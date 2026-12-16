import itertools as it
import math
from collections import Counter

def independent(v):
    span={0}
    for x in v:
        if x in span:return False
        span|={y^x for y in span}
    return True

def compositions(n,k):
    if k==1:
        yield (n,)
    else:
        for i in range(n+1):
            for rest in compositions(n-i,k-1):yield (i,)+rest

B=[t for t in it.combinations(range(1,8),3) if independent(t)]
J=[0,0,0,1,4,8,16]
assert len(B)==28
assert all(sum(v in t for t in B)==12 for v in range(1,8))
assert all(sum(v in t and w in t for t in B)==4 for v,w in it.combinations(range(1,8),2))
for n in range(7):
    assert max(sum(math.prod(w[i-1] for i in t) for t in B) for w in compositions(n,7))==J[n]
    assert max(sum(set(t)<=set(U) for t in B) for U in it.combinations(range(1,8),n))==J[n]

pairs={e:[(1<<(v-1))|(1<<((v^e)-1)) for v in range(1,16) if v!=e and v<v^e] for e in range(1,16)}
def ok(s):
    return all(not all(s&p for p in pairs[e]) for e in range(1,16) if s>>(e-1)&1)
def rank(s):
    span={0}
    for e in range(1,16):
        if s>>(e-1)&1 and e not in span:span|={x^e for x in span}
    return len(span).bit_length()-1
allowed=[ok(s) for s in range(1<<15)]
maximal=[s for s in range(1<<15) if allowed[s] and rank(s)==4 and all(not allowed[s|1<<i] for i in range(15) if not s>>i&1)]
assert len(maximal)==568
G=[]
for b in it.permutations(range(1,16),4):
    span=[0]
    for e in b:
        if e in span:break
        span +=[x^e for x in span]
    else:G.append(tuple(span[1:]))
assert len(G)==20160
M=set(maximal)
answer=[]
while M:
    s=min(M);v=[i for i in range(1,16) if s>>(i-1)&1];orb=set();aut=[]
    for p in G:
        q=sum(1<<(p[e-1]-1) for e in v);orb.add(q)
        if q==s:aut.append(p)
    assert orb<=M
    M-=orb
    assert {p[v[0]-1] for p in aut}==set(v)
    answer.append((v,len(orb),sum(independent(t) for t in it.combinations(v,4))))
print("maximal support orbits:",answer)
assert sorted(answer)==sorted([([4,5,6,7,8,9,10],120,28),([1,2,3,4,5,6,8,9,10,12],168,125),([2,3,4,5,7,8,9,10,12],280,81)])

E=list(it.combinations(range(4),2));V=[(1<<i if i<3 else 0)^(1<<j if j<3 else 0) for i,j in E]
B=[I for I in it.combinations(range(6),3) if V[I[0]]^V[I[1]]^V[I[2]]]
C=[(16,0,0,0),(16,8,0,0),(16,16,4,0),(16,24,10,1),(16,32,20,4),(16,40,32,8)]
def val(w,a):return sum(math.prod(a+w[i] for i in I) for I in B)
def P(b,a):return sum(c*a**(3-j) for j,c in enumerate(C[b]))
counts=[]
for b in range(6):
    assert any(all(val([int(i in U) for i in range(6)],a)==P(b,a) for a in range(4)) for U in it.combinations(range(6),b))
    count=passed=0
    for u in it.product(range(-3,4),repeat=6):
        if sum(u)!=b or sum(x*x for x in u)>6+b*b//6:continue
        count+=1
        deg=[sum(x for x,e in zip(u,E) if v in e) for v in range(4)]
        T3=3*sum(x*x for x in deg)+6*sum(x*x for x in u)-4*b*b
        assert T3>=0
        if T3>36:continue
        passed+=1
        a0=max(0 if b>=3 else 1,-min(u));d0=P(b,a0)-val(u,a0);d1=P(b,a0+1)-val(u,a0+1)
        assert d0>=0 and d1>=d0
        assert P(b,a0+2)-val(u,a0+2)==2*d1-d0
    print(b,count,passed)
    counts.append((count,passed))
assert counts==[(261,61),(156,78),(216,60),(260,80),(216,60),(156,78)]
