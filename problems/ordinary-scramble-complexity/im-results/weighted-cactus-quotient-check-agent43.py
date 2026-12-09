"""Exact sink and independent-shuffle check for weighted cactus quotients.
Run next to heavy-port-check-agent43.py. Python standard library.
"""
from itertools import combinations, product
from random import Random
from importlib.util import spec_from_file_location,module_from_spec
from pathlib import Path
spec=spec_from_file_location("heavy",Path(__file__).with_name("heavy-port-check-agent43.py"))
heavy=module_from_spec(spec);spec.loader.exec_module(heavy)
threshold=heavy.threshold

def component(n,edges,source,omit=()):
    adj=[set() for _ in range(n)]
    for i,(a,b,w) in enumerate(edges):
        if i not in omit:adj[a].add(b);adj[b].add(a)
    C={source};todo=[source]
    while todo:
        v=todo.pop()
        for u in adj[v]-C:C.add(u);todo.append(u)
    return C

def path(n,edges,source,target,omit):
    adj=[[] for _ in range(n)]
    for i,(a,b,w) in enumerate(edges):
        if i not in omit:adj[a].append((b,i));adj[b].append((a,i))
    todo=[(source,[])];seen={source}
    while todo:
        v,p=todo.pop()
        if v==target:return p
        for u,i in adj[v]:
            if u not in seen:seen.add(u);todo.append((u,p+[i]))
    raise AssertionError('no path')

def shuffles(A,B):
    for idx in combinations(range(len(A)+len(B)),len(A)):
        aset=set(idx);a=iter(A);b=iter(B)
        yield {next(a) if j in aset else next(b):j for j in range(len(A)+len(B))}

def test_shore(n,edges,k,allowed):
    if n<k:return False
    adj=[0]*n;full=(1<<n)-1
    for u,v,w in edges:adj[u]|=1<<v;adj[v]|=1<<u
    for H in combinations(range(n),k-1):
        left=full^sum(1<<v for v in H);found=False
        while left:
            todo=left&-left;c=0
            while todo:
                v=todo&-todo;todo^=v
                if c&v:continue
                c|=v;todo|=adj[v.bit_length()-1]&left&~c
            left^=c
            if all(c&s for s in allowed):found=True;break
        if not found:return False
    return True

def sink_shuffle(bags,Q,cycles,n,G,k):
    q=len(bags);allv=(1<<n)-1
    omitted={min(C,key=lambda i:(Q[i][2],i)) for C in cycles}
    cyc_edges=set(i for C in cycles for i in C)
    bonds=[(i,) for i in range(len(Q)) if i not in cyc_edges]
    bonds += [(i,j) for C in cycles for i,j in combinations(C,2) if Q[i][2]+Q[j][2]<k]
    for C in cycles:
        z=next(i for i in C if i in omitted)
        assert all(Q[i][2]+Q[z][2]<k for i in C if i!=z)
    for t in range(q):
        if len(bags[t])>=k:return True
        special=[];which={}
        for C in cycles:
            z=next(i for i in C if i in omitted);u,v,w=Q[z]
            verts={x for i in C for x in Q[i][:2]}
            if t not in verts or t in (u,v):continue
            A=path(q,Q,t,u,omitted);B=path(q,Q,t,v,omitted)
            assert A and B and set(A+B)==set(C)-{z}
            j=len(special);special.append(list(shuffles(A,B[::-1])))
            for a in A:
                for b in B:which[frozenset((a,b))]=(j,a,b)
        cuts=[]
        for F in bonds:
            s=sum(1<<v for x in component(q,Q,t,F) for v in bags[x])
            cuts.append((s,which.get(frozenset(F))))
        for orders in product(*special):
            allowed=[]
            for s,info in cuts:
                if info:
                    j,a,b=info
                    if orders[j][a]<orders[j][b]:s=allv^s
                allowed.append(s)
            if test_shore(n,G,k,allowed):return True
    return False

def generate(rng,k,template):
    Q=[];cycles=[];q=1
    for root,l in template:
        assert root<q
        if l==1:
            Q.append((root,q,rng.randrange(1,k)));q+=1;continue
        m=rng.randint(1,(k-1)//2)
        vs=[root]+list(range(q,q+l-1));q+=l-1
        ws=[m]+[rng.randint(m,k-1-m) for _ in range(l-1)];rng.shuffle(ws)
        C=[]
        for a,b,w in zip(vs,vs[1:]+vs[:1],ws):C.append(len(Q));Q.append((a,b,w))
        cycles.append(C)
    sizes=[rng.randint(1,2) for _ in range(q)]
    while sum(sizes)>11:sizes[rng.randrange(q)]=1
    bags=[];n=0;G=[]
    for s in sizes:
        bag=list(range(n,n+s));bags.append(bag);n+=s
        G += [(a,b,k) for a,b in combinations(bag,2)]
    for a,b,w in Q:
        for _ in range(w):G.append((rng.choice(bags[a]),rng.choice(bags[b]),1))
    return bags,Q,cycles,n,G

def planted(k,kind):
    if kind=='ring':
        w=(k-1)//2;Q=[(0,1,w),(1,2,w),(2,0,w)];cycles=[[0,1,2]]
        sizes=[2*w]*3;port_counts=[0]*3
    else:
        assert k>=4
        Q=[(0,1,k-2),(1,2,1),(2,0,k-2),(0,3,k-2),(3,4,1),(4,0,k-2)]
        cycles=[[0,1,2],[3,4,5]];sizes=[k-2,1,1,1,1]
    bags=[];G=[];n=0
    for s in sizes:
        bag=list(range(n,n+s));bags.append(bag);n+=s
        G += [(a,b,k) for a,b in combinations(bag,2)]
    for a,b,w in Q:
        for _ in range(w):
            if kind=='ring':
                u=bags[a][port_counts[a]];v=bags[b][port_counts[b]]
                port_counts[a]+=1;port_counts[b]+=1
            else:u=bags[a][0];v=bags[b][0]
            G.append((u,v,1))
    return bags,Q,cycles,n,G

def main():
    rng=Random(43154)
    templates=[[(0,3)],[(0,4)],[(0,5)],[(0,3),(1,3)],[(0,4),(2,3)],[(0,3),(0,3),(0,3)],[(0,4),(1,1),(4,1)],[(0,1),(1,1),(1,1),(3,1)],[(0,4),(1,4)]]
    total=yes=nonminimum=0;counts={}
    for k in range(3,8):
        for j,T in enumerate(templates):
            for _ in range(10):
                bags,Q,C,n,G=generate(rng,k,T)
                a=threshold(n,G,k);b=sink_shuffle(bags,Q,C,n,G,k)
                assert a==b,(k,j,bags,Q,C,G,a,b)
                total+=1;yes+=a;counts[k]=counts.get(k,[0,0]);counts[k][a]+=1
                weights=[Q[i][2] for i in range(len(Q)) if all(i not in Z for Z in C)]
                weights += [Q[i][2]+Q[j][2] for Z in C for i,j in combinations(Z,2) if Q[i][2]+Q[j][2]<k]
                nonminimum+=len(set(weights))>1
        print(k,counts[k],flush=True)
    print('total',total,'yes',yes,'no',total-yes,'nonminimum',nonminimum)
    for k in range(3,8):
        for kind in ['ring','petals']:
            if kind=='petals' and k<4:continue
            bags,Q,C,n,G=planted(k,kind)
            a=threshold(n,G,k);b=sink_shuffle(bags,Q,C,n,G,k)
            assert a==b,(k,kind,a,b)
            print('planted',k,kind,n,a,flush=True)
if __name__=='__main__':main()
