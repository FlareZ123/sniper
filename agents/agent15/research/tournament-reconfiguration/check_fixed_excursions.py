#!/usr/bin/env python3
"""Check the fixed-size modular strong-connectivity certificate.
Only the reference graph uses literal parent states. Child tables are independent.
A result None means the excursion certificates were insufficient, not false.
"""
from itertools import product,combinations,permutations
from random import Random
from check_modular_reach import tournament,acyclic,substitute,literal_graph,count_graph,reachable,compositions,weak_extend
from check_hybrid_traps import literal_tables,reverse_tournament,reverse_graph,strong


def sccs(G):
    R=reverse_graph(G);rem=set(G)
    while rem:
        x=next(iter(rem));C=reachable(G,x)&reachable(R,x)
        rem-=C;yield C


def induced(G,C):
    return {c:[d for d in G[c] if d in C] for c in C}


def limits(C,q):
    return tuple(min(c[i] for c in C) for i in range(q)),tuple(max(c[i] for c in C) for i in range(q))


def flat(G,C,i,l,u):
    if l<=1 or l==u:return True
    D=induced(G,{c for c in C if c[i]<=l+1})
    return any(len({c[i] for c in E})>1 for E in sccs(D))


def classify(Q,children,k,tables=None):
    if tables is None:tables=[literal_tables(T) for T in children]
    alpha=[t[0] for t in tables];q=len(Q)
    H=count_graph(Q,alpha,k,k)
    if not H:return 'empty',0,0
    if not strong(H):return False,0,0
    lo,hi=limits(H,q)
    for i,(l,u) in enumerate(zip(lo,hi)):
        if l==u:
            if not strong(literal_graph(children[i],l,l)):return False,0,0
        elif l not in tables[i][3]:return False,0,0
    ok=all(flat(H,set(H),i,l,u) for i,(l,u) in enumerate(zip(lo,hi)))
    profiles=0;unresolved=int(not ok)
    for direction,G in enumerate((H,reverse_graph(H))):
        for b in product(*(range(v+1) for v in hi)):
            if sum(b)<k:continue
            D=induced(G,{c for c in G if all(x<=y for x,y in zip(c,b))})
            for C in sccs(D):
                if len(C)==len(G):continue
                if any(d not in C for c in C for d in D[c]):continue
                l,v=limits(C,q)
                if v!=b:continue # normalize the capacity bound to actual SCC maxima
                exits={i for c in C for d in G[c] if d not in C for i in range(q) if d[i]>b[i]}
                assert exits
                profiles+=1
                good=[i for i in exits if (l[i],b[i]) not in tables[i][1+direction]]
                if not good:return False,profiles,unresolved
                if not any(flat(G,C,i,l[i],b[i]) for i in good):
                    ok=False;unresolved+=1
    return (True if ok else None),profiles,unresolved


def check_instance(Q,children,tables=None):
    if tables is None:tables=[literal_tables(T) for T in children]
    T,_,_=substitute(Q,children);n=len(T);alpha=max(s.bit_count() for s in range(1<<n) if acyclic(T,s))
    result=[0,0,0,0,0,0]
    for k in range(alpha+1):
        ref=strong(literal_graph(T,k,k));pred,profiles,uncertain=classify(Q,children,k,tables)
        if pred is not None:assert pred==ref,('mismatch',Q,children,k,pred,ref)
        result[0]+=1;result[1]+=pred is True;result[2]+=pred is False;result[3]+=pred is None;result[4]+=profiles;result[5]+=uncertain
    return result


def three_chains(rng,ns):
    off=[sum(ns[:i]) for i in range(3)];chains=[list(range(a,a+m)) for a,m in zip(off,ns)];out=[0]*sum(ns)
    for i in range(3):
        for a,b in combinations(chains[i],2):out[a]|=1<<b
    for i,j in combinations(range(3),2):
        c=chains[i][:];d=chains[j][:];order=[]
        while c and d:
            order.append((c if rng.randrange(len(c)+len(d))<len(c) else d).pop(0))
        order+=c+d
        for a,b in combinations(order,2):out[a]|=1<<b
    return tuple(out)


def counterexample():
    Q=(20,13,8,17,6);b=(4,1,1,2,2);k=6;H=count_graph(Q,b,k,k)
    assert len(H)==11 and strong(H)
    l,u=limits(H,5);assert l[0]==2 and u[0]==4
    assert not flat(H,set(H),0,l[0],u[0])
    # The quotient really is U5, not a U5-free counterexample.
    U=(4,13,24,17,3);p=(3,1,0,2,4)
    assert all((Q[i]>>j&1)==(U[p[i]]>>p[j]&1) for i in range(5) for j in range(5))
    print('nonflat U5 count-SCC witness PASS',flush=True)


def main():
    rng=Random(1516076);total=[0]*6;instances=0
    def add(Q,ch,tables=None):
        nonlocal total,instances
        a=check_instance(Q,ch,tables);total=[x+y for x,y in zip(total,a)];instances+=1
    one=tournament(1,0);A,_,_=substitute(tournament(3,2),[one,one,tournament(2,0)])
    for q in range(2,5):
        for bits in range(1<<(q*(q-1)//2)):
            Q=tournament(q,bits)
            for n in compositions(q+1,q):add(Q,[tournament(m,0) for m in n])
    print('small exhaustive',instances,total,flush=True)
    pool=[one,tournament(2,0),tournament(3,0),tournament(3,2),A]
    for _ in range(45):
        n=rng.randrange(4,7);pool.append(tournament(n,rng.randrange(1<<(n*(n-1)//2))))
    for q in (3,4,5):
        for _ in range(180):
            ch=[rng.choice(pool if rng.random()<.35 else pool[:5]) for i in range(q)]
            if sum(map(len,ch))>10:continue
            Q=tournament(q,rng.randrange(1<<(q*(q-1)//2)))
            add(Q,ch)
    print('nonpure arbitrary quotients',instances,total,flush=True)
    for q in (5,6,7):
        for _ in range(80):
            Q=three_chains(rng,(q//3,q//3,q-2*(q//3)))
            ch=[one if rng.random()<.6 else rng.choice(pool[:5]) for i in range(q)]
            if sum(map(len,ch))>10:continue
            add(Q,ch)
    print('three-chain quotients',instances,total,flush=True)
    for q in (5,7):
        Q=tuple(sum(1<<j for j in range(q) if 1<=(j-i)%q<=q//2) for i in range(q))
        for _ in range(80):
            ch=[one if rng.random()<.6 else rng.choice(pool[:5]) for i in range(q)]
            if sum(map(len,ch))>10:continue
            add(Q,ch)
    counterexample()
    print('fixed excursion PASS',instances,'instances',*total,'(levels yes no unknown profiles uncertified)',flush=True)

if __name__=='__main__':main()
