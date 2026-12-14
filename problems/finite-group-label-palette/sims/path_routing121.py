"""Mixed even-root defect paths: Euler suppression and parity repair.
All graph edges indexed, parallel edges allowed outside genuine root graph.
Input roots 0..n-1, all degrees even, p feasible global parity; genuine
root graph simple; c is already repaired middle prescription, B=d//2%2.
The selected path/cycle is a spanning path/cycle of each middle-one defect
component. The code chooses literal components of max degree <=2 by default.
"""
from collections import Counter, defaultdict
from itertools import combinations
import random


def components(n, edges):
    a = [[] for _ in range(n)]
    for i, (u, v) in enumerate(edges):
        a[u].append((v, i)); a[v].append((u, i))
    idx = [-1]*n; cs = []
    for u in range(n):
        if idx[u] >= 0: continue
        idx[u] = len(cs); q = [u]
        for v in q:
            for w, _ in a[v]:
                if idx[w] < 0: idx[w] = idx[u]; q.append(w)
        cs.append(q)
    return idx, cs, a


def prepare(n, E, p, c, selected=None):
    N = len(p); d = [0]*N
    assert len(c) == n and all(x in (0, 1) for x in p+c)
    J = []
    for i, (u, v) in enumerate(E):
        assert 0 <= u < N and 0 <= v < N and u != v
        d[u] += 1; d[v] += 1
        if u < n and v < n: J.append(i)
    assert all(x%2 == 0 for x in d) and sum(p)%2 == 0
    B = [x//2%2 for x in d[:n]]
    assert all(p[v] == (B[v]^c[v]) for v in range(n))
    defects = [i for i in J if c[E[i][0]] == c[E[i][1]]]
    assert all(B[E[i][0]] != B[E[i][1]] for i in defects)
    D = [i for i in defects if c[E[i][0]] == 1]
    _, cs, _ = components(n, [E[i] for i in D])
    group = [-1]*n; groups=[]
    for g in cs:
        if len(g) < 2: continue
        for v in g: group[v] = len(groups)
        groups.append(g)
    H = D if selected is None else list(selected)
    assert len(set(H)) == len(H) and set(H) <= set(D)
    paths = []
    for k,g in enumerate(groups):
        he = [i for i in H if group[E[i][0]] == k]
        ds = Counter(v for i in he for v in E[i]); assert set(ds) == set(g)
        ends = [v for v in g if ds[v] == 1]
        assert all(x in (1,2) for x in ds.values()) and len(ends) in (0,2)
        # Connected selected graph on the group: path or cycle, not disjoint cycles.
        ind={v:i for i,v in enumerate(g)}
        assert len(components(len(g),[(ind[E[i][0]],ind[E[i][1]]) for i in he])[1]) == 1
        paths.append((he,ends))
    hset=set(H); T=[e for i,e in enumerate(E) if i not in hset]
    orig=[i for i in range(len(E)) if i not in hset]
    base=[]; port={}
    for k,(_,ends) in enumerate(paths):
        if ends:
            idx=len(T);T.append(tuple(ends));orig.append(None);base.append(idx)
            for v in ends:port[v]=idx
        else:base.append(None)
    ci,cc,a=components(N,T)
    assert all(len(aa)%2==0 for aa in a)
    rev={i:k for k,(he,ends) in enumerate(paths) for i in he
         if not any(v in ends for v in E[i]) and all(a[v] for v in E[i])}
    return dict(n=n,E=E,p=p,c=c,B=B,defects=defects,paths=paths,T=T,orig=orig,base=base,port=port,ci=ci,cc=cc,a=a,rev=rev)


def matching_repair(P, star_only=True):
    """Find one actual reversible edge between each pair of matched odd components.
    Exact backtracking is used only for the small diagnostic; general matching
    algorithms give a polynomial implementation. If star_only, odd components
    with compressed edges are excluded, giving automatic phase consistency.
    """
    ci,cc,p=P['ci'],P['cc'],P['p']
    odd={i for i,g in enumerate(cc) if sum(p[v] for v in g)%2}
    if star_only and any(e is not None and ci[P['T'][e][0]] in odd for e in P['base']): return None
    a=defaultdict(list)
    for e in P['rev']:
        u,v=P['E'][e];i,j=ci[u],ci[v]
        if i!=j and i in odd and j in odd:a[i].append((j,e));a[j].append((i,e))
    def rec(S):
        if not S:return []
        i=min(S,key=lambda i:sum(j in S for j,_ in a[i]))
        for j,e in a[i]:
            if j in S:
                x=rec(S-{i,j})
                if x is not None:return [e]+x
        return None
    return rec(odd)


def route(P, reversed_edges=(), rng=None):
    """Return exact literal spin vector on E, or None for a failed certificate.
    Choose one Euler circuit per residual component. Each matching reversal
    adds two local high requests; relative phase equations are solved exactly.
    """
    n,E,p,c=P['n'],P['E'],P['p'][:],P['c'];T=P['T'];ci=P['ci'];cc=P['cc'];a=P['a'];L=len(cc)
    selected=set(reversed_edges);assert len(selected)==len(reversed_edges) and selected<=set(P['rev'])
    extra={}
    for e in selected:
        for v in E[e]:
            assert v not in extra
            extra[v]=P['rev'][e];p[v]^=1
    if any(sum(p[v] for v in g)%2 for g in cc):return None
    used=set();spin=[0]*len(T);high={}
    for k,g in enumerate(cc):
        if not a[g[0]]:assert len(g)==1 and p[g[0]]==0;continue
        # Hierholzer, storing entry edge; cyclic transitions between consecutive edges.
        b={v:a[v][:] for v in g}
        if rng:
            for v in b:rng.shuffle(b[v])
        stack=[(g[0],None)];out=[]
        while stack:
            v,prev=stack[-1]
            while b[v] and b[v][-1][1] in used:b[v].pop()
            if b[v]:
                w,i=b[v].pop();used.add(i);stack.append((w,i))
            else:out.append(stack.pop())
        walk=out[::-1];assert walk[0][1] is None and walk[0][0]==walk[-1][0]
        es=[i for _,i in walk[1:]];vs=[v for v,_ in walk[1:]]
        candidates=defaultdict(list)
        for j,v in enumerate(vs):candidates[v].append(j)
        special={}
        for v,js in candidates.items():
            if (p[v]^(len(a[v])//2%2))==0:continue
            if v in P['port']:
                f=P['port'][v];js=[j for j in js if f in (es[j],es[(j+1)%len(es)])];assert len(js)==1
            j=rng.choice(js) if rng else js[0];special[j]=v
        t=1
        for j,i in enumerate(es):
            spin[i]=t
            if j in special:high[special[j]]=t
            else:t=-t
        assert t==1
    assert len(used)==len(T)
    # Base variable of each path is its residual circuit; a cycle gets a new variable.
    bs=[];bv=[];num=L
    for e in P['base']:
        if e is None:bs.append(1);bv.append(num);num+=1
        else:bs.append(spin[e]);bv.append(ci[T[e][0]])
    rel=[[] for _ in range(num)]
    for v,k in extra.items():
        i,j=ci[v],bv[k];s=bs[k]*high[v]
        rel[i].append((j,s));rel[j].append((i,s))
    sign=[0]*num
    for i in range(num):
        if sign[i]:continue
        sign[i]=1;todo=[i]
        for j in todo:
            for k,s in rel[j]:
                t=sign[j]*s
                if sign[k]:
                    if sign[k]!=t:return None
                else:sign[k]=t;todo.append(k)
    ans=[0]*len(E)
    for j,i in enumerate(P['orig']):
        if i is not None:ans[i]=spin[j]*sign[ci[T[j][0]]]
    for k,(he,_) in enumerate(P['paths']):
        t=bs[k]*sign[bv[k]]
        for i in he:ans[i]=-t if i in selected else t
    assert all(ans)
    d=[0]*len(p);s=[0]*len(p)
    for x,(u,v) in zip(ans,E):
        for w in (u,v):d[w]+=1;s[w]+=x
    assert all((d[v]+s[v])//2%2==P['p'][v] for v in range(len(p)))
    for i in P['defects']:
        u,v=E[i];assert s[u]==s[v] and (s[u]==0 if c[u]==0 else abs(s[u])==2)
    for i,(u,v) in enumerate(E):
        if u<n and v<n:assert (4*P['B'][u]+s[u]-4*P['B'][v]-s[v])%8!=0
    return ans


def cut_one(n,E,B,c0):
    J=[(u,v) for u,v in E if u<n and v<n]
    _,classes,_=components(n,[(u,v) for u,v in J if B[u]==B[v]])
    for mask in range(1,1<<len(classes)):
        F={v for k,g in enumerate(classes) if mask>>k&1 for v in g}
        if len(F)%2==0:continue
        arcs=[sum((u in F)!=(v in F) and (c0[u]^(u in F))==b for u,v in J) for b in (0,1)]
        if min(arcs)<=1:return True
    return False


def random_case(R):
    n=R.choice([4,6,8,10,12]);a=R.randrange(1,n)
    J=[(u,v) for u in range(a) for v in range(a,n) if R.random()<0.45]
    if len(components(n,J)[1])>1:return None
    E=J[:];d=[0]*n
    for u,v in E:d[u]+=1;d[v]+=1
    odds=[v for v in range(n) if d[v]%2];R.shuffle(odds);N=n
    for i in range(0,len(odds),2):
        u,v=odds[i:i+2];E.extend([(u,N),(v,N)]);N+=1
    for j in range(R.randrange(0,n+2)):
        u=R.randrange(n);v=R.randrange(n);E.extend([(u,N),(v,N)]);N+=1
        if u!=v:E.extend([(u,N),(v,N)]);N+=1
    d=[0]*N
    for u,v in E:d[u]+=1;d[v]+=1
    assert all(x%2==0 for x in d)
    B=[d[v]//2%2 for v in range(n)]
    if sum(B)%2!=1:return None
    _,cs,_=components(n,[(u,v) for u,v in J if B[u]==B[v]])
    pn=[R.randrange(2) for v in range(n,N)];c0=[int(v>=a) for v in range(n)]
    if (sum(c0)+sum(B)+sum(pn))%2!=1:
        if pn:pn[0]^=1
        else:return None
    return n,E,B,c0,cs,pn


def diagnostic(seed=121, trials=30000):
    R=random.Random(seed);stats=Counter();examples={}
    for it in range(trials):
        r=random_case(R)
        if r is None:continue
        n,E,B,c0,cs,pn=r
        stats['cases']+=1
        for m in range(1,1<<len(cs),2):
            F={v for i,g in enumerate(cs) if m>>i&1 for v in g}
            if len(F)%2==0:continue
            for orient in (0,1):
                c=[c0[v]^orient^(v in F) for v in range(n)];p=[c[v]^B[v] for v in range(n)]+pn
                try:P=prepare(n,E,p,c)
                except AssertionError:continue # no spanning path/cycle selected here
                if not P['paths']:continue
                stats['path_sectors']+=1
                if all(sum(p[v] for v in g)%2==0 for g in P['cc']):
                    assert route(P) is not None;stats['plain']+=1;continue
                stats['odd_residual']+=1
                M=matching_repair(P)
                if M is not None:
                    assert M and route(P,M) is not None;stats['star_repair']+=1
                    if not cut_one(n,E,B,c0):
                        stats['outside_one_arc']+=1
                        if 'outside' not in examples:
                            examples['outside']=(n,E,p,c,M,route(P,M));print('OUTSIDE',examples['outside'],flush=True)
                    if 'star' not in examples:
                        examples['star']=(n,E,p,c,M,route(P,M));print('STAR',examples['star'],flush=True)
                else:
                    M=matching_repair(P,False)
                    if M is not None:
                        ans=route(P,M,R)
                        if ans is not None:
                            stats['phase_repair']+=1
                            if 'phase' not in examples:
                                examples['phase']=(n,E,p,c,M,ans);print('PHASE',examples['phase'],flush=True)
                        else:stats['phase_conflict']+=1
    print(dict(stats));return examples


if __name__=='__main__':diagnostic()
