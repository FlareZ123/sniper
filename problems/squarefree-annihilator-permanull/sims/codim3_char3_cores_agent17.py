"""Exact char-3 codim-3 core enumeration, PGL orbits and quartic witnesses."""
from collections import Counter, defaultdict
import itertools,math
def norm(v):
    v=tuple(x%3 for x in v)
    if not any(v):return v
    inv=next(x for x in v if x)
    return tuple(x*inv%3 for x in v)
P=sorted({norm(v) for v in itertools.product(range(3),repeat=3) if any(v)})
P_index={v:i for i,v in enumerate(P)}
def det3_cols(a,b,c):
    return (a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]))%3
def per3_cols(a,b,c):
    return (a[0]*(b[1]*c[2]+b[2]*c[1])+a[1]*(b[0]*c[2]+b[2]*c[0])+a[2]*(b[0]*c[1]+b[1]*c[0]))%3
def inv_coords(v,a,b,c,det):
    return (det*det3_cols(v,b,c)%3,det*det3_cols(a,v,c)%3,det*det3_cols(a,b,v)%3)
def test_ms(ms):
    cols=[P[i] for i in ms];t=len(cols)
    basis=None
    for inds in itertools.combinations(range(t),3):
        a,b,c=[cols[i] for i in inds];d=det3_cols(a,b,c)
        if d:basis=(inds,a,b,c,d);break
    if basis is None:return "rank<3"
    inds,a,b,c,d=basis
    B=[inv_coords(v,a,b,c,d) for i,v in enumerate(cols) if i not in inds]
    if any(per3_cols(*tri) for tri in itertools.combinations(B,3)):return "not permanull"
    r=t-3
    forms=[tuple(int(i==j) for i in range(r)) for j in range(r)]+list(zip(*B))
    counts=Counter(norm(v) for v in forms)
    if (0,)*r in counts:return "coordinate zero"
    if max(counts.values())>=3:return "triple"
    D=set(counts)
    for u,v in itertools.combinations(D,2):
        if norm([x+y for x,y in zip(u,v)]) in D and norm([x-y for x,y in zip(u,v)]) in D:return "subline"
    return "new"
allres={};expected={5:(702,240),6:(780,3200),7:(78,4480)}
for t in range(5,8):
    counts=Counter();good=set();labeled=0
    for ms in itertools.combinations_with_replacement(range(len(P)),t):
        status=test_ms(ms);counts[status]+=1
        if status=="new":
            assert len(set(ms))==t
            good.add(ms)
            denom=math.prod(math.factorial(k) for k in Counter(ms).values())
            labeled+=math.factorial(t)//denom*2**t
    gl3=(27-1)*(27-3)*(27-9)
    assert labeled%gl3==0
    assert (len(good),labeled//gl3)==expected[t]
    allres[t]=(counts,good,labeled//gl3)
    print(t,counts,"labeled spaces",labeled//gl3)
gens=[]
for i in range(3):
    for j in range(3):
        if i==j:continue
        mapping=[]
        for v in P:
            w=list(v);w[i]=(w[i]+w[j])%3;mapping.append(P_index[norm(w)])
        gens.append(tuple(mapping))
gens.append(tuple(P_index[norm((-v[0],v[1],v[2]))] for v in P))
orbits={}
for t,(counts,good,num) in allres.items():
    todo=set(good);orb=[]
    while todo:
        r=min(todo);todo.remove(r);queue=[r];size=1
        for a in queue:
            for g in gens:
                b=tuple(sorted(g[i] for i in a))
                assert b in good
                if b in todo:
                    todo.remove(b);queue.append(b);size+=1
        orb.append((r,size))
    orbits[t]=orb
    assert sorted(s for _,s in orb)=={5:[702],6:[78,234,468],7:[78]}[t]
    print("t",t,"orbits",len(orb))
    for ms,s in orb:print("  ",[P[i] for i in ms],s)
def f_tables(p,poly):
    e=len(poly);q=p**e
    dig=[tuple((a//p**i)%p for i in range(e)) for a in range(q)]
    def code(v):return sum(x*p**i for i,x in enumerate(v))
    add=[[code(tuple((x+y)%p for x,y in zip(dig[a],dig[b]))) for b in range(q)] for a in range(q)]
    def mul0(a,b):
        A=dig[a];B=dig[b];c=[0]*(2*e-1)
        for i,x in enumerate(A):
            for j,y in enumerate(B):c[i+j]=(c[i+j]+x*y)%p
        for k in range(2*e-2,e-1,-1):
            t=c[k]
            for i,v in enumerate(poly):c[k-e+i]=(c[k-e+i]-t*v)%p
        return code(c[:e])
    mul=[[mul0(a,b) for b in range(q)] for a in range(q)]
    neg=[next(b for b in range(q) if add[a][b]==0) for a in range(q)]
    inv=[0]+[next(b for b in range(1,q) if mul[a][b]==1) for a in range(1,q)]
    return add,mul,neg,inv
def quartic_families(poly):
    a,m,n,i=f_tables(3,poly);q=len(a)
    pair=defaultdict(list)
    for x,y in itertools.combinations(range(2,q),2):
        pair[(a[x][y],a[i[x]][i[y]])].append((x,y))
    results=set()
    for (s,t),ls in pair.items():
        comp=(a[2][n[s]],a[2][n[t]])
        for x,y in ls:
            for z,w in pair.get(comp,[]):
                if len({x,y,z,w})==4:results.add(tuple(sorted((x,y,z,w))))
    return results
for poly,wanted in [([1,0],0),([2,2,0],15),([2,1,0,0],231)]:
    r=quartic_families(poly)
    assert len(r)==wanted
    print("q",3**len(poly),"quadruples",len(r),"first",min(r) if r else None)
    if len(poly)==3:assert (3,7,14,26) in r
print("PASS")
