import itertools as it
from collections import Counter
H=[sum(1<<(v-1) for v in range(1,16) if (f&v).bit_count()%2) for f in range(1,16)]
def independent(t):
    span={0}
    for x in t:
        if x in span:return False
        span|={y^x for y in span}
    return True
def rank(s):
    span={0}
    for v in range(1,16):
        if s>>(v-1)&1 and v not in span:span|={x^v for x in span}
    return len(span).bit_length()-1
def mask(v):return sum(1<<(x-1) for x in v)
allowed=[all((s&h).bit_count()<=6 for h in H) for s in range(1<<15)]
M={s for s in range(1<<15) if allowed[s] and rank(s)==4 and all(not allowed[s|1<<i] for i in range(15) if not s>>i&1)}
assert len(M)==868
G=[]
for b in it.permutations(range(1,16),4):
    span=[0]
    for e in b:
        if e in span:break
        span +=[x^e for x in span]
    else:G.append(tuple(span[1:]))
assert len(G)==20160
answer=[]
while M:
    s=min(M);v=[i for i in range(1,16) if s>>(i-1)&1];orb=set();aut=[]
    for p in G:
        q=mask(p[e-1] for e in v);orb.add(q)
        if q==s:aut.append(p)
    assert orb<=M
    M-=orb
    orbits=[];unused=set(v)
    while unused:
        x=min(unused);o={p[x-1] for p in aut};orbits.append(sorted(o));unused-=o
    poly=Counter(tuple(sum(x in o for x in t) for o in orbits) for t in it.combinations(v,4) if independent(t))
    answer.append((v,len(orb),sum(poly.values())))
    if v==[1,2,3,4,5,6,7,8,9]:
        assert orbits==[[1],[2,3,4,5,6,7],[8,9]]
        assert poly=={(1,2,1):24,(0,3,1):32,(0,2,2):12}
    else:assert len(orbits)==1
    if len(orb)==280:assert mask([1,2,3,4,5,8,10,12,15]) in orb
    print(v,len(orb),orbits,dict(poly))
assert sorted(answer)==sorted([([1,2,3,4,5,6,7,8,9],420,68),([1,2,3,4,5,6,8,9,10,12],168,125),([2,3,4,5,7,8,9,10,12],280,81)])
