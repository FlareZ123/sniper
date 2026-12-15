#!/usr/bin/env python3
"""Independent exact enumeration of count profiles and literal/fiber witnesses.
The reference caps only the proposed escape coordinates, computes actual
sink SCCs and checks persistence. This loses no normalized sink profile:
every edge leaving one raises an actual escape cap. It does NOT assume
escape rigidity or the common-predecessor characterization.
"""
from itertools import combinations, product
from random import Random
from collections import Counter
import argparse, json


def tournament(n, code):
    a = [0]*n
    for bit,(i,j) in enumerate(combinations(range(n),2)):
        if code>>bit&1: a[i]|=1<<j
        else: a[j]|=1<<i
    return tuple(a)


def arc(a,i,j): return bool(a[i]>>j&1)


def vertices(mask):
    while mask:
        b=mask&-mask; yield b.bit_length()-1; mask^=b


def transitive(a, mask):
    return not any((arc(a,i,j) and arc(a,j,l) and arc(a,l,i)) or
                   (arc(a,j,i) and arc(a,i,l) and arc(a,l,j))
                   for i,j,l in combinations(vertices(mask),3))


def support(c): return sum(1<<i for i,x in enumerate(c) if x)


def count_vectors(k,caps):
    if not caps:
        if k==0: yield ()
        return
    for c in range(max(0,k-sum(caps[1:])),min(caps[0],k)+1):
        for d in count_vectors(k-c,caps[1:]): yield (c,)+d


def count_graph(a,k,alpha):
    good=[transitive(a,m) for m in range(1<<len(a))]
    cs=[c for c in count_vectors(k,alpha) if good[support(c)]]
    idx={c:i for i,c in enumerate(cs)}; adj=[[] for _ in cs]
    for v,c in enumerate(cs):
        for i in vertices(support(c)):
            for j in vertices(a[i]):
                if c[j]==alpha[j]: continue
                d=list(c); d[i]-=1; d[j]+=1; w=idx.get(tuple(d))
                if w is not None: adj[v].append((w,i,j))
    return cs,idx,adj


def sccs(adj,allowed=None):
    # Iterative Kosaraju.
    n=len(adj)
    if allowed is None: allowed=set(range(n))
    rev=[[] for _ in range(n)]
    for i in allowed:
        for j in adj[i]:
            if j in allowed: rev[j].append(i)
    seen=set(); order=[]
    for root in sorted(allowed):
        if root in seen: continue
        seen.add(root); todo=[(root,0)]
        while todo:
            u,p=todo[-1]
            if p==len(adj[u]): order.append(u); todo.pop(); continue
            v=adj[u][p]; todo[-1]=(u,p+1)
            if v in allowed and v not in seen: seen.add(v); todo.append((v,0))
    seen.clear(); out=[]
    for root in reversed(order):
        if root in seen: continue
        comp={root}; seen.add(root); todo=[root]
        while todo:
            for v in rev[todo.pop()]:
                if v not in seen: seen.add(v); comp.add(v); todo.append(v)
        out.append(frozenset(comp))
    return out


def sink_sccs(adj,allowed=None):
    if allowed is None: allowed=set(range(len(adj)))
    return [s for s in sccs(adj,allowed) if all(v not in allowed or v in s for u in s for v in adj[u])]


def strong(adj): return bool(adj) and len(sccs(adj))==1


def reference_profiles(a,k,alpha,cs,arcs):
    out=set(); regions=0; adj=[[w for w,i,j in row] for row in arcs]
    for m in range(2,min(k//3,len(a))+1):
        for E in combinations(range(len(a)),m):
            choices=[range(3,min(alpha[i]-1,k-3*(m-1))+1) for i in E]
            for b in product(*choices):
                regions+=1
                allowed={v for v,c in enumerate(cs) if all(c[i]<=h for i,h in zip(E,b))}
                for S in sink_sccs(adj,allowed):
                    if not all(min(cs[v][i] for v in S)>=3 and max(cs[v][i] for v in S)==h for i,h in zip(E,b)): continue
                    esc={j for u in S for w,i,j in arcs[u] if w not in S}
                    if esc==set(E): out.add((E,b,S))
    return out,regions


def predicted_profiles(a,k,alpha,cs):
    out=set(); n=len(a); adj=[list(vertices(a[i])) for i in range(n)]
    for m in range(2,min((k-1)//3,n)+1):
        for E in combinations(range(n),m):
            mask=sum(1<<i for i in E)
            if not transitive(a,mask): continue
            L={v for v in range(n) if v not in E and transitive(a,mask|(1<<v))}
            if not L: continue
            sinks=sink_sccs(adj,L); assert len(sinks)==1; K=sinks[0]
            if not all(all(arc(a,v,i) for i in E) for v in K): continue
            choices=[range(3,min(alpha[i]-1,k-3*(m-1)-1)+1) for i in E]
            for b in product(*choices):
                if sum(b)>=k: continue
                S=frozenset(v for v,c in enumerate(cs) if all(c[i]==h for i,h in zip(E,b)) and all(c[i]==0 for i in range(n) if i not in E and i not in K))
                assert S, (a,k,alpha,E,b,K)
                out.add((E,b,S))
    return out


def profile_test(a,k,alpha):
    cs,idx,arcs=count_graph(a,k,alpha)
    ref,regions=reference_profiles(a,k,alpha,cs,arcs); pred=predicted_profiles(a,k,alpha,cs)
    assert ref==pred,(a,k,alpha,ref-pred,pred-ref)
    return len(cs),sum(map(len,arcs)),regions,len(ref)


def local_sets(a):
    ls=[[] for _ in range(len(a)+1)]
    for m in range(1<<len(a)):
        if transitive(a,m): ls[m.bit_count()].append(m)
    return ls


def internal_moves(a,m):
    for i in vertices(m):
        for j in vertices(a[i]&~m):
            t=(m^(1<<i))|(1<<j)
            if transitive(a,t): yield t


def bad_ranks(a):
    ls=local_sets(a); alpha=max(k for k,sets in enumerate(ls) if sets); bad={}
    for k in range(alpha):
        S=ls[k]; idx={m:i for i,m in enumerate(S)}
        adj=[[idx[t] for t in internal_moves(a,m)] for m in S]
        ext={i for i,m in enumerate(S) if any(m&t==m for t in ls[k+1])}
        B=[C for C in sink_sccs(adj) if not C&ext]
        if B: bad[k]=tuple(tuple(S[i] for i in sorted(C)) for C in B)
    return alpha,bad


def fiber_graph(children,cs,arcs,i):
    ls=local_sets(children[i]); idx={}; states=[]
    for v,c in enumerate(cs):
        for m in ls[c[i]]: idx[v,m]=len(states); states.append((v,m))
    adj=[[] for _ in states]
    for s,(v,m) in enumerate(states):
        for t in internal_moves(children[i],m): adj[s].append(idx[v,t])
        for w,src,dst in arcs[v]:
            if src==i:
                for x in vertices(m): adj[s].append(idx[w,m^(1<<x)])
            elif dst==i:
                for x in range(len(children[i])):
                    if not m>>x&1:
                        t=m|1<<x
                        if (w,t) in idx: adj[s].append(idx[w,t])
            else: adj[s].append(idx[w,m])
    return states,adj


def ordered(n): return tuple(((1<<n)-1)^((1<<(i+1))-1) for i in range(n))


def substitute(Q,children):
    off=[0]
    for a in children: off.append(off[-1]+len(a))
    out=[]
    for i,a in enumerate(children):
        ext=sum(((1<<len(children[j]))-1)<<off[j] for j in vertices(Q[i]))
        out.extend((row<<off[i])|ext for row in a)
    return tuple(out),off


def cyclic(n): return tuple(sum(1<<((i+j)%n) for j in range(1,(n+1)//2)) for i in range(n))


def literal_graph(a,k):
    states=[sum(1<<i for i in c) for c in combinations(range(len(a)),k)]
    states=[m for m in states if transitive(a,m)]; idx={m:i for i,m in enumerate(states)}
    return states,[[idx[t] for t in internal_moves(a,m)] for m in states]


def check_small_witness():
    Q=(6,12,8,1); B,_=substitute(cyclic(3),[(0,),ordered(2),ordered(2)])
    assert B==(6,28,24,17,1)
    children=[(0,),B,B,(0,)]; a,off=substitute(Q,children)
    alpha=tuple(bad_ranks(T)[0] for T in children); cs,idx,arcs=count_graph(Q,7,alpha)
    assert len(cs)==8 and sum(map(len,arcs))==16 and strong([[v for v,_,_ in row] for row in arcs])
    fibers=[]
    for i in range(4):
        F,adj=fiber_graph(children,cs,arcs,i); assert strong(adj); fibers.append((len(F),sum(map(len,adj))))
    assert fibers==[(8,16),(41,213),(41,213),(8,16)]
    ls,adj=literal_graph(a,7); assert len(ls)==124 and sum(map(len,adj))==908
    dead=[m for m,row in zip(ls,adj) if not row]; assert dead==[463]
    return dict(counts=len(cs),count_arcs=16,fibers=fibers,literal_states=len(ls),literal_arcs=908,deadlock=dead[0])


def check_high_capacity_witness(k):
    Q=cyclic(5); B,_=substitute(cyclic(3),[(0,),ordered(2),ordered(k-2)])
    children=[ordered(k),B,B,ordered(k),ordered(k)]; a,off=substitute(Q,children)
    assert len(a)==5*k+2
    for i in range(5): assert len(sccs([list(vertices(m)) for m in Q],set(range(5))-{i}))==1
    alpha=tuple(bad_ranks(T)[0] for T in children); assert alpha==(k,)*5
    cs,idx,arcs=count_graph(Q,k,alpha); assert strong([[v for v,_,_ in row] for row in arcs])
    fibers=[]
    for i in range(5):
        F,adj=fiber_graph(children,cs,arcs,i); assert strong(adj); fibers.append((len(F),sum(map(len,adj))))
    dead=sum(1<<v for v in range(6,k))|(7<<off[1])|(7<<off[2])
    assert dead.bit_count()==k and transitive(a,dead) and not list(internal_moves(a,dead))
    assert 3 in bad_ranks(B)[1]
    ref,regions=reference_profiles(Q,k,alpha,cs,arcs); assert ref==predicted_profiles(Q,k,alpha,cs)
    assert any(E==(1,2) and b==(3,3) for E,b,S in ref)
    return dict(k=k,order=len(a),counts=len(cs),fibers=fibers,profiles=len(ref),regions=regions)


def prime_and_u5():
    U=(4,13,24,17,3); checked=0
    for mask in range(1,31):
        if 2<=mask.bit_count()<=4:
            assert any((U[x]&mask) not in (0,mask) for x in range(5) if not mask>>x&1); checked+=1
    assert checked==25 and sorted(x.bit_count() for x in U)==[1,2,2,2,3]
    return checked


def run_profiles(samples):
    rng=Random(652525); tot=Counter()
    def test(a,k,alpha):
        ns,ne,nr,np=profile_test(a,k,alpha)
        tot.update(dict(instances=1,count_states=ns,count_edges=ne,cap_regions=nr,persistent_profiles=np))
    for q in range(3,5):
        for code in range(1<<(q*(q-1)//2)):
            a=tournament(q,code)
            for k in range(6,11):
                test(a,k,(k,)*q); test(a,k,tuple(rng.randint(max(1,k-5),k) for _ in range(q)))
    for _ in range(samples):
        q=rng.randrange(5,8); a=tournament(q,rng.getrandbits(q*(q-1)//2)); k=rng.randrange(6,11)
        test(a,k,tuple(rng.randint(max(1,k-5),k) for _ in range(q)))
    return dict(tot)


def main():
    p=argparse.ArgumentParser(); p.add_argument('--samples',type=int,default=80); p.add_argument('--witness-max',type=int,default=8); args=p.parse_args()
    print('U5 modules:',prime_and_u5(),flush=True)
    print('12-vertex witness:',json.dumps(check_small_witness()),flush=True)
    for k in range(7,args.witness_max+1): print('High capacity witness:',json.dumps(check_high_capacity_witness(k)),flush=True)
    print('Count-profile comparison:',json.dumps(run_profiles(args.samples),sort_keys=True),flush=True)

if __name__=='__main__': main()
