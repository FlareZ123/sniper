"""Polynomial DP for min/max sum degree^a eccentricity^b in unicyclic graphs.
Exact Fraction arithmetic for integer exponents. Optional exact girth/maximum
 degree. The recurrence itself applies to arbitrary real exponents.
"""
from functools import lru_cache
from fractions import Fraction as Q
from itertools import product
from typing import NamedTuple


class Opt(NamedTuple):
    lo: Q
    hi: Q
    lw: tuple
    hw: tuple


ZERO=Opt(Q(0),Q(0),(),())


def combine(x,y):
    return Opt(x.lo+y.lo,x.hi+y.hi,x.lw+y.lw,x.hw+y.hw)


def save(tab,key,z):
    prev=tab.get(key)
    if prev is None:
        tab[key]=z
    else:
        tab[key]=Opt(min(prev.lo,z.lo),max(prev.hi,z.hi),
                     z.lw if z.lo<prev.lo else prev.lw,
                     z.hw if z.hi>prev.hi else prev.hw)


def put(tab, key, lo, hi):
    prev=tab.get(key)
    tab[key]=(lo,hi) if prev is None else (min(prev[0],lo),max(prev[1],hi))


def merge_sizes(x,y,n):
    z={}
    for (s,m),u in x.items():
        for (t,k),v in y.items():
            if s+t<=n:
                save(z,(s+t,m|k),combine(u,v))
    return z


def solve(n,D,a,b,girth=None,Delta=None,witness=False,phi=None):
    if n<3 or D<1 or D>=n or (Delta is not None and not 2<=Delta<n):
        return None
    maxdeg=n-1 if Delta is None else Delta
    goal=1|(2 if Delta is not None else 0)
    if phi is None:
        if not isinstance(a,int) or not isinstance(b,int):
            raise ValueError("Exact implementation requires integer a,b or rational cost table phi")
        f=[None]+[Q(d)**a for d in range(1,n)]
        g=[None]+[Q(e)**b for e in range(1,D+1)]
        cost=lambda d,e:f[d]*g[e]
    else:
        cost=lambda d,e:Q(phi[d,e])

    def flag(d,e):
        return (1 if e==D else 0)|(2 if Delta is not None and d==Delta else 0)

    @lru_cache(None)
    def forest(total,count,hmax,e,need):
        # Ordered child subtrees of prescribed total size and count.
        # At least need child heights must equal hmax.
        if count==0:
            return {0:ZERO} if total==0 and need==0 else {}
        if total<count or need>count or hmax<0 or e>D or total<count+need*hmax:
            return {}
        out={}
        for h in range(min(hmax,D-e,total-count)+1):
            nextneed=max(0,need-(h==hmax))
            for s in range(h+1,total-count+2):
                x=tree(s,h,e,1)
                if not x:continue
                y=forest(total-s,count-1,hmax,e,nextneed)
                for i,u in x.items():
                    for j,v in y.items():
                        save(out,i|j,combine(u,v))
        return out

    @lru_cache(None)
    def tree(s,h,e,p):
        # p fixed external degree: 1 for a noncycle node, 2 at cycle root.
        # e is its farthest distance outside this rooted subtree.
        if h<0 or s<h+1 or e<1 or e+h>D or p>maxdeg:
            return {}
        if h==0:
            if s!=1:return {}
            val=cost(p,e)
            return {flag(p,e):Opt(val,val,((),),((),))}
        out={}
        root_e=max(h,e)
        e_other=max(e,h)+1
        def add(d,entries):
            if d>maxdeg:return
            val=cost(d,root_e); mask=flag(d,root_e)
            for m,z in entries.items():
                save(out,m|mask,Opt(z.lo+val,z.hi+val,(z.lw,),(z.hw,)))
        # Only one child, necessarily the unique tallest.
        add(p+1,tree(s-1,h-1,e+1,1))
        # At least two equally tallest branches.
        for k in range(2,min(s-1,maxdeg-p)+1):
            add(p+k,forest(s-1,k,h-1,e_other,2))
        # Unique tallest, and at least one other branch with depth r.
        for r in range(1,h):
            e_top=max(e,r)+1
            for u in range(h,s-1):
                top=tree(u,h-1,e_top,1)
                if not top:continue
                rem=s-1-u
                for k in range(1,min(rem,maxdeg-p-1)+1):
                    others=forest(rem,k,r-1,e_other,1)
                    ent={}
                    for m,z in top.items():
                        for j,v in others.items():
                            save(ent,m|j,combine(z,v))
                    add(p+k+1,ent)
        return out

    def cycle(glen,H):
        q=glen//2
        columns=[(i,i+q) for i in range(q)]
        if glen%2:columns[-1]=columns[-1]+(2*q,)
        m=len(columns)
        maxsize=n-glen+1

        def extend(i,prev=None):
            # The envelope is 1-Lipschitz along both tracks. On odd cycles
            # the third entry of the last column is adjacent to its second.
            if prev is None:
                rows=[range(-1,H+1),range(H+1)]
            else:
                rows=[range(max(0,v-1),min(H,v+1)+1) for v in prev[:2]]
            for x,y in product(*rows):
                if len(columns[i])==2:
                    yield (x,y)
                else:
                    for z in range(max(0,y-1),min(H,y+1)+1):
                        yield (x,y,z)

        def wrap(last,first):
            return abs(last[0]-first[1])<=1 and abs(last[-1]-first[0])<=1

        def distance(i,j):
            z=abs(i-j);return min(z,glen-z)

        @lru_cache(None)
        def local(i,prev,cur,nex):
            # In the two-column case prev=nex, hence overlapping maps agree.
            vals=dict(zip(columns[(i-1)%m],prev))
            vals.update(zip(columns[i],cur))
            vals.update(zip(columns[(i+1)%m],nex))
            acc={(0,0):ZERO}
            for j in columns[i]:
                adj=max(vals[(j-1)%glen],vals[(j+1)%glen])-1
                gj=vals[j]
                if j==0:
                    if gj!=adj:return {}
                    heights=[H]
                else:
                    if gj<adj:return {}
                    heights=[gj] if gj>adj else range(gj+1)
                # Envelope excluding tallest root 0. For odd cycles two antipodes.
                e=q+vals[(j+q)%glen]
                if glen%2:e=max(e,q+vals[(j+q+1)%glen])
                if j!=0:e=max(e,H+distance(j,0))
                tab={}
                for h in heights:
                    for s in range(h+1,maxsize+1):
                        for mask,z in tree(s,h,e,2).items():
                            save(tab,(s,mask),Opt(z.lo,z.hi,((j,z.lw[0]),),((j,z.hw[0]),)))
                acc=merge_sizes(acc,tab,n)
                if not acc:return {}
            return acc

        out={}
        if m==1:
            for a0 in extend(0):
                if abs(a0[0]-a0[1])>1 or abs(a0[-1]-a0[0])>1:continue
                z=local(0,a0,a0,a0)
                if (n,goal) in z:save(out,0,z[n,goal])
        elif m==2:
            for a0 in extend(0):
              for a1 in extend(1,a0):
                if not wrap(a1,a0):continue
                z=merge_sizes(local(0,a1,a0,a1),local(1,a0,a1,a0),n)
                if (n,goal) in z:save(out,0,z[n,goal])
        else:
            for a0 in extend(0):
              for a1 in extend(1,a0):
                # Finalized contributions of columns 1..i-2, keep last two.
                dp={(a0,a1):{(0,0):ZERO}}
                for i in range(2,m):
                    ndp={}
                    for (prev,cur),tab in dp.items():
                        for nex in extend(i,cur):
                            z=merge_sizes(tab,local(i-1,prev,cur,nex),n)
                            if not z:continue
                            dest=ndp.setdefault((cur,nex),{})
                            for key,v in z.items():save(dest,key,v)
                    dp=ndp
                    if not dp:break
                for (prev,cur),tab in dp.items():
                    if not wrap(cur,a0):continue
                    z=merge_sizes(tab,local(m-1,prev,cur,a0),n)
                    z=merge_sizes(z,local(0,cur,a0,a1),n)
                    if (n,goal) in z:save(out,0,z[n,goal])
        return out.get(0)

    best={}
    lengths=[girth] if girth is not None else range(3,min(n,2*D+1)+1)
    for glen in lengths:
        if not 3<=glen<=n or glen//2>D:continue
        for H in range(min(n-glen,D-glen//2)+1):
            z=cycle(glen,H)
            if z is not None:save(best,0,z)
    z=best.get(0)
    if z is None:return None
    return z if witness else (z.lo,z.hi)


def edges(shape):
    """Convert indexed cycle-root shapes from a witness into an edge list."""
    roots=dict(shape); g=len(roots)
    assert set(roots)==set(range(g))
    out=[(i,(i+1)%g) for i in range(g)]
    next_label=g
    def attach(v,children):
        nonlocal next_label
        for subtree in children:
            u=next_label;next_label+=1
            out.append((v,u));attach(u,subtree)
    for i in range(g):attach(i,roots[i])
    return out


if __name__=='__main__':
    import networkx as nx
    from time import perf_counter
    import sys
    upper=int(sys.argv[1]) if len(sys.argv)>1 else 8
    ps=[(-1,1),(-2,-1),(2,1),(1,-2),(0,0)]
    count=0; t0=perf_counter()
    for n in range(3,upper+1):
        ref={}
        ref_all={}
        for T in nx.nonisomorphic_trees(n):
            for u,v in list(nx.non_edges(T)):
                T.add_edge(u,v)
                deg=dict(T.degree());ecc=nx.eccentricity(T)
                D=max(ecc.values());Delta=max(deg.values());glen=len(nx.cycle_basis(T)[0])
                for a,b in ps:
                    val=sum(Q(deg[w])**a*Q(ecc[w])**b for w in T)
                    put(ref,(D,a,b,glen,Delta),val,val)
                    put(ref_all,(D,a,b),val,val)
                T.remove_edge(u,v)
        for (D,a,b,glen,Delta),v in sorted(ref.items()):
            z=solve(n,D,a,b,glen,Delta,witness=True)
            assert (z.lo,z.hi)==v,(n,D,a,b,glen,Delta,z,v)
            for val,shape in [(z.lo,z.lw),(z.hi,z.hw)]:
                G=nx.Graph(edges(shape)); assert G.number_of_nodes()==n
                ecc=nx.eccentricity(G);deg=dict(G.degree())
                assert max(ecc.values())==D and max(deg.values())==Delta
                assert len(nx.cycle_basis(G))==1 and len(nx.cycle_basis(G)[0])==glen
                assert sum(Q(deg[w])**a*Q(ecc[w])**b for w in G)==val
            count+=1
        for (D,a,b),v in sorted(ref_all.items()):
            z=solve(n,D,a,b,witness=True)
            assert (z.lo,z.hi)==v,(n,D,a,b,z,v)
            for val,shape in [(z.lo,z.lw),(z.hi,z.hw)]:
                G=nx.Graph(edges(shape)); assert G.number_of_nodes()==n
                ecc=nx.eccentricity(G);deg=dict(G.degree())
                assert max(ecc.values())==D and len(nx.cycle_basis(G))==1
                assert sum(Q(deg[w])**a*Q(ecc[w])**b for w in G)==val
            count+=1
        print(n,count,'PASS elapsed',round(perf_counter()-t0,2),flush=True)
    print('PASS',count,'exact extrema comparisons')
