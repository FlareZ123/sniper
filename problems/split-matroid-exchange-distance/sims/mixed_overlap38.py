#!/usr/bin/env python3
"""Literal rank-three mixed free/paving exchange routing. Python 3, no deps."""
from collections import defaultdict, deque, Counter
from itertools import combinations
import random


def route(X,Y,lines, force_external=False):
    B=list(map(set,X)); Y=list(map(set,Y)); k=len(B)
    assert k==len(Y) and all(len(a)==len(b) in (2,3) for a,b in zip(B,Y))
    free=[i for i in range(k) if len(B[i])==2]
    assert free
    line_of={}
    for L in lines:
        L=frozenset(L)
        for p in combinations(sorted(L),2):
            assert p not in line_of or line_of[p]==L
            line_of[p]=L
    def line(pair):
        p=tuple(sorted(pair)); assert len(p)==2
        return line_of.get(p,frozenset(p))
    def valid(S,i):
        if len(S)!=len(Y[i]): return False
        return len(S)==2 or not S <= line(sorted(S)[:2])
    assert all(valid(a,i) and valid(Y[i],i) for i,a in enumerate(B))
    assert Counter(a for row in B for a in row)==Counter(a for row in Y for a in row)
    W=sum(len(a-b) for a,b in zip(B,Y)); m=max(len(B[i]-Y[i]) for i in free)
    stats=Counter(); moves=[]
    def swap(i,j,a,b):
        assert i!=j and a in B[i] and b in B[j] and b not in B[i] and a not in B[j],(B,i,j,a,b)
        B[i].remove(a);B[i].add(b);B[j].remove(b);B[j].add(a)
        assert valid(B[i],i) and valid(B[j],j),(B,i,j,a,b)
        moves.append((i,j,a,b))
    def cycle():
        E=defaultdict(list)
        for i in range(k):
            for a in sorted(B[i]-Y[i]):
                for b in sorted(Y[i]-B[i]):
                    if valid(B[i]-{a}|{b},i): E[a].append((b,i))
        best=None
        # All edges of one start have the same BFS distances; retain row labels.
        for a in E:
            todo=deque([a]); prev={a:None}
            while todo:
                x=todo.popleft()
                for y,i in E[x]:
                    if y==a:
                        C=[(i,x,y)]; cur=x
                        while cur!=a:
                            old,j=prev[cur]; C.append((j,old,cur));cur=old
                        C.reverse()
                        if best is None or len(C)<len(best): best=C
                        todo.clear(); break
                    if y not in prev: prev[y]=(x,i);todo.append(y)
        assert best is not None
        return best
    def cheap(C):
        s=len(C)
        if s==2:
            i,a,b=C[0];j,bb,aa=C[1];assert (a,b)==(aa,bb)
            swap(i,j,a,b); return
        piv=next(i for i,e in enumerate(C) if len(B[e[0]])==2)
        C=C[piv:]+C[:piv];f,a,b=C[0];j=2
        c=C[j][1]
        A=[(f,a,c)]+C[j:]
        D=[(f,c,b)]+C[1:j]
        if c in B[f]: stats['present_chord']+=1;cheap(D);cheap(A)
        else: stats['absent_chord']+=1;cheap(A);cheap(D)
    def ext(C,f):
        s=len(C); labels={a for _,a,_ in C}; Q=B[f].copy(); P=Q&labels
        if P:
            if P==labels:
                assert s==2
                i,a,b=C[0];j,_,_=C[1];swap(i,j,a,b);stats['full_overlap_2']+=1;return
            rem=list(C)
            while rem:
                index=next((j for j,(i,a,b) in enumerate(rem) if b in B[f] and a not in B[f]),None)
                assert index is not None,(rem,B[f],C)
                i,a,b=rem.pop(index);swap(i,f,a,b)
            assert B[f]==Q
            stats['buffer_overlap_'+str(len(P))]+=1;return
        for index,(i,a,b) in enumerate(C):
            L=line(B[i]-{a}); zs=Q-L
            if not zs:continue
            z=min(zs);C=C[index:]+C[:index];i,a,b=C[0]
            swap(i,f,a,z)
            for j,u,v in reversed(C[1:]):swap(j,f,u,v)
            swap(i,f,z,b)
            assert B[f]==Q
            stats['buffer_disjoint']+=1;return
        # Both buffer labels lie on every pivot line, which is therefore common.
        L=line(B[C[0][0]]-{C[0][1]})
        assert all(line(B[i]-{a})==L and a not in L for i,a,b in C)
        assert len({i for i,a,b in C})==s
        i,a,b=C[0];held=a
        for j,u,v in reversed(C[1:]):
            assert held==v
            swap(j,i,u,held);held=u
        assert held==b
        stats['common_line']+=1
    def small(C,target):
        # Bounded by five physical rows, 15 actual labels, and five swaps.
        rows=sorted({i for i,a,b in C}); goal=tuple(frozenset(target[i]) for i in rows)
        state=tuple(frozenset(B[i]) for i in rows); s=len(C)
        if s==2:
            i,a,b=C[0];j,_,_=C[1];swap(i,j,a,b);return
        # When all near chords fail, check the explicit five-slot star lemma.
        if s==5 and len(rows)==5:
            U=list(reversed(C)) # incoming is previous outgoing
            def short_chord(U,S):
                for h,(i,a,z) in enumerate(U):
                    for j in (1,3):
                        t=U[(h+j)%5][1]
                        if t not in S[i] and valid(S[i]-{a}|{t},i):return True
                        if t in S[i] and valid(S[i]-{t}|{z},i):return True
                return False
            if not short_chord(U,B):
                stats['five_no_near_chord']+=1
                def star(U,S,G):
                    for h in range(5):
                        V=U[h:]+U[:h];i,a,z=V[0];assert z==V[4][1]
                        present=[j for j in (1,2,3) if V[j][1] in S[i]]
                        assert len(present)<=1
                        if present==[3]:continue
                        order=[2,1,3] if present==[1] else [1,3,2] if present==[2] else [1,2,3]
                        for d in sorted(S[i]-{a}):
                            if d in {v for _,v,_ in V}:continue
                            P=[(i,V[4][0],d,z)]+[(i,V[j][0],V[j-1][1],V[j][1]) for j in order]+[(i,V[4][0],V[3][1],d)]
                            T=[row.copy() for row in S]
                            for u,v,x,y in P:
                                if x not in T[u] or y not in T[v] or y in T[u] or x in T[v]:break
                                T[u]=T[u]-{x}|{y};T[v]=T[v]-{y}|{x}
                                if not valid(T[u],u) or not valid(T[v],v):break
                            else:
                                assert T==G
                                return P
                    return None
                P=star(U,B,target)
                if P is None:
                    P=star([(i,b,a) for i,a,b in reversed(U)],target,B)
                    assert P is not None, (U,B,target,lines)
                    P=[(i,j,b,a) for i,j,a,b in reversed(P)];stats['five_reverse_star']+=1
                for i,j,a,b in P:swap(i,j,a,b)
                return
        def diff(S):return sum(len(a-b) for a,b in zip(S,goal))
        dead=set()
        def dfs(S,rem):
            if S==goal:return []
            if diff(S)>2*rem or rem==0:return None
            key=(S,rem)
            if key in dead:return None
            options=[]
            for i,j in combinations(range(len(rows)),2):
                for a in sorted(S[i]-S[j]):
                    for b in sorted(S[j]-S[i]):
                        A=S[i]-{a}|{b};D=S[j]-{b}|{a}
                        if valid(A,rows[i]) and valid(D,rows[j]):
                            T=list(S);T[i]=A;T[j]=D;T=tuple(T)
                            if diff(T)<=2*(rem-1):options.append((diff(T),i,j,a,b,T))
            options.sort(key=lambda t:t[:5])
            for _,i,j,a,b,T in options:
                R=dfs(T,rem-1)
                if R is not None:return [(rows[i],rows[j],a,b)]+R
            dead.add(key);return None
        P=dfs(state,s);assert P is not None,(C,B,target,lines)
        for i,j,a,b in P:swap(i,j,a,b)
        stats['small_search_'+str(s)]+=1
    CF=LF=LH=0
    while B!=Y:
        C=cycle();s=len(C); assert s>=2
        assert len({a for i,a,b in C})==s
        target=[row.copy() for row in B]; byrow=defaultdict(list)
        for i,a,b in C: byrow[i].append((a,b));target[i].remove(a);target[i].add(b)
        for i,edges in byrow.items():
            assert len(edges)<= (1 if i in free else 2)
            if len(edges)==2:stats['double_visit']+=1
            assert valid(target[i],i)
            for a,b in edges: assert a in B[i] and b not in B[i] and valid(B[i]-{a}|{b},i)
        old=len(moves)
        if any(i in free for i in byrow):
            cheap(C);assert len(moves)-old==s-1;stats['free_cycle']+=1;CF+=1;LF+=s
        else:
            if s<=5 and not force_external:small(C,target);assert len(moves)-old<=s
            else:ext(C,free[0]);assert len(moves)-old<=s+1
            stats['hole_cycle']+=1;LH+=s
        assert B==target
    assert CF>=m and LF+LH==W and LF>=2*CF
    if not force_external:
        assert len(moves)<=W-CF+LH//6<=W-m+(W-2*m)//6
    return moves,stats


def main():
    rng=random.Random(381209)
    total=Counter()
    for trial in range(12000):
        n=rng.randrange(6,23); k=rng.randrange(3,10); p=rng.randrange(1,k)
        lines=[];used=set()
        for _ in range(rng.randrange(1,2*n)):
            L=frozenset(rng.sample(range(n),rng.randrange(3,min(6,n-1)+1)))
            pairs=set(combinations(sorted(L),2))
            if used.isdisjoint(pairs):lines.append(L);used|=pairs
        def valid(S,i):return len(S)==(2 if i<p else 3) and (len(S)==2 or all(not S<=L for L in lines))
        X=[]
        for i in range(k):
            while True:
                row=set(rng.sample(range(n),2 if i<p else 3))
                if valid(row,i):X.append(row);break
        Y=[row.copy() for row in X]
        for _ in range(rng.randrange(2,12)*k):
            i,j=rng.sample(range(k),2)
            if not Y[i]-Y[j] or not Y[j]-Y[i]:continue
            a=rng.choice(sorted(Y[i]-Y[j]));b=rng.choice(sorted(Y[j]-Y[i]));A=Y[i]-{a}|{b};D=Y[j]-{b}|{a}
            if valid(A,i) and valid(D,j):Y[i],Y[j]=A,D
        mv,st=route(X,Y,lines);total.update(st)
    print('PASS 12000 seeded compatible instances; '+str(dict(total)))
    # Force each external-buffer branch directly via full endpoint routing.
    fixtures=[
        ([{0,1},{0,2,3},{1,4,5}],[{0,1},{1,2,3},{0,4,5}],[], 'full_overlap_2'),
        ([{0,1},{0,3,4},{1,5,6},{2,7,8}],[{0,1},{1,3,4},{2,5,6},{0,7,8}],[], 'buffer_overlap_2'),
        ([{0,9},{0,3,4},{1,5,6},{2,7,8}],[{0,9},{1,3,4},{2,5,6},{0,7,8}],[], 'buffer_overlap_1'),
        ([{9,10},{0,3,4},{1,5,6},{2,7,8}],[{9,10},{1,3,4},{2,5,6},{0,7,8}],[], 'buffer_disjoint'),
        ([{9,10},{0,3,4},{1,5,6},{2,7,8}],[{9,10},{1,3,4},{2,5,6},{0,7,8}],[{3,4,5,6,7,8,9,10}], 'common_line'),
    ]
    for X,Y,L,b in fixtures:
        mv,st=route(X,Y,L,force_external=True);assert st[b],(b,st)
    print('PASS 5 forced external-buffer branches')
    from itertools import product
    five=0; branches=Counter()
    for pattern in product(range(4),repeat=5):
        L=[];X=[{30,31}];Y=[{30,31}]
        for i,t in enumerate(pattern):
            a=i;z=(i-1)%5;p=(i+1)%5;m=(i+2)%5;q=(i-2)%5
            c,d=5+2*i,6+2*i
            core={c,d} if t==0 else {p,c} if t==1 else {q,c} if t==2 else {m,c}
            L.append(frozenset(core|{p,q}))
            if t in (1,2):L.append(frozenset({a,z,c}))
            X.append(core|{a});Y.append(core|{z})
        L=list(set(L))
        if any(len(a&b)>1 for a,b in combinations(L,2)):continue
        if any(len(row)==3 and any(row<=l for l in L) for row in X+Y):continue
        mv,st=route(X,Y,L);assert st['five_no_near_chord']==1 and len(mv)<=5
        five+=1;branches.update(st)
    print('PASS forced five-slot no-near profiles',five,dict(branches))
    for c in (3,15):
        X=[{30,31},{0,2,c},{1,5,6},{3,7,8},{4,9,10}]
        Y=[{30,31},{4,1,c},{0,5,6},{2,7,8},{3,9,10}]
        L=[{2,c,1},{0,c,4}]
        mv,st=route(X,Y,L);assert st['double_visit']==1 and len(mv)<=5
    print('PASS 2 forced doubled five-slot profiles')
if __name__=='__main__':main()
