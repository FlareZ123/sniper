#!/usr/bin/env python3
"""One-shot Boolean pin projection, upper-ideal B-language DFA, and hybrid
proper-P verifier for a complement-transitive anchor order.  No dependencies
except the sibling minimal_conflict78.py and Python's standard library.
"""
from collections import defaultdict
from itertools import product
import random
from minimal_conflict78 import DFA, direct_patterns


def edges_of(reach,height):
    n=len(reach)
    return {(i,j) for i in range(n) for j in range(i+1,reach[i]+1)
            if height[i]<height[j]}


def edge(E,i,j):
    return (min(i,j),max(i,j)) in E


def upper_ideal(P,reach,height):
    S=set(P)
    return all((height[i]>height[j])==(i in S)
               for i in range(len(reach)) for j in range(i+1,reach[i]+1)
               if (i in S)!=(j in S))


def weak_barrier(P,B,E):
    """No P-to-P path with nonempty B interior bypasses a middle P's neighbors."""
    for k in P:
        unseen={b for b in B if not edge(E,b,k)}
        while unseen:
            v=unseen.pop(); stack=[v]; left=right=False
            while stack:
                x=stack.pop()
                left|=any(u<k and edge(E,u,x) for u in P)
                right|=any(u>k and edge(E,u,x) for u in P)
                nb={y for y in unseen if edge(E,x,y)}
                unseen-=nb; stack.extend(nb)
            if left and right:
                return False
    return True


def project(P,B,E,lists):
    """Return (unary feasible P colors, virtual bad pairs) or None for
    unsatisfiable B.  P indices are compressed into chronological order.
    P-P edges are deliberately not included in the projection.
    """
    if any(not lists[v] for v in B):
        return None
    if any(len(lists[v])>2 for v in B):
        raise ValueError('B must have lists of size at most two')
    vars={v:i for i,v in enumerate(b for b in B if len(lists[b])==2)}
    a=[set() for _ in range(2*len(vars))]
    for i,j in E:
        if i not in B or j not in B:
            continue
        for c in set(lists[i]) & set(lists[j]):
            vi=vars.get(i); vj=vars.get(j)
            if vi is None and vj is None:
                return None
            if vi is None:
                q=2*vj+lists[j].index(c); a[q].add(q^1)
            elif vj is None:
                p=2*vi+lists[i].index(c); a[p].add(p^1)
            else:
                p=2*vi+lists[i].index(c); q=2*vj+lists[j].index(c)
                a[p].add(q^1); a[q].add(p^1)
    closure=[]
    for p in range(len(a)):
        seen={p}; todo=[p]
        while todo:
            x=todo.pop(); new=a[x]-seen; seen|=new; todo.extend(new)
        closure.append(sum(1<<x for x in seen))
    for p in range(0,len(a),2):
        if closure[p]>>(p^1)&1 and closure[p^1]>>p&1:
            return None
    def consistent(z):
        return not any(z>>p&3==3 for p in range(0,len(a),2))
    pin={}; unary=[]
    for i,v in enumerate(P):
        good=[]
        for c in lists[v]:
            z=0; impossible=False
            for b in B:
                if c not in lists[b] or not edge(E,v,b):
                    continue
                if b not in vars:
                    impossible=True; break
                p=(2*vars[b]+lists[b].index(c))^1
                z|=closure[p]
            if not impossible and consistent(z):
                good.append(c); pin[i,c]=z
        unary.append(tuple(good))
    bad={(i,c,j,d) for i in range(len(P)) for j in range(i+1,len(P))
         for c in unary[i] for d in unary[j] if not consistent(pin[i,c]|pin[j,d])}
    return unary,bad


def b_models(B,E,lists):
    B=sorted(B)
    for w in product(*(lists[b] for b in B)):
        f=dict(zip(B,w))
        if all(i not in f or j not in f or f[i]!=f[j] for i,j in E):
            yield f


def extendible(P,w,B,models,E):
    return any(all(f[b]!=c for v,c in zip(P,w) for b in B if edge(E,v,b))
               for f in models)


def cocomparability(P,E):
    return all(not edge(E,P[i],P[j]) or edge(E,P[i],P[k]) or edge(E,P[k],P[j])
               for i in range(len(P)) for k in range(i+1,len(P))
               for j in range(k+1,len(P)))


def count_hybrid(P,E,lists,dfa,q=3):
    """B-language DFA and last occurrence per color for direct P constraints."""
    assert cocomparability(P,E)
    dp={((),(-1,)*q):1}
    for t,v in enumerate(P):
        nxt=defaultdict(int)
        for (s,last),a in dp.items():
            for c in lists[t]:
                u=dfa.delta[t][s,c]
                if u is None or (last[c]>=0 and edge(E,P[last[c]],v)):
                    continue
                k=last[:c]+(t,)+last[c+1:]
                nxt[u,k]+=a
        dp=nxt
    return sum(dp.values())


def check_instance(P,B,E,lists):
    models=list(b_models(B,E,lists))
    pr=project(P,B,E,lists)
    assert (pr is None)==(not models)
    if pr is None:
        return 0,0,False
    unary,bad=pr
    # Strong form: every relevant middle has <=1 admissible color, even
    # when unary feasibility removed a color from the original full set.
    for i,c,j,d in bad:
        for k in range(i+1,j):
            assert sum((i,c,k,x) not in bad and (k,x,j,d) not in bad
                       for x in unary[k])<=1
    pats=list(direct_patterns(len(P),3,bad,unary))
    assert len(pats)<=len(bad)
    dfa=DFA(len(P),3,pats)
    count=proper=words=0
    for w in product(*(lists[v] for v in P)):
        ok=extendible(P,w,B,models,E)
        assert ok==(all(c in unary[t] for t,c in enumerate(w)) and dfa.accepts(w))
        count+=ok; words+=1
        if ok and all(not edge(E,P[i],P[j]) or w[i]!=w[j]
                      for i in range(len(P)) for j in range(i+1,len(P))):
            proper+=1
    assert dfa.aggregate([[1]*3]*len(P),0,1,int.__add__,int.__mul__,unary)==count
    is_co=cocomparability(P,E)
    if is_co:
        assert count_hybrid(P,E,unary,dfa)==proper
    return words,count,is_co


def path_biclique(k):
    """P induces K_{k,k}, B one interleaved path with three cyclic palettes."""
    m=2*k; n=2*m
    P=list(range(1,n,2)); B=set(range(0,n,2))
    reach=[i for i in range(n)]; height=[0]*n
    lists=[None]*n
    pal=((0,1),(1,2),(0,2))
    for t in range(m):
        b,p=2*t,2*t+1
        reach[b]=min(b+2,n-1); height[b]=t; lists[b]=pal[t%3]
        reach[p]=n-1 if t<k else p
        height[p]=2*m-t if t<k else 4*m-t
        lists[p]=(0,1,2)
    E=edges_of(reach,height)
    assert upper_ideal(P,reach,height) and weak_barrier(P,B,E)
    assert {(i,j) for i,j in E if i in B and j in B}=={(2*t,2*t+2) for t in range(m-1)}
    assert {(i,j) for i,j in E if i in P and j in P}=={(i,j) for i in P[:k] for j in P[k:]}
    assert {(i,j) for i,j in E if (i in B)!=(j in B)}=={(2*t,2*t+1) for t in range(m)}
    unary,bad=project(P,B,E,lists)
    dfa=DFA(m,3,list(direct_patterns(m,3,bad,unary)))
    found=count_hybrid(P,E,unary,dfa)
    # Independent DP: actual B-path reachability, left/right P color masks.
    dp={(0,0,7):1}
    for t in range(m):
        nxt=defaultdict(int)
        for (L,R,s),v in dp.items():
            for c in range(3):
                if t>=k and L>>c&1:
                    continue
                poss=sum(1<<a for a in pal[t%3] if a!=c and s&~(1<<a))
                if poss:
                    key=(L|1<<c,R,poss) if t<k else (L,R|1<<c,poss)
                    nxt[key]+=v
        dp=nxt
    expected=sum(dp.values())
    assert found==expected
    return dfa.width,len(bad),found


def reset_pair_biclique(k):
    """Connected B with all three palettes, exact nontrivial projected language.
    Adjacent scoped pairs have palettes 01 and 12; 01,12,01,02 reset
    connectors between pairs make their endpoint choices independent.
    """
    assert k>=2 and k%2==0
    m=2*k; P=[]; B=[]; lists=[]
    for t in range(m):
        B.append(len(lists)); lists.append((0,1) if t%2==0 else (1,2))
        P.append(len(lists)); lists.append((0,1,2))
        if t%2==1 and t+1<m:
            for pal in ((0,1),(1,2),(0,1),(0,2)):
                B.append(len(lists)); lists.append(pal)
    n=len(lists); reach=list(range(n)); h=[0]*n
    for z,b in enumerate(B):
        h[b]=z; reach[b]=B[z+1] if z+1<len(B) else n-1
    for t,p in enumerate(P):
        reach[p]=n-1 if t<k else p
        h[p]=2*n-t if t<k else 4*n-t
    E=edges_of(reach,h); B=set(B)
    assert upper_ideal(P,reach,h) and cocomparability(P,E)
    assert {(i,j) for i,j in E if i in B and j in B}==set(zip(sorted(B),sorted(B)[1:]))
    assert {(i,j) for i,j in E if i in P and j in P}=={(i,j) for i in P[:k] for j in P[k:]}
    assert {(i,j) for i,j in E if (i in B)!=(j in B)}=={(p-1,p) for p in P}
    unary,bad=project(P,B,E,lists)
    assert unary==[(0,1,2)]*m
    assert bad=={(i,0,i+1,2) for i in range(0,m,2)}
    dfa=DFA(m,3,list(direct_patterns(m,3,bad,unary)))
    expected=4*4**(k//2)+2*3**(k//2)-6
    found=count_hybrid(P,E,unary,dfa)
    assert found==expected
    exceptions=min(sum(t not in lists[b] for b in B) for t in range(3))
    assert exceptions>=k-1
    return n,len(B),exceptions,dfa.width,found


def main():
    rng=random.Random(784043); total=defaultdict(int)
    for n in range(2,11):
        for z in range(130):
            P=sorted(rng.sample(range(n),rng.randrange(n+1))); B=set(range(n))-set(P)
            if z%2:
                h=list(range(n)); rng.shuffle(h)
            else:
                h=[rng.randrange(n) for _ in range(n)]
                # Distinct local heights, global upper-ideal order.
                perm=sorted(range(n),key=lambda i:(i in P,h[i],i)); h=[0]*n
                for rank,v in enumerate(perm): h[v]=rank
            r=[]
            for i in range(n):
                u=n-1
                for j in range(i+1,n):
                    if (i in P)!=(j in P) and ((h[i]>h[j])!=(i in P)):
                        u=j-1; break
                r.append(rng.randint(i,u))
            E=edges_of(r,h)
            assert upper_ideal(P,r,h) and weak_barrier(P,B,E)
            lists=[tuple(sorted(rng.sample(range(3),rng.choice((1,2))))) if i in B else
                   tuple(sorted(rng.sample(range(3),rng.choice((2,3,3,3))))) for i in range(n)]
            w,c,co=check_instance(P,B,E,lists)
            total['instances']+=1; total['words']+=w; total['extendible']+=c
            total['hybrid']+=co
    print(dict(total))
    for k in (3,8,24,60):
        print('biclique/path',k,*path_biclique(k))
    for k in (2,8,24,60):
        print('reset-pair biclique',k,*reset_pair_biclique(k))
    print('PASS: independent literal B model projection, hybrid, interleaved path/biclique')

if __name__=='__main__':
    main()
