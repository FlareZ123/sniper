"""Paired ear classifier and constructive Euler trail-splice diagnostic."""
from itertools import product
from collections import defaultdict, Counter
from random import Random

def changed(a): return 3-a

def frozen(word):
    return len({i%2 for i in range(1,len(word)) if word[i]!=word[i-1]})==2

def predicate(a,b,u,v):
    if u==v:return True if a!=b else None
    if min(a,3-a)!=min(b,3-b):return True
    return (min(u,v),max(u,v),1^(a>=2)^(b>=2))

def compatible(p,q):
    return p is True or q is True or p[:2]!=q[:2] or p[2]==q[2]

def witness(word,labels):
    cls=[[],[]]
    for i in range(1,len(word)):
        p=predicate(word[i-1],word[i],labels[i-1],labels[i])
        if p is not None:cls[i%2].append(p)
    if not all(cls):return None
    a=cls[0][0];b=next((x for x in cls[1] if compatible(a,x)),None)
    if b is None:
        b=cls[1][0];a=next((x for x in cls[0] if compatible(x,b)),None)
        if a is None:return None
    if a is True:a,b=b,a
    if a is True:return set()
    if b is True or a[:2]==b[:2]:return {a[0]} if a[2] else set()
    u=next(x for x in a[:2] if x not in b[:2]);v=next(x for x in b[:2] if x not in a[:2])
    return ({u} if a[2] else set())|({v} if b[2] else set())

def brute(word,labels):
    L=sorted(set(labels))
    return any(frozen([changed(a) if lab in S else a for a,lab in zip(word,labels)])
               for bits in product(range(2),repeat=len(L))
               for S in [{v for v,b in zip(L,bits) if b}])

def lock(word,labels,i):
    return word[i-1]==word[i] and labels[i-1]==labels[i]

def failure_class(word,labels):
    n=len(word)
    if n<3:return True
    if any(all(lock(word,labels,i) for i in range(p or 2,n,2)) for p in (0,1)):return True
    if n==3:
        return labels[0]==labels[2] and len(set(min(a,3-a) for a in word))==1 and word[0]!=word[2]
    if n==4:
        return labels[0]==labels[2] and labels[1]==labels[3] and len(set(min(a,3-a) for a in word))==1 and word[0]!=word[2] and word[1]!=word[3]
    return False

def matchings(n):
    # Singleton labels represent partners outside the word; no label occurs >2.
    if n==0:yield ();return
    for p in matchings(n-1):
        m=1+max(p,default=-1)
        yield p+(m,)
        for a,k in Counter(p).items():
            if k==1:yield p+(a,)

def exhaustive():
    cnt=0;rng=Random(45112)
    for n in range(1,6):
        for labels in matchings(n):
            for word in product(range(4),repeat=n):
                W=witness(word,labels);ok=W is not None
                assert ok==brute(word,labels) and ok!=failure_class(word,labels),(word,labels,W)
                if ok:assert len(W)<=2 and frozen([changed(a) if l in W else a for a,l in zip(word,labels)])
                cnt+=1
    for _ in range(5000):
        n=rng.randrange(5,41);labels=list(range(n));perm=labels.copy();rng.shuffle(perm)
        for i in range(0,n-1,2):
            if rng.randrange(2):labels[perm[i+1]]=labels[perm[i]]
        word=[rng.randrange(4) for _ in range(n)]
        W=witness(word,labels);assert (W is None)==failure_class(word,labels)
        if W is not None:assert len(W)<=2 and frozen([changed(a) if l in W else a for a,l in zip(word,labels)])
        cnt+=1
    return cnt

# Each edge in this boundary graph is an actual incidence; columns are even.
# Vertices 0..nr-1 are rows, columns nr..nr+nc-1. Parallel edges allowed.
def adjacency(nv,edges):
    A=[[] for _ in range(nv)]
    for i,(u,v) in enumerate(edges):A[u].append((v,i));A[v].append((u,i))
    return A

def components(A):
    rem={i for i in range(len(A)) if A[i]};out=[]
    while rem:
        root=min(rem);rem.remove(root);Q=[root]
        for u in Q:
            for v,_ in A[u]:
                if v in rem:rem.remove(v);Q.append(v)
        out.append(Q)
    return out

def euler_trails(nr,nc,edges):
    A=adjacency(nr+nc,edges);out=[]
    for C in components(A):
        odd=[v for v in C if len(A[v])%2];assert all(v<nr for v in odd)
        if not odd:continue
        hub=nr+nc;aug=list(edges)+[(hub,v) for v in odd]
        B=adjacency(hub+1,aug);stack=[(hub,None)];used=set();tour=[]
        while stack:
            v=stack[-1][0]
            while B[v] and B[v][-1][1] in used:B[v].pop()
            if B[v]:
                w,i=B[v].pop();used.add(i);stack.append((w,i))
            else:tour.append(stack.pop())
        tour.reverse();vs=[v for v,_ in tour];es=[i for _,i in tour[1:]]
        l=0
        for k in range(1,len(vs)):
            if vs[k]==hub:
                V=vs[l+1:k];E=es[l+1:k-1]
                assert len(V)==len(E)+1 and E and V[0]!=V[-1]
                out.append((V,E));l=k
    return out,A

def propagate(nr,nc,edges,trails,q,A):
    # Odd-row components only. Choose the first designated equal pair per
    # mismatched column; each open trail can then start with bit zero.
    need={c for c in range(nr,nr+nc) if q[c-nr]!=(len(A[c])//2)%2}
    used=set();bits={};labs={}
    for j,(V,E) in enumerate(trails):
        assert V[0]!=V[-1] and V[0] not in labs and V[-1] not in labs
        labs[V[0]]=labs[V[-1]]=j;z=0
        for i,e in enumerate(E):
            assert e not in bits and set(edges[e])=={V[i],V[i+1]}
            if i:
                u=V[i]
                if u in need and u not in used:used.add(u)
                else:z^=1
            bits[e]=z
    counts=[sum(bits.get(i,0) for v,i in row) for row in A]
    for v,row in enumerate(A):
        if not row or row[0][1] not in bits:continue
        if v<nr:
            assert counts[v] in [len(row)//2,(len(row)+1)//2]
        else:assert counts[v]%2==q[v-nr]
    return bits,counts,labs

def rev(P):return P[0][::-1],P[1][::-1]
def join(P,Q):
    assert P[0][-1]==Q[0][0]
    return P[0]+Q[0][1:],P[1]+Q[1]

def splice(P,Q,v,choice):
    i=P[0].index(v);j=Q[0].index(v)
    A=(P[0][:i+1],P[1][:i]);B=(P[0][i:],P[1][i:])
    C=(Q[0][:j+1],Q[1][:j]);D=(Q[0][j:],Q[1][j:])
    return (join(A,rev(C)),join(rev(B),D)) if choice==0 else (join(A,D),join(rev(B),rev(C)))

def intrinsic(nr,nc,A,q,ear):
    comp={v:C for C in components(A) for v in C}
    def locked(u,v):
        C=comp[u]
        return v in C and {w for w in C if len(A[w])%2}=={u,v} and len(A[u])%4==len(A[v])%4 and (sum(q[w-nr] for w in C if w>=nr)-sum(len(A[w])//2 for w in C if w<nr))%2==0
    return [False]+[locked(u,v) for u,v in zip(ear,ear[1:])]

def repair(nr,nc,edges,q,ear,initial=None):
    T,A=euler_trails(nr,nc,edges)
    if initial is not None:T=initial
    L=intrinsic(nr,nc,A,q,ear);n=len(ear)
    must_fail=any(all(L[i] for i in range(p or 2,n,2)) for p in (0,1))
    def state(T):
        bits,counts,labs=propagate(nr,nc,edges,T,q,A)
        w=[((len(A[v])+2)//2+counts[v])%4 for v in ear]
        return bits,counts,labs,w,[labs[v] for v in ear]
    bits,counts,labs,w,labels=state(T);W=witness(w,labels);rewired=False
    if W is None and not must_fail:
        assert n>=5
        p=next(p for p in (0,1) if all(lock(w,labels,i) for i in range(p or 2,n,2)))
        i=next(i for i in range(p or 2,n,2) if not L[i]);j=labels[i]
        k,v=next((k,v) for k,Q in enumerate(T) if k!=j for v in T[j][0] if v in Q[0])
        for choice in (0,1):
            U=T.copy();U[j],U[k]=splice(T[j],T[k],v,choice)
            b2,c2,l2,w2,labels2=state(U)
            W2=witness(w2,labels2)
            if W2 is not None:T=U;bits,counts,labs,w,labels=b2,c2,l2,w2,labels2;W=W2;break
        assert W is not None;rewired=True
    assert (W is None)==must_fail
    if W is not None:
        assert len(W)<=2
        for j in W:
            for e in T[j][1]:bits[e]^=1
        counts=[sum(bits.get(i,0) for v,i in row) for row in A]
        w=[((len(A[v])+2)//2+counts[v])%4 for v in ear]
        assert frozen(w)
        for v,row in enumerate(A):
            if not row or row[0][1] not in bits:continue
            if v<nr:assert counts[v] in [len(row)//2,(len(row)+1)//2]
            else:assert counts[v]%2==q[v-nr]
    return W,rewired,bits

def literal_splice():
    # Two equal-offset trails through row 6; each is nonintrinsic.
    nr=7;nc=5;edges=[(0,7),(6,7),(1,8),(6,8),(2,9),(6,9),(3,10),(6,10),(4,11),(5,11)]
    q=[0,1,0,1,1];ear=[0,1,2,3,4]
    T=[([0,7,6,8,1],[0,1,3,2]),([2,9,6,10,3],[4,5,7,6]),([4,11,5],[8,9])]
    bits,counts,labs=propagate(nr,nc,edges,T,q,adjacency(nr+nc,edges));w=[(1+counts[v])%4 for v in ear]
    assert witness(w,[labs[v] for v in ear]) is None
    W,rewired,bits=repair(nr,nc,edges,q,ear,T);assert rewired
    return len(edges)

def random_boundary():
    rng=Random(45723);count=splices=fail=0
    # Random connected components formed from even columns. Every row may
    # be incident multiple times to one column, as in actual contractions.
    for _ in range(3000):
        nr=rng.randrange(6,23);parts=[[] for _ in range(rng.randrange(1,6))]
        for v in range(nr):parts[rng.randrange(len(parts))].append(v)
        edges=[];q=[]
        def col(rows):
            c=nr+len(q);q.append(rng.randrange(2));edges.extend((v,c) for v in rows)
        for P in parts:
            if len(P)<2:continue
            for i,v in enumerate(P[1:],1):col([v,rng.choice(P[:i])])
            for _ in range(rng.randrange(len(P)+1)):col([rng.choice(P) for _ in range(2*rng.randrange(1,4))])
        A=adjacency(nr+len(q),edges);O=[v for v in range(nr) if len(A[v])%2]
        if len(O)<5:continue
        ear=rng.sample(O,rng.randrange(5,len(O)+1))
        W,rewired,_=repair(nr,len(q),edges,q,ear);count+=1;splices+=rewired;fail+=W is None
    return count,splices,fail

if __name__=='__main__':
    print('PASS',exhaustive(),'word/pair profiles,',literal_splice(),'literal splice incidences, random boundary (cases,splices,intrinsic failures)',random_boundary())

# A simple graph realizing the nonintrinsic splice with an exceptional odd
# reservoir; run explicitly as an additional literal diagnostic.
def actual_graph():
    T={(a,b) for a in range(3) for b in range(3,6)}
    path=[0,6,7,8,9,10,1];T.update(tuple(sorted(e)) for e in zip(path,path[1:]));T.update([(0,11),(1,11)])
    G=set(T);cols=[];q=[];incidence=[];boundary=[];one={3,4,5,6,8,10,11} # T shore
    def gadget(u,v,n):
        c=12+len(cols);start=12+sum(len(P) for P in cols);P=list(range(start,start+n));cols.append(P)
        G.update(zip(P,P[1:]));G.update([(u,P[0]),(v,P[-1])]);one.update(P[::2]);q.append((n//2)%2)
        incidence.extend([(u,c),(v,c)]);boundary.extend([(u,P[0]),(v,P[-1])])
    gadget(6,2,4);gadget(7,2,2);gadget(8,2,4);gadget(9,2,2);gadget(10,11,2);gadget(3,3,4)
    # The first five columns are the two splicable trails and an isolated pair.
    D=[sum(v in e for e in G) for v in range(30)]
    H={e for e in G if D[e[0]]%2==D[e[1]]%2}
    assert all(D[v]%2==1 for v in range(12)) and all(D[v]==2 for v in range(12,30))
    assert H==T|{e for P in cols for e in zip(P,P[1:])}
    assert len(one)%2==0 and all((v in one)!=(w in one) for v,w in H)
    assert sum(d//2 for d in D)%2==1 and sum(D[v]//2 for v in range(12))%2==1
    initial=[([6,12,2,13,7],[0,1,3,2]),([8,14,2,15,9],[4,5,7,6]),([10,16,11],[8,9])]
    W,rewired,bits=repair(12,6,incidence,q,[6,7,8,9,10],initial);assert rewired
    # The all-even row component at 3 has q=0 and needs one deviation;
    # choose both incidences red. No effect on the ear.
    bits[10]=bits[11]=1
    red={boundary[i] for i,x in bits.items() if x}
    a=[(D[v]//2+sum(v in e for e in red))%4 for v in range(12)]
    assert frozen(a[6:11]);assert len(G)==41
    # Literal internal solve at 17 edges; only diagnostic, theorem constructive.
    for X in product(range(2),repeat=len(T)):
        Z={e for e,x in zip(sorted(T),X) if x};R=[(a[v]+sum(v in e for e in Z))%4 for v in range(12)]
        if all(R[u]!=R[v] for u,v in T):break
    else:raise AssertionError('no T assignment')
    red|=Z
    # Each exterior component is a path. Complete prescribed red parities.
    for P in cols:
        for i,v in enumerate(P[:-1]):
            target=((v in one)-D[v]//2)%2
            if sum(v in e for e in red)%2!=target:red.add((v,P[i+1]))
        v=P[-1];assert sum(v in e for e in red)%2==((v in one)-D[v]//2)%2
    sums=[(D[v]+2*sum(v in e for e in red))%8 for v in range(30)]
    assert red<=G and all(sums[u]!=sums[v] for u,v in G)
    return sorted(red),sums

if __name__=='__main__':
    print('Actual 30-vertex, 41-edge graph PASS:',actual_graph())
