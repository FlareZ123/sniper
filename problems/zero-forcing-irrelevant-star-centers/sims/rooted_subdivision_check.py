"""Rooted variable-subdivision D test and polynomial universal-root test."""
from collections import Counter,deque
from itertools import combinations,product
from random import Random
from path_state_check import neighbors,add_paths,brute,connected,relevance

def delete_vertex(N,v):
    p=[i for i in range(len(N)) if i!=v];ix={i:j for j,i in enumerate(p)}
    return [sum(1<<ix[j] for j in p if N[i]>>j&1) for i in p],ix

def D_direct(h,P,u):
    N,_=add_paths([0]*h,P);ports=N[u];N,ix=delete_vertex(N,u)
    Q=sum(1<<ix[i] for i in ix if ports>>i&1)
    return any((F&Q).bit_count()==1 for F in brute(N))

def max_locks(L,a,b,u,v):
    # Inclusion-maximal achievable endpoint locks. L>=4 all chosen ends;
    # L=3 both chosen allows either singleton, L=2 one chosen allows none.
    if L==2:return ((1<<u)|(1<<v),) if a and b else (0,)
    if L==3 and a and b:return (1<<u,1<<v)
    return ((a<<u)|(b<<v),)

def D_profile(h,P,root):
    m=len(P);ports=sum(1<<i for i,(u,v,L) in enumerate(P) if root in (u,v))
    ends=[(1<<u)|(1<<v) for u,v,L in P]
    zero=[];one=[]
    for A in range(1<<m):
        d=[0]*h;allowed=(1<<h)-1
        for i,(u,v,L) in enumerate(P):
            if A>>i&1:d[u]+=1;d[v]+=1
            else:allowed&=~ends[i]
        allowed&=~(1<<root)
        must=sum(1<<u for u in range(h) if u!=root and d[u]==1)
        if must&~allowed:continue
        free=allowed&~must
        x=free
        while 1:
            W=x|must
            if W or A:
                c=(A&ports).bit_count()
                if c==0:zero.append((W,A))
                if c==1:one.append((W,A))
            if not x:break
            x=(x-1)&free
    for W,A in one:
        opts=[max_locks(L,W>>u&1,W>>v&1,u,v) if A>>i&1 else (0,) for i,(u,v,L) in enumerate(P)]
        sub=[(U,B) for U,B in zero if U&W==U and B&A==B]
        for locks in product(*opts):
            if not any(all(not B>>i&1 or locks[i]&U==locks[i] for i in range(m)) for U,B in sub):return True
    return False

def maxflow_paths(N,red,blue):
    n=len(N);s=2*n;t=s+1;C=[{} for _ in range(t+1)]
    def add(a,b,c):C[a][b]=C[a].get(b,0)+c;C[b].setdefault(a,0)
    for i in range(n):
        add(2*i,2*i+1,1)
        if i in red:add(s,2*i,1)
        if i in blue:add(2*i+1,t,1)
        for j in range(n):
            if N[i]>>j&1:add(2*i+1,2*j,n+1)
    flow=0
    while 1:
        q=deque([s]);pred={s:-1}
        while q and t not in pred:
            a=q.popleft()
            for b,c in C[a].items():
                if c>0 and b not in pred:pred[b]=a;q.append(b)
        if t not in pred:return flow
        b=t
        while b!=s:
            a=pred[b];C[a][b]-=1;C[b][a]+=1;b=a
        flow+=1

def D_universal(h,P,u):
    L={tuple(sorted((a,b))):l for a,b,l in P};K=neighbors(h,L)
    assert K[u].bit_count()==h-1
    for v in range(h):
        if v==u:continue
        others=[w for w in range(h) if w not in (u,v)]
        ix={w:i for i,w in enumerate(others)}
        R=neighbors(len(others),[(ix[a],ix[b]) for a,b in L if a in ix and b in ix])
        red={ix[w] for w in others if L.get(tuple(sorted((v,w))))==2}
        blue={ix[w] for w in others if L.get(tuple(sorted((v,w))),0)>=3}
        terminals=red|blue
        seen=set();ok=True
        for a in range(len(R)):
            if a in seen:continue
            stack=[a];S={a};seen.add(a)
            while stack:
                b=stack.pop()
                for c in range(len(R)):
                    if R[b]>>c&1 and c not in S:S.add(c);stack.append(c)
            if len(S&terminals)==1:ok=False;break
        if ok and maxflow_paths(R,red,blue)==len(red):return True
    return False

def side(h,P,u,edge):
    K=neighbors(h,[(a,b) for i,(a,b,L) in enumerate(P) if i!=edge]);S={u};Q=[u]
    while Q:
        a=Q.pop()
        for b in range(h):
            if K[a]>>b&1 and b not in S:S.add(b);Q.append(b)
    ix={a:i for i,a in enumerate(sorted(S))}
    return len(S),[(ix[a],ix[b],L) for i,(a,b,L) in enumerate(P) if i!=edge and a in S and b in S],ix[u]

def main():
    rng=Random(1387382);C=Counter()
    for h in range(2,7):
        E=list(combinations(range(1,h),2))
        for code in range(1<<len(E)):
            if h==6 and rng.random()>.15:continue
            K=[(0,v) for v in range(1,h)]+[e for i,e in enumerate(E) if code>>i&1]
            for _ in range(5):
                P=[(*e,rng.randint(2,5)) for e in K]
                if len(P)>10:continue
                d=D_profile(h,P,0);p=D_universal(h,P,0);assert d==p,(h,P,d,p)
                C['universal_profile']+=1
                if h+sum(L-1 for _,_,L in P)<=14:
                    assert D_direct(h,P,0)==d;C['universal_direct']+=1
                Q=[(a,b,2 if L==2 else 3) for a,b,L in P];assert D_profile(h,Q,0)==d;C['length_category']+=1
    for _ in range(1200):
        h=rng.randint(2,6);K=[e for e in combinations(range(h),2) if rng.random()<.42]
        if not connected(neighbors(h,K)) or len(K)>10:continue
        P=[(*e,rng.randint(2,5)) for e in K];u=rng.randrange(h)
        d=D_profile(h,P,u)
        Q=[(a,b,2 if L==2 else rng.randint(3,8)) for a,b,L in P]
        assert D_profile(h,Q,u)==d,(P,Q,u,d);C['length_category']+=1
        if h+sum(L-1 for _,_,L in P)<=14:
            assert D_direct(h,P,u)==d;C['general_D_direct']+=1
        Q=[(a,b,L if L>=3 or rng.random()<.5 else 3) for a,b,L in P]
        assert not d or D_profile(h,Q,u);C['length_monotonicity']+=1
        if h+sum(L-1 for _,_,L in P)>14:continue
        N,ids=add_paths([0]*h,P);R=relevance(brute(N),len(N));bridges=[i for i in range(len(K)) if not connected(neighbors(h,K[:i]+K[i+1:]))]
        expected=[True]*len(N)
        if len(bridges)==1:
            i=bridges[0];a,b,L=P[i]
            if L==2:
                da=D_profile(*side(h,P,a,i));db=D_profile(*side(h,P,b,i));expected[ids[i][1]]=da or db
        assert tuple(expected)==R,(P,bridges,expected,R);C['full_classification']+=1
    for _ in range(400):
        a=rng.randint(2,4);b=rng.randint(2,4);K0=[e for e in combinations(range(a),2) if rng.random()<.7];K1=[e for e in combinations(range(b),2) if rng.random()<.7]
        if not connected(neighbors(a,K0)) or not connected(neighbors(b,K1)):continue
        P0=[(*e,rng.randint(2,5)) for e in K0];P1=[(*e,rng.randint(2,5)) for e in K1]
        u=rng.randrange(a);w=rng.randrange(a);ix={0:w,**{j:a+j-1 for j in range(1,b)}}
        P=P0+[(ix[x],ix[y],L) for x,y,L in P1]
        assert D_profile(a+b-1,P,u)==(D_profile(a,P0,u) or D_profile(b,P1,0));C['root_gluing']+=1
    print(dict(C))

if __name__=='__main__':main()
