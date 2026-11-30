#!/usr/bin/env python3
"""Independent exact-state verifier for the MOP domination/packing certificate.

Uses a separate, direct state-composition implementation and brute-force vertex
subsets for every rooted expression through order six. Standard library only.
"""
from itertools import product, combinations
from functools import lru_cache
from collections import Counter

DATA = r"""
.....ddd.dcc.dcc .c..acc..cca..ca
.....ccc.ccc.ccc .b..bdd..ddb..bb
.....ddd.dcc.dcc .a..aec..cca..aa
.....dcc.ccc.ccc .a..aee..eca..aa
.....ddd.dcc.dcc .a..ccc..ccc..aa
.....ddd.ccc.ccc .c..ccc..ccc..cc
.....dcc.dcc.dcc .c..aec..cca..ca
.....dcc.ccc.ccc .b..bed..ddb..b.
.....dcc.ccc.ccc ....bee..edb....
.....dcc.ccc.ccc .b...ee..ed...b.
.....ccc.ccc.ccc .....ee..ee.....
.....ddd.ccc.ccc .a..cec..ccc..aa
.....dcc.dcc.dcc .c..ccc..ccc..cc
.....ddd.ccb.ccb .c..cec..ccc..cc
.....ccc.ccc.ccc .c..cec..ccc..cc
.....dcc.dcc.dcc .b...dd..dd...b.
.....edd.dcc.dcc .....dd..dd.....
.....ddd.ccc.ccc ....bdd..ddb....
.....dcc.dcc.dbb .c..cec..ccc..cc
.....dcc.dcc.dbb .d...dd..dd...d.
.....ddd.ccb.ccb ....ddd..ddd....
.....dcc.dbb.dbb .d...ed..dd...d.
.....ddd.cbb.cbb ....ded..ddd....
.....d...d...d.. .....ee..ee.....
.....d...d...d.. .b..bdb..dbb..bb
.....ddd........ .b..bdd..bbb..bb
.....d...d...d.. .a..aec..eca..aa
.....d...d...d.. ....bed..edb....
.....e...d...d.. ....bdb..dbb....
.....e.......... .a..aec..caa..aa
.....d...d...d.. .b...ed..ed...b.
.....ddd........ .....ee..ee.....
.....ddd........ .a..aee..cca..aa
.....edd........ .b...dd..bb...b.
.....ddd........ .b...ee..dd...b.
.....e.......... .....ed..db.....
.....ddd........ ....bee..ddb....
.....e...d...d.. ....aec..eca....
.....edd........ .a...ee..cc...a.
"""

def parse_profiles():
    out=[]
    for line in DATA.strip().splitlines():
        left,right=line.split()
        vals=tuple(None if c=="." else ord(c)-ord("c") for c in left+right)
        assert len(vals)==32
        out.append(vals)
    return out

LARGE=parse_profiles()

def valid_dom(a,b):
    return a in (1,2,3) and b in (1,2,3)

def valid_pack(a,b):
    return (0<=a<=3 and 0<=b<=3 and abs(a-b)<=1
            and (a!=0 or b==1) and (b!=0 or a==1))

def weak_dom(a,b):
    return {(x,y)
            for x in ({a,2} if a==3 else {a})
            for y in ({b,2} if b==3 else {b})}

def weak_pack(a,b):
    aa={0} if a==0 else set(range(1,a+1))
    bb={0} if b==0 else set(range(1,b+1))
    return {(x,y) for x,y in product(aa,bb) if valid_pack(x,y)}

def observed(a,other):
    if a==1: return 1
    if a==3 or other==1: return 3
    return 2

def compose(left,right):
    """Compose two lower-bound vectors; output entries are maxima of witnesses."""
    out=[None]*32
    for i,lv in enumerate(left[:16]):
        if lv is None: continue
        a,b=divmod(i,4)
        for j,rv in enumerate(right[:16]):
            if rv is None: continue
            c,d=divmod(j,4)
            if (b==1)!=(c==1) or (b==2 and c==2): continue
            raw=(observed(a,d),observed(d,a))
            value=lv+rv-(b==1)
            for x,y in weak_dom(*raw):
                k=4*x+y
                out[k]=value if out[k] is None else max(out[k],value)
    for i,lv in enumerate(left[16:]):
        if lv is None: continue
        a,b=divmod(i,4)
        for j,rv in enumerate(right[16:]):
            if rv is None: continue
            c,d=divmod(j,4)
            if (b==0)!=(c==0): continue
            if b and min(b+c,a+1+d,a+1+c,b+1+d)<3: continue
            raw=(min(a,1+c,1+d),min(d,1+a,1+b))
            value=lv+rv+2*(b==0)
            for x,y in weak_pack(*raw):
                k=16+4*x+y
                out[k]=value if out[k] is None else max(out[k],value)
    return tuple(out)

def order(e):
    return 2 if e=="." else order(e[0])+order(e[1])-1

@lru_cache(None)
def expressions(n):
    if n==2: return (".",)
    return tuple((a,b) for l in range(2,n)
                 for a in expressions(l) for b in expressions(n+1-l))

def graph(e):
    edges={(0,1)}
    n=2
    def add(node,u,v):
        nonlocal n
        if node==".": return
        x=n; n+=1
        edges.update((tuple(sorted((u,x))),tuple(sorted((x,v)))))
        add(node[0],u,x); add(node[1],x,v)
    add(e,0,1)
    adj=[set() for _ in range(n)]
    for u,v in edges:
        adj[u].add(v); adj[v].add(u)
    dist=[[n+1]*n for _ in range(n)]
    for s in range(n):
        dist[s][s]=0
        queue=[s]
        for x in queue:
            for y in adj[x]:
                if dist[s][y]>n:
                    dist[s][y]=dist[s][x]+1
                    queue.append(y)
    return adj,dist

def direct_vector(e):
    """Brute-force exact state vector, including all legal weakenings."""
    adj,dist=graph(e)
    n=len(adj); out=[None]*32
    for mask in range(1<<n):
        S={v for v in range(n) if mask>>v&1}
        if all(v in S or any(w in S for w in adj[v]) for v in range(2,n)):
            labels=tuple(1 if v in S else 3 if any(w in S for w in adj[v]) else 2
                         for v in (0,1))
            value=-sum(v in S for v in range(2,n))
            for a,b in weak_dom(*labels):
                k=4*a+b
                out[k]=value if out[k] is None else max(out[k],value)
        if all(dist[x][y]>=3 for x,y in combinations(S,2)):
            a,b=(min([3]+[dist[v][w] for w in S]) for v in (0,1))
            value=2*sum(v in S for v in range(2,n))
            for x,y in weak_pack(a,b):
                k=16+4*x+y
                out[k]=value if out[k] is None else max(out[k],value)
    return tuple(out)

@lru_cache(None)
def dynamic_vector(e):
    if e==".": return direct_vector(".")
    return compose(dynamic_vector(e[0]),dynamic_vector(e[1]))

def root_dom(p):
    return max(v-(a==1)-(b==1)
               for k,v in enumerate(p[:16]) if v is not None
               for a,b in [divmod(k,4)] if a!=2 and b!=2)

def root_pack(p):
    return max(v+2*(a==0)+2*(b==0)
               for k,v in enumerate(p[16:]) if v is not None
               for a,b in [divmod(k,4)])

def margin(p):
    return root_dom(p)+root_pack(p)

def implies(target,raw):
    if any(x is not None and y is None for x,y in zip(target,raw)): return None
    lo=max(x-y for x,y in zip(target[:16],raw[:16]) if x is not None)
    hi=min(y-x for x,y in zip(target[16:],raw[16:]) if x is not None)
    return (lo,hi) if lo<=hi else None

def check():
    assert len(LARGE)==39
    assert all(len(p)==32 for p in LARGE)
    for p in LARGE:
        for k,v in enumerate(p):
            if v is None: continue
            a,b=divmod(k if k<16 else k-16,4)
            assert valid_dom(a,b) if k<16 else valid_pack(a,b)
    assert Counter(map(margin,LARGE))==Counter({1:8,2:27,3:4})

    small=[]
    zero_count=0
    for n in range(2,7):
        es=expressions(n)
        unique=set()
        for e in es:
            exact=direct_vector(e)
            assert dynamic_vector(e)==exact, (n,e)
            unique.add(exact)
            assert margin(exact)>=0
            if margin(exact)==0:
                adj,_=graph(e)
                assert n==6 and -root_dom(exact)==2 and root_pack(exact)//2==1
                degrees=sorted(map(len,adj))
                assert degrees==[2,2,2,4,4,4]
                core=[v for v in range(n) if len(adj[v])==4]
                ears=[v for v in range(n) if len(adj[v])==2]
                assert all(adj[u].issuperset({v}) for u,v in combinations(core,2))
                ear_pairs={tuple(sorted(adj[e] & set(core))) for e in ears}
                assert ear_pairs==set(combinations(core,2))
                zero_count+=1
        small.extend((n,p) for p in unique)
    assert [len(expressions(n)) for n in range(2,7)]==[1,1,2,5,14]
    assert len(small)==16 and zero_count==2

    categories=Counter()
    def require(a,b,name):
        raw=compose(a,b)
        assert any(implies(target,raw) is not None for target in LARGE), name
        categories[name]+=1
    for n,p in small:
        for m,q in small:
            if n+m-1>=7: require(p,q,"small-small")
    for n,p in small:
        for q in LARGE: require(p,q,"small-large")
    for p in LARGE:
        for n,q in small: require(p,q,"large-small")
    for p in LARGE:
        for q in LARGE: require(p,q,"large-large")
    assert categories==Counter({"small-small":236,"small-large":624,
                                "large-small":624,"large-large":1521})

    def parse_expr(s):
        pos=0
        def rec():
            nonlocal pos
            if s[pos]==".": pos+=1; return "."
            assert s[pos]=="("
            pos+=1; a=rec(); b=rec()
            assert s[pos]==")"; pos+=1
            return (a,b)
        e=rec()
        assert pos==len(s)
        return e
    triangle=parse_expr("(..)")
    block=parse_expr("(.((((..)(..)).).))")
    e1=(triangle,block); e2=(e1,block)
    p1=dynamic_vector(e1); p2=dynamic_vector(e2)
    assert order(e1)==10 and order(e2)==17
    assert (-root_dom(p1),root_pack(p1)//2)==(3,2)
    assert direct_vector(e2)==p2
    assert all((x is None and y is None) or
               (x is not None and y==x+(-2 if i<16 else 2))
               for i,(x,y) in enumerate(zip(p1,p2)))
    print("PASS")
    print("small expressions: 23; distinct exact vectors: 16")
    print("large profiles: 39; margins:", dict(Counter(map(margin,LARGE))))
    print("induction merges:", dict(categories), "total:", sum(categories.values()))
    print("3-sun only zero-gap rooted expressions; E1=(gamma 3,rho 2), E2=(gamma 5,rho 3)")
    print("E2 direct subset enumeration:", 1<<order(e2), "subsets; exact DP vector agrees")

if __name__=="__main__":
    check()
