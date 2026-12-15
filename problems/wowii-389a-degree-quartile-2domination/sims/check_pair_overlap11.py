"""Exact rational certificate for adjacent-low-pair overlap extension."""
from fractions import Fraction as F
from itertools import product
from functools import lru_cache
from math import comb
A=range(3,7); DS=range(7,14); DEN=10**9
p=F(1037,5000);t=1-p
Ptypes=list(product(A,A,range(2)))
Qtypes=[(a,b,1) for a in A for b in A if a<=b]
L=dict(zip(A,map(lambda n:F(n,DEN),[664571817,553482400,502122394,499861981])))
P=dict(zip(Ptypes,map(lambda n:F(n,DEN),[-15915021,-42956694,-3597919,-39410121,-36481453,-41435497,-37899095,-42980914,-27589806,-36012184,-21432817,-30772168,-13158303,-24755085,-17563803,-28747802,0,-18353710,-20011755,-18901217,-14317443,-17430173,-1397607,-8872434,11136033,6826960,-3761688,-870047,-12486905,-8803712,-2087026,-2703834])))
Q=dict(zip(Qtypes,map(lambda n:F(n,DEN),[-73944937,-63145865,-53041440,-44968006,-52615083,-43603377,-28954904,-25598758,-11953790,3206622])))
H=dict(zip(DS,map(lambda n:F(n,DEN),[218097003,182205602,152000110,130285647,112271820,102777743,96797819])))
@lru_cache(None)
def law(n):
    assert n>=0
    return tuple(comb(n,k)*p**k*t**(n-k) for k in range(n+1))
def repair(a,b,x,y):
    if x==0:return F(1),F(y==0),F(y==0),F(0)
    if y==0:return F(0),F(1),F(0),F(0)
    if x>=2:return F(0),F(y<2),F(0),F(y>=2)
    if y>=2:return F(1),F(0),F(0),F(0)
    q=F(1) if a>b else F(0) if a<b else F(1,2)
    return q,1-q,F(0),F(0)
@lru_cache(None)
def costs(a,b,j,xdel=0,ydel=0,jdel=0):
    out=[F(0)]*4
    for i,wi in enumerate(law(a-1-j-xdel)):
        for k,wk in enumerate(law(b-1-j-ydel)):
            for z,wz in enumerate(law(j-jdel)):
                for m,r in enumerate(repair(a,b,i+z,k+z)):
                    out[m]+=wi*wk*wz*r
    return tuple(out)
def s(typ):return costs(*typ,xdel=1)[0]
def r(d,s1,s2):return t**(d-1)*(1-s1*s2)+(d-2)*p*t**(d-2)*(1-s1)*(1-s2)
def same(d,typ):
    _,_,both,none=costs(*typ,jdel=1)
    return t**(d-1)*(1-both)+(d-2)*p*t**(d-2)*none
def f(d):return t**(d+1)+d*p*t**d

def all_prices():
    """Extend exact prices to every possible within-pair overlap."""
    pp=dict(P); qq=dict(Q); eps={}
    for a,b in product(A,A):
        for j in range(2,min(a-1,b-1)+1):
            typ=(a,b,j)
            if a-1-j:
                x=s(typ)
                pp[typ]=max(r(d,x,x)-H[d] for d in DS)/2
            if a<=b:
                qq[typ]=max(same(d,typ)-H[d] for d in DS)
    for a,b in product(A,A):
        for j in range(min(a-1,b-1)+1):
            rhs=L[a]+L[b]
            if a-1-j:rhs-=(a-1-j)*pp[a,b,j]
            if b-1-j:rhs-=(b-1-j)*pp[b,a,j]
            if j:rhs-=j*qq[min(a,b),max(a,b),j]
            eps[a,b,j]=max(F(0),sum(costs(a,b,j)[:2])-rhs)
    assert all(v==0 for (a,b,j),v in eps.items() if j<=1)
    return pp,qq,eps

def local_repair(v,low_pairs,low_neighbors,high_neighbors,degrees):
    """Exact conditional DP for any overlaps at a two-exposure high vertex."""
    x,y=low_neighbors[v]
    same_pair=low_pairs[x]==y
    endpoints=(x,y) if same_pair else (x,low_pairs[x],y,low_pairs[y])
    sets=[set(high_neighbors[z])-{v} for z in endpoints]+[set(high_neighbors[v])]
    flags=set.union(*sets)
    masks=[tuple(i for i,sset in enumerate(sets) if w in sset) for w in flags]
    dp={(0,)*len(sets):1}
    for mask in masks:
        nxt={}
        for st,w in dp.items():
            nxt[st]=nxt.get(st,0)+3963*w
            ns=tuple(min(2,z+(i in mask)) for i,z in enumerate(st))
            nxt[ns]=nxt.get(ns,0)+1037*w
        dp=nxt
    num=F(0)
    for st,w in dp.items():
        if st[-1]>=2:continue
        a,b=degrees[endpoints[0]],degrees[endpoints[1]]
        i,j,both,none=repair(a,b,*st[:2])
        if not same_pair:
            c,e=degrees[endpoints[2]],degrees[endpoints[3]]
            k=repair(c,e,*st[2:4])[0]
            both,none=i*k,(1-i)*(1-k)
        num+=w*(1-both if st[-1]==0 else none)
    return t*num/5000**len(flags)

def graph_certificate(edges):
    """Exact expectation, dual baseline and signed defects; reject out-of-scope graphs."""
    from collections import Counter
    adj={}
    for x,y in edges:
        assert x!=y and y not in adj.get(x,set())
        adj.setdefault(x,set()).add(y);adj.setdefault(y,set()).add(x)
    assert adj
    seen=set();todo=[next(iter(adj))]
    while todo:
        v=todo.pop()
        if v in seen:continue
        seen.add(v);todo.extend(adj[v]-seen)
    assert len(seen)==len(adj)
    deg={v:len(n) for v,n in adj.items()};hist=Counter(deg.values())
    assert min(hist)>=3 and sorted(deg.values())[(len(deg)+3)//4-1]==9
    M=max(hist.values());low={v for v in adj if deg[v]<=6};high=set(adj)-low
    lnb={v:tuple(adj[v]&low) for v in adj};hnb={v:adj[v]&high for v in adj}
    assert all(len(lnb[v])==1 for v in low)
    assert all(len(lnb[v])==(2 if deg[v]<=13 else 0) for v in high)
    mate={v:lnb[v][0] for v in low}
    pp,qq,eps=all_prices()
    expectation=p*len(high);defects=F(0);local_delta=F(0)
    seen=set()
    for x in low:
        if x in seen:continue
        y=mate[x];seen.update((x,y));j=len(hnb[x]&hnb[y]);a,b=deg[x],deg[y]
        expectation+=sum(costs(a,b,j)[:2]);defects+=eps[a,b,j]
    for v in high:
        d=deg[v]
        if d>=14:expectation+=f(d);continue
        x,y=lnb[v];a,b=deg[x],deg[mate[x]];j=len(hnb[x]&hnb[mate[x]])
        if mate[x]==y:
            base=same(d,(a,b,j))
        else:
            c,e=deg[y],deg[mate[y]];k=len(hnb[y]&hnb[mate[y]])
            base=r(d,s((a,b,j)),s((c,e,k)))
        actual=local_repair(v,mate,lnb,hnb,deg)
        expectation+=actual;local_delta+=actual-base
    baseline=M*(24*p+sum(map(f,range(14,31)))+sum(L.values())+sum(H.values()))
    assert expectation<=baseline+defects+local_delta
    return {'M':M,'expectation':expectation,'baseline':baseline,'low_defects':defects,'signed_local_delta':local_delta,'bound':baseline+defects+local_delta}

def main():
    for d in DS:
        maxcost=max(max(r(d,s(a),s(b))-P[a]-P[b] for a,b in product(Ptypes,Ptypes)),max(same(d,typ)-Q[typ] for typ in Qtypes))
        assert H[d]>=maxcost
    print('H',[int(H[d]*DEN) for d in DS])
    for a,b,j in Ptypes:
        c=sum(costs(a,b,j)[:2]);rhs=L[a]+L[b]-(a-1-j)*P[a,b,j]-(b-1-j)*P[b,a,j]
        if j:rhs-=Q[min(a,b),max(a,b),j]
        assert rhs>=c,(a,b,j,c-rhs)
    for d in DS:
        for a,b in product(Ptypes,Ptypes):assert H[d]+P[a]+P[b]>=r(d,s(a),s(b))
        for typ in Qtypes:assert H[d]+Q[typ]>=same(d,typ)
    assert all(v>=0 for v in L.values()) and all(v>=0 for v in H.values())
    bound=24*p+sum(map(f,range(14,31)))+sum(L.values())+sum(H.values())
    assert bound==F(41905497608038512335813029134615504028810200332508296852981528142726393814076853465424873732746086724625763569141577,4656612873077392578125000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000)
    print('bound',float(bound),bound,'margin',float(9-bound));assert bound<9
    caps=[max(m for m in range(d-1) if F(m,d-2)<=1-t**m) for d in DS]
    assert caps==[1,3,4,6,7,8,9]
    for d,cap in zip(DS,caps):
        assert all((F(m,d-2)<=1-t**m)==(m<=cap) for m in range(d-1))
        assert all(F(k,d-2)<=1-t**k for k in range(cap+1))
    print('allowable m',caps)
    for a,b,x,y in product(A,A,range(3),range(3)):
        v=repair(a,b,x,y)[0]
        assert repair(a,b,min(2,x+1),y)[0]<=v<=repair(a,b,x,min(2,y+1))[0]
        assert repair(a,b,min(2,x+1),min(2,y+1))[0]<=v
    pp,qq,eps=all_prices()
    for d in DS:
        for typ in pp:assert H[d]+2*pp[typ]>=r(d,s(typ),s(typ))
        for typ in qq:assert H[d]+qq[typ]>=same(d,typ)
    for j,c in zip(range(2,6),[F(88,1000),F(85,1000),F(49,1000),F(21,1000)]):
        assert max(v for typ,v in eps.items() if typ[-1]==j)<c
    print('PASS 32 low, 7168 distinct-pair and 70 same-pair inequalities; monotonicity and all-overlap extension')
if __name__=='__main__': main()
