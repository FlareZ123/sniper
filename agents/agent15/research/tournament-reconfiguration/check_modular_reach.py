#!/usr/bin/env python3
"""Independent literal-vs-quotient regression for modular directed TS.
No external dependencies.  Seeds and enumeration bounds are fixed.
"""
from collections import defaultdict, deque
from itertools import combinations, product
from random import Random


def reachable(g, source):
    seen={source}; todo=deque([source])
    while todo:
        for v in g[todo.popleft()]:
            if v not in seen:
                seen.add(v); todo.append(v)
    return seen


def all_reach(g):
    return {s:reachable(g,s) for s in g}


def tournament(n,bits):
    out=[0]*n
    for p,(i,j) in enumerate(combinations(range(n),2)):
        a,b=(j,i) if bits>>p&1 else (i,j)
        out[a]|=1<<b
    return tuple(out)


def acyclic(out,s):
    # Tournament: successively remove a source, if any.
    while s:
        for i in range(len(out)):
            if s>>i&1 and out[i]&s==s^(1<<i):
                s^=1<<i
                break
        else:
            return False
    return True


def substitute(Q,children):
    n=[len(t) for t in children]
    off=[sum(n[:i]) for i in range(len(n))]
    masks=[((1<<m)-1)<<a for m,a in zip(n,off)]
    out=[]
    for i,T in enumerate(children):
        cross=sum(masks[j] for j in range(len(n)) if Q[i]>>j&1)
        out.extend((x<<off[i])|cross for x in T)
    return tuple(out),off,masks


def literal_graph(out,lower,upper):
    states=[s for s in range(1<<len(out)) if lower<=s.bit_count()<=upper and acyclic(out,s)]
    g={s:[] for s in states}
    for s in states:
        for i in range(len(out)):
            if s>>i&1:
                t=s^(1<<i)
                if t in g:g[s].append(t)
                for j in range(len(out)):
                    if not s>>j&1 and out[i]>>j&1 and t|1<<j in g:
                        g[s].append(t|1<<j)
            elif s|1<<i in g:g[s].append(s|1<<i)
    return g


def count_graph(Q,capacity,lower,upper):
    vertices=[]
    for c in product(*(range(v+1) for v in capacity)):
        if lower<=sum(c)<=upper and acyclic(Q,sum(1<<i for i,x in enumerate(c) if x)):
            vertices.append(c)
    g={c:[] for c in vertices}
    for c in vertices:
        for i in range(len(Q)):
            for d in (-1,1):
                t=list(c);t[i]+=d;t=tuple(t)
                if t in g:g[c].append(t)
            for j in range(len(Q)):
                if Q[i]>>j&1:
                    t=list(c);t[i]-=1;t[j]+=1;t=tuple(t)
                    if t in g:g[c].append(t)
    return g


def restrictions(s,off,masks):
    return tuple((s&m)>>a for a,m in zip(off,masks))


def prefixes(s,n):
    return tuple((s&((1<<r)-1)).bit_count() for r in range(n+1))


def check_arrivals(Q,n):
    children=[tournament(m,0) for m in n]
    out,off,masks=substitute(Q,children)
    total=len(out);pairs=0;walk_states=0
    for k in range(total+1):
        G=literal_graph(out,k,k);H=count_graph(Q,n,k,k)
        counts={s:tuple(x.bit_count() for x in restrictions(s,off,masks)) for s in G}
        pfx={s:tuple(prefixes(x,m) for x,m in zip(restrictions(s,off,masks),n)) for s in G}
        for s in G:
            # Enumerate arrival counters, capped at module order.  They
            # suffice for every possible target, not merely one quota vector.
            start=(counts[s],(0,)*len(n));seen={start};todo=deque([start]);by_c=defaultdict(list)
            while todo:
                c,a=todo.popleft();by_c[c].append(a)
                for d in H[c]:
                    b=tuple(min(m,z+int(y>x)) for m,z,x,y in zip(n,a,c,d))
                    t=(d,b)
                    if t not in seen:seen.add(t);todo.append(t)
            walk_states+=len(seen)
            actual=reachable(G,s)
            for t in G:
                quota=tuple(max(y-x for x,y in zip(pa,pb)) for pa,pb in zip(pfx[s],pfx[t]))
                predicted=any(all(a>=b for a,b in zip(z,quota)) for z in by_c[counts[t]])
                assert predicted==(t in actual),(Q,n,k,s,t,quota,predicted)
                pairs+=1
    return pairs,walk_states


def weak_extend(out,u):
    good=[s for s in range(1<<len(out)) if s.bit_count()==u and acyclic(out,s)]
    if not good:return False
    for s in range(u+1):
        G=literal_graph(out,s,s);R=all_reach(G)
        extend={x for x in G if any(x&y==x for y in good)}
        if any(not any(y in extend and x in R[y] for y in R[x]) for x in G):return False
    return True


def check_weak_modules(Q,children):
    out,off,masks=substitute(Q,children);n=len(out)
    alpha=[max(s.bit_count() for s in range(1<<len(t)) if acyclic(t,s)) for t in children]
    assert all(weak_extend(t,u) for t,u in zip(children,alpha))
    comparisons=0;regions=0
    for k in range(n+1):
        G=literal_graph(out,k,k);H=count_graph(Q,alpha,k,k)
        HR=all_reach(H);LR=all_reach(G)
        local={s:restrictions(s,off,masks) for s in G}
        groups=defaultdict(list)
        for s,a in local.items():groups[tuple(x.bit_count() for x in a)].append(s)
        seen=set()
        for c in H:
            if c in seen:continue
            C={d for d in HR[c] if c in HR[d]};seen|=C;regions+=1
            interval=[(min(d[i] for d in C),max(d[i] for d in C)) for i in range(len(Q))]
            localR=[all_reach(literal_graph(T,l,u)) for T,(l,u) in zip(children,interval)]
            literal=[s for d in C for s in groups[d]]
            for s in literal:
                for t in literal:
                    pred=all(b in R[a] for a,b,R in zip(local[s],local[t],localR))
                    assert pred==(t in LR[s]),(Q,children,k,s,t,C,pred)
                    comparisons+=1
    return comparisons,regions


def compositions(total,q):
    if q==1:
        yield (total,);return
    for a in range(1,total-q+2):
        for rest in compositions(total-a,q-1):yield (a,)+rest


def main():
    rng=Random(1516074);cases=pairs=walk=0
    for q in range(1,4):
        for bits in range(1<<(q*(q-1)//2)):
            Q=tournament(q,bits)
            for total in range(q,8):
                for n in compositions(total,q):
                    p,w=check_arrivals(Q,n);cases+=1;pairs+=p;walk+=w
    for _ in range(45):
        q=rng.randrange(4,7);n=tuple(1+rng.randrange(2) for _ in range(q))
        Q=tournament(q,rng.randrange(1<<(q*(q-1)//2)))
        p,w=check_arrivals(Q,n);cases+=1;pairs+=p;walk+=w
    print('arrival-quota PASS',cases,'instances',pairs,'ordered endpoint pairs',walk,'augmented states',flush=True)
    # A=C3[1,1,2], nonpure: {0,1} is maximal, alpha=3.
    A,_,_=substitute(tournament(3,2),[tournament(1,0),tournament(1,0),tournament(2,0)])
    assert acyclic(A,3) and not any(acyclic(A,3|1<<j) for j in (2,3))
    assert max(s.bit_count() for s in range(16) if acyclic(A,s))==3
    assert weak_extend(A,3)
    pool=[tournament(1,0),tournament(2,0),tournament(3,0),tournament(3,2),A]
    # More nonpure examples, selected by an independent literal SCC check.
    for _ in range(50):
        n=rng.randrange(4,7);T=tournament(n,rng.randrange(1<<(n*(n-1)//2)))
        alpha=max(s.bit_count() for s in range(1<<n) if acyclic(T,s))
        if weak_extend(T,alpha):pool.append(T)
    wcases=wpairs=regions=0
    for bits in range(8):
        Q=tournament(3,bits)
        for child in [(A,pool[0],pool[1]),(A,pool[3],pool[0]),(A,A,pool[0])]:
            p,r=check_weak_modules(Q,child);wcases+=1;wpairs+=p;regions+=r
    for _ in range(55):
        q=rng.randrange(2,5)
        ch=tuple(rng.choice(pool) for _ in range(q))
        if sum(map(len,ch))>10:continue
        Q=tournament(q,rng.randrange(1<<(q*(q-1)//2)))
        p,r=check_weak_modules(Q,ch);wcases+=1;wpairs+=p;regions+=r
    print('weak-extension PASS',wcases,'instances',wpairs,'same-count-SCC ordered pairs',regions,'regions',flush=True)

if __name__=='__main__':main()
