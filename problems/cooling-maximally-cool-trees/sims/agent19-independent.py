"""Independent exact enumeration of cooling tree predicates and caterpillar counts."""
from itertools import product, combinations
from functools import lru_cache
from collections import Counter
from math import comb
import networkx as nx

def shape(T,u,p):return tuple(sorted(shape(T,w,u) for w in T[u] if w!=p))

@lru_cache(None)
def profiles(S):
    """Exhaust all edge increments (no local label-family DP)."""
    parents=[-1]
    def walk(s,i):
        for c in s:
            j=len(parents);parents.append(i);walk(c,j)
    walk(S,0);n=len(parents)
    out=set()
    for increments in product((-1,0,1),repeat=n):
        labels=[0]*n
        for i,p in enumerate(parents):labels[i]=increments[i]+(labels[p] if p>=0 else 0)
        minima=[True]*n
        for i,p in enumerate(parents):
            b=labels[p] if p>=0 else 0
            if b<labels[i]:minima[i]=False
            if p>=0 and labels[i]<b:minima[p]=False
        ts=tuple(sorted(labels[i] for i,m in enumerate(minima) if m))
        if len(set(ts))==len(ts):out.add(ts)
    return out

def branch_list(T,P):
    on=set(P)
    return [(j,shape(T,w,v)) for j,v in enumerate(P) for w in T[v] if w not in on]

def height(S):return 1+max(map(height,S),default=0)
def size(S):return 1+sum(map(size,S))
def absolute(S,j,d):
    return {sum(1<<(j+x-1) for x in p) for p in profiles(S) if all(1<=j+x<d for x in p)}

def cover(T,P):
    d=len(P)-1;fam={0};bs=branch_list(T,P)
    for j,S in bs:
        opts=absolute(S,j,d)
        fam={a|b for a in fam for b in opts if not a&b}
    return (1<<(d-1))-1 in fam

def center_cover(T,D,d):
    """Independent center DP with absolute masks, no moving window/expiration."""
    if d==0:return True
    s,w=next((i,j)for i in T for j in T if D[i][j]==d)
    P=nx.shortest_path(T,s,w);r=d//2
    center=P[r:r+1+(d%2)]
    full=(1<<(d-1))-1
    def merge(A,B):return {a|b for a in A for b in B if not a&b}
    @lru_cache(None)
    def half(u,p,depth,side):
        j=r-depth if side==0 else d-r+depth
        if depth==r:return {0} if len(T[u])==1 else set()
        states=[{0},set()]
        for v in T[u]:
            if v==p:continue
            b=absolute(shape(T,v,u),j,d)
            c=half(v,u,depth+1,side)
            states=[merge(states[0],b),merge(states[1],b)|merge(states[0],c)]
        return states[1]
    if d%2:
        return any(full in merge(half(a,b,0,0),half(b,a,0,1)) for a,b in (center,center[::-1]))
    u=center[0];states=[{0},set(),set(),set()]
    for v in T[u]:
        b=absolute(shape(T,v,u),r,d);l=half(v,u,1,0);rset=half(v,u,1,1)
        nxt=[merge(x,b)for x in states]
        for f in range(4):
            if not f&1:nxt[f|1]|=merge(states[f],l)
            if not f&2:nxt[f|2]|=merge(states[f],rset)
        states=nxt
    return full in states[3]

def excess_one_path(T,P):
    """Closed test for N=2d+1, noncaterpillar, fixed oriented diameter."""
    d=len(P)-1;m=d-1;bs=branch_list(T,P);a=[0]*m;exception=[]
    for j,S in bs:
        if S==():a[j-1]+=1
        else:exception.append((j,S))
    if not exception:return hall(a)
    if len(exception)!=1:return False
    j,S=exception[0];k=size(S)
    if S not in (((),), ((),()), (((),),)):return False
    for E in combinations(range(max(1,j-2),min(m,j+1)+1),k-1):
        if len(E)==2 and E[1]!=E[0]+1:continue
        r=0
        for i in range(1,m+1):
            e=int(i in E);r+=1-e-a[i-1]
            if not 0<=r<=1-e:break
        else:
            if not r:return True
    return False

def time_transversal(T,D,P):
    """Time-oriented CSP, recursively choose minimum candidate slot and propagate conflicts."""
    d=len(P)-1;s,w=P[0],P[-1]
    choices=tuple(sum(1<<u for u in T if D[s][u]>t and D[w][u]>=d-t) for t in range(1,d))
    compat={(t,u,q):sum(1<<v for v in T if D[u][v]>abs(t-q)) for t in range(d-1) for q in range(d-1) if t!=q for u in T if choices[t]>>u&1}
    def solve(left):
        todo=[i for i,x in enumerate(left) if x>=0]
        if not todo:return True
        t=min(todo,key=lambda i:left[i].bit_count());a=left[t]
        while a:
            bit=a&-a;a-=bit;u=bit.bit_length()-1
            new=list(left);new[t]=-1
            for q in todo:
                if q!=t:
                    new[q]&=compat[t,u,q]
                    if not new[q]:break
            else:
                if solve(new):return True
        return False
    return solve(list(choices))

def direct_rounds(T):
    """Forward layer-by-layer cooled-mask simulation, no memoized recurrence."""
    n=len(T);full=(1<<n)-1
    nb=[(1<<i)|sum(1<<j for j in T[i])for i in range(n)]
    prop=[0]*(1<<n)
    for m in range(1,1<<n):
        b=m&-m;prop[m]=prop[m-b]|nb[b.bit_length()-1]
    states={0};rounds=0
    while states:
        nxt=set()
        for m in states:
            if m==full:continue
            p=prop[m];a=full^p
            if not a:nxt.add(full)
            while a:
                b=a&-a;a-=b;nxt.add(p|b)
        if not nxt:return rounds
        rounds+=1;states=nxt

def h_tripod(T,D):
    ans=0
    for v in T:
        H=[]
        for u in T[v]:
            H.append(max(D[v][w] for w in T if D[u][w]==D[v][w]-1))
        if len(H)>=3:ans=max(ans,sorted(H)[-3])
    return ans

def hall(a):
    m=len(a);return all(sum(a[i:min(j+2,m)])>=j-i+1 for i in range(m) for j in range(i,m))
def F(m,s):
    if s<0:return 0
    if not m:return int(s==0)
    return sum(comb(m-1,j)*comb(s+j,j) for j in range(m))
def B(m,s):return int(s==0) if s<=0 else F(m,s-1)
def P(m,s):
    if m%2:return B((m+1)//2,(s+1)//2)
    return 0 if s%2 else B(m//2,s//2)
def C(m,s):return F(m,s)-(B(m,s)-P(m,s))//2

def words(m,n):
    if m==1:yield(n,);return
    for a in range(n+1):
        for tail in words(m-1,n-a):yield(a,)+tail

def formula_check():
    for m in range(1,9):
        for s in range(6):
            valid={a for a in words(m,m+s) if hall(a)}
            both={a for a in valid if a[::-1] in valid};pal={a for a in valid if a[::-1]==a}
            assert (len(valid),len(both),len(pal))==(F(m,s),B(m,s),P(m,s)),(m,s,len(valid),len(both),len(pal),F(m,s),B(m,s),P(m,s))
            assert len({min(a,a[::-1]) for a in valid})==C(m,s)
    print('caterpillar coefficient formulas pass m<=8,s<=5',flush=True)

def main(maxn=14):
    total=good=paths=height1=path_branches=0;cater=Counter();s1=Counter();ns=Counter()
    for n in range(1,maxn+1):
        trees=[nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)
        for T in trees:
            D=[[0]*n for _ in range(n)]
            for i,di in nx.all_pairs_shortest_path_length(T):
                for j,v in di.items():D[i][j]=v
            d=max(map(max,D));h0=h_tripod(T,D);hs=set();any_good=(n==1);cat=False
            for s in T:
                for w in T:
                    if D[s][w]!=d or s==w:continue
                    P0=nx.shortest_path(T,s,w);bs=branch_list(T,P0);h=max((height(S) for _,S in bs),default=0);hs.add(h)
                    assert h==h0,(T.edges(),P0,h,h0)
                    a=cover(T,P0);b=time_transversal(T,D,P0);assert a==b,(T.edges(),P0,a,b)
                    if n==2*d+1:assert a==excess_one_path(T,P0),(T.edges(),P0,a)
                    any_good|=a;paths+=1
                    if h<=1:
                        cat=True;height1+=1;on=set(P0)
                        leaf=[sum(v not in on for v in T[u])for u in P0[1:-1]]
                        assert a==hall(leaf)
                    for j,S in bs:
                        if height(S)==size(S):
                            h1=height(S);opts=absolute(S,j,d);want={0}
                            ts=range(max(1,j-h1),min(d-1,j+h1-1)+1)
                            for k in range(1,min(h1,len(ts))+1):
                                for V in combinations(ts,k):
                                    a0,b0=V[0],V[-1];delta=lambda t:max(j-t,t-j+1)
                                    if min(delta(a0),delta(b0))+(b0-a0)+k-1<=h1:want.add(sum(1<<(t-1)for t in V))
                            assert want==opts;path_branches+=1
            assert any_good==center_cover(T,D,d),(T.edges(),d,any_good)
            assert any_good==(direct_rounds(T)==d+1),(n,T.edges(),d,any_good)
            if any_good:
                good+=1;assert n>=2*d and h0<=min(2*(n-2*d)+1,d//2)
                ns[n,d]=max(ns[n,d],h0)
                if cat and d>=2:cater[d-1,n-2*d]+=1
                if n==2*d+1 and d>=2:s1[d,h0]+=1
            total+=1
        print(n,total,good,paths,height1,path_branches,'shape cache',profiles.cache_info(),flush=True)
    for m in range(1,maxn//2):
        for s in range(maxn-2*m-1):assert cater[m,s]==C(m,s),(m,s,cater[m,s],C(m,s))
    for (n,d),h in ns.items():
        if d>=2:assert h==min(2*(n-2*d)+1,d//2),(n,d,h)
    print('excess 1 by diameter and height',sorted(s1.items()),flush=True)
    print('PASS',flush=True)

if __name__=='__main__':
    import sys
    if len(sys.argv)>1 and sys.argv[1]=='formula':formula_check()
    else:main(int(sys.argv[1])if len(sys.argv)>1 else 14)
