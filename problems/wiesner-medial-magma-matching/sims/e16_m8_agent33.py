#!/usr/bin/env python3
from itertools import combinations, permutations, product
import sys

V=tuple(range(8)); M=8; A=11

def mask(S): return sum(1<<x for x in S)
def relabel(S,p): return mask(p[i] for i in V if S>>i&1)
def canon(family,group):return min(tuple(sorted(relabel(s,p) for s in family)) for p in group)
def owner_profiles(family,group):
    aut=[p for p in group if tuple(sorted(relabel(s,p) for s in family))==family]
    result=[]
    def rec(k,rest,rows):
        if k==8:
            mat=tuple(rows)
            for p in aut:
                cur=[0]*8
                for b,s in enumerate(mat):cur[p[b]]=relabel(s,p)
                if tuple(cur)<mat:return
            result.append(mat)
            return
        for i in rest:
            if family[i]>>k&1:rec(k+1,tuple(j for j in rest if i!=j),rows+[family[i]])
    rec(0,tuple(range(8)),[])
    return result

def triples():
    pairs=[(2*i,2*i+1) for i in range(4)]
    allowed=[(i,j)for i,j in combinations(V,2) if i//2!=j//2]
    idx={p:i for i,p in enumerate(allowed)}
    opts=[]
    for S in combinations(V,3):
        if len(set(i//2 for i in S))!=3:continue
        pp=mask(idx[p] for p in combinations(S,2));opts.append((mask(S),pp))
    containing=[[i for i,(s,p) in enumerate(opts) if p>>j&1]for j in range(len(allowed))]
    group=[]
    for perm in permutations(range(1,4)):
        for flips in product((0,1),repeat=3):
            p=[0,1]
            for j,f in zip(perm,flips):p.extend([2*j+f,2*j+1-f])
            group.append(tuple(p))
    fam=set();leaves=0
    def rec(rem,blocks):
        nonlocal leaves
        if not rem:
            leaves+=1;fam.add(canon(tuple(sorted(blocks)),group));return
        j=(rem&-rem).bit_length()-1
        for i in containing[j]:
            s,pp=opts[i]
            if pp&rem==pp:rec(rem^pp,blocks+[s])
    rec((1<<len(allowed))-1,[])
    return fam,group,leaves

def quad(star_quad):
    Q=(0,1,2,3) if star_quad else (1,2,3,4);W=tuple(i for i in V if i not in Q)
    G=[]
    for pq in permutations(Q):
        for pw in permutations(W):
            p=[0]*8
            for i,j in zip(Q,pq):p[i]=j
            for i,j in zip(W,pw):p[i]=j
            if p[0]==0:G.append(tuple(p))
    edges=list(combinations(W,2));fam=set();leaves=0
    for colors in product(Q,repeat=6):
        if any(len({colors[i] for i,e in enumerate(edges) if v in e})!=3 for v in W):continue
        blocks=[mask(Q)]+[mask((*e,c)) for e,c in zip(edges,colors)]
        for q,w in product(Q,W):
            S=mask((q,w))
            if any(S&b==S for b in blocks):continue
            leaves+=1;fam.add(canon(tuple(sorted(blocks+[S])),G))
    return fam,G,leaves

def main():
    for name,F,G,leaves in [('triples',*triples()),('quad-star-in',*quad(True)),('quad-star-out',*quad(False))]:
        count=0;print(name,'unowned leaves',leaves,'canonical families',len(F),file=sys.stderr)
        for f in sorted(F):
            for mat in owner_profiles(f,G):
                g=[[0]*8 for _ in V]
                for b,S in enumerate(mat):
                    for z in V:
                        if S>>z&1:g[b][z]=1
                    g[b][b]=12-S.bit_count()
                assert sum(11-r[b] for b,r in enumerate(g))==16
                assert all(sum(r)==11 for r in g)
                assert all(sum(min(x,y) for x,y in zip(g[b],g[c]))<=1 for b,c in combinations(V,2))
                count+=1
                print(' '.join(str(x) for r in g for x in r))
        print(name,'owned canonical',count,file=sys.stderr)
if __name__=='__main__':main()
