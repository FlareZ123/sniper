"""Finite diagnostics for the one-triple/one-single seam and sunflower cut lemmas.

The local cut-state enumeration is exact for each given seam word and threshold 4.
It deliberately includes unrealizable local masks subject only to the proved
inequalities; no finite enumeration is used to infer the all-order theorem.
"""
from itertools import combinations, product
from collections import Counter
from random import Random

def states(l, r):
    # (split, left color mask, right color mask, internal crossing capacity)
    yield (False,0,0,0)
    yield (False,(1<<l)-1,(1<<r)-1,0)
    d=l+r
    for a in range(1<<l):
        for b in range(1<<r):
            t=a.bit_count()+b.bit_count()
            longitudinal=(a==0 and b==(1<<r)-1) or (a==(1<<l)-1 and b==0)
            lo=max(1,3-t,3-d+t,3 if longitudinal else 0)
            for c in range(lo,5):
                yield (True,a,b,c)

def check(seams, counts):
    n=len(seams)
    opts=[list(states(seams[i-1],seams[i])) for i in range(n)]
    ex={i for i in range(n) if 3 in (seams[i-1],seams[i])}
    def walk(a,cost):
        i=len(a)
        if i<n:
            for st in opts[i]:
                q=cost+st[3]+((st[1]^a[-1][2]).bit_count() if a else 0)
                if q<=4:
                    walk(a+[st],q)
            return
        cost+=(a[-1][2]^a[0][1]).bit_count()
        if cost>4: return
        split={i for i,s in enumerate(a) if s[0]}
        if not split:
            trans=[i for i in range(n) if a[i][1]!=0 and a[(i+1)%n][1]==0 or a[i][1]==0 and a[(i+1)%n][1]!=0]
            if trans:
                assert len(trans)==2 and sum(seams[i] for i in trans)==cost and cost>=3
                counts['whole']+=1
            return
        assert len(split)<n
        starts=[i for i in split if (i-1)%n not in split]
        assert len(starts)==1,(seams,a,cost)
        i=starts[0]; run=[]; j=i
        while j in split:
            run.append(j);j=(j+1)%n
        pre=(i-1)%n; post=j
        internal=sum(a[k][3] for k in run)
        run_cost=internal+sum((a[k][2]^a[(k+1)%n][1]).bit_count() for k in [pre]+run)
        assert run_cost>=2
        regular=not (split&ex)
        if regular:
            assert run_cost>=len(run)+2,(seams,a,cost)
        u=a[pre][1]!=0;v=a[post][1]!=0
        trans=[k for k in range(n) if k not in split and (k+1)%n not in split and bool(a[k][1])!=bool(a[(k+1)%n][1])]
        if not trans:
            assert u==v
            if regular:
                assert len(run)<=2
            else:
                assert len(run)<=4
            counts['local']+=1
        elif run_cost==2 and u!=v:
            # Exact shift criterion: a singleton at a triple seam, c=1,
            # exactly one mismatch on the triple seam and none on the other.
            assert len(run)==1 and a[i][3]==1 and i in ex,(seams,a,cost)
            x=(a[pre][2]^a[i][1]).bit_count();y=(a[i][2]^a[post][1]).bit_count()
            assert (seams[pre]==3 and x==1 and y==0) or (seams[i]==3 and y==1 and x==0),(seams,a,cost)
            counts['eliminable_triple']+=1
        else:
            assert run_cost>=3 and len(trans)==1 and seams[trans[0]]==1 and u!=v,(seams,a,cost)
            if regular: assert len(run)==1
            else: assert len(run)<=3
            counts['single_nonlocal']+=1
        if cost<3:
            assert not trans and not regular
            counts['subthree_local_impossible_globally']+=1
    walk([],0)

def boundary(n,es,S):
    return frozenset(i for i,(u,v) in enumerate(es) if bool(S>>u&1)!=bool(S>>v&1))
def crossing(n,A,B):
    U=(1<<n)-1
    return bool(A&B and A&(U^B) and B&(U^A) and U&~(A|B))

def test_sunflowers():
    # Seeded multigraphs, including explicit rings with two-edge seam transfers.
    rng=Random(24122026); counts=Counter()
    gs=[]
    for r in range(5,11):
        for single in [False,True]:
            es=[]
            caps=[2]*r
            if single:caps[0]=1;caps[r//2]=3
            for i,c in enumerate(caps):es.extend([(i,(i+1)%r)]*c)
            gs.append((r,es))
    for n in range(4,10):
        for k in range(150):
            es=[]
            for u,v in combinations(range(n),2):
                c=rng.choices([0,1,2,3],[8,5,2,1])[0]
                es.extend([(u,v)]*c)
            gs.append((n,es))
    for n,es in gs:
        cuts=[(S,boundary(n,es,S)) for S in range(1,1<<(n-1))]
        if min(map(lambda x:len(x[1]),cuts),default=0)<3:continue
        cuts=[x for x in cuts if len(x[1])==4]
        counts['graphs']+=1;counts['fourcuts']+=len(cuts)
        # Check all crossing pairs, then all sunflower triples of cuts
        # where the pairwise-crossing condition holds.
        for i,j in combinations(range(len(cuts)),2):
            A,e=cuts[i];B,f=cuts[j]
            if not crossing(n,A,B):continue
            K=e&f;assert len(K)<=2
            counts['crossing_pairs']+=1
            counts[f'core{len(K)}_pairs']+=1
            for k in range(j+1,len(cuts)):
                C,g=cuts[k]
                if e&g!=K or f&g!=K or not crossing(n,A,C) or not crossing(n,B,C):continue
                assert len(K)<2
                counts['sunflower_triples']+=1
                counts[f'core{len(K)}_triples']+=1
                # Base boundary stubs induce nested restrictions for two
                # disjoint internal capacity-two cuts with equal masks.
                if not K:
                    maskB=frozenset(l for l in e if B>>es[l][0]&1)
                    maskC=frozenset(l for l in e if C>>es[l][0]&1)
                    if maskB==maskC:
                        for U in [A,((1<<n)-1)^A]:
                            b=B&U;c=C&U
                            db=sum(1 for l in f if U>>es[l][0]&1 and U>>es[l][1]&1)
                            dc=sum(1 for l in g if U>>es[l][0]&1 and U>>es[l][1]&1)
                            if db==dc==2:
                                assert b!=c and (b&c==b or b&c==c)
                                counts['nested_two']+=1
                            if db==dc==1:
                                raise AssertionError('two equal-mask disjoint bridge cuts')
    return counts

if __name__=='__main__':
    c=Counter(); words=0
    for n in range(5,9):
        word=[2]*n;check(word,c);words+=1
        word[0]=1;check(word,c);words+=1
        word[0]=3;check(word,c);words+=1
        for j in range(1,n):
            word=[2]*n;word[0]=3;word[j]=1
            check(word,c);words+=1
    print('local seam words',words,'states',dict(c))
    print('sunflower multigraph diagnostics',dict(test_sunflowers()))
