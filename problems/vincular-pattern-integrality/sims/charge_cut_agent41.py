#!/usr/bin/env python3
"""Exact diagnostics for length-five modular charge-cut rounding.
Run: python3 charge_cut_agent41.py
No search or finite computation is a premise of the analytic proof.
"""
from itertools import product
import random


def hit(phase, charge, cut, m):
    return 0 < (cut-phase) % m <= charge


def order_type(u, v):
    a,x=u; b,y=v
    return a,b,(int(x>y) if a==b else 0)


def maximal_edges(G,H):
    out=[]
    for a in range(3):
        for b in range(3):
            if a!=b:
                if a not in G and b not in H:
                    out.append((a,b,0))
            else:
                out.append((a,b,0))
                if a not in G and a not in H:
                    out.append((a,b,1))
    return out


def cuts(m, data, L, R):
    """data[type]=(lambda,b,s); choose cuts by category.
    Only charge phases (plus 0) need be tried, by cutting at min lift.
    Return left vertical and right horizontal cut dictionaries or None.
    """
    nodes=[('L',a) for a in L]+[('R',b) for b in R]
    es=[(a,b,z,l,q,s) for (a,b,z),(l,q,s) in data.items()
        if a in L and b in R and l]
    degrees={n:0 for n in nodes}
    domains={n:{0} for n in nodes}
    for a,b,z,l,q,s in es:
        degrees['L',a]+=1; degrees['R',b]+=1
        domains['L',a].add(s); domains['R',b].add(q)
    nodes.sort(key=lambda n:(-degrees[n],n))
    state={}
    def visit(k):
        if k==len(nodes): return True
        n=nodes[k]
        for t in sorted(domains[n]):
            state[n]=t
            ok=True
            for a,b,z,l,q,s in es:
                r=state.get(('L',a)); c=state.get(('R',b))
                if r is not None and c is not None and hit(q,l,c,m) and hit(s,m-l,r,m):
                    ok=False; break
            if ok and visit(k+1): return True
            del state[n]
        return False
    if not visit(0): return None
    return ({a:state['L',a] for a in L},{b:state['R',b] for b in R})


def test_theta_half():
    # Worst graph: two single distinct guard categories, all 7 possible types.
    # Each edge is absent or forbids exactly one of the four binary cut pairs.
    es=maximal_edges({0},{2})
    assert len(es)==7
    allowed_masks=[]
    for a,b,z in es:
        masks=[(1<<64)-1]
        for q,s in product(range(2),repeat=2):
            masks.append(sum(1<<t for t in range(64)
                             if not (((t>>(3+b))&1)==(q^1) and ((t>>a)&1)==(s^1))))
        allowed_masks.append(masks)
    count=0
    for opts in product(range(5),repeat=7):
        feasible=(1<<64)-1
        for k,o in enumerate(opts): feasible &= allowed_masks[k][o]
        assert feasible, opts
        count+=1
    return count


def exact_type_count(data, g, h, U, V):
    for u,v in product(g,V): assert data[order_type(u,v)][0]==0
    for u,v in product(U,h): assert data[order_type(u,v)][0]==0


def run_fixture(rng, trial):
    m=rng.randint(2,17)
    # Fine bands are disjoint, and interleaving is unrestricted.
    U=[(a,x) for a in range(3) for x in range(10) if x%2==0]
    V=[(b,y) for b in range(3) for y in range(10) if y%2==1]
    # Cycle through all 7x7 nonempty guard-category subsets. Repeat to
    # include all cases, with random fine-band guards and path interiors.
    maskG=(trial%7)+1; maskH=((trial//7)%7)+1
    G={a for a in range(3) if maskG>>a&1}; H={b for b in range(3) if maskH>>b&1}
    g=[rng.choice([u for u in U if u[0]==a]) for a in sorted(G)]
    h=[rng.choice([v for v in V if v[0]==b]) for b in sorted(H)]
    while len(g)<3: g.append(rng.choice([u for u in U if u[0] in G]))
    while len(h)<3: h.append(rng.choice([v for v in V if v[0] in H]))
    rng.shuffle(g); rng.shuffle(h)
    forbidden={order_type(u,v) for u,v in product(g,V)}|{order_type(u,v) for u,v in product(U,h)}
    types={order_type(u,v) for u,v in product(U,V)}
    assert len(types)==12
    data={t:(0 if t in forbidden else rng.randrange(m),rng.randrange(m),rng.randrange(m)) for t in types}
    exact_type_count(data,g,h,U,V)
    # Each path has fixed boundary guard and independent interior label.
    LP=[[[g[i]]+[rng.choice(U) for _ in range(rng.randrange(1,8))]+[g[(i+1)%3]] for _ in range(2)] for i in range(3)]
    RP=[[[h[j]]+[rng.choice(V) for _ in range(rng.randrange(1,8))]+[h[(j+1)%3]] for _ in range(2)] for j in range(3)]
    if len(G)==len(H)==1 and G==H:
        # Non-guard component has zero boundary residue, no cuts required.
        groups=[(G,H,False),(set(range(3))-G,set(range(3))-H,True)]
    else:
        groups=[(set(range(3)),set(range(3)),False)]
    cut_checks=0
    E={}; M={}
    for L,R,direct in groups:
        sol=None if direct else cuts(m,data,L,R)
        if not direct:
            assert sol is not None,(G,H,data)
            vertical,horizontal=sol
            # Exact edgewise rounding, including all same-band repeats.
            for u,v in product(U,V):
                l,b,s=data[order_type(u,v)]; mu=(-l)%m
                if u[0] in L and v[0] in R:
                    ac=int(hit(b,l,horizontal[v[0]],m)); ad=int(hit(s,mu,vertical[u[0]],m))
                    assert l+mu-m*(ac+ad)>=0
                    cut_checks+=1
                if v[0] in R:
                    cut=horizontal[v[0]]; B=(b-cut)%m
                    ell=l-m*int(hit(b,l,cut,m))
                    for up in U:
                        bp=data[order_type(up,v)][1]; Bp=(bp-cut)%m
                        C=(l+b-bp)%m
                        assert (C-ell-B+Bp)>=0 and (C-ell-B+Bp)%m==0
                        cut_checks+=1
                if u[0] in L:
                    cut=vertical[u[0]]; S=(s-cut)%m
                    mm=mu-m*int(hit(s,mu,cut,m))
                    for vp in V:
                        sp=data[order_type(u,vp)][2]; Sp=(sp-cut)%m
                        D=(mu+s-sp)%m
                        assert (D-mm-S+Sp)>=0 and (D-mm-S+Sp)%m==0
                        cut_checks+=1
        for i,j,x,y in product(range(3),range(3),range(2),range(2)):
            lpath=LP[i][x]; rpath=RP[j][y]
            e=0; boundary=0
            for v in rpath[:-1]:
                if v[0] not in R: continue
                for u,up in zip(lpath,lpath[1:]):
                    l,b,_=data[order_type(u,v)]; bp=data[order_type(up,v)][1]
                    e+=(l+b-bp)%m
                b0=data[order_type(lpath[0],v)][1]; b1=data[order_type(lpath[-1],v)][1]
                if direct: assert b0==b1
                else:
                    cut=horizontal[v[0]]; boundary+=(b0-cut)%m-(b1-cut)%m
            for u in lpath[:-1]:
                if u[0] not in L: continue
                for v,vp in zip(rpath,rpath[1:]):
                    l,_,s=data[order_type(u,v)]; sp=data[order_type(u,vp)][2]
                    e+=(-l+s-sp)%m
                s0=data[order_type(u,rpath[0])][2]; s1=data[order_type(u,rpath[-1])][2]
                if direct: assert s0==s1
                else:
                    cut=vertical[u[0]]; boundary+=(s0-cut)%m-(s1-cut)%m
            z=e-boundary
            assert z>=0 and z%m==0,(G,H,data,i,j,x,y,e,boundary)
            k=i,j,x,y; E[k]=E.get(k,0)+e; M[k]=M.get(k,0)+z
    for xx in product(range(2),repeat=3):
        for yy in product(range(2),repeat=3):
            assert sum(E[i,j,xx[i],yy[j]] for i,j in product(range(3),repeat=2))==sum(M[i,j,xx[i],yy[j]] for i,j in product(range(3),repeat=2))
    return cut_checks,36,64


def main():
    rng=random.Random(4120261206)
    h=test_theta_half()
    cs=ps=ks=0
    for t in range(490):
        a,b,c=run_fixture(rng,t); cs+=a; ps+=b; ks+=c
    print('PASS half-integral theta clause systems:',h)
    print('PASS 490 rational rank-band cyclic fixtures (all 49 guard-category pairs), edge/cell checks:',cs,'pair tables:',ps,'full kernels:',ks)

if __name__=='__main__': main()
