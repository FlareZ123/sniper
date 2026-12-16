#!/usr/bin/env python3
"""Exact replay of one six-index four-singleton core, Python 3 stdlib.
Necessary relaxation only: unmatched labels live in exterior aligned pairs;
forced forbidden triples from exterior donors are ignored.  See manuscript.
"""
from itertools import combinations, permutations
from collections import defaultdict

Xh, Yh = (0,1,2,3), (1,0,3,5)
E = [[(0,1),(0,3),(1,2),(2,4),(3,5),(4,5),(4,5)],
     [(0,1),(0,2),(1,4),(2,3),(2,4),(3,5),(4,5)]]
S = [Xh,Yh]; Oq = [{2:2,3:3},{1:0,0:1,5:3}]
M = [[(0,1),(4,5)],[(2,4)]]; B = [[],[(2,3)]]
n=6; U=4; D=7; R=set(range(n)); H=[R-set(q) for q in Oq]

# Parallel-pair labels in X are slots 5,6. Their residual neighbors are 2,3.
# Exactly one maps to B-edge (2,3) in Y (slot 3); the other maps to an O-O
# edge in Y (slot 0, the only such edge). Both permutations are possible.
def correspondences():
    domain = [[j for j in range(D) if not set(E[0][i]) & set(E[1][j])] for i in range(D)]
    for first,second in [(0,3),(3,0)]:
        def visit(i,p,used):
            if i==5:
                yield p+[(5,first),(6,second)];return
            yield from visit(i+1,p,used)
            for j in domain[i]:
                if j not in used:yield from visit(i+1,p+[(i,j)],used|{j})
        yield from visit(0,[],{first,second})

def cut_ok(p):
    for mask in range(1,63,2):
        v=[[((mask>>i)&1)+((mask>>j)&1)-1 for i,j in e] for e in E]
        b=sum(abs(x) for a in v for x in a)+sum(((mask>>i)^(mask>>j))&1 for i,j in zip(*S))
        c=sum(v[0][i]==v[1][j]!=0 for i,j in p)
        pure=not any(x==1 for a in v for x in a) or not any(x==-1 for a in v for x in a)
        if b-2*c<(6 if pure else 4):return False
    return True

def rows_of(p):
    rows=[[set() for _ in R] for z in range(2)]
    for z in range(2):
        for l,i in enumerate(S[z]):rows[z][i].add(l)
    back=dict((j,i) for i,j in p)
    for z in range(2):
        for j,e in enumerate(E[z]):
            l=U+j if z==0 else U+back[j] if j in back else U+D+j
            for i in e:rows[z][i].add(l)
    return rows

def packing_ok(rows):
    triple=lambda a:tuple(sorted(a)); basis={triple(row) for end in rows for row in end}
    opts={}; neighbors=defaultdict(list)
    def valid(F,A):
        if F&(A|basis):return False
        seen={}
        for t in F:
            for p in combinations(t,2):
                if p in seen and seen[p]!=t:return False
                seen[p]=t
        return True
    for z in range(2):
        w=1-z
        for i in R:
            key=(z,i);opts[key]=[];old=rows[w][i];target=rows[z][i]
            if i in H[z]:
                for u in old:
                    F={triple((d-{x})|{u}) for x in target for d in rows[w] if x in d and u not in d}
                    if valid(F,set()):opts[key].append((u,F,set()))
            else:
                x=Oq[z][i];ds=[d for d in rows[w] if x in d];assert len(ds)==1
                ret=ds[0]-{x};assert sum(l<U for l in target)==1
                for a in old-ret:
                    F={triple(ret|{b}) for b in old-{a} if b not in ret};A={triple(ret|{a})}
                    for order in permutations(sorted(old)):
                        T={triple((target-{y})|{b}) for y,b in zip(sorted(target),order)}
                        if valid(F|T,A):opts[key].append((None,F|T,A))
            if not opts[key]:return False
        for equal,edges in [(True,M[z]),(False,B[z])]:
            for i,j in edges:
                neighbors[z,i].append(((z,j),equal));neighbors[z,j].append(((z,i),equal))
    def rec(rem,P,A,F,assigned):
        if not rem:return True
        allowed={}
        for k in rem:
            a=[]
            for opt in rem[k]:
                u,f,g=opt
                if any(v in assigned and ((u==assigned[v])!=eq) for v,eq in neighbors[k]):continue
                if f&A or g&F:continue
                if any(p in P and P[p]!=t for t in f for p in combinations(t,2)):continue
                a.append(opt)
            if not a:return False
            allowed[k]=a
        k=min(allowed,key=lambda k:len(allowed[k]));v=allowed.pop(k)
        for u,f,g in v:
            Pn=P.copy();Pn.update((p,t) for t in f for p in combinations(t,2))
            if rec(allowed,Pn,A|g,F|f,{**assigned,k:u}):return True
        return False
    return rec(opts,{},set(),set(),{})

if __name__=='__main__':
    allp=cuts=pack=0
    for p in correspondences():
        allp+=1
        if not cut_ok(p):continue
        cuts+=1
        if packing_ok(rows_of(p)):pack+=1;print('unexpected residual',p)
    print('partial correspondences',allp,'cut survivors',cuts,'packing survivors',pack)
    assert cuts==112 and pack==0
