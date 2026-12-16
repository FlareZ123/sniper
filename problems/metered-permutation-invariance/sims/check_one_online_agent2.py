#!/usr/bin/env python3
"""Independent executable diagnostics for the A2 online meter-one theorem.
No finite search is needed for the proof.  The finite tree matching check
certifies a limitation of prefix-preserving injections for t>=2.
"""
from itertools import product, permutations
from random import Random


def step(q,p,t,n):
    if not 1<=p<=n:
        return None
    for y in range(p,n+1):
        if y not in q:
            return (y,)+q[:t-1]
    return None


def tau(a,q,label,weights):
    p,c=label
    if not q or a in q:
        return label
    b=q[0]
    assert 1<=a<b
    if c<=weights[a-1]:
        if p==a:return b,c
        if p==b:return a,c
    return label


def run(n,s,labels,weights,decode=False):
    q=();a=0;out=[]
    for label in labels:
        assert 1<=label[0]<=n and 1<=label[1]<=weights[label[0]-1]
        if decode:
            target=label; source=tau(a,q,label,weights)
        else:
            source=label; target=tau(a,q,label,weights)
        assert 1<=source[1]<=weights[source[0]-1]
        assert 1<=target[1]<=weights[target[0]-1]
        assert tau(a,q,source,weights)==target
        Q=step(q,source[0],s,n)
        if Q is None:return None
        A=step((a,) if a else (),target[0],1,n)
        assert A is not None
        a=A[0];q=Q
        assert a in q or a<=q[0]
        out.append(source if decode else target)
    return tuple(out)


def exhaustive():
    count=0
    for n,M in [(1,5),(2,10),(3,9),(4,7)]:
        for s in range(2,n+2):
            for m in range(M+1):
                seen=set()
                for w in product(range(1,n+1),repeat=m):
                    labels=tuple((p,1) for p in w)
                    v=run(n,s,labels,[1]*n)
                    if v is None:continue
                    count+=1
                    assert v not in seen;seen.add(v)
                    assert run(n,s,v,[1]*n,True)==labels
                if n>=2 and m>=3:
                    w=((n-1,1),)*m
                    assert w not in seen
    return count


def random_weighted():
    rng=Random(470219);count=0
    for _ in range(20000):
        n=rng.randrange(2,31);s=rng.randrange(2,n+1)
        weights=sorted(rng.randrange(1,21) for _ in range(n))
        q=();w=[]
        for i in range(rng.randrange(1,81)):
            free=[p for p in range(1,n+1) if p not in q]
            if not free:break
            p=rng.randrange(1,max(free)+1);w.append((p,rng.randrange(1,weights[p-1]+1)))
            q=step(q,p,s,n)
            assert q is not None
        v=run(n,s,w,weights)
        assert v is not None and run(n,s,v,weights,True)==tuple(w)
        count+=len(w)
    return count


def machine(n,t):
    Q=[q for i in range(t+1) for q in permutations(range(1,n+1),i)]
    ix={q:i for i,q in enumerate(Q)}
    adj=[[ix[r] for p in range(1,n+1) if (r:=step(q,p,t,n)) is not None] for q in Q]
    return Q,adj


def viability(n,t,s,maxh=20):
    """R_h = pairs admitting injection of rooted successful-prefix trees
    to depth h, preserving edges and lengths. Different preference labels
    are separate children even when they have the same successor queue.
    """
    A,a=machine(n,t);B,b=machine(n,s)
    R=[bytearray([1]*len(B)) for _ in A]
    counts=[len(A)*len(B)]
    for h in range(1,maxh+1):
        S=[bytearray(len(B)) for _ in A]
        for i,x in enumerate(a):
            for j,y in enumerate(b):
                if not R[i][j] or len(x)<len(y):continue
                matching=[-1]*len(x)
                def augment(k,seen):
                    for l,u in enumerate(x):
                        if l in seen or not R[u][y[k]]:continue
                        seen.add(l)
                        if matching[l]<0 or augment(matching[l],seen):
                            matching[l]=k;return True
                    return False
                if all(augment(k,set()) for k in range(len(y))):S[i][j]=1
        counts.append(sum(map(sum,S)))
        if not S[0][0]:return h,counts
        if S==R:return None,counts
        R=S
    return 'unresolved',counts


if __name__=='__main__':
    print('exhaustive successful source words:',exhaustive())
    print('random weighted steps:',random_weighted())
    for n,t,s in [(4,2,3),(5,2,3),(6,2,3),(6,3,4)]:
        h,c=viability(n,t,s)
        assert isinstance(h,int)
        print('online obstruction',n,t,s,'horizon',h,'counts',c)
