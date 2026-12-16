"""Exact finite and formula checks for Agent25's constructive Cichacz proof.
Python 3 standard library only. Symbolic induction and cited sequence theorems
are proved/identified in the manuscript, not inferred from these tests.
"""
from collections import Counter, defaultdict
from itertools import product
from math import gcd

BAD = {
    "A":[(-1,-5,6),(-2,-3,5),(1,3,-4),(2,4,-6)],
    "B":[(2,3,-5),(4,5,-9),(-2,-4,6),(-3,-6,9)],
    "C":[(1,3,-4),(4,8,-12),(-1,-11,12),(-3,-8,11)],
    "D":[(2,8,-10),(1,10,-11),(-1,-8,9),(-2,-9,11)],
}
CASES = {
    2:("A",[]),
    3:("B",[(1,7,8)]),
    6:("C",[(2,14,16),(6,9,15),(5,13,18),(7,10,17)]),
    7:("D",[(6,12,18),(4,15,19),(5,16,21),(7,13,20),(3,14,17)]),
    10:("D",[(12,16,28),(14,15,29),(13,17,30),(6,18,24),(4,21,25),(5,22,27),(7,19,26),(3,20,23)]),
    11:("D",[(5,25,30),(4,22,26),(6,23,29),(3,21,24),(12,16,28),(7,20,27),(14,19,33),(15,17,32),(13,18,31)]),
    14:("D",[(3,33,36),(4,28,32),(5,21,26),(6,29,35),(7,30,37),(12,22,34),(13,25,38),(14,27,41),(15,16,31),(17,23,40),(18,24,42),(19,20,39)]),
}
GOOD18 = [[(0,1,2),(1,1,0),(1,1,1)],[(0,1,1),(1,0,1),(1,2,1)]]
GOOD36 = [[(0,1,1),(1,1,0),(3,1,2)],[(1,0,0),(1,0,1),(2,0,2)],[(1,2,0),(1,2,2),(2,2,1)]]
BAD36 = [[(0,1,2),(1,0,2),(3,2,2)],[(1,1,1),(1,1,2),(2,1,0)],[(0,2,1),(2,2,0),(2,2,2)],[(2,1,1),(3,0,1),(3,2,1)]]

def neg(v, mods):
    return tuple(-a%m for a,m in zip(v,mods))

def add(*vs, mods):
    return tuple(sum(v[i] for v in vs)%m for i,m in enumerate(mods))

def scale(v, k, mods):
    return tuple(k*a%m for a,m in zip(v,mods))

def check_signed():
    for t,(key,good) in CASES.items():
        ts=BAD[key]+[v for a,b,c in good for v in [(a,b,-c),(-a,-b,c)]]
        assert len(ts)==2*t and all(sum(v)==0 for v in ts)
        assert Counter(x for v in ts for x in v)==Counter(x for x in range(-3*t,3*t+1) if x)
        assert len(good)==t-2
    for t in BAD.values():
        assert Counter(x for v in t for x in v)==Counter(-x for v in t for x in v)
    print("signed tables PASS",len(CASES))

def check_tile(c,good,bad):
    mods=(c,3,3)
    ts=[w for v in good for w in [v,[neg(x,mods) for x in v]]]+bad
    residue={(0,0,0),(c//2,0,0),(0,1,0),(0,2,0),(0,0,1),(0,0,2)}
    universe=set(product(range(c),range(3),range(3)))-residue
    assert Counter(x for v in ts for x in v)==Counter(universe)
    assert all(len(set(v))==3 and add(*v,mods=mods)==(0,0,0) for v in ts)
    assert Counter(x for v in bad for x in v)==Counter(neg(x,mods) for v in bad for x in v)

def check_twopower():
    for d in range(3,14):
        n=2**d;m=n//4
        ts=[]
        for a in range(m//2):
            x=1+4*a;y=x+2*m;z=(-x-y)%n
            ts.extend([(x,y,z),((-x)%n,(-y)%n,(-z)%n)])
        assert Counter(x for v in ts for x in v)==Counter(x for x in range(n) if x%4)
        assert all(sum(v)%n==0 for v in ts)
    print("2-power complement PASS",11)

def check_near():
    ct=0
    for s in range(1,202,2):
        k=3*s;m=(s-1)//2
        for g in range(k):
            if g%3==0:continue
            d=1 if g%3==1 else -1
            a=((g-(3*m+d))//3)%s
            ts=[];holes=None
            for i in range(s):
                j=(i+m)%s;l=3*m-i-j
                lp=(l+d)%s
                v=tuple((a+x)%k for x in (i,s+j,2*s+lp))
                if l+d!=lp:
                    assert holes is None
                    holes=v
                else:
                    assert sum(v)%k==g
                    ts.append(v)
            assert holes is not None and gcd(holes[1]-holes[0],k)==1
            assert Counter(x for v in ts+[holes] for x in v)==Counter(range(k))
            ct+=1
    print("near constant-sum PASS",ct)

def lift_tile(ts,c,ka,kb,hodd=1):
    mods=(c,3*ka,3*kb,hodd)
    base_mods=(c,3,3)
    B=[b for T in ts for b in T]
    idx={b:i for i,T in enumerate(ts) for b in T}
    assert len(B)==len(set(B)) and set(B)=={neg(b,base_mods) for b in B}
    edges=[]
    for b in B:
        bn=neg(b,base_mods)
        if b<bn:edges.append((b,bn,idx[b],idx[bn]))
    adj=defaultdict(list)
    for ei,(b,bn,i,j) in enumerate(edges):
        adj[i].append((j,ei,b));adj[j].append((i,ei,bn))
    def match(V):
        if not V:return set()
        i=min(V)
        for j,e,_ in adj[i]:
            if j in V:
                ans=match(V-{i,j})
                if ans is not None:return ans|{e}
        return None
    M=match(set(range(len(ts))))
    assert M is not None
    X={}
    for b,bn,i,j in edges:
        X[b]=(*b,0);X[bn]=neg(X[b],mods)
    visited=set()
    def correct(i,p=None):
        visited.add(i)
        for j,e,b in adj[i]:
            if j in visited:continue
            correct(j,(i,neg(b,base_mods)))
        d=add(*(X[b] for b in ts[i]),mods=mods)
        if p is None:assert d==(0,0,0,0)
        else:
            _,b=p
            X[b]=add(X[b],neg(d,mods),mods=mods)
            X[neg(b,base_mods)]=neg(X[b],mods)
    for i in range(len(ts)):
        if i not in visited:correct(i)
    assert all(add(*(X[b] for b in T),mods=mods)==(0,0,0,0) for T in ts)
    alpha={b:(-2 if e in M else 1) for e,(b,bn,i,j) in enumerate(edges) for b in (b,bn)}
    K=[(0,3*i,3*j,h) for i in range(ka) for j in range(kb) for h in range(hodd)]
    allT={u:[tuple(add(X[b],scale(u,alpha[b],mods),mods=mods) for b in T) for T in ts] for u in K}
    pre={v for v in product(*(range(m) for m in mods)) if (v[0],v[1]%3,v[2]%3) in idx}
    assert Counter(v for T in allT.values() for tri in T for v in tri)==Counter(pre)
    assert all(add(*T,mods=mods)==(0,0,0,0) for TT in allT.values() for T in TT)
    pairs=[u for u in K if u<neg(u,mods)]
    for h in range(len(K)+1):
        chosen=([K[0]] if h%2 else [])+[x for u in pairs[:h//2] for x in (u,neg(u,mods))]
        V={v for u in chosen for T in allT[u] for v in T}
        assert len(V)==3*len(ts)*h and V=={neg(v,mods) for v in V}
    return len(K)+1

def check_lift():
    ct=0
    for c,good,bad in [(2,GOOD18,[]),(4,GOOD36,BAD36)]:
        blocks=[[T,[neg(x,(c,3,3)) for x in T]] for T in good]+([bad] if bad else [])
        for T in blocks:
            for ka,kb,hodd in [(1,1,1),(3,1,1),(3,3,1),(9,3,1),(1,3,5),(3,3,5)]:
                ct+=lift_tile(T,c,ka,kb,hodd)
    print("nonsplit lift count profiles PASS",ct)

if __name__=="__main__":
    check_signed()
    check_tile(2,GOOD18,[])
    check_tile(4,GOOD36,BAD36)
    print("quotient tiles PASS",2)
    check_twopower()
    check_near()
    check_lift()
