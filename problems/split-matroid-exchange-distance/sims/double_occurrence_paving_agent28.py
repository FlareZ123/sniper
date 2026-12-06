"""Literal constructive verification of multiplicity-two disjoint-long-hyperplane paving diameter.
Python 3 standard library only, fixed seed. Every exchange and endpoint checked.
"""
from collections import Counter, defaultdict, deque
from itertools import combinations
import random

class Flow:
    def __init__(self):
        self.g=defaultdict(dict); self.cap={}
    def add(self,u,v,c):
        assert (u,v) not in self.cap
        self.cap[u,v]=c
        self.g[u][v]=self.g[u].get(v,0)+c
        self.g[v].setdefault(u,0)
    def push(self,path,q=1):
        for u,v in zip(path,path[1:]):
            assert self.g[u][v]>=q
            self.g[u][v]-=q; self.g[v][u]+=q
    def run(self,s,t):
        while True:
            par={s:None}; Q=deque([s])
            while Q and t not in par:
                u=Q.popleft()
                for v,c in self.g[u].items():
                    if c>0 and v not in par: par[v]=u; Q.append(v)
            if t not in par: break
            path=[t]
            while path[-1]!=s: path.append(par[path[-1]])
            path.reverse(); self.push(path,min(self.g[u][v] for u,v in zip(path,path[1:])))
        return sum(self.cap[u,v]-self.g[u][v] for u,v in self.cap if u==s)
    def used(self,u,v): return self.cap.get((u,v),0)-self.g.get(u,{}).get(v,0)

def feasible(S,col,r): return len(S)==r and len({col[a] for a in S})>=2

def plan(X,Y,I,i,col,first=None):
    P,T=X[i],Y[i]; A=P-T; Z=T-P; r=len(P); d=len(A)
    net=Flow(); s=('s',); t=('t',); L=d+1
    cols={col[a] for a in A|Z}; ds=[j for j in I if j!=i]
    for a in sorted(A): net.add(s,('a',a),1)
    for z in sorted(Z): net.add(('z',z),t,1)
    for j in ds:
        cnt=Counter(col[a] for a in X[j]); h=('h',j)
        for c in sorted(cols):
            u=('c',j,c)
            net.add(u,h,r-1-cnt[c]); net.add(h,u,L)
        for a in sorted(A-X[j]): net.add(('a',a),('c',j,col[a]),L)
        for z in sorted(Z&X[j]): net.add(('c',j,col[z]),('z',z),L)
    if first:
        a,z,j=first
        p=[s,('a',a),('c',j,col[a])]
        if col[a]!=col[z]: p += [('h',j),('c',j,col[z])]
        p += [('z',z),t]; net.push(p)
    m=net.run(s,t)
    additions={j:{a for a in A-X[j] if net.used(('a',a),('c',j,col[a]))>0} for j in ds}
    removals={j:{z for z in Z&X[j] if net.used(('c',j,col[z]),('z',z))>0} for j in ds}
    assert sum(map(len,additions.values()))==m==sum(map(len,removals.values()))
    for j in ds:
        assert len(additions[j])==len(removals[j])
        assert feasible((X[j]-removals[j])|additions[j],col,r)
    return m,additions,removals

def cycles(p):
    done=set(); out=[]
    for x in sorted(p):
        if x in done: continue
        C=[]; y=x
        while y not in done: done.add(y); C.append(y); y=p[y]
        assert y==x; out.append(C)
    return out

def solve(X,Y,col,stats,initial_pair=None):
    X=[set(S) for S in X]; Y=[set(S) for S in Y]; k=len(X); r=len(X[0]); swaps=[]
    assert Counter(a for S in X for a in S)==Counter(a for S in Y for a in S)
    assert max(Counter(a for S in X for a in S).values())<=2
    assert all(feasible(S,col,r) for S in X+Y)
    def swap(i,j,a,b):
        assert i!=j and a in X[i]-X[j] and b in X[j]-X[i],(i,j,a,b,X)
        U=(X[i]-{a})|{b}; V=(X[j]-{b})|{a}
        assert feasible(U,col,r) and feasible(V,col,r),(i,j,a,b,U,V)
        X[i],X[j]=U,V; swaps.append((i,j,a,b))
    def fixone(I,i):
        A=X[i]-Y[i]; Z=Y[i]-X[i]
        same=[(a,z) for a in sorted(A) for z in sorted(Z) if col[a]==col[z]]
        a,z=same[0] if same else (min(A),min(Z)); c=col[a]
        j=next(j for j in I if j!=i and z in X[j]); R=X[j]
        if a not in R and feasible((R-{z})|{a},col,r):
            swap(i,j,a,z); stats['direct']+=1; return
        if {col[b] for b in R-{z}}=={c}:
            h=next(h for h in I if h not in (i,j) and sum(col[b]==c for b in X[h])<=r-2)
            H=X[h]; b=a if a in R else next(b for b in R-H if col[b]==c)
            y=next(y for y in H-R if col[y]!=c)
            swap(j,h,b,y); swap(i,j,a,z); stats['buffer_colour']+=1; return
        assert a in R and len({col[b] for b in R-{z}})>=2
        h=next(h for h in I if h not in (i,j) and a not in X[h]); H=X[h]
        b=next(b for b in H-R if feasible((H-{b})|{a},col,r) and feasible((R-{a})|{b},col,r))
        swap(j,h,a,b); swap(i,j,a,z); stats['buffer_duplicate']+=1
    def fixrow(I,i,m,adds,rems):
        P=X[i]; T=Y[i]; A=P-T; Z=T-P; F=P&T; d=len(A); start=len(swaps)
        useda=set().union(*adds.values()); usedz=set().union(*rems.values())
        part=(P-useda)|usedz
        if not feasible(part,col,r):
            assert F and m<d and len({col[a] for a in F})==1
            c=col[next(iter(F))]; stats['partial_adjust']+=1
            one=next(((a,z,j) for z in sorted(Z) if col[z]!=c for a in sorted(A)
                      for j in I if j!=i and z in X[j] and a not in X[j] and feasible((X[j]-{z})|{a},col,r)),None)
            if one:
                mm,adds,rems=plan(X,Y,I,i,col,one); assert mm==m
                stats['partial_augment']+=1
            else:
                a=next(a for a in useda if col[a]!=c); b=next(b for b in A-useda if col[b]==c)
                j=next(j for j in adds if a in adds[j]); assert b not in X[j]
                adds[j].remove(a); adds[j].add(b); assert feasible((X[j]-rems[j])|adds[j],col,r)
                stats['partial_replace']+=1
        pairs=[]
        for j in adds:
            U=set(adds[j]); V=set(rems[j])
            while U:
                pair=next(((a,z) for a in sorted(U) for z in sorted(V) if col[a]==col[z]),None)
                if pair is None: break
                a,z=pair; U.remove(a); V.remove(z); pairs.append((j,a,z))
            pairs.extend((j,a,z) for a,z in zip(sorted(U),sorted(V)))
        assert len(pairs)==m
        while pairs:
            l=next(l for l,(j,a,z) in enumerate(pairs) if feasible((X[i]-{a})|{z},col,r))
            j,a,z=pairs.pop(l); swap(i,j,a,z)
        while X[i]!=T: fixone(I,i)
        assert len(swaps)-start<=2*d-m<=r
        stats['row_fix']+=1
    def equality(I):
        stats['equality']+=1
        assert all(not (X[i]&Y[i]) for i in I)
        source=defaultdict(list); dest=defaultdict(list)
        for i in I:
            for a in sorted(X[i]): source[a].append(i)
            for a in sorted(Y[i]): dest[a].append(i)
        match={(j,a):i for a in source for j,i in zip(source[a],dest[a])}
        C={}; s={}; big={}; t={}; h={}; g={}; types={}
        for j in I:
            cnt=Counter(col[a] for a in X[j]); assert sorted(cnt.values())==[1,r-1]
            C[j]=max(cnt,key=cnt.get); big[j]=sorted(a for a in X[j] if col[a]==C[j]); s[j]=next(a for a in X[j] if col[a]!=C[j]); t[j]=col[s[j]]
            assert all(len(source[a])==1 for a in big[j]); h[j]=match[j,big[j][0]]; assert all(match[j,a]==h[j] for a in big[j]); g[j]=match[j,s[j]]
        assert set(h.values())==set(g.values())==set(I)
        hi={j:i for i,j in h.items()}; gi={j:i for i,j in g.items()}
        for i in I:
            c=t[hi[i]]; assert c==C[gi[i]]
            if c==C[i]: types[i]='G'
            else:
                types[i]='L'; assert c==t[i] and s[i]==s[hi[i]] and C[i]==C[hi[i]]
            assert col[s[gi[i]]]!=C[i] and col[s[gi[i]]]!=C[hi[i]]
        for a,rows in source.items():
            if len(rows)==2:
                u,v=rows; assert s[u]==s[v]==a and C[u]==C[v]
        if len(cycles(h))==1 and not any(len({C[i] for i in K})==1 for K in cycles(g)):
            stats['splice']+=1
            i0=next(i for i in I if types[i]=='L'); c=C[i0]; starts=[i for i in I if C[i]==c and types[i]=='L']
            pathid={}; paths={}
            for i in starts:
                K=[i]; j=g[i]
                while C[j]==c: K.append(j); j=g[j]
                paths[i]=K
                for v in K: assert v not in pathid; pathid[v]=i
            assert set(pathid)=={i for i in I if C[i]==c}
            partner={i:hi[i] for i in starts}; nxt={i:pathid[partner[i]] for i in starts}
            P=[]; j=i0
            while j not in P: P.append(j); j=nxt[j]
            P=P[P.index(j):]
            for i in P:
                j=partner[i]; assert s[i]==s[j] and types[j]=='G'; g[i],g[j]=g[j],g[i]
            assert any(len({C[i] for i in K})==1 for K in cycles(g))
        while True:
            pair=next(((u,v) for K in cycles(g) for u,v in combinations(K,2) if s[u]==s[v]),None)
            if not pair: break
            u,v=pair; g[u],g[v]=g[v],g[u]; stats['split']+=1
        for K in cycles(g):
            assert len(K)>=2 and len({s[i] for i in K})==len(K)
            p=next((i for i in K if C[i] not in {t[j] for j in K}),None)
            if p is not None:
                K=K[K.index(p):]+K[:K.index(p)]
                for l in range(1,len(K)): swap(p,K[l],s[K[l-1]],s[K[l]])
                stats['cheap_singleton_cycle']+=1
            else:
                p=K[0]; j=max(j for j in range(len(K)) if t[K[j]]==C[p]); assert 1<=j<len(K)-1
                b=big[p][0]; swap(p,K[j+1],b,s[K[j+1]])
                for l in range(j+2,len(K)): swap(p,K[l],s[K[l-1]],s[K[l]])
                for l in range(1,j+1): swap(p,K[l],s[K[l-1]],s[K[l]])
                swap(p,K[j+1],s[K[j]],b); stats['costly_singleton_cycle']+=1
        for p in range(r-1):
            for K in cycles(h):
                for l in range(1,len(K)): swap(K[0],K[l],big[K[l-1]][p],big[K[l]][p])
        assert all(X[i]==Y[i] for i in I)
    I=list(range(k))
    while len(I)>1:
        start=len(swaps)
        for i in I:
            d=len(X[i]-Y[i]); f=r-d
            m,adds,rems=plan(X,Y,I,i,col,initial_pair if len(I)==k and i==0 else None)
            if (f==0 and m==d) or (f>0 and m>=d-f):
                fixrow(I,i,m,adds,rems); I.remove(i); break
        else:
            equality(I); assert len(swaps)-start<=r*(len(I)-1); break
    assert X==Y and len(swaps)<=r*(k-1)
    return len(swaps)

def fixture(r):
    C=[0,0,1,1,2,2,0,1,2]; t=[1,1,2,2,0,0,1,2,0]; k=len(C)
    s=[1000,1000,1001,1001,1002,1002,1003,1004,1005]
    col={a:t[i] for i,a in enumerate(s)}; big=[[i*r+j for j in range(r-1)] for i in range(k)]
    for i in range(k): col.update({a:C[i] for a in big[i]})
    X=[set(big[i])|{s[i]} for i in range(k)]; Y=[set() for _ in X]
    g=[5,6,1,7,3,8,0,2,4]
    for i in range(k): Y[(i+1)%k].update(big[i]); Y[g[i]].add(s[i])
    return X,Y,col

def random_case(r,k,rng):
    n=(r*k+1)//2+rng.randrange(1,r*k+1); nc=rng.randrange(2,min(8,n)+1)
    col={a:rng.randrange(nc) for a in range(n)}
    for _ in range(100):
        X=[]; cnt=Counter()
        for i in range(k):
            available=[a for a in col if cnt[a]<2]
            if len(available)<r: break
            for _ in range(100):
                S=set(rng.sample(available,r))
                if feasible(S,col,r): break
            else: break
            X.append(S); cnt.update(S)
        if len(X)==k: break
    else: return None
    Y=[S.copy() for S in X]
    for _ in range(r*k*10):
        i,j=rng.sample(range(k),2)
        if not (Y[i]-Y[j]): continue
        a=rng.choice(sorted(Y[i]-Y[j])); b=rng.choice(sorted(Y[j]-Y[i]));
        U=(Y[i]-{a})|{b}; V=(Y[j]-{b})|{a}
        if feasible(U,col,r) and feasible(V,col,r): Y[i],Y[j]=U,V
    return X,Y,col

if __name__=='__main__':
    rng=random.Random(28612026); stats=Counter(); n=0
    A=([{0,1,2},{0,1,4},{3,5,6}],[{2,3,4},{0,1,5},{0,1,6}],{0:1,1:0,2:0,3:0,4:2,5:1,6:2})
    B=([{0,1,2},{1,3,4},{5,6,7}],[{2,3,4},{0,1,5},{1,6,7}],{0:1,1:0,2:0,3:0,4:2,5:1,6:2,7:2})
    print('partial-replace fixture',solve(*A,stats,initial_pair=(0,3,2)),flush=True)
    print('partial-augment fixture',solve(*B,stats),flush=True)
    assert stats['partial_replace']==1 and stats['partial_augment']==1
    for r in range(3,10):
        L=solve(*fixture(r),stats); print('splice fixture',r,L,'bound',8*r,flush=True)
        assert stats['splice']==r-2
    for r in range(3,9):
        for k in range(2,13):
            for _ in range(60):
                case=random_case(r,k,rng)
                if case is None: continue
                solve(*case,stats); n+=1
    print('random instances',n); print(dict(sorted(stats.items())))
