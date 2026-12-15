"""Exact small-instance regression for A110 overlap recognition.
No external libraries. The exponential ray oracle is only for small tests.
Rows are (left_vertex, right_vertex, modulus_at_left, modulus_at_right).
"""
from fractions import Fraction as F
from itertools import combinations
from collections import defaultdict, deque
from random import Random


def H(p,q):
    return p*q/(p+q) if p+q else F(0)


def loss(rows,x):
    return 2*sum(min(a*x.get(i,0),b*x.get(j,0)) for i,j,a,b in rows)


def ray_oracle(left,right,rows):
    """All connected balanced supports, including singletons."""
    vs=tuple(left)+tuple(right)
    yield from ({i:F(1)} for i in vs)
    for size in range(2,len(vs)+1):
        for supp in combinations(vs,size):
            es=[e for e in rows if e[0] in supp and e[1] in supp]
            for tree in combinations(es,size-1):
                adj=defaultdict(list)
                for i,j,a,b in tree:
                    adj[i].append((j,a/b));adj[j].append((i,b/a))
                x={supp[0]:F(1)};stack=[supp[0]]
                while stack:
                    i=stack.pop()
                    for j,ratio in adj[i]:
                        if j not in x:
                            x[j]=x[i]*ratio;stack.append(j)
                if len(x)==size:
                    yield x


def face_rays(left,right,rows):
    out=[]
    for x in ray_oracle(left,right,rows):
        p=sum((x.get(i,F(0)) for i in left),F(0))
        q=sum((x.get(j,F(0)) for j in right),F(0))
        if p and q:
            out.append((p,q,loss(rows,x)))
    return out


def oracle_max(rays):
    return max((z/H(p,q) for p,q,z in rays),default=F(0))


def closure_value(left,right,rows,h,theta,g):
    """Max 2 W(S,T)-g(theta^2 h(S)+(1-theta)^2 h(T)).
    Edmonds-Karp exact rational max flow; parallel shared rows allowed.
    """
    source,sink='source','sink';cap=defaultdict(F);adj=defaultdict(set)
    def edge(u,v,c):
        cap[u,v]+=c;adj[u].add(v);adj[v].add(u)
    total=2*sum((a*h[i] for i,j,a,b in rows),F(0))
    inf=total+1
    for k,(i,j,a,b) in enumerate(rows):
        assert a*h[i]==b*h[j]
        e=('edge',k);edge(source,e,2*a*h[i]);edge(e,i,inf);edge(e,j,inf)
    for i in left:edge(i,sink,g*theta**2*h[i])
    for j in right:edge(j,sink,g*(1-theta)**2*h[j])
    flow=F(0)
    while True:
        queue=deque([source]);parent={source:None}
        while queue and sink not in parent:
            u=queue.popleft()
            for v in adj[u]:
                if v not in parent and cap[u,v]>0:
                    parent[v]=u;queue.append(v)
        if sink not in parent:break
        v=sink;delta=inf
        while v!=source:
            u=parent[v];delta=min(delta,cap[u,v]);v=u
        v=sink
        while v!=source:
            u=parent[v];cap[u,v]-=delta;cap[v,u]+=delta;v=u
        flow+=delta
    return total-flow


def coherent_uniform_test(left,right,rows,h_left,h_right,g):
    h={i:h_left for i in left}|{j:h_right for j in right}
    thetas={h_right*q/(h_left*p+h_right*q) for p in range(1,len(left)+1)
             for q in range(1,len(right)+1)}
    return all(closure_value(left,right,rows,h,t,g)==0 for t in thetas)


def star_value(rows,center):
    leaves=defaultdict(list)
    for i,j,a,b in rows:
        if i==center:leaves[j].append((a,b))
        else:
            assert j==center;leaves[i].append((b,a))
    segments=[]
    for pairs in leaves.values():
        old=F(0)
        for end in sorted({a/b for a,b in pairs}):
            slope=sum((b for a,b in pairs if a/b>=end),F(0))
            segments.append((slope,end-old));old=end
    q=z=best=F(0)
    for slope,length in sorted(segments,reverse=True):
        q+=length;z+=slope*length;best=max(best,2*z*(1+q)/q)
    return best


def degree_bound(rows):
    # Pair constants computed at every actual breakpoint (parallel rows).
    by_pair=defaultdict(list)
    for i,j,a,b in rows:by_pair[i,j].append((a,b))
    degree=defaultdict(F)
    for (i,j),pairs in by_pair.items():
        w=max(2*sum(min(a*z,b) for a,b in pairs)*(1+z)/z
              for z in {b/a for a,b in pairs})
        degree[i]+=w;degree[j]+=w
    return max(degree.values(),default=F(0))


def grid_test(rays,N):
    best=oracle_max(rays)
    # For each fixed theta the exact ray oracle evaluates the LP optimum.
    grid=max((z/(t*t*p+(1-t)**2*q) for p,q,z in rays
              for t in (F(i,N) for i in range(N+1))),default=F(0))
    assert grid<=best<=F(2*N,2*N-1)*grid
    qgrid=max((z/(t*t*p+(1-t)**2*q) for p,q,z in rays
               for t in (F(i*i,i*i+(N-i)**2) for i in range(N+1))),default=F(0))
    assert qgrid<=best<=(1+F(9,N*N))*qgrid


def main():
    rng=Random(11020261215);coherent=stars=grids=degrees=dense=0
    for case in range(40):
        l=tuple(range(rng.randint(2,3)));r=tuple(range(10,10+rng.randint(2,3)))
        h1,h2=F(rng.randint(1,4)),F(rng.randint(1,4))
        rows=[]
        for i in l:
            for j in r:
                if rng.randrange(3):
                    w=F(rng.randint(1,7),rng.randint(1,7));rows.append((i,j,w/h1,w/h2))
        for k in l+r:
            ll=tuple(i for i in l if i!=k);rr=tuple(j for j in r if j!=k)
            es=[e for e in rows if e[0]!=k and e[1]!=k]
            rays=face_rays(ll,rr,es);v=oracle_max(rays)
            assert coherent_uniform_test(ll,rr,es,h1,h2,v)
            if v:assert not coherent_uniform_test(ll,rr,es,h1,h2,v*F(99,100))
            coherent+=1
            assert v<=degree_bound(es);degrees+=1
            for N in (1,2,4,9):grid_test(rays,N);grids+=1
    for case in range(40):
        l=(0,);r=tuple(range(10,10+rng.randint(1,4)))
        es=[(0,j,F(rng.randint(1,8),rng.randint(1,8)),F(rng.randint(1,8),rng.randint(1,8)))
            for j in r for _ in range(rng.randint(1,3))]
        rays=face_rays(l,r,es);v=oracle_max(rays)
        assert v==star_value(es,0);stars+=1
        assert v<=degree_bound(es);degrees+=1
        for N in (1,3,7):grid_test(rays,N);grids+=1
    for m in range(2,7):
        l=tuple(range(m));r=tuple(range(10,10+m+1));a,b=F(2,17),F(3,19)
        es=[(i,j,a,b) for i in l for j in r]
        for k in (l[0],r[0]):
            ll=tuple(i for i in l if i!=k);rr=tuple(j for j in r if j!=k)
            rs=[e for e in es if e[0]!=k and e[1]!=k]
            v=2*(len(rr)*a+len(ll)*b)
            assert coherent_uniform_test(ll,rr,rs,F(1),a/b,v)
            assert not coherent_uniform_test(ll,rr,rs,F(1),a/b,v-F(1,10000));dense+=1
    print(f'PASS: {coherent} coherent faces; {stars} arbitrary parallel-row stars; '
          f'{grids} pairs of exact grid comparisons; {degrees} degree bounds; {dense} dense formulas')

if __name__=='__main__':main()
