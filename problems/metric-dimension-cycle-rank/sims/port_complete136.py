"""Independent exact regression for deepest-port sink supports and pair seeds."""
from maximum_port136 import graph,bfs,bicon,random_graph
from collections import Counter,defaultdict
import random


def test(par,ss,gate):
    n=len(par);g=graph(par,ss);N=len(g)
    if not bicon(g):return None
    h=[0]*n
    for i in range(1,n):h[i]=1+h[par[i]]
    h += [h[a[0]]+1 for a in ss]
    assert h==bfs(g,0)
    co=[a for b in ss for a in b[1:]]
    if len(co)!=len(set(co)) or gate in co:return None
    fixed={0,gate}|{n+i for i,b in enumerate(ss) if len(b)==2}
    sinks={n+i:b for i,b in enumerate(ss)};free={z:b for z,b in sinks.items() if len(b)==3}
    ds=[bfs(g,i) for i in range(N)]
    def anc(x,j):
        while h[x]>j:x=par[x]
        return x
    def desc(x,u):return h[x]>=h[u] and anc(x,h[u])==u
    def lca(x,y):
        j=min(h[x],h[y]);x=anc(x,j);y=anc(y,j)
        while x!=y:x=par[x];y=par[y]
        return h[x]
    def distinguish(s,x,y):return ds[s][x]-h[x]!=ds[s][y]-h[y]
    cands={};ordinary={};data={};portfan=defaultdict(list);pgroup=defaultdict(list)
    for z,b in free.items():
        p,q,w=b;k=h[p];d=lca(q,w);e=max(lca(p,q),lca(p,w));D=max(d,e)
        ell=[]
        for a in b:
            js=[D]
            for j in range(D+1,k+1):
                u=anc(a,j)
                if any(s<n and desc(s,u) for s in fixed) or any(t!=z and any(desc(v,u) for v in aa) for t,aa in sinks.items()):js.append(j)
            ell.append(max(js))
        L=max(ell);pp=tuple(anc(x,L) for x in b);data[z]=(D,L,ell,pp)
        ordinary[z]={i:[(anc(p,j),anc(b[i],j)) for j in range(D+1,k+1)] for i in (1,2)}
        critical=[]
        for j in range(e+1,d+2):
            x=anc(p,j);u=anc(q,j-1);critical.append((x,u))
            critical.extend((x,y) for y in range(1,n) if par[y]==u and y!=x and y!=anc(q,j) and y!=anc(w,j))
        cands[z]=ordinary[z][1]+ordinary[z][2]+critical
        if L>D:
            for i in (1,2):portfan[L,pp[i]].append((z,i))
            pgroup[L,pp[0]].append(z)
    def ordinary_state(z,i):return {z,free[z][3-i]}
    def resolves(z,M):return all(any(distinguish(s,x,y) for s in M) for x,y in cands[z])
    C=Counter(graphs=1)
    for z,(D,L,ell,pp) in data.items():
        if L<=D:continue
        p,q,w=free[z]
        if ell[0]!=L:continue
        for t,aa in sinks.items():
            if t==z or not any(desc(v,pp[0]) for v in aa):continue
            for S in ([{t}] if len(aa)==2 else [{t,aa[1]},{t,aa[2]}]):
                assert any(resolves(z,S|ordinary_state(z,i)) for i in (1,2)),(par,ss,z,t,S)
                C['bfs_sink_support']+=1
    # Any deepest port touched by a marked sink is independently resolvable.
    for z,(D,L,ell,pp) in data.items():
        if L<=D:continue
        for i in range(3):
            if ell[i]!=L:continue
            for t,aa in sinks.items():
                if t==z or not any(desc(v,pp[i]) for v in aa):continue
                for S in ([{t}] if len(aa)==2 else [{t,aa[1]},{t,aa[2]}]):
                    assert any(resolves(z,S|M) for M in [ordinary_state(z,1),ordinary_state(z,2),set(free[z][1:])]),(par,ss,z,t,i,S)
                    C['any_sink_support']+=1
    for key,edges in portfan.items():
        for z,i in edges:
            D=data[z][0];P=anc(free[z][0],D+1)
            for t in pgroup.get(key,[]):
                assert t!=z
                marks=[a for a in (1,2) if desc(free[t][a],P)]
                if marks:
                    M=set(free[z][1:])|{t,free[t][marks[0]]}
                    assert resolves(z,M) and resolves(t,M),(par,ss,z,t,M)
                    C['mixed_drop']+=1
                else:
                    options=[ordinary_state(z,i)|ordinary_state(t,j) for j in (1,2)]
                    assert any(resolves(z,M) and resolves(t,M) for M in options),(par,ss,z,t,options)
                    C['mixed_ordinary']+=1
    for (L,u),edges in portfan.items():
        if len(edges)<2:continue
        for a,(z,i) in enumerate(edges):
            Dz=data[z][0];pz=free[z][0]
            for t,j in edges[a+1:]:
                Dt=data[t][0];pt=free[t][0];g0=lca(pz,pt)
                if g0>Dt:
                    M=ordinary_state(z,i)|set(free[t][1:]);C['mutual_drop']+=1
                elif g0>Dz:
                    M=ordinary_state(t,j)|set(free[z][1:]);C['mutual_drop']+=1
                else:
                    M=ordinary_state(z,i)|ordinary_state(t,j);C['mutual_ordinary']+=1
                assert resolves(z,M) and resolves(t,M),(par,ss,z,t,M)
        if all(lca(free[z][0],free[t][0])<=min(data[z][0],data[t][0]) for a,(z,i) in enumerate(edges) for t,j in edges[a+1:]):
            M=set().union(*(ordinary_state(z,i) for z,i in edges))
            assert all(resolves(z,M) for z,i in edges)
            C['fan_seeds']+=1
    for (L,u),zs in pgroup.items():
        for i,z in enumerate(zs):
            for t in zs[i+1:]:
                D=max(data[z][0],data[t][0]);ok=False
                for a in (1,2):
                    for b in (1,2):
                        if anc(free[z][a],D+1)==anc(free[t][b],D+1):continue
                        M=ordinary_state(z,a)|ordinary_state(t,b)
                        assert resolves(z,M) and resolves(t,M),(par,ss,z,t,M)
                        C['same_bfs_port_orientations']+=1;ok=True
                assert ok
    # All-order internally anchored level groups.  An arc carries a robust
    # ordinary-state support; terminal drops never lose an unmarked BFS contact.
    groups=defaultdict(set)
    for z,(D,L,ell,pp) in data.items():
        if L>D:groups[L].add(z)
    allM=set(fixed);all_done=set()
    for L,group in groups.items():
        def contacts(z):
            D,_,ell,pp=data[z]
            return [(i,t,data[t][3].index(pp[i])) for i in range(3) if ell[i]==L for t in sorted(group-{z}) if pp[i] in data[t][3]]
        def initial_anchor(z):
            D,_,ell,pp=data[z]
            return any(ell[i]==L and (any(s<n and desc(s,pp[i]) for s in fixed) or any(t in fixed and any(desc(v,pp[i]) for v in aa) for t,aa in sinks.items())) for i in range(3))
        if not all(initial_anchor(z) or contacts(z) for z in group):continue
        todo=set(group);M=set(fixed);states={}
        def robust(z,i,t,j):
            if i==0:return True
            P=anc(free[z][0],data[z][0]+1)
            if j==0:return not any(desc(a,P) for a in free[t][1:])
            return not desc(free[t][0],P)
        while todo:
            arcs={z:[(t,i,j) for i,t,j in contacts(z) if t in todo and robust(z,i,t,j)] for z in todo}
            active=[];seen=set();cycle=[]
            def visit(z):
                if z in active:cycle.extend(active[active.index(z):]);return True
                if z in seen:return False
                seen.add(z);active.append(z)
                for t,i,j in arcs[z]:
                    if visit(t):return True
                active.pop();return False
            for z in sorted(todo):
                if visit(z):break
            new={}
            if cycle:
                pairs=[(z,t,next((i,j) for a,i,j in arcs[z] if a==t)) for z,t in zip(cycle,cycle[1:]+cycle[:1])]
                cot=next(((z,i) for z,t,(i,j) in pairs if i),None)
                if cot:
                    z,i=cot;new[z]=ordinary_state(z,i);idx=cycle.index(z)
                    for d0 in range(1,len(cycle)):
                        v,t,(a,b)=pairs[(idx-d0)%len(cycle)]
                        assert t in new
                        new[v]=ordinary_state(v,a) if a else next(ordinary_state(v,c) for c in (1,2) if resolves(v,ordinary_state(v,c)|new[t]))
                    C['robust_cotree_cycles']+=1
                else:
                    same=next(((z,t) for z,t,(i,j) in pairs if j==0),None)
                    if same:
                        z,t=same;D=max(data[z][0],data[t][0])
                        a,b=next((a,b) for a in (1,2) for b in (1,2) if anc(free[z][a],D+1)!=anc(free[t][b],D+1))
                        new={z:ordinary_state(z,a),t:ordinary_state(t,b)}
                    else:
                        for z,t,(i,j) in pairs:
                            assert i==0 and j in (1,2);new[t]={t,free[t][j]}
                    C['bfs_cycles']+=1
            else:
                z=min(z for z in todo if not arcs[z]);D,L,ell,pp=data[z]
                opts=[ordinary_state(z,i) for i in (1,2)]+[set(free[z][1:])]
                found=next((s for s in opts if resolves(z,M|s)),None)
                if found is not None:new[z]=found
                else:
                    pair=next(((i,t,j) for i,t,j in contacts(z) if t in todo),None)
                    assert pair is not None,(par,ss,gate,z,M,data)
                    i,t,j=pair;P=anc(free[z][0],D+1);assert i and not robust(z,i,t,j)
                    if j==0:
                        a=next(a for a in (1,2) if desc(free[t][a],P))
                        new={z:set(free[z][1:]),t:{t,free[t][a]}}
                    else:
                        assert desc(free[t][0],P)
                        new={z:set(free[z][1:]),t:ordinary_state(t,j)}
                    C['level_pairs']+=1
                if z not in new[z]:C['level_drops']+=1
                assert all(t in S for t,S in new.items() if t!=z)
            for z,S in new.items():assert z in todo and len(S)==2
            M.update(set().union(*new.values()))
            assert all(resolves(z,M) for z in new),(par,ss,gate,new)
            todo.difference_update(new);states.update(new)
        assert all(resolves(z,M) for z in group)
        allM.update(M);all_done.update(group)
        C['level_complete']+=1;C['level_variables']+=len(group)
        if len({data[z][0] for z in group})>1:C['mixed_D_groups']+=1
    if all_done==set(free):
        assert len({tuple(ds[s][v]-h[v] for s in sorted(allM)) for v in range(N)})==N
        C['full_level_graphs']+=1
    # Full highest-effective-port elimination (exact local/pair certificates).
    M=set(fixed);todo=set(free)
    opts={z:[ordinary_state(z,1),ordinary_state(z,2),set(free[z][1:])] for z in free}
    while todo:
        hit=next(((z,S) for z in sorted(todo) for S in opts[z] if resolves(z,M|S)),None)
        if hit:
            z,S=hit;M.update(S);todo.remove(z);C['full_greedy_steps']+=1;continue
        effective={}
        for z in todo:
            D,L,ell,pp=data[z];p,q,w=free[z]
            if L>D:
                effective[z]=(L,tuple(pp[i] for i in range(3) if ell[i]==L),pp)
            else:
                assert anc(q,D)==anc(w,D) and anc(p,D)!=anc(q,D)
                for j in range(D,0,-1):
                    A,B=anc(q,j),anc(p,j);assert A!=B
                    assert all(ds[s][A]==ds[s][B] for s in M)
                    if any(t!=z and any(desc(a,A) or desc(a,B) for a in free[t]) for t in todo):
                        effective[z]=(j,(A,B),(A,B));break
                else:raise AssertionError('no private effective contact')
        H=max(v[0] for v in effective.values())
        pair=None
        for z,(L,contacts,ports) in effective.items():
            if L!=H:continue
            for t,(K,tc,tp) in effective.items():
                if t==z or K!=H:continue
                if set(contacts)&set(tp):pair=(z,t);break
            if pair:break
        assert pair is not None,(par,ss,gate,todo,M,effective)
        z,t=pair
        sol=next((S|T for S in opts[z] for T in opts[t] if resolves(z,M|S|T) and resolves(t,M|S|T)),None)
        assert sol is not None,(par,ss,gate,todo,M,effective,pair)
        M.update(sol);todo.difference_update(pair);C['full_pair_steps']+=1
    assert len({tuple(ds[s][v]-h[v] for s in sorted(M)) for v in range(N)})==N
    C['full_all_graphs']+=1
    return C


def uniform_graph(rng):
    m=rng.randint(2,12);k=rng.randint(3,min(3*m,m+3));par=[-1]+[0]*k;ss=[]
    for _ in range(m):
        a=[]
        for p in rng.sample(range(1,k+1),3):a.append(len(par));par.append(p)
        ss.append(tuple(a))
    return par,ss,rng.randrange(1,k+1)


def main():
    rng=random.Random(1365844);total=Counter()
    for _ in range(12000):
        a=test(*random_graph(rng))
        if a:total.update(a)
    for _ in range(5000):
        a=test(*uniform_graph(rng))
        if a:total.update(a)
    assert all(total[k] for k in ('bfs_sink_support','mutual_drop','mutual_ordinary','fan_seeds','same_bfs_port_orientations','mixed_drop','mixed_ordinary','any_sink_support','level_complete','level_drops','robust_cotree_cycles','bfs_cycles','full_level_graphs','mixed_D_groups')),total
    print('PORT_SEED_136_PASS',dict(total))

if __name__=='__main__':main()
