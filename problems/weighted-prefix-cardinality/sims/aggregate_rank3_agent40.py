"""Exact integer checks for aggregate rank-three and recycled tags (Agent 40).
Finite diagnostics, not a proof of universal rank-three feasibility.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product, combinations
from math import comb
from random import Random

def C(n,r):
    return comb(n,r) if 0 <= r <= n else 0

def pre(s, sigma, g=1):
    h,v,w=s
    return (h+sigma*g, v+g*h+sigma*C(g,2),
            w+g*v+C(g,2)*h+sigma*C(g,3))

def key(s):
    h,v,w=s
    return (h,2*h+v,4*h+2*v+w)

def dominates(s,t):
    return all(a>=b for a,b in zip(key(s),key(t)))

def step(s,c,sigma,g=1):
    H,V,W=pre(s,sigma,g)
    if c<0:
        return None
    if V>=1:
        if c>2*H+V+W//2:
            return None
        y=min(c,W//2)
        x1=max(0,(c-y-V+1)//2)
        x2=c-y-2*x1
    else:
        feasible=[i for i in range(H+1) if 0<=c-2*i<=W//2]
        if not feasible:
            return None
        x1=min(feasible)
        x2=0
        y=c-2*x1
    assert 0<=x1<=H and 0<=x2<=V and 0<=2*y<=W
    return (H-x1,V-x2,W-2*y)

def brute(s,c,sigma,g=1):
    H,V,W=pre(s,sigma,g)
    out=[]
    for x1 in range(min(H,c//2)+1):
        for x2 in range(min(V,c-2*x1)+1):
            x3=2*(c-2*x1-x2)
            if x3<=W:
                out.append((H-x1,V-x2,W-x3))
    return out

def exact_checks():
    states=list(product(range(4),range(5),range(6)))
    pairs=[(s,t) for s in states for t in states if dominates(s,t)]
    count=0
    paircount=0
    for sigma,g in product(range(2),range(1,4)):
        B={}
        G={}
        for s in states:
            H,V,W=pre(s,sigma,g)
            for c in range(2*H+V+W//2+2):
                b=brute(s,c,sigma,g)
                z=step(s,c,sigma,g)
                assert (z is None)==(not b),(s,c,sigma,g,z,b)
                if z is not None:
                    assert z in b
                    assert all(dominates(z,t) for t in b)
                B[s,c]=b
                G[s,c]=z
                count+=1
        for s,t in pairs:
            H,V,W=pre(t,sigma,g)
            for c in range(2*H+V+W//2+1):
                if B[t,c]:
                    z=G[s,c]
                    assert z is not None and all(dominates(z,u) for u in B[t,c]),(s,t,c,sigma,g)
                    paircount+=1
    print("exhaustive local states",count,"cross-state dominance",paircount,flush=True)

def rank3(profile,axis=None):
    if axis is not None and (axis not in profile or profile[axis]<4):
        return None
    s=(0,0,0)
    prev=0
    trace=[]
    for k,c in sorted(profile.items()):
        if not c:
            continue
        sig=int(axis is None or k<=axis)
        H,V,W=pre(s,sig,k-prev)
        z=step(s,c-4*int(k==axis),sig,k-prev)
        if z is None:
            return None
        trace.append((k,(H-z[0],V-z[1],W-z[2]),z))
        s=z
        prev=k
    return trace

def rank2(profile):
    h=v=prev=0
    for k,c in sorted(profile.items()):
        g=k-prev
        H=h+g
        V=v+g*h+C(g,2)
        x1=max(0,(c-V+1)//2)
        x2=c-2*x1
        if not(0<=x1<=H and 0<=x2<=V):
            return False
        h,v=H-x1,V-x2
        prev=k
    return True

def units(words):
    ans=Counter()
    for w in words:
        assert w.count("b")<=2
        ans[len(w)]+=1<<(2-w.count("b"))
    return dict(ans)

def ud(words):
    """Sardinas-Patterson, exact residual graph; no bounded-factor shortcut."""
    S=set(words)
    ext=defaultdict(set)
    for w in S:
        for i in range(1,len(w)):
            ext[w[:i]].add(w[i:])
    todo=[r for w in S for r in ext.get(w,())]
    seen=set()
    while todo:
        r=todo.pop()
        if r in S or not r:
            return False
        if r in seen:
            continue
        seen.add(r)
        todo.extend(ext.get(r,()))
        for i in range(1,len(r)):
            if r[:i] in S:
                todo.append(r[i:])
    return True

def tagged(a,b,r):
    xs={}
    for k in range(1,max([0,*a,*b])+1):
        A=sum(v for t,v in a.items() if t<=k)-sum(xs.values())
        T=sum(v*C(k-t-1,r-1) for t,v in a.items() if t<k)-sum(v*C(k-t-1,r-1) for t,v in xs.items())
        assert A>=0 and T>=0
        x=max(0,b.get(k,0)-T//(1<<r))
        if x>A:
            return None
        xs[k]=x
    return xs

def tagged_brute(a,b,r):
    # Explicit root-birth and retirement list; enumerate all possible
    # numbers of spine payments (root identities don't matter to future loss).
    K=max([0,*a,*b])
    def rec(k,roots):
        if k>K:
            return True
        roots=roots+tuple((k,0) for _ in range(a.get(k,0)))
        avail=[i for i,(_,j) in enumerate(roots) if not j]
        tags=sum(C(k-t-1,r-1)-(C(k-j-1,r-1) if j else 0) for t,j in roots)
        debt=b.get(k,0)
        for x in range(min(debt,len(avail))+1):
            if (debt-x)*(1<<r)>tags:
                continue
            R=list(roots)
            for i in avail[:x]:
                R[i]=(R[i][0],k)
            if rec(k+1,tuple(R)):
                return True
        return False
    return rec(1,())

def reflect(words):
    d=Counter(w.count("a") for w in words if w.count("b")==1)
    v=Counter(w.count("a") for w in words if w.count("b")==2)
    a,b=Counter(),Counter()
    stock=0
    for s in range(max([0,*d,*v])+1):
        c=max(0,d[s]-1-stock)
        stock=1+stock-d[s]+c
        a[s+2]+=max(0,stock-v[s])
        b[s+2]+=max(0,v[s]-stock)
        b[s+1]+=2*c
    return a,b

def witness(profile,axis=None):
    # Construct literal leaves for small cases and independently check profile.
    trace=rank3(profile,axis)
    if trace is None:
        return None
    by_depth=dict((k,counts) for k,counts,_ in trace)
    free=[""]
    out=[]
    for k in range(1,max(profile)+1):
        free=[w+x for w in free for x in "ab" if w.count("b")+(x=="b")<=3]
        if axis==k:
            free.remove("a"*k)
            out.append("a"*k)
        if k in by_depth:
            quota=list(by_depth[k])
            new=[]
            for w in free:
                r=w.count("b")
                if r and quota[r-1]:
                    quota[r-1]-=1
                    out.append(w)
                else:
                    new.append(w)
            assert quota==[0,0,0]
            free=new
    check=Counter()
    for w in out:
        check[len(w)]+=2**(3-w.count("b"))
    assert dict(check)=={k:2*c for k,c in profile.items() if c}
    S=set(out)
    assert len(S)==len(out)
    assert not any(w[:i] in S for w in S for i in range(1,len(w)))
    assert max(map(lambda w:w.count("b"),out),default=0)<=3
    return out

def shor(M,L):
    pairs=[(i,j) for i,js in [(0,[0,1,7,13,14]),(3,[0,2,4,6]),(8,[0,2,4,6]),(11,[0,1,2])] for j in js]
    S={1,2,4,6,7,12,13,14}
    for i,j in pairs:
        for ip,jp in pairs:
            if i==ip:
                assert j==jp or abs(j-jp) in S
            if abs(i-ip) in S:
                assert abs(j-jp) in S
    D={"a"*(i*M+d)+"b"+"a"*(j*M) for i,j in pairs for d in range(M)}
    H={"a"*i+"b"+"a"*(4*L+1-i-j)+"b"+"a"*j for i in range(L+1) for j in range(L+1)}
    return D|H

def genuine_search():
    rng=Random(4020261215)
    sample=0
    no2=0
    no3=0
    no3any=0
    for trial in range(360):
        K=5+trial%7
        pool=[]
        for k in range(2,K+1):
            for r in (1,2):
                for I in combinations(range(k),r):
                    pool.append("".join("b" if i in I else "a" for i in range(k)))
        rng.shuffle(pool)
        if trial%4==1:
            pool.sort(key=lambda w:len(w)+rng.random()*4)
        elif trial%4==2:
            pool.sort(key=lambda w:-len(w)+rng.random()*4)
        S={"b"}
        if trial%4==3:
            e=2+trial%4
            S.update("a"*i+"b" for i in range(1,e))
        assert ud(S)
        for w in pool:
            if w not in S and ud(S|{w}):
                S.add(w)
        assert ud(S)
        p=units(S)
        sample+=1
        if not rank2(p):
            no2+=1
        if rank3(p) is None:
            no3+=1
            if not any(rank3(p,k) is not None for k,c in p.items() if c>=4):
                no3any+=1
                print("GENUINE NO RANK3",sorted(S),p,flush=True)
            else:
                print("GENUINE NO AXIS-PRESERVING RANK3",sorted(S),p,flush=True)
        elif trial<24:
            witness(p)
    print("sampled genuine UD",sample,"no rank2 axis",no2,"no rank3 axis",no3,"no rank3 any",no3any,flush=True)

def main():
    exact_checks()
    rng=Random(321)
    for _ in range(800):
        a={k:rng.randrange(3) for k in range(1,7)}
        b={k:rng.randrange(4) for k in range(1,7)}
        for r in range(1,4):
            assert (tagged(a,b,r) is not None)==tagged_brute(a,b,r)
    print("recycled tag family brute comparisons",2400,flush=True)
    for S in [{"b","aba","bba","aaaabab","baabaa"},shor(1,15),shor(2,30)]:
        assert ud(S)
        p=units(S)
        assert rank3(p) is not None
        assert tagged(*reflect(S),1) is not None
        if len(S)<10:
            witness(p)
        print("genuine family",len(S),"max depth",max(p),"rank3 and recycled-tag success",flush=True)
    genuine_search()
if __name__=="__main__":
    main()
