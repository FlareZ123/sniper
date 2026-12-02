"""Exact certificates for the 140-vertex four-port cubic extreme gadget.
Weights are 4*x. Defects w(A,B) are stored in eighth units, 8*w.
Uses only the Python standard library. See cubic-quarter-extreme-agent17.md.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import combinations

RH=[(0,1),(1,2),(2,3),(1,3),(1,4),(4,5),(5,6),(6,7),(7,8),(8,9),(9,10),(0,10)]
RU=[(2,6),(3,10),(5,9),(0,7),(4,8)]
Aold=[v for v in range(11) if v!=1]; AM={v:i for i,v in enumerate(Aold)}
BP=[0,2,3,4]; AP=[AM[v] for v in [0,2,4,3]]
AE=[(AM[u],AM[v],2) for u,v in RH if 1 not in (u,v)]+[(AM[u],AM[v],4) for u,v in RU]
ROOTBLOCKS=[0,2,4,6]; SECBLOCKS=[1,3,5,7,8]

# Contracted 15-vertex block with outside root 15.
DE=[(i,i+1,3) for i in range(4)]+[(15,0,3),(15,4,3),(15,1,2)]
DE += [(b,5+a,2) for b,a in zip(BP,AP)]+[(5+u,5+v,w) for u,v,w in AE]

N=141; ROOT=140; FULL=(1<<N)-1
E=[(i,(i+1)%45,3) for i in range(45)]+[(45+i,45+(i+1)%5,3) for i in range(5)]
for i in range(9):
    E += [(5*i+b,50+10*i+a,2) for b,a in zip(BP,AP)]
    E += [(50+10*i+u,50+10*i+v,w) for u,v,w in AE]
E += [(5*i+1,ROOT,2) for i in ROOTBLOCKS]
E += [(5*i+1,45+j,2) for j,i in enumerate(SECBLOCKS)]
Asets=[1023<<(50+10*i) for i in range(9)]
Dsets=[Asets[i]|(31<<(5*i)) for i in range(9)]
Aintedges=[[j for j,(u,v,w) in enumerate(E) if A>>u&1 and A>>v&1] for A in Asets]
SPECIAL=((1<<len(E))-1)^sum(1<<j for js in Aintedges for j in js)

def check_degrees(n,edges,root,degree):
    assert len({tuple(sorted((u,v))) for u,v,w in edges})==len(edges)
    for i in range(n):
        inc=[w for u,v,w in edges if i in (u,v)]
        assert sum(inc)==8 and len(inc)==(degree if i==root else 3)

def all_dominos(cuts,masks):
    near=list(cuts);D=[[],[],[]]
    for i,a in enumerate(near):
        for b in near[i+1:]:
            if a&b or (a|b) not in cuts:continue
            t=a|b;w=cuts[a]+cuts[b]+cuts[t]-24
            if w<=4:
                assert w>=0 and w%2==0
                D[w//2].append((a,b,t,masks[a]&masks[b]))
    return D

def cutmask(s,edges):return sum(1<<i for i,(u,v,w) in enumerate(edges) if (s>>u^s>>v)&1)
def cutval(s,edges):return sum(w for u,v,w in edges if (s>>u^s>>v)&1)

def check_block():
    n=16;root=15;full=(1<<n)-1
    check_degrees(n,DE,root,3)
    cuts=[cutval(s,DE) for s in range(full+1)]
    assert min(cuts[1:full])==8
    C={s:cuts[s] for s in range(1,full) if cuts[s]<=12}
    M={s:cutmask(s,DE) for s in range(full+1)}
    D=all_dominos(C,M);tested=0
    for H in range(1,1<<root):
        # For t>=3 and budget<=1/2, t-1/2 <= delta(H) <= t+1/2.
        if not 10<=cuts[H]<=4*(n//2)+2:continue
        cands=[(t,s,2*j) for j,ds in enumerate(D) for a,b,t,s in ds if H&t in (a,b)]
        if len(cands)<3:continue
        byedge=[[] for _ in DE]
        for t,s,w in cands:
            for i in range(len(DE)):
                if s>>i&1:byedge[i].append((t,s,w))
        @lru_cache(None)
        def dfs(left,used,budget,count):
            if not left:return count>=3 and count%2==1
            e=left&-left;i=e.bit_length()-1
            if 2*DE[i][2]<=budget and dfs(left^e,used,budget-2*DE[i][2],count):return True
            return any(not t&used and s&left==s and w<=budget and dfs(left^s,used|t,budget-w,count+1) for t,s,w in byedge[i])
        assert not dfs(M[H],0,4,0),H
        tested+=1
    print('block: near shores',len(C),'tight',sum(c==8 for c in C.values()),'dominoes',sum(map(len,D)),'handles',tested,'PASS',flush=True)

def cyc_states(n):
    for k in (0,2,4):
        for cuts in combinations(range(n),k):
            c=set(cuts)
            for init in (0,1):
                b=init;S=b
                for i in range(n-1):
                    if i in c:b^=1
                    S|=b<<(i+1)
                yield S,3*k

def near_shores():
    ACtab=[[[] for _ in range(13)] for _ in range(16)]
    for p in range(16):
        for s in range(1024):
            c=cutval(s,AE)+2*sum((s>>v^p>>j)&1 for j,v in enumerate(AP))
            if c<=12:ACtab[p][c].append(s)
    states2=list(cyc_states(5));out={}
    for P,c1 in cyc_states(45):
        for S,c2 in states2:
            if c1+c2>12:continue
            cost=c1+c2+2*sum(P>>(5*i+1)&1 for i in ROOTBLOCKS)+2*sum((P>>(5*i+1)^S>>j)&1 for j,i in enumerate(SECBLOCKS))
            if cost>12:continue
            ps=[sum((P>>(5*i+b)&1)<<j for j,b in enumerate(BP)) for i in range(9)]
            mins=[next((j for j,x in enumerate(ACtab[p]) if x),13) for p in ps]
            if cost+sum(mins)>12:continue
            suf=[0]*10
            for i in reversed(range(9)):suf[i]=suf[i+1]+mins[i]
            def dfs(i,mask,cost):
                if i==9:
                    if mask:out[mask]=cost;out[FULL^mask]=cost
                    return
                for c in range(mins[i],13-cost-suf[i+1]):
                    for a in ACtab[ps[i]][c]:dfs(i+1,mask|(a<<(50+10*i)),cost+c)
            dfs(0,P|(S<<45),cost)
    assert all(c==cutval(s,E) for s,c in out.items())
    return out

def covering(cross,cands):
    @lru_cache(None)
    def rec(left,used):
        if not left:return frozenset([0])
        e=left&-left;out=set()
        for t,s in cands:
            if s&e and s&left==s and not t&used:
                out.update(1+k for k in rec(left^s,used|t))
        return frozenset(out)
    return rec(cross,0)

def check_K(C,D):
    adj=defaultdict(list)
    for i,(u,v,w) in enumerate(E):
        if SPECIAL>>i&1:adj[u].append((v,i));adj[v].append((u,i))
    order=[ROOT];path={ROOT:0};treeedges=0
    for u in order:
        for v,i in adj[u]:
            if v not in path:
                order.append(v);path[v]=path[u]^(1<<i);treeedges|=1<<i
    assert len(order)==50+1+4*9
    specverts=sum(1<<v for v in order)
    cycles=[path[u]^path[v]^(1<<i) for i,(u,v,w) in enumerate(E) if SPECIAL>>i&1 and not treeedges>>i&1]
    def synd(s):return sum(((s&c).bit_count()%2)<<j for j,c in enumerate(cycles))
    @lru_cache(None)
    def coloring(s):
        assert synd(s)==0
        return sum(((path[v]&s).bit_count()%2)<<v for v in order)
    def local_D(i):
        shift=50+10*i
        return {(min(a,b)>>shift,max(a,b)>>shift,t>>shift,sum((s>>j&1)<<k for k,j in enumerate(Aintedges[i]))) for a,b,t,s in D[0] if not t&~Asets[i]}
    local=local_D(0);assert len(local)==6 and all(local_D(i)==local for i in range(9))
    localcuts=[cutmask(s,AE) for s in range(1024)]
    portmask=sum(1<<v for v in AP)
    @lru_cache(None)
    def localcovers(fixed,col,used,required):
        out=set()
        for H in range(1024):
            if H&fixed!=col or required&~localcuts[H]:continue
            cands=[(t,s) for a,b,t,s in local if not t&used and H&t in (a,b)]
            out.update(covering(localcuts[H]^required,cands))
        return out
    assert localcovers(portmask,0,0,0)=={0} and localcovers(portmask,portmask,0,0)=={0}
    @lru_cache(None)
    def counts(spec,forced0,forced1,used,required):
        col=coloring(spec)
        if forced0&col or forced1&(specverts^col):return frozenset()
        vals={0}
        for i in range(9):
            shift=50+10*i
            f0=(forced0&Asets[i])>>shift;f1=(forced1&Asets[i])>>shift
            pcol=(col&Asets[i])>>shift
            fixed=f0|f1|portmask;bits=f1|pcol
            um=(used&Asets[i])>>shift
            req=sum((required>>j&1)<<k for k,j in enumerate(Aintedges[i]))
            v=localcovers(fixed,bits,um,req)
            if not v:return frozenset()
            vals={a+b for a in vals for b in v}
        return frozenset(vals)
    tested=Counter()
    def test(excs,res=0):
        used=0;req=res
        for a,b,t,s in excs:
            if used&t or req&s:return
            used|=t;req|=s
        spec=req&SPECIAL
        if synd(spec):return
        tested[(len(excs),bool(res))]+=1
        for ori in range(1<<len(excs)):
            z=o=0
            for i,(a,b,t,s) in enumerate(excs):
                if ori>>i&1:a,b=b,a
                z|=a;o|=b
            vals=counts(spec,z,o,used,req)
            assert all(k+len(excs)<3 or (k+len(excs))%2==0 for k in vals),(excs,res,ori,vals)
    test([])
    for i,(u,v,w) in enumerate(E):
        if w==2:test([],1<<i)
    for d in D[2]:test([d])
    groups=defaultdict(list)
    for d in D[1]:groups[synd(d[3]&SPECIAL)].append(d)
    for ds in groups.values():
        for a,b in combinations(ds,2):test([a,b])
    print('large gadget: exceptional families',dict(tested),'PASS',flush=True)

if __name__=='__main__':
    check_degrees(N,E,ROOT,4);check_block()
    C=near_shores();assert min(C.values())==8
    D=all_dominos(C,{s:cutmask(s,E) for s in C})
    assert Counter(C.values())=={8:444,10:264,12:1680}
    assert list(map(len,D))==[162,447,1917]
    # Partition into nine D_i, five secondary singletons, and root.
    assert all(any(not s&~d or not (FULL^s)&~d for d in Dsets) or min(s.bit_count(),(FULL^s).bit_count())==1 for s,c in C.items() if c==8)
    # All small tight dominoes are local to A; all other tight teeth have complement inside one D_i.
    assert all(any(not t&~a for a in Asets) or any(not (FULL^t)&~d for d in Dsets) for a,b,t,s in D[0])
    print('large gadget: near shores',dict(Counter(C.values())),'dominoes',list(map(len,D)),'PASS',flush=True)
    check_K(C,D)
