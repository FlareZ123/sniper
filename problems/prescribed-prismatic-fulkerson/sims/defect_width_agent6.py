"""Exact bounded-relative-parity prism solver (Agent 6).
Any odd cyclic label orders. A homogeneous alternating cycle gives a cover;
otherwise orient the two nonwrap paths, topologically order digon components,
and run exact 5-color boundary DP. See manuscript for width proof.
"""
from collections import defaultdict, Counter
from itertools import combinations, product
from near_parity_agent6 import signs, graph, cycle_support, split_support, check
import argparse, random, time

FULL=31
PAIRS=tuple((1<<a)|(1<<b) for a,b in combinations(range(5),2))

def make_edges(R,B):
    n=len(R);E=[];incident={x:[[],[]] for x in R}
    for c,C in enumerate((R,B)):
        for i,x in enumerate(C):
            y=C[(i+1)%n];j=len(E);E.append((x,y,c,i==n-1));incident[x][c].append(j);incident[y][c].append(j)
    return E,incident

def layout(R,B):
    n=len(R);sr,sb=signs(R),signs(B)
    P={x for x in R if sr[x]==sb[x]};Q=set(R)-P
    eps=1 if len(P)>=len(Q) else -1;G=P if eps==1 else Q;d=n-len(G)
    W=cycle_support(graph(R,B,eps))
    if W is not None:return None,split_support(R,B,W),d,None
    E,incident=make_edges(R,B);out={x:set() for x in R};directed=[]
    for x,y,c,wrap in E:
        if wrap:continue
        orient=sr[x]==1 if c==0 else eps*sb[x]==-1
        if not orient:x,y=y,x
        directed.append((x,y));out[x].add(y)
    parent={x:x for x in R}
    def root(x):
        while parent[x]!=x:
            parent[x]=parent[parent[x]];x=parent[x]
        return x
    def join(x,y):parent[root(x)]=root(y)
    for x in R:
        for y in out[x]:
            if x in out[y]:join(x,y)
    groups=defaultdict(list)
    for x in R:groups[root(x)].append(x)
    for A in groups.values():assert len(A)<=3
    dag={x:set() for x in groups};indeg={x:0 for x in groups}
    for x,y in directed:
        u,v=root(x),root(y)
        if u!=v and v not in dag[u]:dag[u].add(v);indeg[v]+=1
    avail={x for x in groups if indeg[x]==0};order=[];seen=set()
    while avail:
        def delta(u):
            A=set(groups[u]);return sum((x in A)^(y in A) for x,y,_,_ in E if x not in seen and y not in seen)-sum((x in A and y in seen) or (y in A and x in seen) for x,y,_,_ in E)
        u=min(avail,key=lambda x:(delta(x),x));avail.remove(u)
        A=groups[u]
        if len(A)>1:
            H={x:[y for y in out[x] if y in A] for x in A};start=next(x for x in A if len(H[x])==1);L=[start]
            while len(L)<len(A):L.append(next(y for y in H[L[-1]] if y not in L))
            A=L
        order+=A;seen.update(A)
        for v in dag[u]:
            indeg[v]-=1
            if not indeg[v]:avail.add(v)
    assert len(order)==n
    balance=Counter()
    for x,y in directed:balance[x]+=1;balance[y]-=1
    K=sum(max(0,balance[x]) for x in R);assert K<=2*d+2
    seen=set();width=0;directed_width=0
    for x in order:
        seen.add(x);width=max(width,sum((u in seen)^(v in seen) for u,v,_,_ in E))
        directed_width=max(directed_width,sum((u in seen)^(v in seen) for u,v in directed))
    assert width<=2*d+4 and directed_width<=K+2
    if max(map(len,groups.values()))==1:assert width<=2*d+2 and directed_width<=K
    return order,None,d,width

def canonical(state):
    sig=[0]*5
    for i,m in enumerate(state):
        for c in range(5):
            if m>>c&1:sig[c]|=1<<i
    return tuple(sorted(sig))

def assignments(known,e1,e2,c):
    target=FULL^(1<<c);a=known.get(e1);b=known.get(e2)
    if a is not None and b is not None:
        if a&b==0 and a|b==target:yield (a,b)
    elif a is not None:
        if a&target==a:yield (a,target^a)
    elif b is not None:
        if b&target==b:yield (target^b,b)
    else:
        for a in PAIRS:
            if a&target==a:yield (a,target^a)

def boundary_dp(R,B,order,maxstates=None):
    E,incident=make_edges(R,B);seen=set();front=();states={(): ((),None,None)};hist=[];counts=[]
    for x in order:
        newseen=seen|{x};newfront=tuple(i for i,(u,v,c,w) in enumerate(E) if (u in newseen)^(v in newseen));nextstates={}
        er,eb=incident[x];both=er+eb
        for key,(old,_,_) in states.items():
            known=dict(zip(front,old));persist={i:known[i] for i in newfront if i in known}
            for c in range(5):
                for rr,bb in product(assignments(known,*er,c),assignments(known,*eb,c)):
                    dd=dict(zip(both,rr+bb));ss=tuple(persist[i] if i in persist else dd[i] for i in newfront);kk=canonical(ss)
                    if kk not in nextstates:nextstates[kk]=(ss,key,c)
        hist.append(nextstates);counts.append(len(nextstates));states=nextstates;seen=newseen;front=newfront
        if not states:return None,counts
        if maxstates is not None and len(states)>maxstates:raise RuntimeError(('state cap',x,len(states)))
    assert not front
    key=next(iter(states));ans=[set() for _ in range(5)]
    for x,H in zip(reversed(order),reversed(hist)):
        _,key,c=H[key];ans[c].add(x)
    assert key==()
    check(R,B,ans);return ans,counts

def boundary_search(R,B,order,maxstates=None):
    """Same exact DP via depth-first search of canonical boundary states."""
    import sys
    sys.setrecursionlimit(max(sys.getrecursionlimit(),len(order)+100))
    E,incident=make_edges(R,B);fronts=[()];seen=set()
    for x in order:
        seen.add(x);fronts.append(tuple(i for i,(u,v,c,w) in enumerate(E) if (u in seen)^(v in seen)))
    bad=[set() for _ in order];counts=[0]*len(order);ans=[set() for _ in range(5)]
    def dfs(j,state):
        if j==len(order):return True
        key=canonical(state)
        if key in bad[j]:return False
        counts[j]+=1
        if maxstates is not None and counts[j]>maxstates:raise RuntimeError(('state cap',j,counts[j]))
        x=order[j];known=dict(zip(fronts[j],state));F=fronts[j+1];persist={i:known[i] for i in F if i in known};er,eb=incident[x];both=er+eb
        local=set()
        for c in range(5):
            for rr,bb in product(assignments(known,*er,c),assignments(known,*eb,c)):
                dd=dict(zip(both,rr+bb));ss=tuple(persist[i] if i in persist else dd[i] for i in F);kk=canonical(ss)
                if kk in local:continue
                local.add(kk)
                if dfs(j+1,ss):ans[c].add(x);return True
        bad[j].add(key);return False
    if not dfs(0,()):return None,counts
    check(R,B,ans);return ans,counts

def solve(R,B,maxstates=None,search=True):
    order,cover,d,w=layout(R,B)
    if cover is not None:return cover,(d,0,[])
    ans,counts=(boundary_search if search else boundary_dp)(R,B,order,maxstates)
    return ans,(d,w,counts)

HARD=[10,5,12,15,13,7,11,9,0,6,2,4,8,3,16,1,14]
CASES={15:[0,7,4,9,6,8,13,10,12,2,14,3,1,5,11],17:HARD,19:[0,14,18,12,10,17,9,6,11,3,8,4,1,5,15,2,13,7,16],21:[0,14,12,15,5,10,3,8,2,6,4,17,13,9,7,19,11,20,18,1,16],25:[0,20,12,14,10,8,13,16,9,18,24,17,1,7,5,3,19,2,23,4,22,11,6,15,21]}

def best_cuts(R,B):
    best=len(R)+1;out=None
    for i in range(len(R)):
        C=R[i:]+R[:i];sr=signs(C)
        for j in range(len(B)):
            D=B[j:]+B[:j];sb=signs(D);q=sum(sr[x]!=sb[x] for x in R);d=min(q,len(R)-q)
            if d<best:best=d;out=(C,D)
    return out

def test():
    rng=random.Random(60601234);cnt=0;dp=0;maxw=0;maxstates=0
    for n in (5,7,9):
        R=list(range(n))
        for _ in range(100):
            B=R[:];rng.shuffle(B);A,(d,w,S)=solve(R,B)
            assert A is not None;cnt+=1;dp+=bool(w);maxw=max(maxw,w);maxstates=max(maxstates,max(S,default=0))
    print('random',cnt,'DP',dp,'maxwidth',maxw,'maxstates',maxstates,flush=True)
    for n,B in CASES.items():
        C,D=best_cuts(list(range(n)),B);t=time.time();A,(d,w,S)=solve(C,D,maxstates=1000000);assert A is not None
        print('adversarial',n,'defect',d,'width',w,'maxstates',max(S,default=0),'sec',round(time.time()-t,3),'cover',sorted(map(sorted,A)),flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--test',action='store_true');args=ap.parse_args()
    if args.test:test()
