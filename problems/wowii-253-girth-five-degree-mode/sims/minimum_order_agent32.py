"""Exhaustive search for counterexamples to WOWII 253 of order <=19.
The incidence bound in the manuscript reduces to these 3 parameter regimes.
No external libraries. Every girth-five graph with k=4 or 5 selected hubs is covered
up to permutation of the hubs and the outside vertices.
"""
from itertools import combinations, product
from collections import Counter
from time import perf_counter

HUBS={4:[[(0,1),(2,3)],[(0,1),(0,2),(0,3)],[(0,1),(1,2),(2,3)]],5:[[(0,1),(1,2),(3,4)],[(0,1),(0,2),(0,3),(0,4)],[(0,1),(1,2),(1,3),(3,4)],[(0,1),(1,2),(2,3),(3,4)],[(0,1),(1,2),(2,3),(3,4),(4,0)]]}
def bits(m):
    while m:
        l=m&-m;yield l.bit_length()-1;m^=l

def add(a,u,v):a[u]|=1<<v;a[v]|=1<<u
def remove(a,u,v):a[u]^=1<<v;a[v]^=1<<u
def allowed(a,u,v):
    if u==v or a[u]>>v&1 or a[u]&a[v]:return False
    return all(not a[w]&a[v] for w in bits(a[u]))

def bases(k,h,targets,hub,nlo,nhi):
    a=[0]*k
    for u,v in hub:add(a,u,v)
    cap=[targets[u]-a[u].bit_count() for u in range(k)]
    if min(cap)<0:return
    pairs=[(u,v) for u,v in combinations(range(k),2) if not a[u]>>v&1 and not a[u]&a[v]]
    assert not any(all(tuple(sorted(p)) in pairs for p in combinations(t,2)) for t in combinations(range(k),3))
    for mask in range(1<<len(pairs)):
        rem=cap.copy();labels=[]
        for i,(u,v) in enumerate(pairs):
            if mask>>i&1:labels.append((u,v));rem[u]-=1;rem[v]-=1
        if min(rem)<0:continue
        labels += [(u,) for u in range(k) for _ in range(rem[u])]
        n=k+len(labels)
        if not nlo<=n<=nhi:continue
        b=a+[0]*len(labels)
        for i,t in enumerate(labels,k):
            for u in t:add(b,u,i)
        assert all((u==v or (b[u]&b[v]).bit_count()<=1) and (not b[u]>>v&1 or not b[u]&b[v]) for u in range(n) for v in range(n))
        yield b

def search(a,k,h,d):
    n=len(a); cap=[h-1]*d+[h]*(n-d);count=[0]*n
    for u in range(k):count[a[u].bit_count()]+=1
    assert count[d]==h
    nodes=0
    def rec(U):
        nonlocal nodes
        nodes+=1
        if not U:return True
        opts={}
        allowed_degrees=[]
        for u in bits(U):
            avail=sum(1<<v for v in bits(U^(1<<u)) if allowed(a,u,v))
            lo=a[u].bit_count();hi=lo+avail.bit_count()
            degs=[i for i in range(lo,min(hi,d-1)+1) if count[i]<cap[i]]
            if not degs:return False
            opts[u]=(avail,degs)
            allowed_degrees.append(sum(1<<i for i in degs))
        for S in range(1,1<<d):
            if sum((m&~S)==0 for m in allowed_degrees)>sum(cap[i]-count[i] for i in bits(S)):return False
        u=min(opts,key=lambda x:(opts[x][0].bit_count(),len(opts[x][1]),x))
        avail,degs=opts[u];lo=a[u].bit_count();U^=1<<u
        cand=list(bits(avail))
        for target in degs:
            for ws in combinations(cand,target-lo):
                done=[]
                for v in ws:
                    if not allowed(a,u,v):break
                    add(a,u,v);done.append(v)
                if len(done)==len(ws):
                    count[target]+=1
                    if rec(U):return True
                    count[target]-=1
                for v in reversed(done):remove(a,u,v)
        return False
    ok=rec(((1<<n)-1)^((1<<k)-1))
    return ok,nodes

def verify_witness():
    rows=[[1,4,6,7,8],[0,2,9,10,11],[1,3,12,13,14],[2,5,6,15,16],[0,5,17,18,19],[3,4],[0,3],[0,13,15],[0,16],[1,16,19],[1,15,17],[1],[2,19],[2,7,17],[2],[3,7,10,19],[3,8,9,17],[4,10,13,16],[4],[4,9,12,15]]
    N=list(map(set,rows));n=len(N)
    assert n==20
    assert all(v not in N[v] and all(v in N[u] for u in N[v]) for v in range(n))
    assert all(len(N[u]&N[v])<=1 and (v not in N[u] or not N[u]&N[v]) for u,v in combinations(range(n),2))
    assert Counter(map(len,N))=={1:3,2:4,3:4,4:4,5:5}
    assert all(N[v]&set(range(5)) for v in range(n))
    assert N[11]=={1} and N[14]=={2} and N[18]=={4}
    assert not N[7]&N[15] and not (N[7]|N[15])&{1,2,4}
    cycle=[0,1,2,3,6]
    assert all(cycle[(i+1)%5] in N[cycle[i]] for i in range(5))
    seen={0}
    while True:
        new=seen.union(*(N[v] for v in seen))
        if new==seen:break
        seen=new
    assert len(seen)==20
    assert not any(all(N[v]&set(S) for v in range(n)) for S in combinations(range(n),4))
    print("20-vertex witness PASS")

def main():
    verify_witness()
    t=perf_counter(); total_bases=total_nodes=0
    cases=[(4,4,4,12,13),(5,4,5,16,16),(5,5,5,18,19)]
    for k,h,d,nlo,nhi in cases:
        bcount=nodes=0
        for hub in HUBS[k]:
            for M in combinations(range(k),h):
                rest=[v for v in range(k) if v not in M]
                for ts in product(range(1,k),repeat=len(rest)):
                    targets=[d]*k
                    for v,x in zip(rest,ts):targets[v]=x
                    for a in bases(k,h,targets,hub,nlo,nhi):
                        bcount+=1
                        found,ns=search(a,k,h,d);nodes+=ns
                        if found:
                            raise AssertionError(('COUNTEREXAMPLE',k,h,d,len(a),hub,targets,[list(bits(x)) for x in a]))
        total_bases+=bcount;total_nodes+=nodes
        print('EXCLUDED',k,h,d,nlo,nhi,'bases',bcount,'nodes',nodes,'seconds',round(perf_counter()-t,3),flush=True)
    assert (total_bases,total_nodes)==(23,22502)
    print('PASS: all',total_bases,'bases and',total_nodes,'search nodes excluded',flush=True)
if __name__=='__main__':main()
