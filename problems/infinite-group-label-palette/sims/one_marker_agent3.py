"""One-green hub architecture. Standard-library reference constructor/checker.
Pieces (u,v,L) have fresh degree-two interior vertices; v=None is a private arm.
A return u=v has L>=3; direct edges have L=1 and distinct hubs.
"""
from itertools import product
from math import gcd
from random import Random
from collections import defaultdict
from functools import lru_cache

R,B,G=range(3)
COLORS=range(3)

def primitive(a,b):
    return gcd(*(x-y for x,y in zip(a,b)))==1

def profile(d,b):
    return d-1-b,b,1

def counts(word):
    return tuple(word.count(c) for c in COLORS)

def word_ok(word,d,b,e,c):
    """e=None denotes an actual leaf, not another hub."""
    L=len(word)
    a=profile(d,b)
    z=profile(e,c) if e is not None else counts(word[-1:])
    if L==1: return primitive(a,z)
    return (primitive(a,counts(word[:2])) and
            primitive(counts(word[-2:]),z) and
            all(word[i]!=word[i+2] for i in range(L-2)))

def interp(n,x,y):
    assert n>=3
    out=[x]
    while len(out)<n-2: out.append(next(c for c in COLORS if c!=out[-1]))
    out.append(next(c for c in COLORS if c not in (out[-1],y)))
    return out+[y]

def long_word(L,x,y):
    assert L>=6
    x2=G if x==G else R
    y2=G if y==G else R
    if L%2==0:
        odd=interp(L//2,x,y2); even=interp(L//2,x2,y)
    else:
        odd=interp((L+1)//2,x,y); even=interp((L-1)//2,x2,y2)
    w=tuple((odd if i%2==0 else even)[i//2] for i in range(L))
    return w

def arm_word(L,x):
    if L==1: return (x,)
    w=[x,G if x==G else R]
    while len(w)<L: w.append(next(c for c in COLORS if c!=w[-2]))
    return tuple(w)

@lru_cache(None)
def relations(L,d,b,e,c):
    """All feasible endpoint incidences, with one witnessing word per pair."""
    out={}
    if e is None:
        for x in COLORS:
            w=arm_word(L,x)
            if word_ok(w,d,b,None,None):out[(x,)]=w
    elif L==1:
        for x in COLORS:
            if word_ok((x,),d,b,e,c):out[x,x]=(x,)
    elif L>=6:
        for x,y in product(COLORS,repeat=2):out[x,y]=long_word(L,x,y)
    else:
        for w in product(COLORS,repeat=L):
            if word_ok(w,d,b,e,c):out.setdefault((w[0],w[-1]),w)
    return tuple(out.items())

def degrees(n,pieces):
    d=[0]*n
    for u,v,L in pieces:
        d[u]+=1
        if v is not None:d[v]+=1
    return d

def literal(n,pieces,words,targets=None):
    """Expand every path, reject duplicate actual edges; test actual counts."""
    d=defaultdict(lambda:[0,0,0]);edges=set();k=n
    for (u,v,L),w in zip(pieces,words):
        assert len(w)==L
        a=u
        for i,col in enumerate(w):
            if i==L-1 and v is not None:z=v
            else:z=k;k+=1
            assert a!=z and tuple(sorted((a,z))) not in edges
            edges.add(tuple(sorted((a,z))))
            d[a][col]+=1;d[z][col]+=1;a=z
    assert all(primitive(d[a],d[b]) for a,b in edges)
    for u in range(n):
        assert d[u][G]==1
        if targets is not None:assert d[u][B] in targets[u]
    return len(edges)

def decomposition(parents):
    """2-tree parents for vertices 2..n-1; parent pair is an earlier edge."""
    bags=[(0,1)];children=[[]];where={(0,1):0}
    for v,(a,b) in enumerate(parents,2):
        a,b=sorted((a,b));p=where[a,b];i=len(bags)
        bags.append((a,b,v));children.append([]);children[p].append(i)
        where[a,v]=where[b,v]=i
    return bags,children

def solve(n,pieces,targets,bags,children):
    """Exact tree-decomposition DP; naive witness copying for small tests.
    targets[u] is a set/list of permitted blue totals. Each state entry is
    (blue target, accumulated blue, accumulated green)."""
    d=degrees(n,pieces);owned=[[] for _ in bags]
    for i,(u,v,L) in enumerate(pieces):
        j=next(j for j,bag in enumerate(bags) if u in bag and (v is None or v in bag))
        owned[j].append(i)
    def add(state,positions,cols):
        out=list(state)
        for p,col in zip(positions,cols):
            t,b,g=out[p];b+=col==B;g+=col==G
            if b>t or g>1:return None
            out[p]=(t,b,g)
        return tuple(out)
    def visit(j,parent):
        bag=bags[j];pos={v:k for k,v in enumerate(bag)}
        tab={tuple((t,0,0) for t in ts):() for ts in product(*(tuple(t for t in targets[v] if 0<=t<d[v]) for v in bag))}
        for i in owned[j]:
            u,v,L=pieces[i];ps=(pos[u],) if v is None else (pos[u],pos[v]);nt={}
            for s,w in tab.items():
                b=s[pos[u]][0];c=None if v is None else s[pos[v]][0]
                for cols,word in relations(L,d[u],b,None if v is None else d[v],c):
                    z=add(s,ps,cols)
                    if z is not None:nt.setdefault(z,w+((i,word),))
            tab=nt
        for h in children[j]:
            sep,sub=visit(h,bag);ps=[pos[v] for v in sep];nt={}
            for s,w in tab.items():
                for t,q in sub.items():
                    z=list(s)
                    for p,(goal,bb,gg) in zip(ps,t):
                        g,b,gc=z[p]
                        if goal!=g or b+bb>g or gc+gg>1:break
                        z[p]=(g,b+bb,gc+gg)
                    else:nt.setdefault(tuple(z),w+q)
            tab=nt
        sep=tuple(v for v in bag if v in parent);ps=[pos[v] for v in sep]
        final={}
        for s,w in tab.items():
            if all(t==b and g==1 for v,(t,b,g) in zip(bag,s) if v not in sep):
                final.setdefault(tuple(s[p] for p in ps),w)
        return sep,final
    _,ans=visit(0,())
    if () not in ans:return None
    return [w for i,w in sorted(ans[()])]

def matching_factor_witness(n,pieces,A,M,F):
    """Pure L1/L2 matching-factor theorem. M,F contain piece indices."""
    A=set(A);M=set(M);F=set(F);Bside=set(range(n))-A
    match=set();words=[([R] if L==1 else [R,R]) for u,v,L in pieces]
    assert all(v is not None and u!=v and L in (1,2) and (L==2 or ((u in A)!=(v in A))) for u,v,L in pieces)
    for i in M:
        u,v,L=pieces[i];assert u not in match and v not in match
        match.update((u,v));words[i]=[G]*L
    assert A<=match
    for i in F:
        u,v,L=pieces[i];assert i not in M and L==2 and u in Bside and v in Bside
    for u in Bside-match:
        i=next(i for i in sorted(F) if u in pieces[i][:2]);a,b,L=pieces[i]
        words[i][0 if a==u else 1]=G
    for u in sorted(Bside):
        i=next(i for i,(a,b,L) in enumerate(pieces) if L==2 and u in (a,b) and G not in words[i]);a,b,L=pieces[i]
        words[i][0 if a==u else 1]=B
    return [tuple(w) for w in words]

def brute(n,pieces,targets):
    d=degrees(n,pieces)
    # Independent exhaustive enumeration of actual edge colorings, not relations.
    starts=[];t=0
    for _,_,L in pieces:starts.append(t);t+=L
    for flat in product(COLORS,repeat=t):
        ws=[flat[s:s+L] for s,(_,_,L) in zip(starts,pieces)]
        try:literal(n,pieces,ws,targets)
        except AssertionError:continue
        return True
    return False

def main():
    rng=Random(3954211);local=long=small=large=ed=positive=0
    for L in range(2,9):
        for x,y in product(COLORS,repeat=2):
            if L>=6:
                for d,b,e,c in [(2,0,2,1),(3,2,4,0),(17,11,26,13)]:
                    assert word_ok(long_word(L,x,y),d,b,e,c);long+=1
                    assert any(word_ok((x,)+w+(y,),d,b,e,c) for w in product(COLORS,repeat=L-2))
            else:
                for d in range(1,7):
                    for b in range(d):
                        e=rng.randrange(1,10);c=rng.randrange(e)
                        got=dict(relations(L,d,b,e,c))
                        want=any(word_ok((x,)+w+(y,),d,b,e,c) for w in product(COLORS,repeat=L-2))
                        assert ((x,y) in got)==want;local+=1
    for _ in range(4000):
        L=rng.randrange(6,250);x,y=rng.choices(list(COLORS),k=2);d,e=rng.randrange(1,2000),rng.randrange(1,2000)
        assert word_ok(long_word(L,x,y),d,rng.randrange(d),e,rng.randrange(e));long+=1
    for _ in range(100):
        n=rng.choice((2,3,4));parents=[(0,1)]*(n-2);bags,children=decomposition(parents)
        es=[(0,1)]+[(u,v) for v in range(2,n) for u in (0,1)]
        pieces=[(u,v,rng.choice((1,2))) for u,v in es if rng.random()<.8]
        for u in range(n):
            if not any(u in p[:2] for p in pieces):pieces.append((u,None,2))
        if sum(p[2] for p in pieces)>10:continue
        d=degrees(n,pieces);targets=[tuple(range(min(3,x))) for x in d]
        ans=solve(n,pieces,targets,bags,children);assert (ans is not None)==brute(n,pieces,targets);small+=1
        if ans is not None:ed+=literal(n,pieces,ans,targets);positive+=1
    # Non-perfect-matching 2-tree ear-chain family; arbitrary mixed L2 multiplicities.
    for k in range(2,14):
        n0=2*k;parents=[(v-2,v-1) for v in range(2,n0)];pieces=[];M=[];F=[];A=set(range(0,n0,2));n=n0
        for v in range(n0):
            for u in range(max(0,v-2),v):
                for _ in range(rng.randint(1,3)):pieces.append((u,v,2))
        for a in range(0,n0,2):
            M.append(len(pieces));pieces.append((a,a+1,1))
            for _ in range(4):
                parents.append((a,a+1));pieces.append((a,n,2));F.append(len(pieces));pieces.append((a+1,n,2));n+=1
        ans=matching_factor_witness(n,pieces,A,M,F);ed+=literal(n,pieces,ans,[(0,) if v in A else (1,) for v in range(n)]);large+=1
        bags,ch=decomposition(parents);ans2=solve(n,pieces,[(0,) if v in A else (1,) for v in range(n)],bags,ch);assert ans2 is not None
        ed+=literal(n,pieces,ans2,[(0,) if v in A else (1,) for v in range(n)])
    # Wider arbitrary direct core, private returns/arms and free long-path colors.
    for _ in range(100):
        n=rng.randrange(3,10);parents=[(0,1)]*(n-2);bags,ch=decomposition(parents)
        pieces=[(0,1,1)]+[(u,v,rng.choice((1,2,3,4,5,6,9))) for v in range(2,n) for u in (0,1)]
        for v in range(n):
            if rng.random()<.7:pieces.append((v,None,rng.randrange(1,7)))
            if rng.random()<.3:pieces.append((v,v,rng.randrange(3,8)))
        d=degrees(n,pieces);targets=[tuple(range(min(3,x))) for x in d];ans=solve(n,pieces,targets,bags,ch)
        if ans is not None:ed+=literal(n,pieces,ans,targets);positive+=1
        large+=1
    print('PASS local',local,'long',long,'brute',small,'larger',large,'accepted',positive,'literal_edges',ed)

if __name__=='__main__':main()
