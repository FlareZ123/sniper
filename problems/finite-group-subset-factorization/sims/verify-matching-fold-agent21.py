"""Deterministic replay of 90, 180 and 312 splits in PSL2(64); Python stdlib."""
from pathlib import Path
import runpy
V=runpy.run_path(str(Path(__file__).with_name('verify-dual-fold-agent21.py')))
# run_path does not invoke that script's main guard.
globals().update({k:V[k] for k in ['q','N','pack','mul','det','I','S','T','verify']})

def perfect_matching(adj):
    n=len(adj);match=[-1]*n
    for v in range(n):
        if match[v]<0:
            for u in adj[v]:
                if match[u]<0:
                    match[v]=u;match[u]=v;break
    for root in range(n):
        if match[root]>=0: continue
        p=[-1]*n;base=list(range(n));used=[False]*n
        queue=[root];used[root]=True
        end=-1
        def lca(a,b):
            seen=set()
            while True:
                a=base[a];seen.add(a)
                if match[a]<0: break
                a=p[match[a]]
            while base[b] not in seen: b=p[match[base[b]]]
            return base[b]
        for v in queue:
            for u in adj[v]:
                if base[v]==base[u] or match[v]==u: continue
                if u==root or (match[u]>=0 and p[match[u]]>=0):
                    b=lca(v,u);marked=set()
                    def mark(x,child):
                        while base[x]!=b:
                            marked.update((base[x],base[match[x]]));p[x]=child
                            child=match[x];x=p[match[x]]
                    mark(v,u);mark(u,v)
                    for i in range(n):
                        if base[i] in marked:
                            base[i]=b
                            if not used[i]: used[i]=True;queue.append(i)
                elif p[u]<0:
                    p[u]=v
                    if match[u]<0: end=u;break
                    u=match[u];used[u]=True;queue.append(u)
            if end>=0:break
        assert end>=0
        while end>=0:
            v=p[end];nxt=match[v];match[v]=end;match[end]=v;end=nxt
    assert all(match[v] in adj[v] and match[match[v]]==v for v in range(n))
    return match

def matching_fold(A,B,L,t):
    assert I in L and all(mul(x,y) in L for x in L for y in L)
    assert t!=I and mul(t,t)==I
    orbit={b:min(mul(l,b) for l in L) for b in B}
    assert set(orbit.values())<=B and all(mul(l,b) in B for l in L for b in B)
    reps=sorted(set(orbit.values()));index={r:i for i,r in enumerate(reps)}
    ids={b:index[r] for b,r in orbit.items()}
    adj=[set() for _ in reps];witness={}
    for b in sorted(B):
        c=mul(t,b)
        if c in B and ids[c]!=ids[b]:
            i,j=ids[b],ids[c];adj[i].add(j);witness[i,j]=b
    match=perfect_matching([sorted(z) for z in adj])
    D=[witness[i,j] for i,j in enumerate(match) if i<j]
    assert len(D)*2*len(L)==len(B)
    assert {ids[mul(u,d)] for u in (I,t) for d in D}==set(range(len(reps)))
    Ap={mul(mul(a,l),u) for a in A for l in L for u in [I,t]}
    assert len(Ap)==len(A)*len(L)*2 and len(Ap)*len(D)==N
    seen={mul(a,d) for a in Ap for d in D}
    assert len(seen)==N and all(det(x)==1 for x in seen)
    print(len(Ap),len(D),len(seen),'exact products verified',flush=True)
    return Ap,set(D)

if __name__=='__main__':
    verify({"H":["T",0,9],"K":["B",6,7],"base_a":45,
    "A0":[254150,811070,2119589,1245790,2255996],
    "B0":[4160,254144,176448,262209,265857,265921,786686,787326,787390,1311083,1311915,1312235,262145],
    "L":[262145,503809,499713,266241]})
    H=S[::5]; K=[mul(pack(1,u,0,1),v) for u in range(q) for v in T[::3]]
    X=[262145,8462032,7019103];Y=[265793,527073,1049777,1051889,262145];L=[262145,266241,270337,274433]
    A={mul(h,x) for h in H for x in X};B={mul(y,k) for y in Y for k in K}
    matching_fold(A,B,L,265793)
