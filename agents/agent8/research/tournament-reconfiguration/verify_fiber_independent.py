#!/usr/bin/env python3
"""Independent exact finite audit of the one-module fiber criterion."""
from itertools import combinations, product
from random import Random


def tournament(n, bits):
    out=[0]*n; k=0
    for i in range(n):
        for j in range(i+1,n):
            if (bits>>k)&1: out[i]|=1<<j
            else: out[j]|=1<<i
            k+=1
    return tuple(out)


def reverse(T):
    n=len(T); allm=(1<<n)-1
    return tuple(allm ^ (1<<i) ^ T[i] for i in range(n))


def acyclic(T, S):
    vs=[i for i in range(len(T)) if (S>>i)&1]
    for a,b,c in combinations(vs,3):
        if ((T[a]>>b)&1 and (T[b]>>c)&1 and (T[c]>>a)&1) or ((T[a]>>c)&1 and (T[c]>>b)&1 and (T[b]>>a)&1):
            return False
    return True


def all_acyclic(T):
    return [s for s in range(1<<len(T)) if acyclic(T,s)]


def alpha(T):
    return max(s.bit_count() for s in all_acyclic(T))


def substitute(Q, children):
    off=[]; z=0
    for T in children: off.append(z); z+=len(T)
    out=[0]*z
    for i,Ti in enumerate(children):
        for x in range(len(Ti)):
            for y in range(len(Ti)):
                if (Ti[x]>>y)&1: out[off[i]+x]|=1<<(off[i]+y)
        for j,Tj in enumerate(children):
            if i!=j and ((Q[i]>>j)&1):
                for x in range(len(Ti)):
                    out[off[i]+x]|=((1<<len(Tj))-1)<<off[j]
    return tuple(out)


def literal_graph(T,k):
    states=[s for s in all_acyclic(T) if s.bit_count()==k]
    S=set(states); G={s:[] for s in states}
    for s in states:
        for x in range(len(T)):
            if not ((s>>x)&1): continue
            for y in range(len(T)):
                if (s>>y)&1 or not ((T[x]>>y)&1): continue
                t=(s^(1<<x))|(1<<y)
                if t in S: G[s].append(t)
    return G


def reverse_graph(G):
    R={x:[] for x in G}
    for x,ys in G.items():
        for y in ys: R[y].append(x)
    return R


def reach(G, starts):
    seen=set(starts); q=list(seen)
    while q:
        for y in G[q.pop()]:
            if y not in seen: seen.add(y); q.append(y)
    return seen


def witness_path(G, start, target):
    parent={start:None}; q=[start]
    for x in q:
        if x==target: break
        for y in G[x]:
            if y not in parent: parent[y]=x; q.append(y)
    if target not in parent: return None
    path=[]; x=target
    while x is not None: path.append(x); x=parent[x]
    return path[::-1]


def strong(G):
    if not G: return False
    x=next(iter(G))
    return len(reach(G,[x]))==len(G)==len(reach(reverse_graph(G),[x]))


def sccs(G):
    rem=set(G); out=[]; R=reverse_graph(G)
    while rem:
        x=next(iter(rem)); C=reach(G,[x]) & reach(R,[x])
        out.append(C); rem-=C
    return out


def count_graph(Q,caps,k):
    q=len(Q); V=[]
    for c in product(*(range(a+1) for a in caps)):
        if sum(c)==k and acyclic(Q,sum(1<<i for i,x in enumerate(c) if x)):
            V.append(c)
    S=set(V); G={c:[] for c in V}
    for c in V:
        for j in range(q):
            if c[j]==0: continue
            for i in range(q):
                if i==j or c[i]>=caps[i] or not ((Q[j]>>i)&1): continue
                d=list(c); d[j]-=1; d[i]+=1; d=tuple(d)
                if d in S: G[c].append(d)
    return G


def fiber_graph(C,H,child,i):
    local=all_acyclic(child); bysize={}
    for A in local: bysize.setdefault(A.bit_count(),[]).append(A)
    V=[(c,A) for c in C for A in bysize[c[i]]]
    S=set(V); G={v:[] for v in V}
    for c,A in V:
        for x in range(len(child)):
            if not ((A>>x)&1): continue
            for y in range(len(child)):
                if (A>>y)&1 or not ((child[x]>>y)&1): continue
                B=(A^(1<<x))|(1<<y)
                if (c,B) in S and acyclic(child,B): G[(c,A)].append((c,B))
        for d in H[c]:
            delta=d[i]-c[i]
            if delta==0 and (d,A) in S: G[(c,A)].append((d,A))
            elif delta==1:
                for y in range(len(child)):
                    B=A|(1<<y)
                    if not ((A>>y)&1) and (d,B) in S and acyclic(child,B): G[(c,A)].append((d,B))
            elif delta==-1:
                for x in range(len(child)):
                    B=A^(1<<x)
                    if (A>>x)&1 and (d,B) in S: G[(c,A)].append((d,B))
    return G


def profile_obstruction(Q,children,k):
    caps=[alpha(T) for T in children]; H=count_graph(Q,caps,k)
    if not H: return False
    if not strong(H): return True
    for b in product(*(range(a+1) for a in caps)):
        Hb={c:[d for d in H[c] if all(d[j]<=b[j] for j in range(len(caps)))]
            for c in H if all(c[j]<=b[j] for j in range(len(caps)))}
        if not Hb: continue
        for C in sccs(Hb):
            if any(d not in C for c in C for d in Hb[c]): continue
            if tuple(max(c[i] for c in C) for i in range(len(caps)))!=b: continue
            ports={i:[c for c in C if any(d not in C and d[i]==b[i]+1 for d in H[c])]
                   for i in range(len(caps))}
            if not any(ports.values()): continue
            all_blocked=True
            for i,P in ports.items():
                if not P: continue
                cmax=next(c for c in C if c[i]==b[i])
                F=fiber_graph(C,H,children[i],i)
                enabling=[]
                for c in P:
                    for A in all_acyclic(children[i]):
                        if A.bit_count()!=b[i]: continue
                        if any(acyclic(children[i],A|(1<<y)) for y in range(len(children[i])) if not ((A>>y)&1)):
                            enabling.append((c,A))
                can_reach=reach(reverse_graph(F),enabling) if enabling else set()
                if not any((cmax,M) not in can_reach for M in all_acyclic(children[i]) if M.bit_count()==b[i]):
                    all_blocked=False; break
            if all_blocked: return True
    return False


def criterion(Q,children,k):
    caps=[alpha(T) for T in children]; H=count_graph(Q,caps,k)
    if not H or not strong(H): return False
    for i,T in enumerate(children):
        if not strong(fiber_graph(set(H),H,T,i)): return False
    if profile_obstruction(Q,children,k): return False
    return not profile_obstruction(reverse(Q),[reverse(T) for T in children],k)


def catalog(n):
    return [tournament(n,b) for b in range(1<<(n*(n-1)//2))]


def main():
    checked=yes=no=0
    small=catalog(1)+catalog(2)
    for Q in catalog(2):
        for children in product(small,repeat=2):
            if sum(map(len,children))>6: continue
            T=substitute(Q,children)
            for k in range(alpha(T)+1):
                a=strong(literal_graph(T,k)); b=criterion(Q,children,k)
                assert a==b,("q2",Q,children,k,a,b)
                checked+=1; yes+=a; no+=not a
    for Q in catalog(3):
        for children in product(small,repeat=3):
            if sum(map(len,children))>7: continue
            T=substitute(Q,children)
            for k in range(alpha(T)+1):
                a=strong(literal_graph(T,k)); b=criterion(Q,children,k)
                assert a==b,("q3",Q,children,k,a,b)
                checked+=1; yes+=a; no+=not a
    cycle=(2,4,1)
    nonpure=substitute(cycle,[tournament(1,0),tournament(1,0),tournament(2,0)])
    for Q in catalog(3):
        for children in product([tournament(1,0),tournament(2,0),nonpure],repeat=3):
            if sum(map(len,children))>9: continue
            T=substitute(Q,children)
            for k in range(alpha(T)+1):
                a=strong(literal_graph(T,k)); b=criterion(Q,children,k)
                assert a==b,("nonpure",Q,children,k,a,b)
                checked+=1; yes+=a; no+=not a
    # Anchorless child: alpha=4, but the acyclic 3-set 0b00111 is a
    # singleton SCC of its fixed-size graph and is contained in no 4-set.
    anchorless=(24,1,3,6,14)
    maxima=[x for x in all_acyclic(anchorless) if x.bit_count()==4]
    assert maxima==[30] and acyclic(anchorless,7) and not any((7 & m)==7 for m in maxima)
    assert {7} in sccs(literal_graph(anchorless,3))
    Q=(2,4,1)
    children=[(6,4,0),(6,4,0),anchorless]
    parent=substitute(Q,children)
    assert len(literal_graph(parent,3))==116 and strong(literal_graph(parent,3))
    assert criterion(Q,children,3)
    H=count_graph(Q,[alpha(T) for T in children],3)
    F=fiber_graph(set(H),H,anchorless,2)
    assert len(H)==9 and len(F)==40 and strong(F)
    start=((1,2,0),0); target=((0,0,3),7)
    assert witness_path(F,start,target)==[start,((0,3,0),0),((0,2,1),1),((0,1,2),3),target]
    assert witness_path(F,target,start)==[target,((1,0,2),6),((2,0,1),4),((3,0,0),0),((2,1,0),0),start]
    print('anchorless-child strong parent PASS; 9 count nodes; 40-state strong fiber; explicit paths to/from local anchorless state',flush=True)
    rng=Random(1516078)
    rich=catalog(1)+catalog(2)+catalog(3)+[nonpure,anchorless]
    for _ in range(120):
        q=rng.choice((2,3,4,5)); Q=tournament(q,rng.randrange(1<<(q*(q-1)//2)))
        children=[rng.choice(rich) for _j in range(q)]
        if sum(map(len,children))>10: continue
        T=substitute(Q,children)
        for k in range(alpha(T)+1):
            a=strong(literal_graph(T,k)); b=criterion(Q,children,k)
            assert a==b,("random",Q,children,k,a,b)
            checked+=1; yes+=a; no+=not a
    print("PASS",checked,"fixed-size levels;",yes,"strong;",no,"not strong")


if __name__=="__main__": main()
