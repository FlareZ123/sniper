"""Literal weak paving routing, arbitrary rank and repeated actual labels.
Python 3 standard library. The checker uses only the explicit constructive
split and buffer templates of the proof; never breadth-first path search.
"""
from collections import Counter, defaultdict, deque
from itertools import combinations
import random


def route(source, target, hypers, r, forced_cycle=None):
    X=[set(B) for B in source]; Y=[set(B) for B in target]
    Hs=[set(H) for H in hypers]
    assert all(len(H&J)<=r-2 for H,J in combinations(Hs,2))
    def valid(B): return len(B)==r and all(not B<=H for H in Hs)
    assert all(valid(B) for B in X+Y)
    assert Counter(e for B in X for e in B)==Counter(e for B in Y for e in B)
    moves=[]; stats=Counter()
    def swap(i,a,j,b):
        assert i!=j and a in X[i]-X[j] and b in X[j]-X[i], (X,i,a,j,b)
        X[i]=X[i]-{a}|{b}; X[j]=X[j]-{b}|{a}
        assert valid(X[i]) and valid(X[j]),(X,Hs,i,a,j,b)
        moves.append((i,a,j,b))
    def endpoint(B,A):
        """Return exact endpoint iff complete two-slot subset invariant holds."""
        n=len(A)
        if n<2 or len({a for i,a,b in A})!=n: return None
        if not all(A[j][2]==A[(j+1)%n][1] for j in range(n)): return None
        by=defaultdict(list)
        for i,a,b in A:
            if a not in B[i] or b in B[i]:return None
            by[i].append((a,b))
        C=[set(U) for U in B]
        for i,ls in by.items():
            if len(ls)>2:return None
            for t in range(1,len(ls)+1):
                for sub in combinations(ls,t):
                    if not valid(B[i]-{a for a,b in sub}|{b for a,b in sub}):return None
            C[i]=B[i]-{a for a,b in ls}|{b for a,b in ls}
        return C
    def try_path(B,path,C):
        V=[set(U) for U in B]
        for i,a,j,b in path:
            if i==j or a not in V[i]-V[j] or b not in V[j]-V[i]:return False
            V[i]=V[i]-{a}|{b}; V[j]=V[j]-{b}|{a}
            if not valid(V[i]) or not valid(V[j]):return False
        return V==C
    def reverse_path(P):return [(i,b,j,a) for i,a,j,b in reversed(P)]
    def reverse_arcs(A):return [(i,b,a) for i,a,b in reversed(A)]
    def chordless(A,C):
        s=len(A); assert len({i for i,a,b in A})==s
        # Try the prescribed star buffer template, reversing endpoints if needed.
        for rev in (False,True):
            B,V=(C,X) if rev else (X,C)
            T=reverse_arcs(A) if rev else A
            for j in range(s):
                U=T[j:]+T[:j]
                # Relabel so pivot receives final outgoing label (previous-slot convention).
                U=[U[0]]+U[:0:-1]
                rows=[i for i,a,b in U]; labels=[a for i,a,b in U]
                i,q=rows[0],rows[-1]; a,z=labels[0],labels[-1]
                internal=labels[1:-1]; present=[j for j in range(1,s-1) if labels[j] in B[i]]
                if len(present)>1 or labels[-2] in B[i]: continue
                if not any(c not in B[i] for c in internal):continue
                # The proof produces a fixed pivot label absent at the final row.
                for d in sorted(B[i]-set(labels)-B[q]):
                    indices=list(range(1,s-1))
                    if present:
                        j=present[0];indices[j-1],indices[j]=indices[j],indices[j-1]
                    path=[(i,d,q,z)] + [(i,labels[t-1],rows[t],labels[t]) for t in indices] + [(i,labels[-2],q,d)]
                    if try_path(B,path,V):
                        stats['mixed_star' if present else 'absent_star']+=1
                        stats['reverse_star']+=rev
                        return reverse_path(path) if rev else path
        # Exceptional all-P three-cycle: fixed donor outside H_i union L_i.
        assert s==3 and all(sum(c in X[i] for c in {a for _,a,_ in A})==2 for i,_,_ in A)
        for rev in (False,True):
            B,V=(C,X) if rev else (X,C)
            T=reverse_arcs(A) if rev else A
            for j in range(3):
                U=T[j:]+T[:j]; U=[U[0]]+U[:0:-1]
                (i,a,z),(q,b,_),(t,c,_)=U
                assert c==z
                for d in sorted(B[q]-set((a,b,c))-B[i]):
                    path=[(i,a,q,d),(i,b,t,c),(i,d,q,b)]
                    if try_path(B,path,V):
                        stats['all_present_triple']+=1;stats['reverse_triple']+=rev
                        return reverse_path(path) if rev else path
        raise AssertionError(('chordless template failed',X,C,A,Hs))
    def double_four(A,C):
        # rotate until row R has slots 0 and 2, using previous-slot convention.
        assert len(A)==4
        j=next(j for j in range(4) if A[j][0]==A[(j+2)%4][0]); T=A[j:]+A[:j];T=[T[0]]+T[:0:-1]
        (R,a,x),(S,y,_),(R2,b,_),(Trow,x2,_)=T
        assert R==R2 and x==x2
        for d in sorted(X[R]-{a,b}-X[S]):
            path=[(R,d,S,y),(R,b,Trow,x),(R,a,S,d)]
            if try_path(X,path,C):
                stats['double_four_two_rows' if S==Trow else 'double_four_three_rows']+=1
                return path
        raise AssertionError(('double-four buffer failed',X,C,A,Hs))
    def execute(A):
        n=len(A); C=endpoint(X,A); assert C is not None, (X,A,Hs)
        before=len(moves)
        if n==2:
            i,a,b=A[0]; j,c,d=A[1];assert (a,b)==(d,c);swap(i,a,j,b)
        else:
            split=None; kind=None
            # Cross cut at a doubled row. Arc order is a_i -> a_{i+1}.
            for j in range(n):
                U=A[j:]+A[:j]; i,a,b=U[0]
                for q in range(2,n-1):
                    ii,c,d=U[q]
                    if i!=ii:continue
                    P=[(i,a,d)]+U[q+1:]; Q=[(i,c,b)]+U[1:q]
                    for L,M in ((P,Q),(Q,P)):
                        V=endpoint(X,L)
                        if V is not None and endpoint(V,M)==C:
                            split=L,M;kind='cross';break
                    if split:break
                if split:break
            # Chord cut at a pivot. Test complete subset invariants, not just individual swaps.
            if split is None:
                for j in range(n):
                    U=A[j:]+A[:j]; i,a,b=U[0]
                    for q in range(2,n):
                        c=U[q][1];P=[(i,a,c)]+U[q:];Q=[(i,c,b)]+U[1:q]
                        L,M=(Q,P) if c in X[i] else (P,Q)
                        V=endpoint(X,L)
                        if V is not None and endpoint(V,M)==C:
                            split=L,M;kind='present_chord' if c in X[i] else 'absent_chord';break
                    if split:break
            if split:
                stats[kind]+=1
                if len({i for i,a,b in A})<n:stats['double_split']+=1
                for U in split:assert len(U)<n;execute(U)
            else:
                if len({i for i,a,b in A})<n:
                    assert n==4;path=double_four(A,C)
                else:path=chordless(A,C)
                for i,a,j,b in path:swap(i,a,j,b)
        assert X==C and len(moves)-before<=3*(n-1)//2, (n,len(moves)-before)
    def shortest_cycle():
        adj=defaultdict(list)
        for i,(B,C) in enumerate(zip(X,Y)):
            for a in sorted(B-C):
                for b in sorted(C-B):
                    if valid(B-{a}|{b}):adj[a].append((i,a,b))
        best=None
        for a in sorted(adj):
            pred={a:None}; todo=deque([a]);done=False
            while todo and not done:
                v=todo.popleft()
                for e in adj[v]:
                    w=e[2]
                    if w==a:
                        path=[e];u=v
                        while u!=a:f=pred[u];path.append(f);u=f[1]
                        path.reverse()
                        if best is None or len(path)<len(best):best=path
                        done=True;break
                    if w not in pred:pred[w]=e;todo.append(w)
        assert best is not None;return best
    def W():return sum(len(B-C) for B,C in zip(X,Y))
    w=W();C=0
    if forced_cycle is not None:
        assert endpoint(X,forced_cycle)==Y;execute(forced_cycle);C=1
    else:
        while X!=Y:
            old=W();A=shortest_cycle();execute(A);C+=1;assert W()==old-len(A)
    assert X==Y and len(moves)<=3*(w-C)//2
    stats['instances']+=1
    return moves,stats


def target(X,A):
    Y=[set(B) for B in X]
    for i,a,b in A: Y[i].remove(a)
    for i,a,b in A: Y[i].add(b)
    return Y


def test():
    rng=random.Random(21062026); totals=Counter()
    # Global arbitrary-repeat paving instances; target by random valid swaps.
    for it in range(3500):
        r=rng.randint(2,10); k=rng.randint(2,14); E=set(range(rng.randint(r+2,3*r+9)))
        Hs=[]
        for _ in range(24):
            H=set(rng.sample(sorted(E),rng.randint(r,min(len(E)-1,r+5))))
            if all(len(H&J)<=r-2 for J in Hs):Hs.append(H)
        def valid(B):return len(B)==r and not any(B<=H for H in Hs)
        X=[]
        for i in range(k):
            while True:
                B=set(rng.sample(sorted(E),r))
                if valid(B):break
            X.append(B)
        Y=[set(B) for B in X]
        for _ in range(rng.randint(1,10*k)):
            i,j=rng.sample(range(k),2);a=sorted(Y[i]-Y[j]);b=sorted(Y[j]-Y[i])
            if not a or not b:continue
            x=rng.choice(a);y=rng.choice(b);U=Y[i]-{x}|{y};V=Y[j]-{y}|{x}
            if valid(U) and valid(V): Y[i],Y[j]=U,V
        _,s=route(X,Y,Hs,r);totals.update(s)
    # Chordless row-simple forced patterns including every mixed present position,
    # repeated fixed labels, all-P triples and larger all-absent/mixed cycles.
    for s in range(3,12):
        for r in range(max(3,s-1),max(3,s-1)+5):
            for pattern in range(50):
                X=[];Hs=[];A=[(i,i,(i-1)%s) for i in range(s)][::-1]
                common=set(range(s,s+r-2));nxt=s+r
                for i in range(s):
                    internals=set(range(s))-{i,(i-1)%s}
                    p=None if pattern==0 or (pattern>1 and rng.randrange(3)==0) else rng.choice(sorted(internals))
                    count=r-1-(p is not None)
                    F=set(range(nxt,nxt+count));nxt+=count
                    if pattern%2==0 and count and rng.randrange(2):
                        F.remove(max(F));F.add(rng.choice(sorted(common)))
                    B=F|{i}|({p} if p is not None else set());X.append(B)
                    Hs.append(F|internals)
                    if p is not None:Hs.append(F|{i,(i-1)%s})
                Hs=[H for H in Hs if len(H)>=r]
                if any(len(H&J)>r-2 for H,J in combinations(Hs,2)):continue
                Y=target(X,A)
                if any(any(B<=H for H in Hs) for B in X+Y):continue
                _,t=route(X,Y,Hs,r,A);totals.update(t);totals['forced_row_simple']+=1
    # Doubled four-slot chordless fixtures, with a possibly repeated fixed label.
    for r in range(3,16):
        for typ in (2,3):
            for overlap in range(r-2):
                I=set(range(4,r+2));nxt=r+2
                a,b,x,y=range(4);X=[I|{a,b}];Hs=[I|{a,x},I|{b,y}]
                J=set(sorted(I)[:overlap])|set(range(nxt,nxt+r-2-overlap));nxt+=r-2-overlap
                if typ==2:
                    X.append(J|{x,y});Hs.extend([J|{x,b},J|{y,a}]);A=[(0,a,x),(1,x,b),(0,b,y),(1,y,a)]
                else:
                    # singleton S sends y and has x internally; T sends x and has y internally
                    L=set(sorted(I)[:overlap])|set(range(nxt,nxt+r-2-overlap));nxt+=r-2-overlap
                    X.extend([J|{y,x},L|{x,y}]);Hs.extend([J|{b,x},J|{y,a},L|{a,y},L|{x,b}]);A=[(0,a,x),(2,x,b),(0,b,y),(1,y,a)]
                if any(len(H&J)>r-2 for H,J in combinations(Hs,2)):continue
                Y=target(X,A)
                if any(any(B<=H for H in Hs) for B in X+Y):continue
                _,t=route(X,Y,Hs,r,A);totals.update(t);totals['forced_doubled_four']+=1
    assert all(totals[x] for x in ('mixed_star','absent_star','all_present_triple','double_four_two_rows','double_four_three_rows','present_chord','absent_chord'))
    print('PASS',dict(sorted(totals.items())))

if __name__=='__main__':test()
