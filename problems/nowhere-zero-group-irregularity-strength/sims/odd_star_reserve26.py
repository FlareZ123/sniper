"""Exact finite diagnostics for the odd-star reserve theorem. No external dependencies.
The unbounded proof uses the classical extended/hooked Skolem existence theorems;
this script finds small concrete witnesses and tests split/nonsplit lifts.
"""
from itertools import product
from functools import lru_cache


def cyclic_relative(m):
    n = 4*m
    a = (2*m-3)//3
    if m == 2:
        return []
    if m == 3:
        return [(1,4,5)]
    h = m-a
    extended = (a%4 in (0,1)) == (h%2 == 1)
    L = 2*a+1 if extended else 2*a+2
    holes = {h} if extended else {h,2*a+1}
    assert len(holes) == L-2*a and min(holes)>=1 and max(holes)<=L
    free = sum(1<<(i-1) for i in range(1,L+1) if i not in holes)
    all_edges = {d: [(i, (1<<(i-1))|(1<<(i+d-1))) for i in range(1,L-d+1)] for d in range(1,a+1)}
    @lru_cache(None)
    def dfs(mask, diffs):
        if diffs == 0:
            return () if mask == 0 else None
        options=[]
        for d in range(1,a+1):
            if diffs & (1<<(d-1)):
                es=[(i,b) for i,b in all_edges[d] if mask&b==b]
                if not es:
                    return None
                options.append((len(es),-d,es))
        _,nd,es=min(options,key=lambda e:(e[0],e[1]))
        d=-nd
        for i,b in es:
            res=dfs(mask^b,diffs^(1<<(d-1)))
            if res is not None:
                return ((d,a+i,a+i+d),)+res
        return None
    res=dfs(free,(1<<a)-1)
    assert res is not None, (m,a,h)
    return list(res)


def cyclic_check(m):
    triples=cyclic_relative(m)
    n=4*m
    a=(2*m-3)//3
    assert len(triples)==a
    used=set()
    for x,y,z in triples:
        assert x+y==z
        for w in (x,y,z):
            assert 1<=w<2*m and w!=m and w not in used
            used.add(w)
    leave=sorted(set(range(1,2*m))-{m}-used)
    assert 1<=len(leave)<=3
    return triples,leave


class Group:
    def __init__(self,mod):
        self.mod=mod
        self.zero=(0,)*len(mod)
        self.elements=list(product(*map(range,mod)))
    def add(self,x,y): return tuple((a+b)%d for a,b,d in zip(x,y,self.mod))
    def neg(self,x): return tuple((-a)%d for a,d in zip(x,self.mod))
    def twice(self,x): return self.add(x,x)
    def pairs(self,S):
        S=set(S); out=[]
        while S:
            x=min(S); y=self.neg(x)
            assert x!=y and y in S
            S.remove(x); S.remove(y); out.append((x,y))
        return out
    def verify(self,packets,pairs):
        flat=[]
        for a,b,c in packets:
            assert a!=self.zero and b!=self.zero and self.add(a,b)==c
            flat.extend((a,b,c))
        for a,b in pairs:
            assert a!=b and a!=self.zero and self.add(a,b)==self.zero
            flat.extend((a,b))
        assert len(flat)==len(set(flat))==len(self.elements)
        assert set(flat)==set(self.elements)


def lift_test(d,mods):
    G=Group((2**d,*mods)); n0=3*2**d; m=n0//4
    base,leave=cyclic_check(m)
    assert len(leave)==1 and mods[0]%3==0
    lift=lambda x:(x%(2**d),x%3,*([0]*(len(mods)-1)))
    K=[u for u in G.elements if u[0]==0 and u[1]%3==0]
    h=len(K); assert h%2==1
    zero=G.zero; x=lift(leave[0]); c=lift(m); t=lift(2*m)
    assert G.add(c,t)==G.neg(c)
    tiles=[]
    for a,b,_ in base:
        aa,bb=lift(a),lift(b)
        cc=G.add(aa,bb)
        for u in K:
            A,B,C=G.add(aa,u),G.add(bb,u),G.add(cc,G.twice(u))
            tiles.append(((A,B,C),(G.neg(A),G.neg(B),G.neg(C))))
    # The proof allows arbitrary odd kernel and an arbitrary lift of x.
    A=[(G.add(x,u),G.add(G.neg(x),u),G.twice(u)) for u in K]
    B=[(G.add(c,u),G.add(t,u),G.add(G.neg(c),G.twice(u))) for u in K]
    assert K[0]==zero
    kp=G.pairs(set(K)-{zero})
    full=2*(len(tiles)+h); assert 3*full==len(G.elements)
    ks=list(range(2,full+1,2)) if full<=200 else sorted({2,4,h+1,min(2*h,full),full-2,full})
    for k in ks:
        r=min(k,2*h); j=(k-r)//2
        b=1 if r<=h+1 else h
        a=r-b
        selected={zero}
        for pair in kp[:(a-1)//2]: selected.update(pair)
        assert len(selected)==a
        packets=[A[i] for i,u in enumerate(K) if u in selected]+(B if b==h else B[:1])
        for tile in tiles[:j]: packets.extend(tile)
        used={z for p in packets for z in p}
        pairs=G.pairs(set(G.elements)-used)
        assert len(packets)==k
        G.verify(packets,pairs)
    return len(ks)


if __name__=='__main__':
    c=0
    for m in range(2,35):
        cyclic_check(m); c+=1
    tests=0; groups=0
    for d in (2,3,4,5):
        for mods in ((3,),(9,),(27,),(3,3),(9,3),(3,5),(9,5),(3,3,3),(3,7)):
            tests+=lift_test(d,mods); groups+=1
    print(f'PASS {c} cyclic reserve witnesses; {tests} exact lifted profiles across {groups} split/nonsplit quotient groups')
