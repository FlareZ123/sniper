"""Finite diagnostics for the reverse-anchor scoped-component theorem.
No external dependencies. This is a fixed-word transducer test, not the
polynomial unknown-word compiler. The analytic proof establishes that compiler.
"""
from itertools import product
from collections import Counter
from random import Random
from math import prod

COL = range(3)

def graph(h,e):
    n=len(h); g=[set() for _ in h]
    for i in range(n):
        for j in range(i+1,min(e[i]+1,n)):
            if h[i]<h[j]: g[i].add(j); g[j].add(i)
    return g

def components(g,V):
    todo=set(V); out=[]
    while todo:
        v=min(todo); todo.remove(v); C={v}; Q=[v]
        while Q:
            for w in g[Q.pop()]&todo:
                todo.remove(w); Q.append(w); C.add(w)
        out.append(tuple(sorted(C)))
    return out

def bip(g,C):
    z={C[0]:0}; Q=[C[0]]; V=set(C)
    while Q:
        u=Q.pop()
        for v in g[u]&V:
            if v in z:
                if z[v]==z[u]:return None
            else:z[v]=1-z[u];Q.append(v)
    assert len(z)==len(C)
    return z

def palette(a):return tuple(c for c in COL if c!=a)
def third(a,b):assert a!=b;return 3-a-b

def setup(h,e,k):
    g=graph(h,e); A=tuple(sorted(range(k),key=lambda u:-h[u])); R=range(k,len(h))
    S=tuple(v for v in R if g[v]&set(A)); D=components(g,S); owner={v:d for d in D for v in d}
    x={v:min(g[v]&set(A),key=h.__getitem__) for v in S}
    return g,A,S,D,owner,x,components(g,R)

def emit(h,e,k,w,pure):
    """Return output words (events keyed by fixed reverse-anchor index).
    pure is a set of static scoped components to be compressed.
    A word w is indexed by anchor, not height, for convenient brute comparisons.
    """
    g,A,S,D,owner,x,C=setup(h,e,k)
    if not S:return [()]
    runs=[]
    for v in S:
        a=w[x[v]]
        if not runs or runs[-1][0]!=a:runs.append((a,[]))
        runs[-1][1].append(v)
    rid={v:i for i,(_,rr) in enumerate(runs) for v in rr}
    if any(len({rid[v] for v in d})!=1 for d in pure):return []
    if any(bip(g,d) is None for d in pure):return []
    lams=[h[x[rr[0]]] for _,rr in runs]+[float('inf')]
    assert all(a<b for a,b in zip(lams,lams[1:]))
    Y=[[-1]*3 for _ in range(k+1)]
    for t in range(k-1,-1,-1):
        u=A[t];Y[t]=Y[t+1].copy();Y[t][w[u]]=max(Y[t][w[u]],e[u])
    # Previous phases have already emitted their own run's records.
    states=[()]; start=0
    for i in range(len(runs)-1,-1,-1):
        a,rr=runs[i]; P=palette(a); lo,hi=lams[i:i+2]
        end=start
        while end<k and h[A[end]]>=lo:end+=1
        assert all(lo<=h[A[t]]<hi for t in range(start,end))
        high={v for v in rr if h[v]>hi}; low=set(rr)-high
        fixed={}
        # Earlier-run high vertices in actual height block.
        for v in S:
            if rid[v]<i and lo<h[v]<hi:fixed[v]=third(runs[i-1][0],a)
        static={}; dynamic=[]; labels={}; event={}
        # Pure components: either fixed by high vertices, or one low component.
        for d in pure:
            if rid[d[0]]!=i:continue
            z=bip(g,d); assert z is not None
            if set(d)&high:
                c=third(a,runs[i+1][0]); bset={P.index(c)^z[v] for v in d if v in high}
                if len(bset)!=1:return []
                b=bset.pop()
                for v in d:
                    if v in low:fixed[v]=P[b^z[v]]
                labels[d[0]]=('C',a,b)
            else:dynamic.append(d)
        # Uncompressed components: marker is first vertex of D in this run.
        remaining=low-{v for d in pure for v in d}
        for d in components(g,remaining):dynamic.append(d)
        for d in dynamic:
            z=bip(g,d)
            if z is None:return []
            static[d]=z;event[d[0]]=d
        for v in rr:
            d=owner[v]
            if d in pure:continue
            first=int(v==min(u for u in d if rid[u]==i))
            if v in high:labels[v]=('H',a,first,third(a,runs[i+1][0]))
            elif v not in event:labels[v]=('N',a,first)
            else:labels[v]=('L',a,first) # color appended at emission
        # All fixed vertices of actual height block must pass every A edge.
        # Use the same segment and suffix tests as the transducer.
        for v,c in fixed.items():
            assert lo<h[v]<hi
            if any(w[A[t]]==c and A[t] in g[v] for t in range(start,end)):return []
            if Y[end][c]>=v:return []
        positions=sorted(set(labels)|set(event),reverse=True)
        assert len(positions)==len(set(positions))
        def M(t):return max(Y[t][c] for c in P)
        def assigned(d,t):return any(g[v]&set(A[start:t]) for v in d)
        def pin(d,t):
            theta=h[A[t]] if t<k else -float('inf'); z=static[d]
            bits={1^P.index(c)^z[v] for v in d for c in P if h[v]>theta and v<=Y[t][c]}
            if len(bits)>1:return -2
            return next(iter(bits),None)
        def live(t):
            L=[d for d in dynamic if d[0]<=M(t) and assigned(d,t) and pin(d,t) is None]
            assert len(L)<=1,(h,e,k,w,i,t,L)
            return next(iter(L),None)
        def oldbit(d,t,bit):
            p=pin(d,t)
            if p is None:assert live(t)==d;return bit
            return p
        def label(v,b=None):
            if v in event:
                d=event[v]
                if d in pure:return ('C',a,b)
                return labels[v]+(P[b],)
            return labels[v]
        # Start emission: no past neighbor of low component.
        def initial():
            pref=[v for v in positions if v>M(start)]
            ds=[v for v in pref if v in event]
            for bits in product(range(2),repeat=len(ds)):
                bb=dict(zip(ds,bits));yield tuple((v,label(v,bb.get(v))) for v in pref),None
        partial=list(initial())
        # Read stems. For each state, enumerate just the choices on the
        # current microstep for this diagnostic. The theorem processes them
        # serially, never enumerating exponentially many transitions at once.
        for t in range(start,end):
            u=A[t]; newlive=live(t+1);oldlive=live(t)
            if any(assigned(d,t) and d[0]<=M(t) and pin(d,t)==-2 for d in dynamic):return []
            if any(assigned(d,t+1) and d[0]<=M(t+1) and pin(d,t+1)==-2 for d in dynamic):return []
            leaving=[v for v in positions if M(t+1)<v<=M(t)]
            nxt=[]
            for out,old in partial:
                possibilities=[]; ds=[]
                for d in dynamic:
                    if d[0]>M(t):continue
                    # If not assigned and not leaving, nothing to choose until first adjacency.
                    leave=d[0]>M(t+1)
                    if not assigned(d,t+1) and not leave:continue
                    bs=[oldbit(d,t,old)] if assigned(d,t) else [0,1]
                    bs=[b for b in bs if b in (0,1) and not any(u in g[v] and P[b^static[d][v]]==w[u] for v in d)]
                    if not leave and assigned(d,t+1):
                        p=pin(d,t+1)
                        if p is not None:bs=[b for b in bs if b==p]
                    ds.append(d);possibilities.append(bs)
                for bs in product(*possibilities):
                    bb=dict(zip(ds,bs)); em=tuple((v,label(v,bb.get(event.get(v)))) for v in leaving)
                    nxt.append((out+em,bb.get(newlive)))
            partial=nxt
        # End: all low vertices above every remaining stem and all low D assigned.
        assert all(assigned(d,end) for d in dynamic)
        assert live(end) is None
        suffix=[v for v in positions if v<=M(end)]
        local=[]
        for out,bit in partial:
            if any(pin(d,end) not in (0,1) for d in dynamic if d[0]<=M(end)):continue
            em=tuple((v,label(v,pin(event[v],end) if v in event else None)) for v in suffix)
            combined=out+em
            assert [v for v,_ in combined]==positions
            local.append(combined)
        states=[p+s for p in states for s in local]
        start=end
    for s in states:assert [v for v,_ in s]==sorted([v for d in D for v in (d[:1] if d in pure else d)],reverse=True)
    assert len(states)==len(set(states)),('multiplicity',h,e,k,w,pure)
    return states

def decode(g,D,pure,out):
    by=dict(out); colors={}
    for d in D:
        if d in pure:
            kind,a,b=by[d[0]];assert kind=='C';P=palette(a);z=bip(g,d)
            for v in d:colors[v]=P[b^z[v]]
            continue
        groups=[]
        for v in d:
            x=by[v]; kind,a,first=x[:3]
            if first:groups.append([])
            assert groups;groups[-1].append(v)
        for rr in groups:
            a=by[rr[0]][1];P=palette(a)
            assert all(by[v][1]==a for v in rr)
            low=[]
            for v in rr:
                if by[v][0]=='H':colors[v]=by[v][3]
                else:low.append(v)
            for K in components(g,low):
                assert by[K[0]][0]=='L' and all(by[v][0]=='N' for v in K[1:])
                z=bip(g,K);b=P.index(by[K[0]][3])
                for v in K:colors[v]=P[b^z[v]]
    if any(colors[u]==colors[v] for u in colors for v in g[u]&colors.keys()):return None
    return colors

def brute(g,S,w):
    ans=[]
    for a in product(COL,repeat=len(S)):
        c=dict(zip(S,a))
        if any(c[v]==w[u] for v in S for u in g[v] if u<len(w)):continue
        if any(c[u]==c[v] for u in S for v in g[u]&c.keys()):continue
        ans.append(a)
    return Counter(ans)

def check_instance(h,e,k,w,pure):
    g,A,S,D,owner,x,C=setup(h,e,k)
    got=Counter()
    for o in emit(h,e,k,w,pure):
        c=decode(g,D,pure,o)
        if c is not None:got[tuple(c[v] for v in S)]+=1
    rid={};last=None;i=-1
    for v in S:
        a=w[x[v]]
        if a!=last:i+=1;last=a
        rid[v]=i
    want=brute(g,S,w) if all(len({rid[v] for v in d})==1 for d in pure) else Counter()
    assert got==want,(h,e,k,w,pure,got,want)
    return sum(got.values()),len(S),len(D)

def random_trials(seed=553214,N=4500):
    rng=Random(seed);tot=Counter()
    for _ in range(N):
        n=rng.randrange(2,12);k=rng.randrange(1,min(6,n));h=list(range(n));rng.shuffle(h)
        e=[rng.randrange(i,n) for i in range(n)];w=tuple(rng.randrange(3) for _ in range(k))
        g,A,S,D,owner,x,C=setup(h,e,k)
        choices=[set(),set(D),{d for d in D if rng.randrange(2)}]
        for pure in choices:
            z,s,d=check_instance(h,e,k,w,pure);tot['comparisons']+=1;tot['positive']+=bool(z);tot['solutions']+=z
            tot['nonempty']+=bool(s);tot['compressed']+=bool(pure)
    return tot

if __name__=='__main__':print(random_trials())

def matadd(A,B):return tuple(tuple(x+y for x,y in zip(a,b)) for a,b in zip(A,B))
def mul(A,B):return tuple(tuple(sum(x*y for x,y in zip(row,col)) for col in zip(*B)) for row in A)
def scale(A,s):return tuple(tuple(x*s for x in row) for row in A)
I=((1,0),(0,1));ZERO=((0,0),(0,0))
def matprod(xs):
    z=I
    for a in xs:z=mul(z,a)
    return z

def contract(part,M,W):
    N=len(part);loc={c:tuple(i for i,d in enumerate(part) if d==c) for c in set(part)}
    def gap(l,r):
        if l==r:return I
        c=part[l];p=loc[c];assert p[0]==l and p[-1]<r
        gaps=[gap(x+1,y) for x,y in zip(p,p[1:])]
        v=ZERO
        for ss,w in W[c].items():
            v=matadd(v,scale(matprod([M[i][s] if j==0 else mul(gaps[j-1],M[i][s]) for j,(i,s) in enumerate(zip(p,ss))]),w))
        return mul(v,gap(p[-1]+1,r))
    return gap(0,N)

def matrix_trials(seed=553215,N=1400):
    rng=Random(seed);depth=0;maxarity=0
    for _ in range(N):
        n=rng.randrange(1,11);h=list(range(n));rng.shuffle(h);e=[rng.randrange(i,n) for i in range(n)]
        g=graph(h,e);C=components(g,range(n));owner={v:i for i,c in enumerate(C) for v in c}
        S=[v for v in reversed(range(n)) if rng.randrange(3)]
        part=[owner[v] for v in S]
        assert not any(part[a]==part[c] and part[b]==part[d] and part[a]!=part[b] for a in range(len(S)) for b in range(a+1,len(S)) for c in range(b+1,len(S)) for d in range(c+1,len(S)))
        M=[tuple(tuple(tuple(rng.randrange(3) for _ in range(2)) for _ in range(2)) for _ in range(2)) for v in S]
        W={c:{s:rng.randrange(4) for s in product(range(2),repeat=part.count(c))} for c in set(part)}
        maxarity=max(maxarity,max((part.count(c) for c in set(part)),default=0))
        got=contract(part,M,W);want=ZERO
        for s in product(range(2),repeat=len(S)):
            w=prod(W[c][tuple(s[i] for i,d in enumerate(part) if d==c)] for c in W)
            want=matadd(want,scale(matprod(M[i][a] for i,a in enumerate(s)),w))
        assert got==want
    return {'matrix_comparisons':N,'max_factor_arity':maxarity}

def family(m,triangle=False,nested=False):
    if nested:
        A=[f's{i}' for i in range(1,m+1)]+['s0','p'];R=[f'x{i}' for i in range(1,m+1)]+[v for i in reversed(range(1,m+1)) for v in (f'y{i}',f'z{i}')]
        h={'s0':0,'p':4*m+1};end={'s0':f'x{m}','p':'p'}
        for i in range(1,m+1):
            x,y,z,s=[f'{t}{i}' for t in 'xyzs'];d=4*(m-i);h.update({x:d+1,y:d+2,s:d+3,z:d+4});end.update({s:z,x:y,y:z,z:z})
    else:
        A=[v for i in reversed(range(1,m+1)) for v in (f'b{i}',f'a{i}')]+['p'];R=[v for i in range(1,m+1) for v in (f'x{i}',f'y{i}',f'z{i}')]
        h={'p':10*m+10};end={'p':'p'}
        for i in range(1,m+1):
            a,b,x,y,z=[f'{t}{i}' for t in 'abxyz'];h.update({a:4*i,b:4*i+3,x:4*i+1,y:4*i+2,z:8*m+i});end.update({a:x,b:z,x:z if triangle else y,y:z,z:z})
    V=A+R;ids={v:i for i,v in enumerate(V)}
    return [h[v] for v in V],[ids[end[v]] for v in V],len(A)

def family_count(m,triangle=False,nested=False):
    h,e,k=family(m,triangle,nested);g,A,S,D,owner,x,C=setup(h,e,k)
    assert len(S)==2*m and len(C)==m
    assert all(len(components(g,set(range(len(h)))-{v}))==1 for v in range(len(h)))
    # Fix p=0; prefix has no edge apart from star centered at p.
    count=0
    for ww in product((1,2),repeat=k-1):
        w=ww+(0,);fac=1
        for c in C:
            z=0
            for a in product(COL,repeat=3):
                cc=dict(zip(c,a));z+=not any(cc[v]==w[u] for v in c for u in g[v] if u<k) and not any(cc[v]==cc[u] for v in c for u in g[v]&set(c))
            fac*=z
        count+=fac
    count*=3
    want=(6+5*m)*6**m if nested else (48*4**(m-1)-18*2**(m-1) if triangle else 96*12**(m-1)-30*6**(m-1))
    assert count==want,(m,triangle,nested,count,want)
    return count

if __name__=='__main__':
    print(matrix_trials())
    for t,b in ((False,False),(True,False),(False,True)):
        print('family',t,b,[family_count(m,t,b) for m in range(1,6)])
