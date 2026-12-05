#!/usr/bin/env python3
"""Literal finite multidegree graph diagnostics; no proof depends on these tests."""
from itertools import product
from functools import lru_cache
from random import Random


def weights(a):
    out = [1]
    for t in reversed(a):
        out.append(t*out[-1])
    return out[::-1]


def top(P,Q,a):
    A=weights(a)
    return A[0]*P+Q-2-sum((A[i]-1)*a[i-1] for i in range(1,len(a)))


def compositions(total, n):
    if n==1:
        yield (total,)
        return
    for x in range(total+1):
        for p in compositions(total-x,n-1):
            yield (x,)+p


def build(P,Q,a):
    k=len(a)
    @lru_cache(maxsize=256)
    def graph(p):
        """BFS components of all bounded digit configurations, with literal kills."""
        seen={}; labels=[]; killed=[]
        for v in product(*(range(t+1) for t in p)):
            if v in seen: continue
            cid=len(labels); labels.append(v); killed.append(False)
            seen[v]=cid; queue=[v]
            for w in queue:
                if w[0]>=P or p[0]-w[0]>=Q:
                    killed[cid]=True
                for i,t in enumerate(a,1):
                    for d in (-1,1):
                        r=list(w); r[i-1]+=d; r[i]-=d*t
                        if 0<=r[i-1]<=p[i-1] and 0<=r[i]<=p[i]:
                            u=tuple(r)
                            if u not in seen:
                                seen[u]=cid; queue.append(u)
                            else: assert seen[u]==cid
        return seen, labels, killed

    def fingerprint(p,v):
        # Split precisely at the disabled transitions.
        cuts=[0]+[i for i in range(1,k+1) if p[i]<a[i-1]]+[k+1]
        key=[]
        for b,c in zip(cuts,cuts[1:]):
            W=weights(a[b:c-1])
            key.append(sum(W[j-b]*v[j] for j in range(b,c)))
        return tuple(key)

    def verify(p):
        seen,labels,killed=graph(p)
        keys={}; inverse={}
        for v,c in seen.items():
            f=fingerprint(p,v)
            assert keys.setdefault(c,f)==f
            assert inverse.setdefault(f,c)==c
        A=weights(a)
        # Whenever all transitions are enabled the explicit kill inequalities apply.
        if all(p[i]>=a[i-1] for i in range(1,k+1)):
            T=sum(A[i]*p[i] for i in range(1,k+1))
            for c,v in enumerate(labels):
                u=sum(A[i]*v[i] for i in range(k+1))
                bad=(p[0]>=P and u>=P*A[0]) or (p[0]>=Q and u<=A[0]*(p[0]-Q)+T)
                assert bad==killed[c], (p,v,bad,killed[c])
        return len(seen)

    def multiply(p,v,j,is_x):
        pp=list(p); pp[j]+=1; pp=tuple(pp)
        vv=list(v); vv[j]+=int(is_x); vv=tuple(vv)
        g,_,kill=graph(pp); cid=g[vv]
        return None if kill[cid] else (pp,cid)

    def witness():
        A=weights(a)
        p=[Q,*a[:-1],A[0]*P-2-sum(A[i]*a[i-1] for i in range(1,k))]
        v=[1,*a[:-1],A[0]*(P-1)-1-sum(A[i]*a[i-1] for i in range(1,k))]
        assert sum(p)==top(P,Q,a)
        assert all(0<=x<=y for x,y in zip(v,p))
        p=tuple(p);v=tuple(v)
        seen,_,kill=graph(p);cid=seen[v]
        assert not kill[cid]
        assert all(multiply(p,v,j,x) is None for j in range(k+1) for x in (False,True))
        pp=(*p[:-1],p[-1]-1)
        for x in (False,True):
            vv=(*v[:-1],v[-1]-int(x))
            g,_,z=graph(pp); assert not z[g[vv]]
            assert all(multiply(pp,vv,j,y)==((p,cid) if (j,y)==(k,x) else None)
                       for j in range(k+1) for y in (False,True))
        return len(seen)

    return verify,witness


def main():
    rng=Random(76); tested=vertices=0
    for P,Q,a in [(3,3,(2,)),(3,4,(2,3)),(3,3,(2,2)),(4,4,(3,2)),(3,3,(2,2,2)),(3,4,(2,3,2)),(3,3,(2,2,2,2))]:
        verify,witness=build(P,Q,a)
        vertices+=witness()
        for d in range(0, min(top(P,Q,a)+2,9)+1):
            for p in compositions(d,len(a)+1):
                vertices+=verify(p); tested+=1
        for _ in range(250):
            p=tuple(rng.randrange(0,8) for _ in range(len(a)+1))
            vertices+=verify(p); tested+=1
        print(P,Q,a,'top',top(P,Q,a),'PASS',flush=True)
    print('PASS',tested,'capacity vectors,',vertices,'literal digit vertices including top witnesses')

if __name__=='__main__': main()
