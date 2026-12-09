"""Literal tight-role separation theorem tests.
Stdlib only; uses the existing independently explained one-buffer route.
Agent60, 2026-12-07.
"""
from collections import Counter, defaultdict, deque
from itertools import combinations
import random
from strict_paving_star60 import route as one_buffer


def strict(r, hs):
    return all(len(h)>=r for h in hs) and all(
        len(h&j)<=r-3 for h,j in combinations(hs,2))


def plan(A, B):
    """Shortest label cycles in the complete per-row wrong/missing digraph."""
    A=[set(x) for x in A]; B=[set(x) for x in B]
    assert Counter(x for a in A for x in a)==Counter(x for b in B for x in b)
    out=[]
    while A!=B:
        adj=defaultdict(list)
        for i,(a,b) in enumerate(zip(A,B)):
            assert len(a)==len(b)
            for x in sorted(a-b):
                adj[x].extend((y,i) for y in sorted(b-a))
        best=None
        for start in sorted(adj):
            prev={start:None}; q=deque([start]); depth={start:0}
            while q:
                x=q.popleft()
                if best is not None and depth[x]+1>=len(best): continue
                for y,i in adj[x]:
                    if y==start:
                        path=[(x,i)]
                        while x!=start:
                            x,i=prev[x]
                            path.append((x,i))
                        best=path
                        break
                    if y not in prev:
                        prev[y]=(x,i); depth[y]=depth[x]+1; q.append(y)
            if best is not None and len(best)==2: break
        assert best is not None
        # The reconstructed path is already reversed: row i with outgoing
        # label x receives the previous label in this order.
        cyc=[(i,x) for x,i in best]
        assert len({i for i,x in cyc})==len(cyc)==len({x for i,x in cyc})
        for j,(i,x) in enumerate(cyc):
            z=cyc[j-1][1]
            assert x in A[i]-B[i] and z in B[i]-A[i]
            A[i].remove(x); A[i].add(z)
        out.append(cyc)
    return out


def rotate(cyc,i):
    p=next(j for j,(row,_) in enumerate(cyc) if row==i)
    return cyc[p:]+cyc[:p]


def check_pair(X,Y,anchors,hs,core_plan=None,out_plan=None):
    """Run the exact constructive theorem, optionally with a supplied decomposition."""
    k=len(X); r=len(X[0]); assert k>=2 and r>=3 and strict(r,hs)
    valid=lambda b: len(b)==r and not any(b<=h for h in hs)
    assert all(valid(b) for b in X+Y)
    assert Counter(x for b in X for x in b)==Counter(x for b in Y for x in b)
    assert all(h in hs for h in anchors)
    CX=[b&h for b,h in zip(X,anchors)]
    CY=[b&h for b,h in zip(Y,anchors)]
    OX=[b-h for b,h in zip(X,anchors)]
    OY=[b-h for b,h in zip(Y,anchors)]
    assert all(len(c)==r-1 for c in CX+CY) and all(len(o)==1 for o in OX+OY)
    lc=set().union(*(a^b for a,b in zip(CX,CY)))
    lo=set().union(*(a^b for a,b in zip(OX,OY)))
    assert not (lc&set().union(*(OX+OY)))
    assert not (lo&set().union(*(CX+CY)))
    cp=plan(CX,CY) if core_plan is None else core_plan
    op=plan(OX,OY) if out_plan is None else out_plan
    W=sum(len(a-b) for a,b in zip(X,Y)); T=k*r-W
    B=[set(x) for x in X]; swaps=[]
    def sw(i,j,x,y):
        assert i!=j and x in B[i] and x not in B[j] and y in B[j] and y not in B[i]
        B[i].remove(x); B[i].add(y); B[j].remove(y); B[j].add(x)
        assert valid(B[i]) and valid(B[j])
        swaps.append((i,j,x,y))
    def ordinary(cyc,p):
        c=rotate(cyc,p); a=[x for _,x in c]
        assert all(x not in B[p] for x in a[1:])
        for j in range(1,len(c)): sw(p,c[j][0],a[j-1],a[j])
    def core(cyc,p,pause=None):
        c=rotate(cyc,p); a=[x for _,x in c]; h=anchors[p]
        assert a[0] in B[p] and a[-1] not in B[p]
        o,=B[p]-h
        assert o not in a and a[0] in h and a[-1] in h
        ps=[j for j in range(len(a)-1) if a[j] in B[p]]+[len(a)-1]
        assert ps[0]==0
        did=False
        for l,u in reversed(list(zip(ps,ps[1:]))):
            assert len(B[p]&h)==r-1
            for j in range(l+1,u+1):
                sw(p,c[j][0],a[j-1],a[j])
                if pause and a[j]==pause[0]:
                    assert not did and len(B[p]&h)==r-2 and a[j] not in h
                    ordinary(pause[1],p); did=True
                assert len(B[p]&h)>=r-2
            assert len(B[p]&h)==r-1
        assert did==bool(pause)
    skip=None; paused=False
    if T==0 and len(cp)==r-1 and any(h!=anchors[0] for h in anchors):
        assert all(len(c)==k for c in cp)
        for j,c in enumerate(cp):
            for i,h in enumerate(anchors):
                bs=[x for _,x in c if x not in h]
                if bs:
                    p=i; b=bs[0]; skip=next(l for l,o in enumerate(op) if any(t==p for t,_ in o))
                    pause_at=j; break
            else: continue
            break
        else: raise AssertionError("foreign core label must exist")
    for j,c in enumerate(cp):
        if skip is not None and j==pause_at:
            core(c,p,(b,op[skip])); paused=True
        else: core(c,c[0][0])
    assert [b&h for b,h in zip(B,anchors)]==CY
    for j,c in enumerate(op):
        if j==skip: continue
        if all(h==anchors[0] for h in anchors):
            ordinary(c,c[0][0])
        else:
            ix=[i for i,_ in c]; labs=[x for _,x in c]
            moves,_=one_buffer([B[i] for i in ix],labs,hs)
            for i,j,x,y in moves: sw(ix[i],ix[j],x,y)
    assert B==Y and len(swaps)<=min(W,r*(k-1))
    return len(swaps),paused,len(cp)


def layered(r,k,rng,forced=False):
    """Construct exact compatible endpoints by r-1 independent slot cycles."""
    X=[set() for _ in range(k)]; Y=[set() for _ in range(k)]
    cp=[]; lab=0; reused=0
    for l in range(r-1):
        if forced:
            orders=[[0,1,2,3],[0,1,3,2],[0,2,1,3]]
            order=orders[l%3]; cycles=[order]
        else:
            perm=list(range(k)); rng.shuffle(perm); cycles=[]
            while perm:
                n=rng.randrange(1,len(perm)+1); cycles.append(perm[:n]); perm=perm[n:]
        for cyc in cycles:
            c=[]
            for j,i in enumerate(cyc):
                dest=cyc[(j+1)%len(cyc)]
                # Reuse an actual label only when no endpoint row collides.
                common=set().union(*X,*Y)
                choices=[x for x in common if x not in X[i]|Y[i]|X[dest]|Y[dest]]
                if not forced and choices and rng.random()<.13:
                    x=rng.choice(sorted(choices)); reused+=1
                else: x=lab; lab+=1
                X[i].add(x); Y[dest].add(x); c.append((i,x))
            if len(c)>1: cp.append(c)
    hs=[a|b for a,b in zip(X,Y)]
    for h in hs:
        while len(h)<r: h.add(lab); lab+=1
    if not strict(r,hs): return None
    if forced:
        o=list(range(lab,lab+k)); z=o[-1:]+o[:-1]
    else:
        o=[lab+rng.randrange(max(2,k//2+1)) for _ in range(k)]
        z=o.copy(); rng.shuffle(z)
    # Outsider labels can belong to other hyperplanes, but never to the
    # source/target core label domain.
    for i,h in enumerate(hs):
        for x in sorted(set(o+z)-{o[i],z[i]}):
            if (forced or rng.random()<.5) and all(
                len((h|{x})&j)<=r-3 for j in hs if j is not h):
                h.add(x)
    for i in range(k): X[i].add(o[i]); Y[i].add(z[i])
    return X,Y,hs,hs,cp,reused


def test():
    rng=random.Random(6004121); hist=Counter()
    for _ in range(12000):
        r=rng.randrange(4,13); k=rng.randrange(4,13)
        p=layered(r,k,rng)
        if p is None: continue
        X,Y,anchors,hs,cp,reused=p
        d,pa,c=check_pair(X,Y,anchors,hs)
        hist["random"]+=1; hist["repeated"]+=bool(reused)
        hist["overlapping"]+=any(h&j for h,j in combinations(hs,2))
        hist["high"]+=sum(len(a-b) for a,b in zip(X,Y))>r*(k-1)
        hist["pause"]+=pa
    for r in range(10,25):
        X,Y,anchors,hs,cp,_=layered(r,4,rng,True)
        d,pa,c=check_pair(X,Y,anchors,hs,cp)
        assert pa and c==r-1 and d==3*r
        hist["forced_pause"]+=1
    # Single common hyperplane, actual repeats, endpoint overlaps.
    for _ in range(700):
        r=rng.randrange(3,10); k=rng.randrange(2,12)
        h=set(range(3*r)); hs=[h]
        X=[set(rng.sample(sorted(h),r-1))|{3*r+rng.randrange(k)} for i in range(k)]
        Y=[set(b) for b in X]
        for j in range(8*k*r):
            i,l=rng.sample(range(k),2)
            ax=sorted((Y[i]-Y[l])&h); ay=sorted((Y[l]-Y[i])&h)
            if ax and ay and rng.random()<.8:
                a=rng.choice(ax); b=rng.choice(ay)
            else:
                a,=Y[i]-h; b,=Y[l]-h
                if a==b: continue
            Y[i].remove(a); Y[i].add(b); Y[l].remove(b); Y[l].add(a)
        check_pair(X,Y,[h]*k,hs); hist["same_H"]+=1
    print(dict(hist))
    assert hist["random"]>=100 and hist["repeated"] and hist["high"] and hist["forced_pause"]==15

if __name__=="__main__": test()
