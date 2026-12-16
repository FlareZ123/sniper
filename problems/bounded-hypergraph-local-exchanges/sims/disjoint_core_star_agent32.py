"""Finite diagnostics for the greedy disjoint-core theorem.
Incomplete finite runs are deliberately discarded: finite petals may run out.
"""
from itertools import combinations
from random import Random

def construct(blocks, rooted):
    owner={v:i for i,B in enumerate(blocks) for v in B}
    done=set(); used=set(); M=[]; types=[]
    def star(T,pivot):
        ports=list(blocks[T]); opts=[[(C,p) for C in range(len(blocks))
                  if C!=T and C not in done and p in rooted[C]] for p in ports]
        best=[]
        def go(j,L,seen):
            nonlocal best
            if j==len(ports):
                if len(L)>=2 and (pivot==T or pivot in seen) and len(L)>len(best):best=L[:]
                return
            go(j+1,L,seen)
            for C,p in opts[j]:
                if C not in seen:go(j+1,L+[(C,p)],seen|{C})
        go(0,[],set())
        return best
    while len(done)<len(blocks):
        C=min(set(range(len(blocks)))-done)
        singleton=next((p for p in sorted(rooted[C],key=lambda p:-1 if p is None else p)
                         if p is None or (p not in owner and p not in used)),False)
        if singleton is not False:
            entries=[(C,singleton)]; done.add(C);types.append('single')
        else:
            best=[]; Tbest=None
            for T in range(len(blocks)):
                if T in done:continue
                st=star(T,C)
                if len(st)>len(best):best=st;Tbest=T
            if best:
                entries=best;done.add(Tbest);done.update(i for i,p in best);types.append('star'+str(len(best)))
            else:
                p=next((p for p in sorted(rooted[C],key=lambda p:-1 if p is None else p)
                        if p is not None and owner.get(p) is not None and owner[p] not in done and owner[p]!=C),None)
                if p is None:return None,types
                entries=[(C,p)];done.update((C,owner[p]));types.append('pair')
        for i,p in entries:
            e=frozenset(blocks[i])|(frozenset() if p is None else frozenset((p,)))
            assert not used.intersection(e)
            used.update(e);M.append(e)
    return M,types

def check(blocks,rooted,M):
    E={frozenset(B)|(frozenset() if p is None else frozenset((p,))) for B,P in zip(blocks,rooted) for p in P}
    used=set().union(*M)
    assert all(used&e for e in E)
    pairs=0
    for e in M:
        rem=used-e
        candidates=[f for f in E if f not in M and not rem&f]
        for f,g in combinations(candidates,2):
            assert f&g,(blocks,rooted,M,e,f,g)
            pairs+=1
    return pairs

def main():
    rng=Random(320041); complete=total=pairtests=0; types={}
    for _ in range(12000):
        k=rng.randrange(2,10); blocks=[];n=0
        for i in range(k):
            s=rng.randrange(1,5);blocks.append(set(range(n,n+s)));n+=s
        ext=rng.randrange(0,4);rooted=[]
        density=rng.choice([.08,.15,.25,.4,.7])
        for B in blocks:
            P={p for p in range(n+ext) if p not in B and rng.random()<density}
            if rng.random()<.25:P.add(None)
            rooted.append(P)
        M,ty=construct(blocks,rooted);total+=1
        if M is None:continue
        complete+=1;pairtests+=check(blocks,rooted,M)
        for t in ty:types[t]=types.get(t,0)+1
    print('PASS',complete,'complete of',total,'finite instances;',pairtests,'candidate pairs;',types)
if __name__=='__main__':main()
