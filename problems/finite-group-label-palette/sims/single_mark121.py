"""Exact long-block routing for single-mark residual components.
Requires networkx for the optional spin-four parity-factor test. All other
operations are literal indexed-edge graph algorithms. Signed compressed
edges permit equal-B comparisons in the middle-one defect graph.
"""
from collections import Counter, defaultdict
import random
import networkx as nx
from path_routing121 import components, cut_one


def prepare_general(n,E,p,c,selected=None):
    N=len(p);d=Counter(v for e in E for v in e)
    assert all(0<=u<N and 0<=v<N and u!=v for u,v in E)
    assert all(d[v]%2==0 for v in range(N)) and sum(p)%2==0
    B=[d[v]//2%2 for v in range(n)];assert p[:n]==[B[v]^c[v] for v in range(n)]
    J=[i for i,(u,v) in enumerate(E) if u<n and v<n]
    defects=[i for i in J if c[E[i][0]]==c[E[i][1]]]
    D0=[i for i in defects if not c[E[i][0]]];D1=[i for i in defects if c[E[i][0]]]
    assert all(B[E[i][0]]!=B[E[i][1]] for i in D0)
    P0=set(v for i in D0 for v in E[i]);H=D1 if selected is None else list(selected)
    assert len(set(H))==len(H) and set(H)<=set(D1)
    gi,groups,adj=components(n,[E[i] for i in D1]);paths=[];eta={};interior={}
    for g in groups:
        if len(g)<2:continue
        # eta alternates across equal-B edges, agrees across mixed-B edges.
        eta[g[0]]=1;todo=[g[0]]
        for v in todo:
            for w,_ in adj[v]:
                t=eta[v]*(1 if B[v]!=B[w] else -1)
                if w in eta:assert eta[w]==t
                else:eta[w]=t;todo.append(w)
        he=[i for i in H if gi[E[i][0]]==gi[g[0]]];a=defaultdict(list)
        for i in he:
            u,v=E[i];a[u].append((v,i));a[v].append((u,i))
        assert set(a)==set(g) and all(1<=len(a[v])<=2 for v in g)
        ends=[v for v in g if len(a[v])==1];assert len(ends) in (0,2)
        v=ends[0] if ends else g[0];vs=[v];es=[];used=set()
        while True:
            aa=[(w,i) for w,i in a[v] if i not in used]
            if not aa:break
            w,i=aa[0];used.add(i);es.append(i);vs.append(w);v=w
        assert len(es)==len(he) and set(vs)==set(g)
        if ends:assert vs[-1]==ends[1]
        else:assert vs[0]==vs[-1];vs.pop()
        k=len(paths);paths.append((vs,es,bool(ends)))
        for v in (vs[1:-1] if ends else vs):interior[v]=k
    hset=set(H);T=[e for i,e in enumerate(E) if i not in hset];orig=[i for i in range(len(E)) if i not in hset]
    sig=[1]*len(T);base=[];ports={}
    for vs,es,ispath in paths:
        if ispath:
            v,w=vs[0],vs[-1];i=len(T);T.append((v,w));orig.append(None);sig.append(eta[v]*eta[w]);base.append(i);ports[v]=i;ports[w]=i
        else:base.append(None)
    ci,cc,a=components(N,T);assert all(len(a[v])%2==0 for v in range(N))
    marks=defaultdict(list)
    for v in interior:marks[ci[v]].append(v)
    assert all(len(vs)==1 for vs in marks.values())
    assert all(i is None or ci[T[i][0]] not in marks for i in base)
    odd=[sum(p[v] for v in g)%2 for g in cc]
    return dict(n=n,E=E,p=p,c=c,B=B,defects=defects,P0=P0,paths=paths,eta=eta,interior=interior,T=T,orig=orig,sig=sig,base=base,ports=ports,ci=ci,cc=cc,a=a,marks={k:vs[0] for k,vs in marks.items()},odd=odd)


def local_factor(P,k,p,pins):
    """Exact unsigned parity factor via incidence-slot perfect matching.
    Mandatory g slots have no slot-slot edges; f-g flexible slots form a
    clique. Each selected original edge matches both halfedges locally.
    """
    vs=P['cc'][k];a=P['a'];T=P['T'];es=sorted({i for v in vs for _,i in a[v]})
    assert all(P['sig'][i]==1 for i in es)
    G=nx.Graph();half={}
    for i in es:
        u,v=T[i];x=('h',i,u);y=('h',i,v);G.add_edge(x,y);half[u,i]=x;half[v,i]=y
    for v in vs:
        d=len(a[v]);g=p[v];f=d-(d-p[v])%2
        if v in pins:
            s=pins[v]
            if (d+s)%2:return None
            g=f=(d+s)//2
        if not (0<=g<=f<=d and (g-p[v])%2==0 and (f-p[v])%2==0):return None
        slots=[('s',v,j) for j in range(f)];G.add_nodes_from(slots)
        G.add_edges_from((half[v,i],s) for _,i in a[v] for s in slots)
        G.add_edges_from((slots[i],slots[j]) for i in range(g,f) for j in range(i+1,f))
    matching=nx.max_weight_matching(G,maxcardinality=True)
    if 2*len(matching)!=len(G):return None
    mate={u:v for e in matching for u,v in (e,e[::-1])};spin={}
    for i in es:
        u,v=T[i];red=mate[half[u,i]]!=half[v,i];spin[i]=1 if red else -1
        assert red==(mate[half[v,i]]!=half[u,i])
    for v in vs:
        s=sum(spin[i] for _,i in a[v]);assert (len(a[v])+s)//2%2==p[v]
        if v in pins:assert s==pins[v]
    return spin


def signed_euler(P,k):
    """Euler word for an unmarked component, with prescribed special ports."""
    vs=P['cc'][k];a=P['a'];p=P['p'];T=P['T'];sig=P['sig'];ports=P['ports']
    es={i for v in vs for _,i in a[v]}
    if sum(p[v] for v in vs)%2 != sum(sig[i]==-1 for i in es)%2:return None
    if not es:return {}
    b={v:a[v][:] for v in vs};used=set();stack=[(vs[0],None)];out=[]
    while stack:
        v,e=stack[-1]
        while b[v] and b[v][-1][1] in used:b[v].pop()
        if b[v]:
            w,i=b[v].pop();used.add(i);stack.append((w,i))
        else:out.append(stack.pop())
    walk=out[::-1];assert walk[0][0]==walk[-1][0] and used==es
    ed=[i for _,i in walk[1:]];vertices=[v for v,_ in walk[1:]];vis=defaultdict(list)
    for j,v in enumerate(vertices):vis[v].append(j)
    eq=set()
    for v,js in vis.items():
        if p[v]==len(a[v])//2%2:continue
        if v in ports:
            i=ports[v];js=[j for j in js if i in (ed[j],ed[(j+1)%len(ed)])];assert len(js)==1
        eq.add(js[0])
    spin={};t=1
    for j,i in enumerate(ed):
        u=walk[j][0];spin[i]=t if T[i][0]==u else sig[i]*t
        t*=sig[i]
        if j not in eq:t=-t
    assert t==1
    for v in vs:
        s=sum(spin[i]*(1 if T[i][0]==v else sig[i]) for _,i in a[v])
        assert (len(a[v])+s)//2%2==p[v]
        if v in ports:
            i=ports[v];assert s==2*spin[i]*(1 if T[i][0]==v else sig[i])
        if v in P['P0']:assert s==0
    return spin


def solve(P):
    n,E,p,eta=P['n'],P['E'],P['p'],P['eta'];ci=P['ci'];a=P['a'];odd=P['odd'];marks=P['marks']
    # Determine exactly which even marked reservoirs permit spin four.
    flex={};rs={};pin0={k:{v:0 for v in g if v in P['P0']} for k,g in enumerate(P['cc'])}
    for k,g in enumerate(P['cc']):
        if k not in marks:
            r=signed_euler(P,k)
            if r is None:return None
            rs.update(r);continue
        v=marks[k]
        if odd[k]:
            if not a[v]:return None
        else:
            flex[v]=local_factor(P,k,p,{**pin0[k],v:4}) is not None
    words=[]
    for vs,es,ispath in P['paths']:
        # Path starts and ends at their required eta. Cycle try both first-edge phases.
        choices=[eta[vs[0]]] if ispath else [1,-1];success=None
        for t0 in choices:
            tau=[t0];ok=True
            for v in vs[1:-1] if ispath else vs[1:]:
                z=tau[-1];z1=-z if odd[ci[v]] else z
                if z==z1 and z!=eta[v] and not flex[v]:ok=False;break
                tau.append(z1)
            if not ok:continue
            if ispath:
                if tau[-1]!=eta[vs[-1]]:continue
            else:
                v=vs[0];z=tau[-1];z1=tau[0]
                if (z!=z1)!=bool(odd[ci[v]]):continue
                if z==z1 and z!=eta[v] and not flex[v]:continue
            assert len(tau)==len(es);success=tau;break
        if success is None:return None
        words.append(success)
    # The base phase comes from the signed compressed edge or is arbitrary on cycles.
    full=[0]*len(E);phase=[];targets={}
    for k,(vs,es,ispath) in enumerate(P['paths']):
        t=rs[P['base'][k]]*eta[vs[0]] if ispath else 1
        phase.append(t);tau=words[k]
        for i,z in zip(es,tau):full[i]=z*t
        for j,v in enumerate(vs):
            if ispath and j in (0,len(vs)-1):continue
            l,r=tau[j-1],tau[j];pp=p[:];pp[v]^=int(l!=r)
            s=t*(2*eta[v]-l-r);targets[v]=s
            rr=local_factor(P,ci[v],pp,{**pin0[ci[v]],v:s})
            assert rr is not None,(k,v,s,flex.get(v),odd[ci[v]])
            rs.update(rr)
    for i,j in enumerate(P['orig']):
        if j is not None:full[j]=rs[i]
    assert all(full)
    d=Counter(v for e in E for v in e);s=Counter()
    for (u,v),x in zip(E,full):s[u]+=x;s[v]+=x
    assert all((d[v]+s[v])//2%2==p[v] for v in range(len(p)))
    for v in P['P0']:assert s[v]==0
    for k,(vs,es,ispath) in enumerate(P['paths']):
        assert all(s[v]==2*eta[v]*phase[k] for v in vs)
    for u,v in E:
        if u<n and v<n:assert (4*P['B'][u]+s[u]-4*P['B'][v]-s[v])%8!=0
    return full,words,flex,targets


def make_family(k=0):
    # A and D are odd equal-B classes; four even classes are the interior path reservoirs.
    n=18+4*k;A=list(range(5));D=list(range(5,10))+list(range(18,n));groups=[A,D,[10,11],[12,13],[14,15],[16,17]]
    B=[0]*n;c0=[0]*n;E=[]
    for i,g in enumerate(groups):
        b=i%2 if i<2 else (i+1)%2
        for j,v in enumerate(g):B[v]=b;c0[v]=(j+b)%2
        E.extend(zip(g,g[1:]))
    E.extend([(0,10),(10,12),(12,14),(14,16),(16,5),(2,7),(4,9),(1,6),(3,8)])
    blocks=[A+D]+groups[2:];F=set(A+groups[3]+groups[5]);c=[c0[v]^(v in F) for v in range(n)];p=[c[v]^B[v] for v in range(n)]
    N=n;d=Counter(v for e in E for v in e);nb=[]
    def add(u,v,b):
        nonlocal N
        E.extend([(u,N),(v,N)]);d[u]+=1;d[v]+=1;d[N]=2;nb.append(b);p.append(0);N+=1
    for i,g in enumerate(blocks):
        odds=[v for v in g if d[v]%2];assert len(odds)%2==0
        for j in range(0,len(odds),2):add(odds[j],odds[j+1],i)
        if i in (2,3):
            for _ in range(4):add(g[0],g[1],i)
        for v in g:
            if d[v]//2%2!=B[v]:add(v,v,i)
        ns=[n+j for j,b in enumerate(nb) if b==i];assert ns
        p[ns[0]]=(sum(p[v] for v in g)%2)^(i in (1,4))
    assert sum(p)%2==0 and sum(B)%2 and not cut_one(n,E,B,c0)
    assert all(d[v]%2==0 and d[v]//2%2==B[v] for v in range(n))
    P=prepare_general(n,E,p,c);ans=solve(P);assert ans is not None
    assert sorted(abs(x) for x in ans[3].values())==[2,2,4,4]
    assert any(w==[1,-1,-1,-1,1] or w==[-1,1,1,1,-1] for w in ans[1])
    return P,ans


def equal_B_example():
    n=4;E=[(0,1),(1,2),(2,3),(0,4),(3,4),(0,5),(0,5),(1,6),(1,6),(3,7),(3,7)]
    p=[1,1,0,0,0,0,0,0];c=[1,1,1,0];P=prepare_general(n,E,p,c);ans=solve(P)
    assert ans is not None and P['sig'][P['base'][0]]==-1
    return P,ans

if __name__=='__main__':
    for k in range(51):
        P,ans=make_family(k)
        if k==0:print('family',P['n'],len(P['E']),ans[1],ans[2],ans[3], 'odd',P['odd'])
    P,ans=equal_B_example();print('equal-B',P['E'],ans, 'eta',P['eta'])
    print('51 long-block families + equal-B witness PASS')
