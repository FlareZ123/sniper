"""Literal triangle-free strict-paving rotations and tight-endpoint bounds.

Run from the dossier's sims directory, alongside strict_paving_star60.py.
No external packages. All intermediate moves use actual labels.
"""
from collections import Counter, defaultdict
from itertools import combinations
import random
from strict_paving_star60 import route as one_buffer

def valid(B,hs,r):
    return len(B)==r and not any(B<=h for h in hs)

def marked(B,a,hs):
    return not any(B-{a}<=h for h in hs)

def triangle_free(hs,active):
    n=len(hs)
    edges={(i,j) for i in range(n) for j in range(i+1,n)
           if hs[i]&hs[j]&active}
    return not any((i,j) in edges and (j,k) in edges and (i,k) in edges
                   for i,j,k in combinations(range(n),3))

def cheap_route(rows,labels,hs):
    """s-1 exchanges for a legal simple cycle with at most one unmarked outgoing."""
    s=len(rows); r=len(rows[0]); hs=[set(h) for h in hs]
    assert s>=2 and len(labels)==s and len(set(labels))==s
    assert all(len(h)>=r for h in hs)
    assert all(len(h&j)<=r-3 for h,j in combinations(hs,2))
    assert triangle_free(hs,set(labels))
    state=[set(b) for b in rows]
    target=[b-{labels[i]}|{labels[(i-1)%s]} for i,b in enumerate(state)]
    assert all(labels[i] in b and labels[(i-1)%s] not in b
               for i,b in enumerate(state))
    assert all(valid(b,hs,r) for b in state+target)
    assert sum(not marked(b,a,hs) for b,a in zip(state,labels))<=1
    swaps=[]
    def sw(i,j,x,y):
        assert i!=j and x in state[i] and y in state[j]
        assert y not in state[i] and x not in state[j]
        state[i]=state[i]-{x}|{y}; state[j]=state[j]-{y}|{x}
        assert valid(state[i],hs,r) and valid(state[j],hs,r)
        swaps.append((i,j,x,y))
    def rec(ids,a,require=True):
        n=len(ids)
        assert len(set(ids))==n==len(set(a))
        before=[set(state[i]) for i in ids]
        want=[b-{a[j]}|{a[j-1]} for j,b in enumerate(before)]
        assert all(a[j] in b and a[j-1] not in b for j,b in enumerate(before))
        assert all(valid(b,hs,r) for b in before+want)
        if require: assert sum(not marked(b,x,hs) for b,x in zip(before,a))<=1
        start=len(swaps)
        if n==2:
            sw(ids[0],ids[1],a[0],a[1])
        else:
            def split(j,present,head_req=True,tail_req=True):
                head_ids=ids[:j+1]; head_a=a[:j+1]
                tail_ids=[ids[0]]+ids[j+1:]; tail_a=a[j:]
                if present:
                    rec(tail_ids,tail_a,tail_req); rec(head_ids,head_a,head_req)
                else:
                    rec(head_ids,head_a,head_req); rec(tail_ids,tail_a,tail_req)
            if n==3:
                # Any legal chord suffices, even if a special parent passes
                # a triple with two unmarked outgoings.
                for k in range(n):
                    B=state[ids[0]]; q=a[1]; z=a[-1]
                    if q not in B and valid(B-{a[0]}|{q},hs,r):
                        split(1,False,False,False); break
                    if q in B and valid(B-{q}|{z},hs,r):
                        split(1,True,False,False); break
                    ids=ids[1:]+ids[:1]; a=a[1:]+a[:1]
                else: raise AssertionError(("chordless triple",before,a,hs,require))
            else:
                k=next(i for i in range(n) if marked(state[ids[i]],a[i],hs))
                ids=ids[k:]+ids[:k]; a=a[k:]+a[:k]
                B=state[ids[0]]; z=a[-1]
                absent=[j for j in range(1,n-1) if a[j] not in B]
                if absent:
                    split(absent[0],False)
                else:
                    good=[j for j in range(1,n-1) if marked(B,a[j],hs)
                          and marked(B-{a[j]}|{z},a[0],hs)]
                    if good:
                        split(good[0],True)
                    else:
                        # Two distinct marked bad chords are impossible; the
                        # only remaining case is s=4 with a unique outsider.
                        assert n==4
                        H=next(h for h in hs if len(h&B)==r-1)
                        assert a[0] in H
                        q=a[2]
                        assert z not in H
                        assert valid(B-{q}|{z},hs,r)
                        split(2,True,False,False)
        assert len(swaps)-start==n-1
        # Order may have rotated, but the original target is checked globally.
        assert all(valid(state[i],hs,r) for i in ids)
    rec(list(range(s)),list(labels))
    assert state==target and len(swaps)==s-1
    return swaps

def balanced_cycles(arcs):
    """Extract label-simple cycles from a balanced labelled arc multiset.
    An arc is (row, outgoing, incoming, type).
    """
    adj=defaultdict(list)
    for a in arcs: adj[a[1]].append(a)
    out=[]
    while adj:
        x=next(iter(adj)); seen={}; path=[]
        while x not in seen:
            seen[x]=len(path)
            a=adj[x][-1]; path.append(a); x=a[2]
        cyc=path[seen[x]:]
        for a in cyc:
            assert adj[a[1]][-1]==a
            adj[a[1]].pop()
            if not adj[a[1]]: del adj[a[1]]
        assert len(cyc)>=2
        out.append(cyc)
    assert sum(map(len,out))==len(arcs)
    return out

def split_rows(cyc):
    """Ordered leaves: C-C splits first; C-O cross sends C outside first."""
    assert all(a[2]==cyc[(i+1)%len(cyc)][1] for i,a in enumerate(cyc))
    by=defaultdict(list)
    for i,a in enumerate(cyc): by[a[0]].append(i)
    cc=None; mixed=None
    for inds in by.values():
        core=[i for i in inds if cyc[i][3]=='C']
        if len(core)>=2:
            cc=core[:2]; break
        if len(inds)>1:
            assert len(inds)==2 and len(core)==1
            mixed=inds
    if cc is None and mixed is None:
        assert len(by)==len(cyc)
        return [cyc],0
    p,q=cc or mixed
    A,B=cyc[p],cyc[q]
    assert A[0]==B[0] and p<q
    if cc:
        typA=typB='C'
    else:
        assert {A[3],B[3]}=={'C','O'}
        typA='M' if A[3]=='C' else 'X'
        typB='M' if B[3]=='C' else 'X'
    one=[(A[0],A[1],B[2],typA)]+cyc[q+1:]+cyc[:p]
    two=[(B[0],B[1],A[2],typB)]+cyc[p+1:q]
    assert len(one)>=2 and len(two)>=2
    if not cc and typA=='X': one,two=two,one
    L,m=split_rows(one); R,n=split_rows(two)
    return L+R,m+n+(cc is None)

def solve_tight(X,Y,anchors,hs):
    """General tight endpoints, possibly cross-role and unbalanced core counts."""
    k=len(X); r=len(X[0])
    X=[set(b) for b in X]; Y=[set(b) for b in Y]
    assert Counter(x for b in X for x in b)==Counter(x for b in Y for x in b)
    assert all(valid(b,hs,r) for b in X+Y)
    assert all(len(h&j)<=r-3 for h,j in combinations(hs,2))
    L=set().union(*(a-b for a,b in zip(X,Y)))
    assert triangle_free(hs,L)
    arcs=[]; U=0
    for i,(a,b,h) in enumerate(zip(X,Y,anchors)):
        assert h in hs and len(a&h)==len(b&h)==r-1
        A=(a-b)&h; B=(b-a)&h
        assert len(A)==len(B)
        for x,z in zip(sorted(A),sorted(B)): arcs.append((i,x,z,'C'))
        ao=a-h; bo=b-h
        if ao!=bo:
            arcs.append((i,next(iter(ao)),next(iter(bo)),'O')); U+=1
    W=len(arcs); D=max(len(a-b) for a,b in zip(X,Y))
    M=max(Counter(a[1] for a in arcs).values(),default=0)
    leaves=[]; mixed=0
    for c in balanced_cycles(arcs):
        ls,m=split_rows(c); leaves.extend(ls); mixed+=m
    state=[set(b) for b in X]
    total=bad=unmarked=0
    for c in leaves:
        # wrong->missing directed arcs; reverse for literal cycle convention.
        c=c[::-1]; ids=[a[0] for a in c]; labs=[a[1] for a in c]
        rows=[state[i].copy() for i in ids]
        want=[b-{a[1]}|{a[2]} for b,a in zip(rows,c)]
        assert all(a[1] in b and a[2] not in b for b,a in zip(rows,c))
        assert all(valid(b,hs,r) for b in rows+want)
        marks=[marked(b,a[1],hs) for b,a in zip(rows,c)]
        assert all(m==(a[3]!='O') for m,a in zip(marks,c))
        u=len(marks)-sum(marks); unmarked+=u
        if u<=1: swaps=cheap_route(rows,labs,hs)
        else:
            swaps,_=one_buffer(rows,labs,hs); bad+=1
        for i,j,x,y in swaps:
            I,J=ids[i],ids[j]
            assert x in state[I] and y in state[J] and y not in state[I] and x not in state[J]
            state[I]=state[I]-{x}|{y};state[J]=state[J]-{y}|{x}
            assert valid(state[I],hs,r) and valid(state[J],hs,r)
        assert [state[i] for i in ids]==want
        total+=len(swaps)
    C=len(leaves)
    assert state==Y and unmarked==U-mixed
    assert C>=max(D,M) and 2*bad<=unmarked
    assert total<=W-C+min(C,(U-mixed)//2)
    return total,W,C,U,mixed,bad

def random_local(rng,attempts=20000):
    """Prescribe blockers and repetitions around random legal cycle endpoints."""
    n=0; mixed=0; triangle=0; allmarked=0
    for _ in range(attempts):
        r=rng.randrange(4,11); s=rng.randrange(2,10)
        labels=list(range(s))
        rows=[]; hs=[]
        # Fill rows with private labels. Add some cycle labels as present
        # internals, then optionally a tight hyperplane consistent with endpoint.
        for i in range(s):
            a,z=i,(i-1)%s
            internal=[q for q in labels if q not in (a,z)]
            take=rng.sample(internal,rng.randrange(min(r-1,len(internal))+1))
            B={a,*take,*range(s+i*r,s+i*r+r-1-len(take))}
            rows.append(B)
            if rng.random()<.8:
                o=rng.choice(tuple(B))
                H=B-{o}
                if o!=a and rng.random()<.8:H=H|{z}
                else:H=H|{s+s*r+i}
                assert len(H)>=r
                if all(len(H&J)<=r-3 for J in hs):hs.append(H)
        if not all(valid(b,hs,r) and valid(b-{i}|{(i-1)%s},hs,r) for i,b in enumerate(rows)):continue
        if not triangle_free(hs,set(labels)):continue
        if sum(not marked(b,i,hs) for i,b in enumerate(rows))>1:continue
        cheap_route(rows,labels,hs);n+=1
        mixed+=any(len(b&set(labels))>1 for b in rows)
        triangle+=len(hs)>=3
        allmarked+=all(marked(b,i,hs) for i,b in enumerate(rows))
    return n,mixed,triangle,allmarked

def random_tight(rng,attempts=2500):
    stats=Counter()
    for _ in range(attempts):
        r=rng.randrange(4,11); nH=rng.randrange(3,8)
        hs=[set(range(i*100,i*100+r+2)) for i in range(nH)]
        # Triangle-free active overlap path or cycle; one or more labels
        # shared on each edge. All private parts remain disjoint.
        edges=[(i,i+1) for i in range(nH-1)]
        if nH>=4 and rng.random()<.5:edges.append((0,nH-1))
        for j,(i,l) in enumerate(edges):
            common=set(range(10000+j*20,10000+j*20+rng.randrange(1,r-2)))
            hs[i]|=common;hs[l]|=common
        assert triangle_free(hs,set.union(*hs))
        k=rng.randrange(nH, min(15,3*nH)+1)
        anchors=[hs[i%nH] for i in range(k)]
        E=set.union(*hs)|set(range(20000,20000+k))
        X=[]
        for h in anchors:
            core=set(rng.sample(sorted(h),r-1))
            out=rng.choice(sorted(E-h));X.append(core|{out})
        Y=[b.copy() for b in X]
        cross=0
        # Select literal swaps preserving each anchor's exact tight count.
        for _s in range(10*k*r):
            i,j=rng.sample(range(k),2);hi,hj=anchors[i],anchors[j]
            A=Y[i]-Y[j];B=Y[j]-Y[i]
            pairs=[(x,z) for x in A for z in B if ((x in hi)==(z in hi))
                   and ((x in hj)==(z in hj))]
            if not pairs:continue
            x,z=rng.choice(pairs)
            if (x in hi)!=(z in hj):cross+=1
            Y[i]=Y[i]-{x}|{z};Y[j]=Y[j]-{z}|{x}
        assert all(valid(b,hs,r) for b in Y)
        d,W,C,U,mixed,bad=solve_tight(X,Y,anchors,hs)
        stats['random']+=1;stats['overlap']+=1
        stats['repeated']+=len(set.union(*X))<k*r
        stats['role_mix']+=bool(cross)
        stats['core_unbalanced']+=Counter(x for b,h in zip(X,anchors) for x in b&h)!=Counter(x for b,h in zip(Y,anchors) for x in b&h)
        stats['mixed_cases']+=bool(mixed);stats['mixed_splits']+=mixed
        stats['bad_cycles']+=bad
        stats['high_discrepancy']+=W>r*(k-1)
        stats['sharp_bound']+=W-C+min(C,(U-mixed)//2)<=r*(k-1)
    return stats

def forced_mixed():
    for r in range(4,12):
        a,b,q,w=0,1,2,3
        F0=set(range(10,10+r-2));F1=set(range(100,100+r-2));F2=set(range(200,200+r-2))
        H0=F0|{a,b};H1=F1|{b,q};H2=F2|{w,a}
        X=[F0|{a,q},F1|{b,500},F2|{w,501}]
        Y=[F0|{b,w},F1|{q,500},F2|{a,501}]
        ans=solve_tight(X,Y,[H0,H1,H2],[H0,H1,H2])
        assert ans==(2,4,2,1,1,0),ans
    return 8

def solve_separate_balance(X,Y,anchors,hs):
    """Core and outsider multisets separately balanced; no role separation."""
    k=len(X);r=len(X[0]);X=[set(b) for b in X];Y=[set(b) for b in Y]
    Xc=[b&h for b,h in zip(X,anchors)];Yc=[b&h for b,h in zip(Y,anchors)]
    Xo=[b-h for b,h in zip(X,anchors)];Yo=[b-h for b,h in zip(Y,anchors)]
    assert all(len(b)==r-1 for b in Xc+Yc)
    assert all(len(b)==1 for b in Xo+Yo)
    assert Counter(x for b in Xc for x in b)==Counter(x for b in Yc for x in b)
    assert Counter(x for b in Xo for x in b)==Counter(x for b in Yo for x in b)
    Lc=set().union(*(a-b for a,b in zip(Xc,Yc)))
    assert triangle_free(hs,Lc)
    state=[b.copy() for b in X];total=G=0
    for A,B,typ in [(Xc,Yc,'C'),(Xo,Yo,'O')]:
        arcs=[(i,x,z,typ) for i,(a,b) in enumerate(zip(A,B)) for x,z in zip(sorted(a-b),sorted(b-a))]
        for c in balanced_cycles(arcs):
            leaves,m=split_rows(c);assert m==0
            for cyc in leaves:
                cyc=cyc[::-1];ids=[a[0] for a in cyc];labs=[a[1] for a in cyc]
                rows=[state[i].copy() for i in ids]
                want=[b-{a[1]}|{a[2]} for b,a in zip(rows,cyc)]
                assert all(valid(b,hs,r) for b in rows+want)
                if typ=='C':
                    assert all(marked(b,a,hs) for b,a in zip(rows,labs))
                    swaps=cheap_route(rows,labs,hs);G+=1
                else:swaps,_=one_buffer(rows,labs,hs)
                for i,j,x,y in swaps:
                    I,J=ids[i],ids[j]
                    assert x in state[I] and y in state[J] and y not in state[I] and x not in state[J]
                    state[I]=state[I]-{x}|{y};state[J]=state[J]-{y}|{x}
                    assert valid(state[I],hs,r) and valid(state[J],hs,r)
                assert [state[i] for i in ids]==want
                total+=len(swaps)
    W=sum(len(a-b) for a,b in zip(X,Y));T=k*r-W
    assert state==Y and total<=W-G
    assert G>=max(len(a-b) for a,b in zip(Xc,Yc))
    if T>=1:assert total<=r*(k-1)
    return total,W,G

def random_separate(rng,attempts=1000):
    stats=Counter()
    for _ in range(attempts):
        r=rng.randrange(4,10);nH=rng.randrange(3,7);k=rng.randrange(nH,3*nH+1)
        hs=[set(range(i*100,i*100+r+2)) for i in range(nH)]
        for i in range(nH-1):
            C=set(range(10000+20*i,10000+20*i+r-3))
            hs[i]|=C;hs[i+1]|=C
        anchors=[hs[i%nH] for i in range(k)];E=set.union(*hs)
        X=[set(rng.sample(sorted(h),r-1))|{rng.choice(sorted(E-h))} for h in anchors]
        Y=[b.copy() for b in X]
        for j in range(10*k*r):
            i,l=rng.sample(range(k),2);h,g=anchors[i],anchors[l]
            A=Y[i]-Y[l];B=Y[l]-Y[i]
            pairs=[(a,b) for a in A for b in B if (a in h)==(b in h)==(a in g)==(b in g)]
            if pairs:
                a,b=rng.choice(pairs);Y[i]=Y[i]-{a}|{b};Y[l]=Y[l]-{b}|{a}
        ans=solve_separate_balance(X,Y,anchors,hs)
        stats['separate']+=1
        active_c=set().union(*((a-b)&h for a,b,h in zip(X,Y,anchors)))
        active_o=set().union(*((a-b)-h for a,b,h in zip(X,Y,anchors)))
        stats['nonseparated_roles']+=bool(active_c&set.union(*(b-h for b,h in zip(X+Y,anchors+anchors))) or active_o&set.union(*(b&h for b,h in zip(X+Y,anchors+anchors))))
        stats['positive_agreements']+=ans[1]<k*r
        stats['high_discrepancy']+=ans[1]>r*(k-1)
    return stats


def high_tight(rng,attempts=1500):
    stats=Counter()
    for _ in range(attempts):
        r=rng.randrange(4,11);nH=rng.randrange(3,7)
        hs=[set(range(i*100,i*100+3*(r-1))) for i in range(nH)]
        for i in range(nH-1):
            C=set(range(10000+20*i,10000+20*i+rng.randrange(1,r-2)))
            hs[i]|=C;hs[i+1]|=C
        # Three rows at each anchor; cyclically shift disjoint core blocks,
        # possibly sharing edge labels with other anchor blocks.
        X=[];Y=[];anchors=[];E=set.union(*hs)
        for h in hs:
            seq=rng.sample(sorted(h),3*(r-1))
            blocks=[set(seq[i*(r-1):(i+1)*(r-1)]) for i in range(3)]
            X.extend(b.copy() for b in blocks)
            Y.extend(b.copy() for b in blocks[1:]+blocks[:1])
            anchors.extend([h]*3)
        k=len(X)
        # Within each anchor group, choose distinct foreign outsiders and
        # permute them. Each outsider belongs to a different anchor's domain.
        for i,h in enumerate(hs):
            z=rng.sample(sorted(E-h),3)
            for j in range(3):
                X[3*i+j].add(z[j]);Y[3*i+j].add(z[(j+1)%3])
        assert all(not a&b for a,b in zip(X,Y))
        # Mix roles in the target without creating agreements.
        for j in range(6*k*r):
            i,l=rng.sample(range(k),2);h,g=anchors[i],anchors[l]
            A=Y[i]-Y[l]-X[l];B=Y[l]-Y[i]-X[i]
            pairs=[(a,b) for a in A for b in B if ((a in h)==(b in h))
                   and ((a in g)==(b in g))]
            if pairs:
                a,b=rng.choice(pairs);Y[i]=Y[i]-{a}|{b};Y[l]=Y[l]-{b}|{a}
        assert all(not a&b for a,b in zip(X,Y))
        d,W,C,U,mixed,bad=solve_tight(X,Y,anchors,hs)
        assert W==k*r
        stats['high_tight']+=1
        stats['repeated']+=len(set.union(*X))<k*r
        stats['core_unbalanced']+=Counter(x for b,h in zip(X,anchors) for x in b&h)!=Counter(x for b,h in zip(Y,anchors) for x in b&h)
        stats['mixed_cases']+=bool(mixed);stats['mixed_splits']+=mixed
        stats['analytic_bound_sharp']+=W-C+min(C,(U-mixed)//2)<=r*(k-1)
        stats['actual_sharp']+=d<=r*(k-1)
    return stats


def shortest_legal(state,target,hs):
    from collections import deque
    r=len(state[0])
    adj=defaultdict(list)
    for i,(b,y) in enumerate(zip(state,target)):
        for a in b-y:
            for z in y-b:
                if valid(b-{a}|{z},hs,r):adj[a].append((i,a,z,'?'))
    best=None
    for root in adj:
        paths={root:[]};q=deque([root])
        while q:
            x=q.popleft()
            if best is not None and len(paths[x])+1>=len(best):continue
            for arc in adj[x]:
                z=arc[2]
                if z==root:
                    best=paths[x]+[arc]
                    break
                if z not in paths:
                    paths[z]=paths[x]+[arc];q.append(z)
    assert best is not None
    assert len({a[0] for a in best})==len(best)
    return best[::-1]

def solve_general(X,Y,hs):
    k=len(X);r=len(X[0]);state=[set(b) for b in X];Y=[set(b) for b in Y]
    assert all(valid(b,hs,r) for b in state+Y)
    assert Counter(x for b in state for x in b)==Counter(x for b in Y for x in b)
    ds=[len(b-y) for b,y in zip(state,Y)];W=sum(ds);D=max(ds)
    M=max(Counter(x for b,y in zip(state,Y) for x in b-y).values(),default=0)
    L=set().union(*(b-y for b,y in zip(state,Y)))
    assert triangle_free(hs,L)
    last=[False]*k;U=bad=C=total=0
    while state!=Y:
        c=shortest_legal(state,Y,hs);ids=[a[0] for a in c];labs=[a[1] for a in c]
        rows=[state[i].copy() for i in ids]
        marks=[marked(b,a,hs) for b,a in zip(rows,labs)]
        for i,m in zip(ids,marks):
            assert m or not last[i]
            last[i]=not m
        u=len(marks)-sum(marks);U+=u;C+=1
        if u<=1:swaps=cheap_route(rows,labs,hs)
        else:swaps,_=one_buffer(rows,labs,hs);bad+=1
        want=[b-{a[1]}|{a[2]} for b,a in zip(rows,c)]
        for i,j,x,y in swaps:
            I,J=ids[i],ids[j]
            assert x in state[I] and y in state[J] and y not in state[I] and x not in state[J]
            state[I]=state[I]-{x}|{y};state[J]=state[J]-{y}|{x}
            assert valid(state[I],hs,r) and valid(state[J],hs,r)
        assert [state[i] for i in ids]==want
        total+=len(swaps)
    assert C>=max(D,M) and U<=sum((x+1)//2 for x in ds) and 2*bad<=U
    assert total<=min(W,W-max(D,M)+sum((x+1)//2 for x in ds)//2)
    return total,W,U,bad

def random_general(rng,attempts=1500):
    stats=Counter()
    for _ in range(attempts):
        r=rng.randrange(4,10);nH=rng.randrange(3,7)
        hs=[set(range(i*100,i*100+r+2)) for i in range(nH)]
        for i in range(nH-1):
            C=set(range(10000+20*i,10000+20*i+rng.randrange(1,r-2)))
            hs[i]|=C;hs[i+1]|=C
        E=set.union(*hs);k=rng.randrange(3,13)
        X=[]
        for i in range(k):
            h=rng.choice(hs)
            if rng.random()<.75:
                X.append(set(rng.sample(sorted(h),r-1))|{rng.choice(sorted(E-h))})
            else:
                while True:
                    b=set(rng.sample(sorted(E),r))
                    if valid(b,hs,r):X.append(b);break
        if rng.random()<.5:
            Y=[b.copy() for b in X[1:]+X[:1]]
        else:
            Y=[b.copy() for b in X]
            for j in range(5*k*r):
                i,l=rng.sample(range(k),2)
                if not Y[i]-Y[l]:continue
                a=rng.choice(sorted(Y[i]-Y[l]));z=rng.choice(sorted(Y[l]-Y[i]))
                A=Y[i]-{a}|{z};B=Y[l]-{z}|{a}
                if valid(A,hs,r) and valid(B,hs,r):Y[i]=A;Y[l]=B
        d,W,U,bad=solve_general(X,Y,hs)
        stats['general']+=1
        stats['high_discrepancy']+=W>r*(k-1)
        stats['repeated']+=len(set.union(*X))<k*r
        stats['unmarked_arcs']+=U;stats['bad_cycles']+=bad
        stats['actual_sharp']+=d<=r*(k-1)
    return stats

if __name__=='__main__':
    print("local",random_local(random.Random(601234),20000))
    print("forced mixed",forced_mixed())
    print("tight",dict(random_tight(random.Random(601235),2500)))
    print("separate",dict(random_separate(random.Random(601236),1000)))
    print("high",dict(high_tight(random.Random(601237),1500)))
    print("general",dict(random_general(random.Random(601238),1500)))
