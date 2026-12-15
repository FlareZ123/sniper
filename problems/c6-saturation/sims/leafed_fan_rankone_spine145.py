"""Full-cycle spine certificate for degree-seven odd-unicyclic far P.

See ../im-results/leafed-fan-rankone-spine-agent145.md for coverage and bounds.
Usage: python leafed_fan_rankone_spine145.py f [profile_lo profile_hi [mask_lo mask_hi_exclusive]]
The optional mask interval restricts the initial A/B roles, not the recursion.
"""
from itertools import combinations,product
from collections import defaultdict,Counter
import time,sys
A=range(4);B=-1;F=-2
RANK_CONSTANT=0;THRESHOLD=0

def compatible(L,u,v):
    i,d=u;j,e=v
    if i==j:return any(abs(d-e)<=z<=d+e and (d+e-z)%2==0 for z in (1,5))
    return d+e+abs(i-j) in (1,5) or d+e+L-abs(i-j) in (1,5)
def cliques(L,k):
    V=[(i,d) for i in range(L) for d in range(5)]
    def go(V,k):
        if k==0:yield ();return
        for i,u in enumerate(V):
            for tail in go([v for v in V[i+1:] if compatible(L,u,v)],k-1):yield (u,)+tail
    return go(V,k)
def profiles(L,k):
    return sorted({min(tuple(sorted(((i*s+a)%L,d) for i,d in C)) for s in (-1,1) for a in range(L)) for C in cliques(L,k)})
def skeleta(L,c):
    roots=defaultdict(list)
    for i,d in c:roots[i].append(d)
    opts=[]
    for i,hs in sorted(roots.items()):
        if len(hs)==1:opts.append([(i,hs,0)])
        else:
            a,b=sorted(hs);opts.append([(i,[a,b],(a+b-z)//2) for z in (1,5) if abs(a-b)<=z<=a+b and (a+b-z)%2==0])
    for o in product(*opts):
        g=[set() for _ in range(L)]
        for i in range(L):g[i].add((i+1)%L);g[(i+1)%L].add(i)
        FF=[]
        def append(i,k):
            for _ in range(k):
                n=len(g);g.append({i});g[i].add(n);i=n
            return i
        for i,hs,lca in o:
            if len(hs)==1:FF.append(append(i,hs[0]))
            else:
                r=append(i,lca);FF.extend(append(r,h-lca) for h in hs)
        yield g,set(FF)

def add(g,r,v,role):
    h=[set(x) for x in g];n=len(h);h.append({v});h[v].add(n)
    return h,r+[role],n

def path(g,a,b,k):
    def go(v,left,seen):
        if not left:return v==b
        if v==b:return False
        return any(go(w,left-1,seen|{w}) for w in g[v]-seen)
    return go(a,k,{a})

def c6(g):
    for a in range(len(g)):
        def go(v,k,seen):
            if k==1:return a in g[v]
            return any(go(w,k-1,seen|{w}) for w in g[v]-seen if w>a)
        if go(a,6,{a}):return True
    return False

def aug(g,r):
    n=len(g);h=[set(x) for x in g]+[set() for _ in range(len(A))]
    for a,b in ((t,t+1) for t in range(0,len(A),2)):h[n+a].add(n+b);h[n+b].add(n+a)
    for i,c in enumerate(r):
        if c>=0:h[i].add(n+c);h[n+c].add(i)
    return h

def eligible(g,r):
    return {a for a,c in enumerate(r) if c>=0 and (c==1 or any(r[w]==0 for w in g[a]))}

def lower(g,r,uncolored=False,allowed=None):
    aa=[i for i,c in enumerate(r) if c>=0];bb=[i for i,c in enumerate(r) if c==B];ff=r.count(F)
    low={v for v in bb if len(g[v])==2}
    E=set(aa) if uncolored else eligible(g,r)
    if allowed is not None:E &= allowed
    # Exact maximum bipartite matching: matched possible supports are paid by distinct B upgrades.
    match={}
    def dfs(a,seen):
        for b in sorted(g[a]&low):
            if b in seen:continue
            seen.add(b)
            if b not in match or dfs(match[b],seen):match[b]=a;return True
        return False
    for a in sorted(E):dfs(a,set())
    return RANK_CONSTANT+2*len(aa)-len(bb)-ff-len(E)+len(match)

def initial_roles(g,Fset,cnt):
    # Use placeholder hue len(A) for unassigned mark.
    apos=sorted(set(range(len(g)))-Fset-set().union(*(g[w] for w in Fset)))
    for mask in range(1<<len(apos)):
      if len(sys.argv)>4 and not int(sys.argv[4])<=mask<int(sys.argv[5]):continue
      marks={v for j,v in enumerate(apos) if mask>>j&1}
      rr=[F if v in Fset else len(A) if v in marks else B for v in range(len(g))]
      def ywitness(i,h,r,ys):
        if i==len(fs):
            # Assign/insert one y-mark for every selected B.
            Y=sorted(set(ys))
            def yport(j,h,r):
                if j==len(Y):
                    # every B has at least one port
                    for b in [u for u,c in enumerate(r) if c==B and not any(r[a]>=0 for a in h[u])]:h,r,_=add(h,r,b,len(A))
                    cnt['shapes']+=1
                    if lower(h,r,True)>=THRESHOLD:cnt['shape_bound']+=1;return
                    aa=[v for v,c in enumerate(r) if c>=0]
                    cons={}
                    for a,b in combinations(aa,2):
                        p3=path(h,a,b,3);p4=path(h,a,b,4)
                        if p3 or p4:cons[a,b]=cons[b,a]=(p3,p4)
                    fixed={v:c for v,c in enumerate(r) if 0<=c<len(A)};un=[v for v in aa if r[v]==len(A)]
                    def color(j,asgn):
                        if j==len(un):
                            R=[asgn[v] if v in asgn else c for v,c in enumerate(r)]
                            if not c6(aug(h,R)):cnt['roots']+=1;yield h,R
                            return
                        v=un[j]
                        for c in A:
                            if any((v,w) in cons and ((cons[v,w][0] and c==(d^1)) or (cons[v,w][1] and c==d)) for w,d in asgn.items()):continue
                            asgn[v]=c;yield from color(j+1,asgn);del asgn[v]
                    if any((a,b) in cons and ((cons[a,b][0] and fixed[a]==(fixed[b]^1)) or (cons[a,b][1] and fixed[a]==fixed[b])) for a,b in combinations(fixed,2)):return
                    yield from color(0,fixed)
                    return
                b=Y[j]
                for a in sorted(h[b]):
                    if r[a]>=0:
                        R=r.copy();R[a]=0;yield from yport(j+1,h,R)
                K,R,a=add(h,r,b,0);yield from yport(j+1,K,R)
            yield from yport(0,h,r)
            return
        w=fs[i]
        for b in sorted(h[w]):
            if r[b]==B:yield from ywitness(i+1,h,r,ys+[b])
        K,R,b=add(h,r,w,B);yield from ywitness(i+1,K,R,ys+[b])
      fs=sorted(Fset)
      yield from ywitness(0,g,rr,[])

def extend(g,r,w,t,length):
    # Missing hub t-to-w path of length 3 or4; use direct or mate start.
    for hue,L in ((t,length-1),(t^1,length-2)):
      for v in range(len(g)):
        for d in range(1,L+1):
          if not path(g,w,v,L-d):continue
          for roles in product((B,*A),repeat=d-1):
            K=[set(x) for x in g];R=r.copy();a=v;ok=True
            for role in roles+(hue,):
                if R[a]==F and role>=0:ok=False;break
                K,R,a=add(K,R,a,role)
            if not ok:continue
            bad=[b for b,c in enumerate(R) if c==B and not any(R[u]>=0 for u in K[b])]
            for cs in product(A,repeat=len(bad)):
                J=K;S=R
                for b,c in zip(bad,cs):J,S,_=add(J,S,b,c)
                if not c6(aug(J,S)):yield J,S

def signature(g,r):
    # exact labelled signature (dedup only identical states, no heuristic graph pruning)
    return (tuple(tuple(sorted(x)) for x in g),tuple(r))

def search(g,r,cnt,seen,depth=0):
    key=signature(g,r)
    if key in seen:return
    seen.add(key);cnt['states']+=1
    cnt['max_depth']=max(cnt['max_depth'],depth)
    if lower(g,r)>=THRESHOLD:cnt['bound']+=1;return
    h=aug(g,r);n=len(g)
    req=[(v,0,3) for v,c in enumerate(r) if c==B and not path(h,n,v,3)]
    req.extend((v,t,4) for v,c in enumerate(r) if c==F for t in A if not path(h,n+t,v,4))
    if not req:
        E=eligible(g,r);missing={}
        for a in sorted(E):
            for w,c in enumerate(r):
                if c==F and not path(h,a,w,4):missing[a]=w;break
        if missing and lower(g,r,allowed=E-set(missing))>=THRESHOLD:
            # Some old mark lacking a leaf-to-far four-path must actually be leafed.
            # A four-path through a hub must start via its own hue; internal P paths
            # cannot change, since the full cycle is already present.
            forced=[a for a in missing if lower(g,r,allowed=E-{a})>=THRESHOLD]
            choices=forced[:1] if forced else sorted(missing)
            cnt['leaf_branch']+=1
            for a in choices:
                for K,S in extend(g,r,missing[a],r[a],3):search(K,S,cnt,seen,depth+1)
            return
        cnt['unresolved']+=1
        if cnt['unresolved']<=10:print('UNRESOLVED',lower(g,r),g,r,flush=True)
        return
    opts=[]
    for w,t,L in req:
        children=list({signature(k,s):(k,s) for k,s in extend(g,r,w,t,L)}.values())
        if not children:cnt['missing']+=1;return
        opts.append(children)
    cnt['branch']+=1
    for k,s in min(opts,key=len):search(k,s,cnt,seen,depth+1)

if __name__=='__main__':
    f=int(sys.argv[1]) if len(sys.argv)>1 else 4
    cnt=Counter();seen=set();start=time.time();idx=0
    for L in range(3,16,2):
      for c in profiles(L,f):
        idx+=1
        if len(sys.argv)>2 and not int(sys.argv[2])<=idx<=int(sys.argv[3] if len(sys.argv)>3 else sys.argv[2]):continue
        for g,FF in skeleta(L,c):
            cnt['spines']+=1
            for H,R in initial_roles(g,FF,cnt):search(H,R,cnt,seen)
        print('profile',idx,L,c,dict(cnt),'elapsed',round(time.time()-start,1),flush=True)
    print('FINAL',dict(cnt),flush=True)
    assert idx=={3:42,4:7}[f],idx
    assert cnt['spines']>0,cnt
    assert cnt['unresolved']==0,cnt
