#!/usr/bin/env python3
"""General anchored cover: any weighted median locus, not just product trees.
Independent checks: compare arbitrary saturated rank-two tags with tree-cover
optimization, build literal host graphs, and check saturation/isometry on
actual partial-cube families. Standard library only, plus sibling checkers.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations, product
import random
from check_coarse_clamp54 import (component_directions, crossing_sets, inflation_count,
    actual_medicos, isometric_cube)
from check_anchored_cover54 import profile_block, cover as product_cover


def general_cover(S,w,p):
    g=len(w);tokens=[]
    for j,(wj,pj) in enumerate(zip(w,p)):
        if wj<2:continue
        if pj==0:tokens.extend(((j,0),(j,1)))
        elif wj>2 and abs(pj)==1:tokens.append((j,int(pj==1)))
    A={j for j,b in tokens};cross=crossing_sets(S,g)
    opts={};at=defaultdict(list)
    for i,(j,b) in enumerate(tokens):at[j].append(i)
    for n in range(1,len(A)+1):
        for J0 in combinations(sorted(A),n):
            if any(pair in cross for pair in combinations(J0,2)):continue
            J=set(J0)
            for C,K in component_directions(S,J):
                if K!=J:continue
                assert len(C)==len(J)+1
                ends={j:next((s,s^(1<<j)) for s in C if not s>>j&1 and s^(1<<j) in C) for j in J}
                for ids in product(*(at[j] for j in J0)):
                    ports=[set(ends[j]) if w[j]==2 else {ends[j][b]} for j,b in (tokens[i] for i in ids)]
                    seen={0};todo=[0]
                    for a in todo:
                        for b in range(n):
                            if b not in seen and ports[a]&ports[b]:seen.add(b);todo.append(b)
                    if len(seen)!=n:continue
                    mask=sum(1<<i for i in ids)
                    opts[mask]=[(tokens[i],ends[tokens[i][0]][0]) for i in ids]
    by=[[] for _ in tokens]
    for mask in opts:
        for i in range(len(tokens)):
            if mask>>i&1:by[i].append(mask)
    @lru_cache(None)
    def dp(m):
        if not m:return (0,())
        i=(m&-m).bit_length()-1
        return min((dp(m^x)[0]+1,dp(m^x)[1]+(x,)) for x in by[i] if m&x==x)
    k,G=dp((1<<len(tokens))-1)
    return k,[opts[x] for x in G],tokens


def inflated_labels(S,blocks):
    g=len(blocks);ep=[b[2] for b in blocks]
    label=lambda s:tuple(ep[j][s>>j&1] for j in range(g))
    H={label(s) for s in S}
    for a,b in combinations(sorted(S),2):
        if a&b!=a:continue
        D=a^b;sub=D;good=True
        while True:
            if a|sub not in S:good=False;break
            if not sub:break
            sub=(sub-1)&D
        if good:
            H.update(product(*[[z for z in blocks[j][0] if z not in ep[j]] if D>>j&1 else [label(a)[j]] for j in range(g)]))
    return H,label


def make_host(S,w,p,check=True):
    g=len(w);k,G,tokens=general_cover(S,w,p)
    B=[profile_block(wj,pj) for wj,pj in zip(w,p)];H,label=inflated_labels(S,B)
    tags=[]
    for group in G:
        F=set()
        for (j,b),s in group:
            v=list(label(s));C=B[j][3][b if p[j]==0 else 0]
            for z in C:v[j]=z;F.add(tuple(v))
        assert len(F)==2*len(group)+1 and F<=H
        tags.append(F)
    h=[len(b[0]) for b in B];assert len(H)==inflation_count(S,h)
    n=len(H)+sum(map(len,tags));assert n==len(H)+2*len(tokens)+k
    old=product_cover(S,w,p)
    if old is not None:assert k==old[0],(S,w,p,k,old[0])
    if not check:return n,k
    V=[(x,0) for x in sorted(H,key=repr)]
    for i,F in enumerate(tags,1):V.extend((x,i) for x in sorted(F,key=repr))
    adj=[[] for _ in V]
    for i,(x,a) in enumerate(V):
        for j in range(i):
            y,b=V[j]
            if a!=b:ok=(not a or not b) and x==y
            else:
                diff=[l for l in range(g) if x[l]!=y[l]]
                ok=len(diff)==1 and frozenset((x[diff[0]],y[diff[0]])) in B[diff[0]][1]
            if ok:adj[i].append(j);adj[j].append(i)
    ds=[]
    for a in range(n):
        d=[-1]*n;d[a]=0;q=[a]
        for x in q:
            for y in adj[x]:
                if d[y]<0:d[y]=d[x]+1;q.append(y)
        assert min(d)>=0;ds.append(d)
    I=[[sum(1<<z for z in range(n) if ds[x][z]+ds[z][y]==ds[x][y]) for y in range(n)] for x in range(n)]
    actual={V[r] for r in range(n) if all((I[r][x]&I[r][y]&I[x][y]).bit_count()==1 for x in range(n) for y in range(x))}
    assert actual=={(label(s),0) for s in S},(S,w,p,actual)
    ix={v:i for i,v in enumerate(V)}
    for a,b in combinations(S,2):assert ds[ix[label(a),0]][ix[label(b),0]]==sum(w[j] for j in range(g) if (a^b)>>j&1)
    return n,k


SQUARE_SUBLATTICES=[{x} for x in range(4)]+[{0,1},{0,2},{1,3},{2,3},{0,1,3},{0,2,3},{0,1,2,3}]


def saturated_tag_opt(S,A,g):
    """Independent DP over ALL saturated square tags, including crossing ones.
    Integer masks for rank-two obstruction orientations; minimum weighted set cover.
    Verify each enumerated nonempty tag is isometric and root-closed on small cases.
    """
    A=tuple(sorted(A));index={j:i for i,j in enumerate(A)};best={};nTags=0
    for C,J in component_directions(S,set(A)):
        if not J:continue
        J=tuple(sorted(J));local={j:i for i,j in enumerate(J)}
        Cs={sum(1<<local[j] for j in J if s>>j&1) for s in C};d=len(J)
        # Inflate each face by a square for each direction; use 2 bits per direction.
        B=set()
        for a,b in product(Cs,repeat=2):
            if a&b!=a:continue
            D=a^b;sub=D;good=True
            while True:
                if a|sub not in Cs:good=False;break
                if not sub:break
                sub=(sub-1)&D
            if good:
                for v in product(*[(1,2) if D>>i&1 else (3 if a>>i&1 else 0,) for i in range(d)]):
                    B.add(sum(x<<(2*i) for i,x in enumerate(v)))
        # bitset filtering makes 11^d profiles inexpensive at d<=4.
        B=sorted(B);nB=len(B);full=(1<<nB)-1
        masks=[];single=[]
        for i in range(d):
            z=[sum(1<<a for a,x in enumerate(B) if (x>>(2*i))&3==v) for v in range(4)]
            single.append(z);masks.append([sum(z[v] for v in K) for K in SQUARE_SUBLATTICES])
        seen=set()
        for P in product(*masks):
            m=full
            for p in P:m&=p
            if not m or m in seen:continue
            seen.add(m);nTags+=1
            cover=0
            for i,j in enumerate(J):
                K={v for v in range(4) if single[i][v]&m}
                if K=={0,1,3}:cover|=1<<(2*index[j])
                elif K=={0,2,3}:cover|=1<<(2*index[j]+1)
            if not cover:continue
            cost=m.bit_count();best[cover]=min(best.get(cover,10**9),cost)
            # independently check isometry and all root masks for tags that matter.
            F={x for a,x in enumerate(B) if m>>a&1}
            assert isometric_cube(F,2*d),(Cs,F)
            for r in Cs:
                r=sum(3<<(2*i) for i in range(d) if r>>i&1)
                assert all(((r&x)|(r&y)|(x&y)) in F for x,y in combinations(F,2))
    by=defaultdict(list)
    for m,c in best.items():
        for i in range(2*len(A)):
            if m>>i&1:by[i].append((m,c))
    @lru_cache(None)
    def dp(m):
        if not m:return 0
        i=(m&-m).bit_length()-1
        return min(c+dp(m&~x) for x,c in by[i])
    return dp((1<<(2*len(A)))-1),nTags


def actual_saturation(F,d):
    roots=actual_medicos(F)
    if not roots:return 0,0,0
    r0=roots[0];F={x^r0 for x in F};R={x^r0 for x in roots};pats=defaultdict(int);res=0
    for j in range(d):
        pat=tuple(sorted(x for x in R if x>>j&1))
        if pat:pats[pat]|=1<<j
        else:res|=1<<j
    blocks=tuple(pats.values());w=[b.bit_count() for b in blocks];g=len(w)
    A={j for j,x in enumerate(w) if x>=2}
    if not A:return 0,0,0
    S={sum(1<<j for j,b in enumerate(blocks) if x&b) for x in R}
    P=[{x&b for x in F} for b in blocks];h=[len(K) for K in P]
    # Full mandatory inflation by endpoint completions, not by the tested lemma.
    H=set()
    for values in product(*P):
        cs=[(0,b) if v not in (0,b) else (v,) for v,b in zip(values,blocks)]
        if all(sum(x) in R for x in product(*cs)):H.add(sum(values))
    assert H<=F and len(H)==inflation_count(S,h)
    checks=0;bad=0
    for subsetmask in range(1,1<<len(A)):
        J=[j for i,j in enumerate(sorted(A)) if subsetmask>>i&1];M=sum(blocks[j] for j in J)
        fibers=defaultdict(set);base=defaultdict(set)
        for x in F:fibers[x&~M].add(x&M)
        for x in H:base[x&~M].add(x&M)
        for t,Ft in fibers.items():
            Bt=base[t&~res];U=Ft&Bt;K=[{x&blocks[j] for x in Ft} for j in J]
            assert U=={x for x in Bt if all((x&blocks[j]) in Kj for j,Kj in zip(J,K))},(F,R,J,t,Ft,Bt,U,K)
            if U:assert isometric_cube(U,d),(F,R,J,t,U)
            checks+=1
            if t&res:
                for j,Kj in zip(J,K):
                    if len(Kj)==3 and 0 in Kj and blocks[j] in Kj and not any({(x&~blocks[j])|v for v in Kj}<=U for x in U):
                        bad+=1
    k,_,tok=general_cover(S,w,(0,)*g)
    assert len(F)>=len(H)+2*len(tok)+k,(F,R,w,k,len(H))
    return 1,checks,bad


def tests():
    rng=random.Random(541212);count=total=tags=opts=0
    # Non-product median active components: two squares at a vertex, simplex P4,
    # cube plus pendant, and a cube glued to a square along one edge.
    cases=[({0,1,2,3,4,8,12},4),({0,1,2,4,8,3,6,12},4),
           (set(range(8))|{8},4),(set(range(8))|{8,9},4),({0,1,2,3,4,5,8,12},4)]
    for S,g in cases:
        assert isometric_cube(S,g) and set(actual_medicos(S))==S,(S,g)
        for mask in range(1<<g):
            A={j for j in range(g) if mask>>j&1};w=[2]*g;p=tuple(0 if j in A else 1 for j in range(g))
            n,k=make_host(S,w,p);cost,nt=saturated_tag_opt(S,A,g)
            assert cost==4*len(A)+k,(S,A,cost,k)
            count+=1;total+=n;tags+=nt;opts+=1
        print('nonproduct rank2 locus',sorted(S),'all thin',make_host(S,[2]*g,(0,)*g,False),'PASS',flush=True)
    # Mixed weights and arbitrary profiles on these same nonproduct loci.
    for S,g in cases:
        for _ in range(12):
            w=[rng.randint(2,4) for j in range(g)]
            p=tuple(rng.choice((0,1) if x==2 else (0,1,-1,2)) for x in w)
            n,k=make_host(S,w,p,False)
            if n>180:continue
            assert make_host(S,w,p)==(n,k);count+=1;total+=n
    print('general constructions',count,'literal hosts',total,'vertices;',opts,'independent saturated optima',tags,'distinct nonempty tags PASS',flush=True)
    # Random actual partial cubes, new seed. Verify the structural lemma itself.
    n=checks=bad=0;tests=0
    for d in (5,6,7):
        for _ in range(500):
            F={0};order=list(range(1,1<<d));target=rng.randint(2,min(1<<d,28))
            while len(F)<target:
                possible=[v for v in order if v not in F and any((v^(1<<j)) in F for j in range(d))]
                rng.shuffle(possible)
                for v in possible:
                    if isometric_cube(F|{v},d):F.add(v);break
                else:break
            a,b,c=actual_saturation(F,d);n+=a;checks+=b;bad+=c;tests+=1
    print('actual cube families',tests,'heavy loci',n,'fiber saturation/isometry checks',checks,'bad axis incidences',bad,'PASS',flush=True)


if __name__=='__main__':tests()
