#!/usr/bin/env python3
"""Exact degree/parity factor certificates for budgeted residual parity repair.

Requires networkx (tested 3.6.1), and the sibling path-switch checker for
literal simple-graph quotient/lifting helpers. All computations integral.
"""
from collections import defaultdict
from itertools import combinations
from random import Random
import networkx as nx
from palette_path_switch_agent36 import (incidence, components, red_parity,
    vertex_spins, SimpleExample)


def parity_factor(n, edges, low, high):
    """Tutte-style incidence matching reduction; return selected edge IDs."""
    adj = incidence(n, edges)
    G = nx.Graph(); G.add_nodes_from(range(2 * len(edges)))
    ports = [[] for _ in range(n)]
    for i, (u, v) in enumerate(edges):
        x, y = 2*i, 2*i+1
        ports[u].append(x); ports[v].append(y); G.add_edge(x,y)
    next_id = 2 * len(edges)
    for v in range(n):
        d = len(adj[v]); g,f = low[v],high[v]
        f = min(f, d-((d-g)%2))
        if not (0 <= g <= f <= d and (f-g)%2 == 0): return None
        mandatory = range(next_id,next_id+d-f); next_id += d-f
        optional = range(next_id,next_id+f-g); next_id += f-g
        for x in list(mandatory)+list(optional):
            G.add_node(x)
            G.add_edges_from((x,y) for y in ports[v])
        G.add_edges_from(combinations(optional,2))
    M = nx.algorithms.matching.max_weight_matching(G,maxcardinality=True)
    if len(M)*2 != len(G): return None
    sel = {min(x,y)//2 for x,y in M if x//2 == y//2 and max(x,y)<2*len(edges)}
    # The only pairs of incidence vertices that can match are real edges.
    degree = [0]*n
    for e in sel:
        u,v=edges[e]; degree[u]+=1;degree[v]+=1
    assert all(low[v]<=degree[v]<=high[v] and (degree[v]-low[v])%2==0 for v in range(n))
    return sel


def degrees(n, edges, selected=None):
    d=[0]*n
    for i,(u,v) in enumerate(edges):
        if selected is None or i in selected: d[u]+=1;d[v]+=1
    return d


def support_factor(n, support, base, cid, pin_cap, budget, bad):
    """Return negative support edge IDs, deviations, and token counts.

    A token at an original pin can increase or decrease its negative degree.
    The common component dummy has the required parity and bounded degree.
    """
    nc=len(budget); assert len(bad)==nc
    E=list(support); lo=list(base); hi=list(base)
    lo+=list(bad); hi += [k-((k-e)%2) for k,e in zip(budget,bad)]
    # Vertices n..n+nc-1 are component dummies.
    for v in range(n):
        c=cid[v]; b=min(pin_cap[v],budget[c])
        assert b>=0
        lo[v]+=b;hi[v]+=b
        for _ in range(b):
            # Positive edge selects a decrease.
            E.append((v,n+c))
            # Negative two-incidence pair selects an increase at its dummy.
            w=len(lo); lo.append(1);hi.append(1)
            E.extend([(n+c,w),(w,v)])
    sel=parity_factor(len(lo),E,lo,hi)
    if sel is None:return None
    F={i for i in sel if i<len(support)}
    a=degrees(n,support,F);delta=[x-y for x,y in zip(a,base)]
    cost=[0]*nc; parity=[0]*nc
    for v,x in enumerate(delta):
        assert abs(x)<=pin_cap[v]
        cost[cid[v]]+=abs(x);parity[cid[v]]^=x%2
    assert all(x<=k for x,k in zip(cost,budget)) and parity==list(bad)
    return F,delta,cost


def brute_support(n,support,base,cid,pin_cap,budget,bad):
    for m in range(1<<len(support)):
        F={i for i in range(len(support)) if m>>i&1}
        a=degrees(n,support,F);delta=[x-y for x,y in zip(a,base)]
        if any(abs(x)>y for x,y in zip(delta,pin_cap)):continue
        cost=[0]*len(budget);parity=[0]*len(budget)
        for v,x in enumerate(delta):
            cost[cid[v]]+=abs(x);parity[cid[v]]^=x%2
        if parity==list(bad) and all(x<=k for x,k in zip(cost,budget)):
            return F,delta,cost
    return None


def exact_connectivity(n, R, C):
    """Tiny exact cut census, for diagnostics only."""
    if len(C)==1:return 0
    cv=set(C);edge=[(u,v) for u,v in R if u in cv]
    assert all(v in cv for u,v in edge)
    ix={v:i for i,v in enumerate(C)}
    ep=[(ix[u],ix[v]) for u,v in edge]
    return min(sum(((mask>>u)^(mask>>v))&1 for u,v in ep)
               for mask in range(1,1<<(len(C)-1)))


def solve(n,edges,p,S,target,free_base=None,lambdas=None,forced=None,star_normal=None):
    """Budgeted repair. S is a fixed removable skeleton of edge IDs.

    target maps pinned vertex to required integer spin. All unpinned baseline
    negative counts in S are fixed (default 0). lambdas may be supplied as
    rigorously known lower bounds, or found by exact tiny cut enumeration.
    forced optionally supplies an explicit negative-edge set within S.
    """
    S=set(S);si=sorted(S);ri=[i for i in range(len(edges)) if i not in S]
    E=[edges[i] for i in si];R=[edges[i] for i in ri]
    ds=degrees(n,E);dr=degrees(n,R);d=[a+b for a,b in zip(ds,dr)]
    assert sum(p)%2==0
    assert all(dr[v]%2==0 and (target[v]-(2*p[v]-d[v]))%4==0 for v in target)
    cid,cs=components(n,R)
    if lambdas is None:lambdas=[exact_connectivity(n,R,C) for C in cs]
    assert len(lambdas)==len(cs)
    base=list(free_base or [0]*n)
    for v,z in target.items():base[v]=(ds[v]-z)//2
    q0=[(p[v]-ds[v]+base[v])%2 for v in range(n)]
    assert all(q0[v]==dr[v]//2%2 for v in target)
    bad=[sum(q0[v] for v in C)%2 for C in cs]
    budget=[]
    for i,C in enumerate(cs):
        l=lambdas[i]
        if len(C)==1:
            assert l==0;budget.append(0)
        else:
            assert l>=2
            budget.append((l+1)//2 if any(v not in target for v in C) else 1)
    cap=[dr[v]//2 if v in target else 0 for v in range(n)]
    if forced is None:
        ans=support_factor(n,E,base,cid,cap,budget,bad)
        if ans is None:return None
        F,delta,cost=ans
    else:
        F={i for i,e in enumerate(si) if e in forced}
        a=degrees(n,E,F);delta=[x-y for x,y in zip(a,base)]
        cost=[0]*len(cs)
        for v,x in enumerate(delta):
            assert abs(x)<=cap[v];cost[cid[v]]+=abs(x)
        assert all(x<=k for x,k in zip(cost,budget))
        assert [x%2 for x in cost]==bad
    q=[(q0[v]+delta[v])%2 for v in range(n)]
    assert all(sum(q[v] for v in C)%2==0 for C in cs)
    lo=[];hi=[]
    for v in range(n):
        if v in target:lo.append(dr[v]//2+delta[v]);hi.append(lo[-1])
        else:lo.append(q[v]);hi.append(dr[v]-(dr[v]-q[v])%2)
    if star_normal is None:
        red=parity_factor(n,R,lo,hi)
    else:
        # Dense family: all edges outside the normal star can be negative.
        red=set(); links=[[] for _ in range(n)]
        for i,(u,v) in enumerate(R):
            if u==star_normal:links[v].append(i)
            elif v==star_normal:links[u].append(i)
        for v in range(n):
            if v!=star_normal:
                assert 0<=lo[v]<=len(links[v]);red.update(links[v][:lo[v]])
        rr=degrees(n,R,red)
        assert all(lo[v]<=rr[v]<=hi[v] and (rr[v]-lo[v])%2==0 for v in range(n))
    assert red is not None,('Lovasz budget certificate failure',n,edges,p,S,target,base,delta,lo,hi)
    spin=[0]*len(edges)
    for j,e in enumerate(si):spin[e]=-1 if j in F else 1
    for j,e in enumerate(ri):spin[e]=1 if j in red else -1
    assert red_parity(n,edges,spin)==p
    z=vertex_spins(n,edges,spin)
    assert all(z[v]==t for v,t in target.items())
    return spin,{'bad':bad,'budget':budget,'cost':cost,'delta':delta,'negative':{si[j] for j in F}}


class BranchingExample(SimpleExample):
    def __init__(self,r,dense=False):
        assert r>=2 and r%2==0
        self.r=r;self.dense=dense
        aL=[0,1];aR=list(range(2,2*r+2));b0=2*r+2
        bL=list(range(b0+1,b0+r+1));bR=list(range(b0+r+1,b0+3*r+1));z=b0+3*r+1
        self.c=[0,0]+[1]*(2*r)+[1]*(r+1)+[0]*(2*r)+[0]
        assert len(self.c)==z+1==5*r+4
        self.K=set(range(z+1));self.U={0,1,b0,*bL}
        self.edges=[(u,v) for u in aL for v in aR]
        for i,u in enumerate(bL):
            x,y=bR[2*i:2*i+2];self.edges += [(b0,x),(x,u),(u,y),(y,b0)]
        self.edges += [(aR[-2],bR[-1]),(aR[-1],z)]
        self.clusters=[];self.normal_parities=[]
        self.FA=[(aL[i//(r-1)],v) for i,v in enumerate(aR[:-2])]
        self.FB=[(b0,bR[2*i]) for i in range(r-1)]
        if dense:
            # One exterior odd-degree cycle, with exactly one cross edge at
            # each cycle vertex. 4r-4 or more edges from each K vertex.
            want=[0]*2+[1]*(2*r)+[0]*(r+1)+[1]*(2*r)+[1]
            d=degrees(len(self.c),self.edges);L0=4*r-4
            cnt=[L0+(2*want[v]-d[v]-L0)%4 for v in range(len(d))]
            stubs=[v for v,a in enumerate(cnt) for _ in range(a)]
            assert len(stubs)%4==2
            st=len(self.c);L=len(stubs);self.c += [i%2 for i in range(L)]
            self.edges += [(st+i,st+(i+1)%L) for i in range(L)]
            self.edges += [(v,st+i) for i,v in enumerate(stubs)]
            self.clusters.append(list(range(st,st+L)));self.normal_parities.append(1)
            self.lambda_lower=L0
        else:
            self.gadget(aR[-2],bR[-1],1);self.gadget(aR[-1],z,1)
            for v in (aR[-2],aR[-1],bR[-1]):self.gadget(v,v,0)
            for v in bL:self.gadget(v,v,1)
            for v in aR[:-2]+[bR[2*i] for i in range(r-1)]:
                self.gadget(v,v,1);self.gadget(v,v,0)
            assert len(self.c)==41*r-2 and len(self.edges)==58*r-6


def branching_trials():
    trials=edges_tested=0
    for dense,rs in [(False,[2,4,6,8,12,16]),(True,[2,4,6,8,12,16,24,32])]:
        for r in rs:
            ex=BranchingExample(r,dense)
            for flip in (False,True):
                qe,p,D0,D1,idx,fullp=ex.quotient(flip);n=len(p)
                pins={v:0 for i in D0 for v in qe[i]};pins.update({v:2 for i in D1 for v in qe[i]})
                R=[e for i,e in enumerate(qe) if i not in set(D1)]
                _,cs=components(n,R)
                lambdas=[ex.lambda_lower if dense else (2 if len(C)>1 else 0) for C in cs]
                F0={tuple(sorted(e)) for e in (ex.FB if flip else ex.FA)}
                forced={i for i,e in enumerate(qe) if tuple(sorted(e)) in F0}
                # Independently solve the degree gadget for smaller examples;
                # explicit F for larger ones keeps the matching census bounded.
                ans=solve(n,qe,p,D1,pins,lambdas=lambdas,forced=None if r<=6 and (not dense or r==2) else forced,star_normal=n-1 if dense and r>2 else None)
                assert ans is not None
                spin,info=ans;labels=ex.lift(idx,spin,fullp)
                # The actual selected support must repair the unbalanced shores.
                shore_diff=(r-1 if flip else 2*r-2)
                assert sum(info['cost'])>=shore_diff
                if not dense:assert sum(info['bad'])==shore_diff and sum(info['cost'])==shore_diff
                if dense:assert len(cs)==1 and info['budget'][0]>=shore_diff
                # Also check the explicit constructive support on every example.
                witness=solve(n,qe,p,D1,pins,lambdas=lambdas,forced=forced,star_normal=n-1 if dense else None)
                assert witness is not None;ex.lift(idx,witness[0],fullp)
                print('branch',r,'dense',int(dense),'flip',int(flip),'vertices',len(ex.c),'edges',len(ex.edges),'bad',sum(info['bad']),'deviation cost',sum(info['cost']),'capacity',sum(info['budget']))
                trials+=1;edges_tested+=2*len(labels)
    return trials,edges_tested


def random_gadget_trials():
    rng=Random(3612072);good=0
    for _ in range(500):
        n=rng.randrange(2,8);m=rng.randrange(0,11)
        E=[tuple(rng.sample(range(n),2)) for _ in range(m)]
        nc=rng.randrange(1,min(n,4)+1);cid=[i%nc for i in range(n)];rng.shuffle(cid)
        d=degrees(n,E);base=[rng.randrange(-1,x+2) for x in d]
        cap=[rng.randrange(0,3) for _ in range(n)];budget=[rng.randrange(0,5) for _ in range(nc)];bad=[rng.randrange(2) for _ in range(nc)]
        a=support_factor(n,E,base,cid,cap,budget,bad);b=brute_support(n,E,base,cid,cap,budget,bad)
        assert (a is None)==(b is None),(E,base,cid,cap,budget,bad,a,b)
        good+=a is not None
    return good


def random_residual_trials():
    rng=Random(3612073);count=odd=0
    for _ in range(250):
        n=rng.randrange(3,9);R=[(i,(i+1)%n) for i in range(n)]
        # Random extra edges: residual stays bridgeless, often non-Eulerian.
        R += [tuple(rng.sample(range(n),2)) for j in range(rng.randrange(0,10))]
        l=exact_connectivity(n,R,list(range(n)));dr=degrees(n,R)
        eligible=[v for v in range(n) if dr[v]%2==0]
        if not eligible:continue
        P=set(rng.sample(eligible,rng.randrange(1,len(eligible)+1)))
        cap=(l+1)//2 if len(P)<n else 1
        E=[tuple(rng.sample(range(n),2)) for j in range(rng.randrange(1,12))]
        ds=degrees(n,E);a=degrees(n,E,{i for i in range(len(E)) if rng.randrange(2)})
        delta=[0]*n
        for j in range(cap):
            if rng.randrange(2):
                v=rng.choice(list(P));step=rng.choice([-1,1])
                if abs(delta[v]+step)<=dr[v]//2:delta[v]+=step
        base=[a[v]-delta[v] for v in range(n)];target={v:ds[v]-2*base[v] for v in P}
        q0=[dr[v]//2%2 if v in P else rng.randrange(2) for v in range(n)]
        if (sum(q0)+sum(delta))%2:
            free=[v for v in range(n) if v not in P]
            if free:q0[free[0]]^=1
            else:continue
        p=[(q0[v]+ds[v]-base[v])%2 for v in range(n)]
        assert sum(p)%2==0
        ans=solve(n,E+R,p,range(len(E)),target,free_base=base,lambdas=[l]);assert ans is not None
        count+=1;odd+=any(x%2 for x in dr)
    return count,odd


def odd_ambient_trial():
    # All K vertices odd; residual has odd nonpins from two extra pairs.
    K=list(range(8));left=K[:3];right=K[3:]
    E=[(u,v) for u in left for v in right];c=[0]*3+[1]*5;U=set(left)
    # Each K vertex gets four boundary edges, except vertex 0 gets eight.
    # Pair stubs across distinct K vertices to make exterior degree-four cycle.
    stubs=[v for v in K for _ in range(8 if v==0 else 4)];L=len(stubs)//2
    assert L==18
    pairs=list(zip(stubs[:L],stubs[L:]));assert all(u!=v for u,v in pairs)
    R=[(8+i,8+(i+1)%L) for i in range(L)]
    for i,(u,v) in enumerate(pairs):R += [(u,8+i),(v,8+i)]
    c += [i%2 for i in range(L)]
    for _ in range(2):
        a=len(c);c += [0,1];R += [(a,a+1),(a,8),(a,9),(a+1,8),(a+1,9)]
    edges=E+R;n=len(c);d=degrees(n,edges)
    H=[(u,v) for u,v in edges if d[u]%2==d[v]%2]
    assert all(c[u]!=c[v] for u,v in H) and all(len(C)%2==0 for C in components(n,H)[1])
    assert sum(c)%2==0 and sum(x//2 for x in d)%2==1
    cp=[x^(v in U) for v,x in enumerate(c)]
    p=[(cp[v]-d[v]//2)%2 for v in range(n)]
    assert all((d[u]-d[v])%4==2 for u,v in E)
    target={v:1 for v in K};ans=solve(n,edges,p,range(len(E)),target,lambdas=[2]);assert ans is not None
    spin,info=ans;W=[2*d[v]+z for v,z in enumerate(vertex_spins(n,edges,spin))]
    assert all((W[u]-W[v])%8 for u,v in edges)
    assert sum(info['cost'])==1 and sum(info['bad'])==1
    print('odd ambient / nonEulerian residual:',n,'vertices',len(edges),'edges, deviations',sum(info['cost']))
    return len(edges)

if __name__=='__main__':
    print('PASS 500 exact support gadget/brute comparisons; feasible',random_gadget_trials())
    print('PASS randomized actual residual certificates:',random_residual_trials())
    print('PASS branching trials:',branching_trials())
    print('PASS odd ambient:',odd_ambient_trial())
