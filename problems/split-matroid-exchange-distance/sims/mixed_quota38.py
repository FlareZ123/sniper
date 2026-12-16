"""Literal constructive check for distinct-label mixed free/paving rows.
No external packages. All intermediate exchanges are checked; random tests
corroborate the analytic proof, not replace it.
"""
from collections import deque, Counter
from random import Random


def good(row, size, r, color):
    return len(row) == size and (size < r or len({color[x] for x in row}) >= 2)


def difference(rows, targets):
    return sum(len(x-y) for x,y in zip(rows, targets))


def cycles(rows, targets, r, color, marked_only=False):
    """Shortest directed label cycle, optionally containing a marked edge.
    Edge a->b denotes a wrong outgoing and a missing incoming at one row.
    Return local rotation order: preceding outgoing is designated incoming.
    """
    adj = {}
    edges = []
    for i, (x,y) in enumerate(zip(rows,targets)):
        for a in sorted(x-y):
            mark = len(x)<r or len({color[t] for t in x-{a}})>=2
            for b in sorted(y-x):
                if good(x-{a}|{b},len(x),r,color):
                    edge = (a,b,i,mark)
                    edges.append(edge)
                    adj.setdefault(a,[]).append(edge)
    best = None
    for e in edges:
        if marked_only and not e[3]:
            continue
        start, nxt = e[:2]
        q = deque([nxt]); prev = {nxt:None}
        while q and start not in prev:
            u=q.popleft()
            for f in adj.get(u,[]):
                v=f[1]
                if v not in prev:
                    prev[v]=f; q.append(v)
        if start not in prev:
            continue
        path=[]; u=start
        while u!=nxt:
            f=prev[u]; path.append(f); u=f[0]
        cyc=[e]+path[::-1]
        if best is None or len(cyc)<len(best):
            best=cyc
    if best is None:
        return None
    rot=[(e[2],e[0]) for e in best[::-1]]
    assert len({i for i,a in rot})==len(rot)
    assert len({a for i,a in rot})==len(rot)
    return rot


def endpoint(rows, rot):
    for j,(i,a) in enumerate(rot):
        b=rot[j-1][1]
        assert a in rows[i] and b not in rows[i]
        rows[i].remove(a); rows[i].add(b)


def marked(rows,i,a,r,color):
    return len(rows[i])<r or len({color[t] for t in rows[i]-{a}})>=2


def rotate_to(rot,i):
    j=next(j for j,p in enumerate(rot) if p[0]==i)
    return rot[j:]+rot[:j]


def mixed_path(X,Y,r,color):
    """Return exchanges and counts of proof branches, for globally distinct labels."""
    X=list(map(set,X)); Y=list(map(set,Y)); k=len(X)
    sizes=list(map(len,X)); U=sum(sizes)
    assert k>=2 and all(s in (r-1,r) for s in sizes)
    assert sizes==list(map(len,Y))
    assert all(good(x,s,r,color) and good(y,s,r,color) for x,y,s in zip(X,Y,sizes))
    assert len(set.union(*X))==U==len(set.union(*Y)) and set.union(*X)==set.union(*Y)
    W=difference(X,Y); T=U-W
    B=[x.copy() for x in X]; phase=[]; states=[[x.copy() for x in B]]
    while True:
        rot=cycles(B,Y,r,color,True)
        if rot is None: break
        phase.append(rot); endpoint(B,rot); states.append([x.copy() for x in B])
    residual=[]; F=[x.copy() for x in B]
    while difference(B,Y):
        rot=cycles(B,Y,r,color)
        assert rot is not None
        residual.append(rot); endpoint(B,rot)
    P=[x.copy() for x in X]; swaps=[]; count=Counter()
    def swap(i,a,j,b):
        assert i!=j and a in P[i] and b in P[j] and b not in P[i] and a not in P[j]
        P[i].remove(a); P[i].add(b); P[j].remove(b); P[j].add(a)
        assert good(P[i],sizes[i],r,color) and good(P[j],sizes[j],r,color)
        swaps.append((i,a,j,b))
    def star(rot, pivot, pause=None):
        rot=rotate_to(rot,pivot)
        a=rot[0][1]
        for j,b in rot[1:]:
            swap(pivot,a,j,b); a=b
            if pause is not None: pause(a)
    def run(rot):
        before=[x.copy() for x in P]; endpoint(before,rot)
        mm=[i for i,a in rot if marked(P,i,a,r,color)]
        if mm:
            star(rot,mm[0]); count['marked']+=1
        else:
            for i,a in rot:
                C=next(iter({color[t] for t in P[i]-{a}}))
                if all(color[b]!=C for j,b in rot):
                    star(rot,i); count['unmarked_cheap']+=1; break
            else:
                i,a=rot[0]; C=next(iter({color[t] for t in P[i]-{a}}))
                h=max(j for j,(u,b) in enumerate(rot) if color[b]==C)
                q=h+1; assert q<len(rot)
                u,b=rot[q]; buf=min(P[i]-{a})
                swap(i,buf,u,b); current=b
                for v,c in rot[q+1:]: swap(i,current,v,c); current=c
                current=a
                for v,c in rot[1:q]: swap(i,current,v,c); current=c
                swap(i,current,u,buf); count['buffer']+=1
        assert P==before
    holes=[i for i,s in enumerate(sizes) if s==r]
    g=len(phase); moved=set(); scheduled={}; interleave=None
    if holes and T+g<r and not any(F[i]==Y[i] for i in holes):
        C={i:next(iter({color[t] for t in F[i]&Y[i]})) for i in holes}
        assert all(len(F[i]-Y[i])==1 and len(F[i]&Y[i])==r-1 for i in holes)
        assert all(F[i]==Y[i] for i in range(k) if i not in C)
        if len(set(C.values()))==1:
            count['static_common']+=1
        else:
            tau={i:max([t for t in range(1,g+1) if sum(color[a]==C[i] for a in states[t-1][i])!=r-1],default=0) for i in holes}
            if any(tau.values()):
                for j,rot in enumerate(residual):
                    t=max(tau[i] for i,a in rot)
                    if t:
                        scheduled.setdefault(t,[]).append(j); moved.add(j)
                count['dynamic']+=1
            else:
                for t,rot in enumerate(phase,1):
                    for i,a in rot:
                        if i in C and any(color[b]!=C[i] for j,b in rot):
                            h=next(j for j,rr in enumerate(residual) if any(v==i for v,b in rr))
                            interleave=(t,i,h,C[i]); moved.add(h); break
                    if interleave: break
                assert interleave is not None
                count['interleave']+=1
    else:
        count['easy']+=1
    for t,rot in enumerate(phase,1):
        for j in scheduled.get(t,[]):
            n=len(swaps); run(residual[j]); assert len(swaps)-n==len(residual[j])-1
        if interleave is not None and interleave[0]==t:
            _,i,j,C=interleave; done=False
            def pause(a):
                nonlocal done
                if not done and color[a]!=C:
                    n=len(swaps); run(residual[j]); assert len(swaps)-n==len(residual[j])-1
                    done=True
            n=len(swaps); star(rot,i,pause); assert done
            assert len(swaps)-n==len(rot)+len(residual[j])-2
        else:
            n=len(swaps); run(rot); assert len(swaps)-n==len(rot)-1
    for j,rot in enumerate(residual):
        if j not in moved: run(rot)
    assert P==Y
    assert len(swaps)<=min(W,U-(r if holes else r-1)), (X,Y,r,color,swaps,count)
    return swaps,count


def quota_path(X,Y,r,color,A=0):
    """One cap-one colour A, all other cap r-1; distinct labels."""
    X=list(map(set,X)); Y=list(map(set,Y)); k=len(X)
    def valid(row):
        return good(row,r,r,color) and sum(color[x]==A for x in row)<=1
    assert all(valid(x) for x in X+Y)
    P=[x.copy() for x in X]; swaps=[]
    def swap(i,a,j,b):
        assert a in P[i] and b in P[j] and b not in P[i] and a not in P[j]
        P[i].remove(a);P[i].add(b);P[j].remove(b);P[j].add(a)
        assert valid(P[i]) and valid(P[j]);swaps.append((i,a,j,b))
    Apos=lambda rows:{a:i for i,row in enumerate(rows) for a in row if color[a]==A}
    target=Apos(Y); a_count=len(target)
    while True:
        pos=Apos(P); wrong=[a for a in pos if pos[a]!=target[a]]
        if not wrong:break
        a=next((a for a in wrong if not any(color[x]==A for x in P[target[a]])),wrong[0])
        i,j=pos[a],target[a]
        b=next((b for b in P[j] if color[b]==A),None)
        if b is None:
            b=next(b for b in sorted(P[j]) if valid(P[i]-{a}|{b}))
        swap(i,a,j,b)
    assert len(swaps)<=a_count-(a_count==k)
    Xo=[{x for x in row if color[x]!=A} for row in P]
    Yo=[{x for x in row if color[x]!=A} for row in Y]
    more,count=mixed_path(Xo,Yo,r,color)
    for i,a,j,b in more:swap(i,a,j,b)
    assert P==Y and len(swaps)<=r*(k-1)
    return swaps,count


def random_instance(rng,r,k,quota=False):
    if quota:
        sizes=[r]*k
    else:
        sizes=[rng.choice([r-1,r]) for _ in range(k)]
    U=sum(sizes); col={a:rng.randrange(1,5) for a in range(U)}
    X=[]; off=0
    for s in sizes:
        row=set(range(off,off+s));off+=s;X.append(row)
        if quota and rng.random()<.7:col[min(row)]=0
        if s==r and len({col[a] for a in row})==1:col[max(row)]=1+col[max(row)]%4
    Y=[x.copy() for x in X]
    for _ in range(15*k*r):
        i,j=rng.sample(range(k),2); a=rng.choice(sorted(Y[i]));b=rng.choice(sorted(Y[j]));u=Y[i]-{a}|{b};v=Y[j]-{b}|{a}
        if good(u,sizes[i],r,col) and good(v,sizes[j],r,col) and (not quota or max(sum(col[t]==0 for t in u),sum(col[t]==0 for t in v))<=1):Y[i],Y[j]=u,v
    return X,Y,col


def static_fixture(r):
    # Three holes with distinct majorities, each separated by one free row.
    # r-1 parallel majority phase cycles follow row order; outsider cycle
    # follows hole order, with each outsider the third colour.
    X=[set() for _ in range(6)];Y=[set() for _ in range(6)];col={};a=0
    for i in range(6):
        c=(i//2 if i%2==0 else (i//2+1)%3)+1
        for _ in range(r-1):
            X[i].add(a);Y[(i+1)%6].add(a);col[a]=c;a+=1
    for i in range(3):
        X[2*i].add(a);Y[2*((i+1)%3)].add(a);col[a]=(i+2)%3+1;a+=1
    return X,Y,col


if __name__=='__main__':
    rng=Random(381723); counts=Counter()
    for r in range(3,10):
        X,Y,c=static_fixture(r); path,ct=mixed_path(X,Y,r,c)
        assert ct['interleave']==1 and len(path)==sum(map(len,X))-r
        counts.update(ct)
    for quota in (False,True):
        for _ in range(1500):
            r=rng.randint(3,7);k=rng.randint(2,8);X,Y,c=random_instance(rng,r,k,quota)
            path,ct=(quota_path if quota else mixed_path)(X,Y,r,c);counts.update(ct)
    print('PASS 3000 seeded literal paths, 7 forced static interleavings',dict(counts))
