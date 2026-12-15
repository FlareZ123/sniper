"""Exact centered low-catalogue coupling for actual-221 rank-four H12/H14."""
from itertools import product
from collections import Counter, defaultdict
from pathlib import Path
import subprocess,sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'rank-four-further-agent10'))
from minhigh import parse_profiles, solve_profile
P=17
TIMES=range(2,P)
def projectivities():
    for a,b,c,d in product(range(P),repeat=4):
        if (a*d-b*c)%P==0 or next(x for x in (a,b,c,d) if x)!=1: continue
        g=[]
        for x in range(P+1):
            n,h=(a*x+b,c*x+d) if x<P else (a,c)
            g.append(n*pow(h,-1,P)%P if h%P else P)
        yield tuple(g),(d,c,b,a)
PERMS=list(projectivities())
assert len(PERMS)==4896
def images(M):
    return [tuple(sorted(g[x] for x in M)) for g,mat in PERMS]
def scale(B,s):
    return tuple(sorted((s*x%P,s*y%P) for x,y in B))
def canon_scale(B):
    return min(scale(B,s) for s in range(1,P))
def catalogue(file,e):
    raw,normalized,leaves={8:(75,66,168),10:(96,83,120)}[e]
    assert sum(l.startswith(f'WITNESS e={e} ') for l in Path(file).read_text().splitlines())==raw
    rows=parse_profiles(file,e)
    assert len(rows)==normalized
    cats=defaultdict(lambda:defaultdict(set))
    total=0
    for A,n in rows:
        nodes,free,surv=solve_profile(A,n,e)
        total+=len(surv)
        for bad,B in surv:
            assert len(B)==17+e and len(set(B))==len(B)
            M=tuple(sorted(bad+[P]))
            ims=images(M);canon=min(ims)
            cx=sum(x for x,y in B)*pow(e,-1,P)%P
            cy=sum(y for x,y in B)*pow(e,-1,P)%P
            B=[((x-cx)%P,(y-cy)%P) for x,y in B]
            for im,(g,(a,b,c,d)) in zip(ims,PERMS):
                if im!=canon:continue
                C=[((a*x+b*y)%P,(c*x+d*y)%P) for x,y in B]
                cats[canon][g[P]].add(canon_scale(C))
    assert total==leaves
    print('catalogue',e,'raw',raw,'normalized',normalized,'leaves',total,'types',[(M,len(cat)) for M,cat in sorted(cats.items())],flush=True)
    # All actual low directions are distinct; a type needs at least 13-e allowed directions.
    cats={M:{w:sorted(Bs) for w,Bs in cat.items()} for M,cat in cats.items() if len(cat)>=13-e}
    assert sorted(cats)==({8:[(0,1,2,3,6,14),(0,1,2,3,10,17)],10:[(0,1,2,7)]}[e])
    return cats

def projection(B,v,e):
    n=Counter((y-v*x if v<P else x)%P for x,y in B)
    a=tuple(n[i]-1 for i in range(P))
    assert min(a)>=0 and sum(a)==e
    return a
def all_matches(A,B,C,e):
    # Independent exhaustive enumeration for the very few surviving triples.
    b=list(B);c=list(C);aa=[x for x in range(P) for _ in range(A[x])]
    result=[]
    def dfs(i,last,pairs):
        if i==e:
            h=[]
            for t in TIMES:
                cnt=Counter((a+t*b)%P for a,b in pairs)
                h.append(tuple(cnt[x] for x in range(P)))
            mask=sum(1<<j for j,z in enumerate(h) if sum(x>0 for x in z)<=4)
            if mask: result.append((mask,h))
            return
        a=aa[i];start=last+1 if i and aa[i-1]==a else 0
        for x in range(start,P):
            z=(a+x)%P
            if b[x] and c[z]:
                b[x]-=1;c[z]-=1;dfs(i+1,x,pairs+[(a,x)]);b[x]+=1;c[z]+=1
    dfs(0,-1,[])
    return result
def hall(masks):
    owner={}
    def aug(i,seen):
        for t in range(15):
            if masks[i]>>t&1 and t not in seen:
                seen.add(t)
                if t not in owner or aug(owner[t],seen):owner[t]=i;return True
        return False
    return all(aug(i,set()) for i in range(len(masks)))
def mask_union(ls):
    m=0
    for x,h in ls:m|=x
    return m

def coupling(e,M,cat,executable):
    assert set(cat)==set(M)
    # The stabilizer is transitive on missing directions: fix the omitted one.
    omitted=0 if e==8 else 7
    stab=[g for g,mat in PERMS if {g[x] for x in M}==set(M)]
    assert {g[omitted] for g in stab}==set(M)
    W=sorted(set(M)-{omitted});V=sorted(set(range(P+1))-set(M))
    S=[cat[W[0]]]+[sorted({scale(B,s) for B in cat[w] for s in range(1,P)}) for w in W[1:]]
    sizes=list(map(len,S))
    expected={(0,1,2,3,6,14):[10,88,88,88,88],(0,1,2,3,10,17):[2,16,16,16,16],(0,1,2,7):[14,160,160]}[M]
    assert sizes==expected
    hist=[[[projection(B,v,e) for B in ss] for v in V] for ss in S]
    lines=[' '.join(map(str,sizes[:3]+[len(V)]))]
    for i,v in enumerate(V):
        lines.append(str(v))
        for j in range(3):
            lines.extend(' '.join(map(str,h)) for h in hist[j][i])
    out=subprocess.run([executable],input='\n'.join(lines)+'\n',text=True,stdout=subprocess.PIPE,check=True).stdout
    print('coupling',e,M,'omitted',omitted,'low order',W,'sizes',sizes,flush=True)
    print(out,end='',flush=True)
    triples=[tuple(map(int,l.split()[1:4])) for l in out.splitlines() if l.startswith('WITNESS ')]
    expected_triples=[(3,8,60),(3,34,32),(4,63,44)] if M==(0,1,2,3,6,14) else []
    assert triples==expected_triples
    for a,b,c in triples:
        sol=[all_matches(hist[0][i][a],hist[1][i][b],hist[2][i][c],e) for i in range(len(V))]
        masks=list(map(mask_union,sol))
        assert all(masks) and hall(masks)
        extensions=[]
        for t4 in range(15):
            for d in range(sizes[3]):
                # Even ignore distinct high times here: at each v a matching must
                # predict the fourth low list and allow a high time other than t4.
                if all(any(h[t4]==hist[3][i][d] and m&~(1<<t4) for m,h in ls) for i,ls in enumerate(sol)):
                    extensions.append((t4+2,d))
        print('fourth-low check',a,b,c,'individual matching counts',list(map(len,sol)),'extensions',extensions,flush=True)
        assert not extensions

if __name__=='__main__':
    profiles,exe8,exe10=sys.argv[1:]
    for e,exe in [(8,exe8),(10,exe10)]:
        for M,cat in sorted(catalogue(profiles,e).items()):
            coupling(e,M,cat,exe)
    print('PASS: both remaining rank-four profiles excluded, conditional on inherited reductions')
