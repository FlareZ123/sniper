"""Exhaustive incidence-12 regular-action certificate (Agent24).
Standard library only. Enumerates all closed links, every coherent inverse/map
pattern, then noncommutative Tietze reductions and all small-piece boundaries.
No bound on the ambient group order is assumed.
"""
from collections import Counter, defaultdict
from itertools import combinations, permutations

# Closed-link enumeration adapted from incidence12_cyclic.py.
def enumerate12():
    D=12; T=list(combinations(range(D),3));index={t:i for i,t in enumerate(T)}
    E=list(combinations(range(D),2));ei={e:i for i,e in enumerate(E)}
    TE=[tuple(ei[e] for e in combinations(t,2)) for t in T]; choices={}
    for n in range(3,D+1):
        choices[n,None]=[j for j,t in enumerate(T) if tuple(v for v in t if v>=n)==tuple(range(n,n+sum(v>=n for v in t)))]
        for e,(a,b) in enumerate(E):
            if b<n: choices[n,e]=[index[tuple(sorted((a,b,c)))] for c in range(min(n+1,D)) if c!=a and c!=b]
    dv=[0]*D;de=[0]*len(E);seen=set();found=[];sel=[index[(0,1,2)]]
    for v in (0,1,2):dv[v]=1
    for e in TE[sel[0]]:de[e]=1
    def rec(mask,n,k):
        if mask in seen:return
        seen.add(mask)
        bad=next((e for e,x in enumerate(de) if x==1),None)
        if bad is None:found.append(tuple(sorted(T[j] for j in sel)))
        if k==D or sum(max(0,3-dv[v]) for v in range(n))>3*(D-k):return
        for j in choices[n,bad]:
            bit=1<<j
            if mask&bit:continue
            t=T[j]
            for v in t:dv[v]+=1
            for e in TE[j]:de[e]+=1
            sel.append(j);rec(mask|bit,max(n,t[-1]+1),k+1);sel.pop()
            for v in t:dv[v]-=1
            for e in TE[j]:de[e]-=1
    rec(1<<sel[0],3,1)
    return found,len(seen)

def info(T):
    E=Counter(e for t in T for e in combinations(t,2));d=Counter(v for t in T for v in t)
    col={v:(d[v],tuple(sorted(k for e,k in E.items() if v in e)),tuple(sorted(d[w] for e in E if v in e for w in e if w!=v))) for v in d}
    return E,col,set(T)

def iso_info(A,B):
    E,c,T=A; F,d,U=B
    if len(c)!=len(d):return False
    cand={v:[w for w in d if d[w]==c[v]] for v in c}
    order=sorted(c,key=lambda v:len(cand[v]))
    def rec(k,M,used):
        if k==len(order):return True
        v=order[k]
        for w in cand[v]:
            if w in used:continue
            if any(E[tuple(sorted((v,x)))]!=F[tuple(sorted((w,y)))] for x,y in M.items()):continue
            if any((tuple(sorted((v,x,z))) in T)!=(tuple(sorted((w,M[x],M[z]))) in U) for x,z in combinations(M,2)):continue
            M[v]=w
            if rec(k+1,M,used|{w}):return True
            del M[v]
        return False
    return rec(0,{},set())

def graph(T,v):
    G=defaultdict(set)
    for t in T:
        if v in t:
            a,b=[x for x in t if x!=v]; G[a].add(b); G[b].add(a)
    return dict(G)

def gsig(G):return len(G),sum(map(len,G.values()))//2,tuple(sorted(map(len,G.values())))

def isomorphisms(H,G):
    order=sorted(H,key=lambda v:(-len(H[v]),v))
    def rec(k,M,used):
        if k==len(order):yield dict(M);return
        x=order[k]
        for y in sorted(set(G)-used):
            if len(H[x])!=len(G[y]):continue
            if any((z in H[x])!=(M[z] in G[y]) for z in M):continue
            M[x]=y;yield from rec(k+1,M,used|{y});del M[x]
    yield from rec(0,{},set())

def inv_choices(Gs):
    V=sorted(Gs); sig={a:gsig(Gs[a]) for a in V}
    def rec(remaining,I):
        if not remaining:yield I;return
        a=min(remaining)
        yield from rec(remaining-{a},I|{a:a}) # arbitrarily many order-two labels
        for b in sorted(remaining-{a}):
            if sig[a]==sig[b]:yield from rec(remaining-{a,b},I|{a:b,b:a})
    yield from rec(set(V),{})

def local_patterns(T):
    V=sorted({v for t in T for v in t}); Gs={v:graph(T,v) for v in V}; maps={}
    for a in V:
        for b in V:
            if gsig(Gs[a])==gsig(Gs[b]):maps[a,b]=[M for M in isomorphisms(Gs[a],Gs[b]) if all(x!=y for x,y in M.items())]
    stats=Counter();triples=set();raw_patterns=[]
    for t in T:triples.update(permutations((-1,)+t,3))
    def go(I):
        pairs=[];done=set()
        for a in V:
            if a in done:continue
            b=I[a];done|={a,b};choices=[]
            for M in maps.get((a,b),[]):
                if a==b:
                    if any(M.get(v)!=u for u,v in M.items()):continue
                    rows={a:M}
                else:rows={a:M,b:{v:u for u,v in M.items()}}
                choices.append(rows)
            if not choices:return
            pairs.append(choices)
        stats['inverse']+=1;R={}
        def d(a,b):
            if a==-1:return b
            if b==-1:return I[a]
            if a==b:return -1
            return R.get(a,{}).get(b,None)
        def consistent():
            for a,M in R.items():
                for b,c in M.items():
                    z=d(b,a)
                    if z is not None and z!=I[c]:return False
            for a,b,c in triples:
                x,y,z=d(a,b),d(a,c),d(b,c)
                if x is None or y is None or z is None:continue
                w=d(x,y)
                if w is not None and w!=z:return False
            return True
        def rec(left):
            stats['nodes']+=1
            if not left:stats['patterns']+=1;raw_patterns.append((T,dict(I),dict(R)));return
            best=None;opts=None
            for j in left:
                good=[]
                for rows in pairs[j]:
                    R.update(rows);ok=consistent()
                    for a in rows:del R[a]
                    if ok:good.append(rows)
                if not good:return
                if opts is None or len(good)<len(opts):
                    best=j;opts=good
                    if len(opts)==1:break
            for rows in opts:
                R.update(rows);rec(left-{best})
                for a in rows:del R[a]
        rec(set(range(len(pairs))))
    for I in inv_choices(Gs):go(I)
    return stats,raw_patterns

def census():
    raw,visited=enumerate12();hist=Counter(map(len,raw));assert visited==1049894
    assert hist=={4:1,6:3,7:5,8:34,9:66,10:481,11:1747,12:10134}
    buckets=defaultdict(list);types=[]
    for T in raw:
        A=info(T);E,col,_=A
        s=(len(T),len(col),tuple(sorted(E.values())),tuple(sorted(col.values())))
        if any(iso_info(A,B) for B in buckets[s]):continue
        buckets[s].append(A);types.append(T)
    assert Counter(map(len,types))=={4:1,6:1,7:1,8:6,9:3,10:21,11:25,12:137}
    branch=[T for T in types if max(info(T)[0].values())>2];assert len(branch)==139
    return branch

def inv(w):return tuple(-i for i in reversed(w))
def reduce(w):
    z=[]
    for i in w:
        if z and z[-1]==-i:z.pop()
        else:z.append(i)
    return tuple(z)
def canon(w):
    w=reduce(w)
    while len(w)>1 and w[0]==-w[-1]:w=w[1:-1]
    if not w:return ()
    return min(u[i:]+u[:i] for u in (w,inv(w)) for i in range(len(u)))
def sub(w,x,r):
    return reduce(y for v in w for y in (r if v==x else inv(r) if v==-x else (v,)))
def simplify(I,R):
    L={};rel=set();ng=0
    for a in sorted(I):
        if a in L:continue
        ng+=1;b=I[a];L[a]=(ng,)
        if b==a:rel.add((ng,ng))
        else:L[b]=(-ng,)
    for a,M in R.items():
        for b,c in M.items():rel.add(inv(L[b])+L[a]+L[c])
    rel={canon(w) for w in rel}-{()};gens=set(range(1,ng+1));hist=[]
    while True:
        opts=[]
        for w in rel:
            count=Counter(map(abs,w))
            for i,v in enumerate(w):
                if count[abs(v)]==1:
                    r=w[i+1:]+w[:i];r=inv(r) if v>0 else r
                    x=abs(v);cost=sum(sum(abs(y)==x for y in u) for u in rel)*(len(r)-1)
                    opts.append((cost,len(r),x,w,r))
        if not opts:break
        _,_,x,w,r=min(opts);hist.append((x,r,w));gens.remove(x)
        rel={canon(sub(u,x,r)) for u in rel}-{()};L={a:sub(u,x,r) for a,u in L.items()}
    return sorted(gens),tuple(sorted(rel)),L,hist

def cyclic_power(x,n):return canon((x,)*n)
def classify_pair(g,rel):
    a,b=g
    for order3,order2 in [(a,b),(b,a)]:
        if cyclic_power(order3,3) not in rel or cyclic_power(order2,2) not in rel:continue
        for eps in [1,-1]:
            c=canon((-order2,-order3,order2,eps*order3))
            if c in rel:return order3,order2,eps
    raise AssertionError((g,rel))

def group_model(g,rel):
    if len(g)==1:
        x=g[0]; n=next(n for n in (5,6,7) if cyclic_power(x,n) in rel)
        # group elements 0..n-1
        return n,lambda a,b:(a+b)%n,{x:1}
    assert len(g)==2
    x,y,e=classify_pair(g,rel)
    def mul(a,b):
        i,j=a%3,a//3;k,l=b%3,b//3
        return (i+(k if e==1 or j==0 else -k))%3+3*((j+l)%2)
    return 6,mul,{x:1,y:3}

def evaluate(w,n,mul,gen):
    ans=0
    for v in w:
        x=gen[abs(v)]
        if v<0:x=next(y for y in range(n) if mul(x,y)==0)
        ans=mul(ans,x)
    return ans

def unit_pivot(A):
    A=[list(row) for row in A];rank=0;piv=[]
    while A and A[0]:
        p=next(((i,j) for i,r in enumerate(A) for j,x in enumerate(r) if abs(x)==1),None)
        if p is None:break
        i,j=p;s=A[i][j];piv.append((i,j,s));rank+=1
        A=[[A[k][l]-s*A[k][j]*A[i][l] for l in range(len(A[0])) if l!=j] for k in range(len(A)) if k!=i]
    assert all(x==0 for row in A for x in row),A
    return rank,piv

def matrix(T):
    F=sorted({f for t in T for f in combinations(t,3)})
    return [[(-1)**next(i for i,v in enumerate(t) if v not in f) if set(f)<set(t) else 0 for t in T] for f in F]

def check(data):
    hist=Counter();forms=defaultdict(list);patt=Counter(); presentations=Counter()
    for i,(T,I,R) in enumerate(data):
        g,r,L,h=simplify(I,R)
        rename={v:j+1 for j,v in enumerate(g)}
        presentations[(len(g),tuple(sorted(canon(tuple(rename[abs(x)]*(1 if x>0 else -1) for x in w)) for w in r)))]+=1
        blocks=[g] if len(g)<3 else [g[:2],g[2:]]
        if len(g)==3:assert cyclic_power(g[2],5) in r
        assert len(g) in (1,2,3)
        group_labels=[];family=[]
        for block in blocks:
            labels={a for a,w in L.items() if w and all(abs(v) in block for v in w)}
            group_labels.append(labels)
            n,mul,gen=group_model(block,r)
            for w in r:
                if all(abs(v) in block for v in w):assert evaluate(w,n,mul,gen)==0
            m={a:evaluate(L[a],n,mul,gen) for a in labels}
            assert set(m.values())==set(range(1,n)) and len(m)==n-1,(i,block,m)
            local=[t for t in T if set(t)<=labels]
            family+=local
            assert all(I[a] in labels and set(R[a].values())<=labels for a in labels)
            tt=tuple(sorted({tuple(sorted(mul(b,v) for v in (0,)+tuple(m[a] for a in t))) for t in local for b in range(n)}))
            assert len(tt)*4==n*len(local)
            assert {tuple(sorted(v for v in t if v)) for t in tt if 0 in t}=={tuple(sorted(m[a] for a in t)) for t in local}
            # matrix direct unit-pivot certificate
            A=matrix(tt);rank,piv=unit_pivot(A)
            hist[(n,len(local),len(tt),rank)]+=1;forms[(n,tt)].append((i,piv))
            if len(block)==2:patt['commuting' if classify_pair(block,r)[2]==1 else 'inverting']+=1
            else:patt['cyclic'+str(n)]+=1
        assert all(any(all(abs(v) in block for v in w) for block in blocks) for w in r)
        assert len(family)==len(T) and len(set(family))==len(T)
        assert set.union(*group_labels)==set(L) and sum(map(len,group_labels))==len(L)
    assert len(presentations)==11
    assert hist=={(6,10,15,10):80,(6,8,12,10):56,(5,4,5,4):48,(7,12,21,20):2,(7,12,21,19):1}
    assert patt=={'commuting':68,'inverting':48,'cyclic5':48,'cyclic6':20,'cyclic7':3}
    assert len(forms)==5
    print('piece stats:',hist,'types:',patt,'literal matrices:',len(forms),'reduced presentations:',len(presentations))
    for (n,tt),cases in sorted(forms.items()):print(n,len(tt),len(cases),cases[0][0], 'rank',len(cases[0][1]),'tets',tt)
    return forms

def main():
    branch=census();stats=Counter();data=[];n=0
    for T in branch:
        a,raw=local_patterns(T);stats.update(a);data.extend(raw);n+=bool(raw)
    assert stats=={'nodes':1303,'inverse':492,'patterns':139} and n==5
    print('closed branched links:',len(branch),'patterns:',stats,'admissible link types:',n)
    check(data)
    print('PASS: every branched regular core is torsion-free; arbitrary group order.')

if __name__=='__main__':
    main()
