"""Literal weak-quota cycle construction, ranks >= 3, repeated labels.
See weak-quota-two-slot-cycles-agent28.md for the unbounded proof.
"""
from collections import Counter, defaultdict, deque
from random import Random
from itertools import combinations


def legal(B, caps, col):
    return all(v <= caps[c] for c, v in Counter(map(col.__getitem__, B)).items())


def tight(B, caps, col):
    return {c for c,v in Counter(map(col.__getitem__, B)).items() if v == caps[c]}


def rotate(B, rows, labels, caps, col, trace, stats):
    """Rotate a weak-quota cycle, with two slots only at double-tight rows."""
    s = len(rows)
    before = len(trace)
    target = [set(b) for b in B]
    assert s >= 2 and len(set(labels)) == s
    slots = defaultdict(list)
    for j,i in enumerate(rows):
        slots[i].append(j)
        a,z=labels[j],labels[j-1]
        assert a in B[i] and z not in B[i]
        assert legal((B[i]-{a})|{z},caps,col)
        target[i].remove(a); target[i].add(z)
    for i,js in slots.items():
        assert len(js)<=2 and legal(target[i],caps,col)
        if len(js)==2:
            cs=[col[labels[j]] for j in js]
            assert len(set(cs))==2 and set(cs)==tight(B[i],caps,col)
            assert all(col[labels[j-1]]==col[labels[j]] for j in js)
            stats['double_slot_occ']+=1

    def swap(i,a,j,b):
        assert i!=j and a in B[i] and b in B[j]
        assert b not in B[i] and a not in B[j]
        B[i].remove(a); B[j].remove(b)
        B[i].add(b); B[j].add(a)
        assert legal(B[i],caps,col) and legal(B[j],caps,col)
        trace.append((i,a,j,b))

    def star(rr,aa):
        for j in range(1,len(rr)):
            swap(rr[0],aa[j-1],rr[j],aa[j])

    def relabel(k):
        return rows[k:]+rows[:k],labels[k:]+labels[:k]

    def compress(rr,aa):
        # Adjacent swap corrects slot 1 and replaces slot 0's moving label.
        assert len(slots[rr[0]])==1
        swap(rr[0],aa[0],rr[1],aa[1])
        stats['adjacent']+=1
        rotate(B,rr[:1]+rr[2:],aa[1:],caps,col,trace,stats)

    if s==2:
        swap(rows[0],labels[0],rows[1],labels[1]); stats['two']+=1
    else:
        chord=None
        for k in range(s):
            rr,aa=relabel(k)
            if len(slots[rr[0]])!=1: continue
            for j in range(1,s-1):
                if aa[j] in B[rr[0]] and legal((B[rr[0]]-{aa[j]})|{aa[-1]},caps,col):
                    chord=rr,aa,j; break
            if chord is not None: break
        if chord is not None:
            rr,aa,j=chord; stats['split']+=1
            rotate(B,rr[:1]+rr[j+1:],aa[j:],caps,col,trace,stats)
            rotate(B,rr[:j+1],aa[:j+1],caps,col,trace,stats)
        else:
            k=next((k for k in range(s) if col[labels[k]]!=col[labels[k-1]]),0)
            rr,aa=relabel(k)
            P=B[rr[0]]; tc=tight(P,caps,col)
            assert len(slots[rr[0]])==1 and all(a not in P for a in aa[1:])
            if all(legal((P-{aa[0]})|{a},caps,col) for a in aa[1:]):
                star(rr,aa); stats['cheap']+=1
            elif len(tc)==1:
                c=next(iter(tc))
                if col[aa[1]]!=c:
                    compress(rr,aa)
                elif col[aa[2]]==c:
                    assert aa[2] not in B[rr[1]]
                    compress(rr[1:]+rr[:1],aa[1:]+aa[:1])
                else:
                    # Buffer across first colour exit; head has two slots.
                    assert len(slots[rr[1]])==len(slots[rr[2]])==1
                    b=next(b for b in sorted(P) if col[b]==c and b not in B[rr[2]])
                    assert b not in aa
                    star(rr[:1]+rr[2:],[b]+aa[2:])
                    swap(rr[0],aa[0],rr[1],aa[1])
                    swap(rr[0],aa[1],rr[2],b)
                    stats['single_buffer']+=1
            else:
                assert len(tc)==2
                d=col[aa[0]]; c=next(c for c in tc if c!=d)
                assert d in tc and col[aa[-1]] not in tc
                h=max(j for j in range(1,s-1) if col[aa[j]] in tc)
                assert len(slots[rr[h+1]])==1
                if col[aa[h]]==d:
                    assert aa[0] not in B[rr[h+1]]
                    star(rr[:1]+rr[h+1:],[aa[0]]+aa[h+1:])
                    rotate(B,[rr[h+1]]+rr[1:h+1],aa[:h+1],caps,col,trace,stats)
                    stats['double_d_tail']+=1
                else:
                    b=next(b for b in sorted(P) if col[b]==c and b not in B[rr[h+1]])
                    assert b not in aa
                    star(rr[:1]+rr[h+1:],[b]+aa[h+1:])
                    assert tight(B[rr[0]],caps,col)=={d}
                    star(rr[:h+1],aa[:h+1])
                    swap(rr[0],aa[h],rr[h+1],b)
                    stats['double_c_buffer']+=1
    assert B==target and len(trace)-before<=3*(s-1)//2


def shortest_cycle(B,Y,caps,col):
    """Shortest directed cycle in full allowed wrong -> missing label graph."""
    adj=defaultdict(list)
    for i,(x,y) in enumerate(zip(B,Y)):
        for a in sorted(x-y):
            for z in sorted(y-x):
                if legal((x-{a})|{z},caps,col):
                    adj[a].append((z,i))
    best=None
    for a in adj:
        parents={a:None}; Q=deque([a]); found=False
        while Q and not found:
            b=Q.popleft()
            for z,i in adj.get(b,[]):
                if z==a:
                    rr=[i]; aa=[b]; v=b
                    while v!=a:
                        u,j=parents[v];rr.append(j);aa.append(u);v=u
                    if best is None or len(rr)<len(best[0]):
                        best=rr,aa
                    found=True;break
                if z not in parents:
                    parents[z]=(b,i);Q.append(z)
    assert best is not None
    # Reverse reconstruction above gives aa[j]->aa[j-1] in rr[j].
    return best


def sort_rows(X,Y,caps,col,stats):
    B=list(map(set,X)); trace=[]
    w=sum(len(x-y) for x,y in zip(X,Y)); D=0
    m=Counter(a for x,y in zip(X,Y) for a in x-y)
    for x,y in zip(X,Y):
        d=len(x-y); xc=Counter(map(col.__getitem__,x));yc=Counter(map(col.__getitem__,y))
        l=sum((xc-yc).values())
        dc=Counter(map(col.__getitem__,x-y))
        D=max(D,(d+l+1)//2,max(dc.values(),default=0))
    D=max(D,max(m.values(),default=0))
    C=0
    while B!=Y:
        rows,labels=shortest_cycle(B,Y,caps,col)
        old=sum(len(x-y) for x,y in zip(B,Y))
        rotate(B,rows,labels,caps,col,trace,stats)
        assert sum(len(x-y) for x,y in zip(B,Y))==old-len(rows)
        C+=1
    assert C>=D and len(trace)<=3*(w-C)//2
    return len(trace)


def tests():
    rng=Random(281207); stats=Counter(); tested=0; eq=0
    for r in range(3,10):
        for trial in range(1600):
            ncol=rng.randrange(2,7)
            u=rng.randrange(1,r//2+1)
            caps=[u]+[rng.randrange(r-u,r+1) for c in range(ncol-1)]
            rng.shuffle(caps)
            assert all(caps[c]+caps[d]>=r for c in range(ncol) for d in range(c))
            n=2*r+rng.randrange(1,2*r+1)
            col=[rng.randrange(ncol) for a in range(n)]
            k=rng.randrange(2,8); X=[]
            for i in range(k):
                for _ in range(100):
                    B=set(rng.sample(range(n),r))
                    if legal(B,caps,col):X.append(B);break
                else:break
            if len(X)!=k:continue
            Y=list(map(set,X))
            for _ in range(3*k*r):
                i,j=rng.sample(range(k),2)
                if not Y[i]-Y[j] or not Y[j]-Y[i]:continue
                a=rng.choice(sorted(Y[i]-Y[j]));b=rng.choice(sorted(Y[j]-Y[i]))
                A=(Y[i]-{a})|{b};D=(Y[j]-{b})|{a}
                if legal(A,caps,col) and legal(D,caps,col):Y[i]=A;Y[j]=D
            sort_rows(X,Y,caps,col,stats);tested+=1
            if any(caps[c]+caps[d]==r for c in range(ncol) for d in range(c)):eq+=1
    print('PASS global:',tested,'compatible instances, equality',eq,'cases',dict(stats))
    # Generate arbitrary feasible local cycles, including double-slot rows,
    # independent of difference-cycle extraction.
    loc=Counter(); count=0
    for trial in range(40000):
        r=rng.randrange(3,9);s=rng.randrange(3,10)
        ncol=rng.randrange(3,6);u=rng.randrange(1,r//2+1)
        caps=[u,r-u]+[rng.randrange(r-u,r+1) for _ in range(ncol-2)]
        # Moving labels 0..s-1. Additional independent labels by colour.
        col=[rng.randrange(ncol) for _ in range(s)]
        col+=sum(([c]*(r+s) for c in range(ncol)),[])
        rows=list(range(s)); rng.shuffle(rows)
        # Merge some eligible pairs of same-colour transition slots, of
        # distinct equality-tight colours. Merged rows filled to both caps.
        for p,q in combinations(range(s),2):
            if rows.count(rows[p])!=1 or rows.count(rows[q])!=1:continue
            if rows[p]==rows[q] or rng.random()>.3:continue
            c,d=col[p],col[q]
            if c==d or caps[c]+caps[d]!=r:continue
            if col[(p-1)%s]!=c or col[(q-1)%s]!=d:continue
            rows[q]=rows[p]
        rowids=sorted(set(rows)); ren={i:j for j,i in enumerate(rowids)}
        rows=[ren[i] for i in rows]; B=[]
        for i in range(len(rowids)):
            js=[j for j in range(s) if rows[j]==i]
            curr=set(js);missing={(j-1)%s for j in js}
            if curr&missing:break
            pool=[a for a in range(len(col)) if a not in curr|missing]
            if len(js)==2:
                c,d=map(col.__getitem__,js); S=set(curr)
                for e in [c,d]:
                    S.update(rng.sample([a for a in pool if col[a]==e],caps[e]-1))
                B.append(S)
            else:
                # Force tight pivots with substantial frequency.
                j=js[0]; a,z=col[j],col[(j-1)%s]
                for _ in range(30):
                    S=curr|set(rng.sample(pool,r-1))
                    if legal(S,caps,col) and legal((S-{j})|{(j-1)%s},caps,col):
                        B.append(S);break
                else:break
        if len(B)!=len(rowids):continue
        rotate(B,rows,list(range(s)),caps,col,[],loc);count+=1
    print('PASS local:',count,'independent cycles',dict(loc))

if __name__=='__main__':tests()
