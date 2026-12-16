"""Exact high-overlap one-round capacity for k sufficiently large relative to excess."""
from itertools import combinations
from fractions import Fraction
from math import comb
from psd_overlap_capacity_agent10 import graph, components, run, high
from psd_fixed_time_overlap_agent10 import add
from psd_near_serial_overlap_agent10 import solve, check


def family(k,e):
    if e==0:
        a,S,T,order=high(k)
        return a,S,T,[{v} for v in order]
    assert 1<=e<=k-3
    r=k-e
    g,S0,T0,O=high(r)
    a=graph(len(g)+e,[(u+e,v+e) for u in g for v in g[u] if u<v])
    S=set(range(k)); s,w=k-1,k-2; I0=next(iter(T0-S0))+e
    # S edges among shared blue vertices do not matter. The final Gram proof selects them.
    for u,v in combinations(range(k-1),2):a[u].add(v);a[v].add(u)
    order=[]; tails=set()
    for i in range(e):
        H=[h for h in range(i+1,k-2) if i!=0 or h!=e]
        Q=add(a,[e if i==0 else i-1,*H,[i,s],[w,s]])
        order.extend(Q[:-1]);tails.add(Q[-1])
    x=order.pop(0)
    z=add(a,[e-1])[0]
    a[z].add(I0);a[I0].add(z)
    order.extend([z,I0]);order.extend(v+e for v in O[:-1]);tails.add(O[-1]+e)
    return a,S,(S-{s})|{x},[{v} for v in order]+[tails]


def gram(a,S):
    k=len(S);s,w=k-1,k-2;R=sorted(set(a)-S)
    lam=1+max(len(a[v]-S) for v in R)
    A=[[lam if u==v else -int(v in a[u]) for v in R] for u in R]
    b={h:[Fraction(int(h in a[v])) for v in R] for h in S}
    u=solve(A,b[s]);assert all(v>0 for v in u)
    for h in range(k-2):
        I=[i for i,v in enumerate(b[h]) if v]
        assert len(I)>=2
        b[h][I[-1]]=-sum(u[i] for i in I[:-1])/u[I[-1]]
    X={h:solve(A,b[h]) for h in S};c={v:set(a[v]) for v in a}
    for i,j in combinations(S,2):
        z=sum(x*y for x,y in zip(b[i],X[j]))
        if j==s:assert bool(z)==(i==w)
        c[i].discard(j);c[j].discard(i)
        if z:c[i].add(j);c[j].add(i)
    return c


def upper_case(a,S,T,slow):
    k=len(S);e=len(a)-k-len(slow);s=next(iter(S-T));x=next(iter(T-S))
    C=list(components(a,set(a)-S));large=[D for D in C if D-T]
    q=len(large);assert q<=e+2
    target=(e+3)*k-comb(e+2,2)
    if k>=comb(e+2,2)+3:assert len(a)<=target
    if q!=e+2 or min(map(len,large))<3:return 0
    r=next(i for i,R in enumerate(slow) if s in R)
    if r<2:return 0
    # Equality of the component/excess charge: no early large component and no
    # nonsingleton round until the round immediately before s.
    assert all(len(R)==1 for R in slow[:r-1])
    B=set(T);entry=[];spent=set();label={v:i for i,D in enumerate(C) for v in D}
    for R in slow[:r+1]:
        W=set(a)-B
        assert len(list(components(a,W)))==1
        for j in sorted({label[v] for v in R-S}-set(entry)):
            D=C[j]
            assert not (set().union(*(a[v] for v in D-{x}))&spent)
            if x not in D:
                h=next(h for h in S&B-spent if len(a[h]&W)==1 and (a[h]&W)<=(R&D))
                spent.add(h)
            entry.append(j)
        B|=R
    assert len(entry)==q
    assert sum(len(a[s]&D)==1 for D in large)<=1
    assert len(a)<=target
    return 1


def main():
    fam=cert=upper=0
    for k in range(3,31):
        for e in range(k-2):
            a,S,T,O=family(k,e)
            assert len(a)==(e+3)*k-comb(e+2,2)
            assert len(S&T)==k-1
            check(a,S,T,k,1,e,O);fam+=1
            upper+=upper_case(a,S,T,run(a,T))
            if len(a)<=24 and k<=8:
                b=gram(a,S);check(b,S,T,k,1,e,O);cert+=1
    print('PASS exact-family schedules, rational Gram checks, saturated upper cases:',fam,cert,upper,flush=True)
    import sys
    if '--atlas' in sys.argv:
        import networkx as nx
        pairs=c=0
        for G in nx.graph_atlas_g():
            if len(G)<2 or not nx.is_connected(G):continue
            a=graph(len(G),G.edges())
            for k in range(1,len(a)):
                seeds=[]
                for S in combinations(a,k):
                    S=set(S);R=run(a,S)
                    if R:seeds.append((S,R))
                if seeds:break
            for S,R in seeds:
                if len(R)!=1:continue
                for T,O in seeds:
                    if len(S&T)!=k-1:continue
                    c+=upper_case(a,S,T,O);pairs+=1
        print('PASS atlas one-round high-overlap minimum-seed pairs, saturated upper cases:',pairs,c)


if __name__=='__main__':main()
