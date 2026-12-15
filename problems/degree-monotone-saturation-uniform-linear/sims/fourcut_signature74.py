"""Exact finite boundary obstruction for diagonal cubic terminal saturation.

A witness's interior path blocks are contracted, not bounded in actual length.
Port graph adjacencies are restored after omitting a port. A compatible pair
of signature masks gives a genuine spanning path (or cycle) after expansion.
No graph-order cutoff. See ../im-results/four-cut-signatures-agent74.md.
"""
from itertools import permutations, product, combinations
from functools import lru_cache

# Boundary labels 0,1,2,3; 4 is an arbitrarily long nonempty interior run.
# Full crossing masks and pairings of crossing ports in a spanning path forest.
sigs=[]
for m in range(1,16):
    p=[i for i in range(4) if m>>i&1]
    sigs.append((m,()))
    for i,j in combinations(p,2):sigs.append((m,((i,j),)))
    if len(p)==4:
        for j in p[1:]:sigs.append((m,tuple(sorted(((0,j),tuple(k for k in p if k not in (0,j)))))))
si={s:i for i,s in enumerate(sigs)}
compat=[]
for m,P in sigs:
    b=0
    for j,(n,Q) in enumerate(sigs):
        if m!=n:continue
        z={i for i in range(4) if m>>i&1};todo={min(z)};v=set()
        while todo:
            x=todo.pop();v.add(x)
            for i,k in P+Q:
                if i==x and k not in v:todo.add(k)
                if k==x and i not in v:todo.add(i)
        if v==z:b|=1<<j
    compat.append(b)
@lru_cache(None)
def cm(mask):
    b=0
    while mask:
        j=(mask&-mask).bit_length()-1;mask&=mask-1;b|=compat[j]
    return b

@lru_cache(None)
def forestsig(words,adj=0):
    ed=[];vs=[]
    for w in words:vs.extend(w)
    q=0
    for w in words:
        ed.extend((q+i,q+i+1) for i in range(len(w)-1));q+=len(w)
    loc={v:i for i,v in enumerate(vs) if v<4}
    assert sorted(loc)==list(range(4)) and sum(v<4 for v in vs)==4
    for i,j in combinations(range(4),2):
        if adj>>(i*4+j)&1:
            edge=tuple(sorted((loc[i],loc[j])))
            if edge not in ed:ed.append(edge)
    deg=[0]*len(vs)
    for a,b in ed:deg[a]+=1;deg[b]+=1
    if any(deg[j]>2 for j,v in enumerate(vs) if v<4):return -1
    out=0
    for used in range(1<<len(ed)):
        deg=[0]*len(vs);par=list(range(len(vs)))
        def find(x):
            while par[x]!=x:x=par[x]
            return x
        good=True
        for j,(a,b) in enumerate(ed):
            if not used>>j&1:continue
            deg[a]+=1;deg[b]+=1
            aa,bb=find(a),find(b)
            if aa==bb or deg[a]>2 or deg[b]>2:good=False;break
            par[aa]=bb
        if not good:continue
        groups={find(i):[] for i in range(len(vs))}
        for i,v in enumerate(vs):
            if v<4 and deg[i]<=1:groups[find(i)].append(v)
        if any(not a for a in groups.values()):continue
        for roots in product(*(tuple((i,) for i in a)+((tuple(a),) if len(a)==2 else ()) for a in groups.values())):
            m=sum(1<<i for a in roots for i in a)
            P=tuple(sorted(tuple(sorted(a)) for a in roots if len(a)==2))
            out|=1<<si[(m,P)]
    return out

def sig(words,adj=0):
    return forestsig(tuple(sorted(min(w,w[::-1]) for w in words)),adj)

def comps(n,k):
    if k==1:yield (n,);return
    for a in range(n+1):
        for b in comps(n-a,k-1):yield (a,)+b

# Root and omitted labeled 0..7, side by //4.
# Return exact abstract path patterns, each a pair of forests.
@lru_cache(None)
def patterns(root,omit,adj=(0,0)):
    rs,ri=divmod(root,4);os,oi=divmod(omit,4)
    allp=tuple(i for i in range(4) if i!=oi)
    result={}
    for k in range(1,4):
      for X in permutations(allp,k):
        # If root crossing label used, it must be first.
        if ri in X and X[0]!=ri:continue
        ends=[[] for _ in range(2)]
        for j in range(k+1):
            s=rs^(j&1);a=ri if j==0 else X[j-1];b=X[j] if j<k else -1
            ends[s].append((a,b))
        opts=[]
        for s in range(2):
            U=[i for i in range(4) if i not in X and not(s==os and i==oi) and not(s==rs and i==ri)]
            # all used fixed vertices unique except singleton initial run.
            O=set()
            for p in permutations(U):
              for lengths in comps(len(U),len(ends[s])):
                W=[];z=0;good=True
                for (a,b),l in zip(ends[s],lengths):
                    mid=list(p[z:z+l]);z+=l
                    if a==b:
                        if mid:good=False;break
                        W.append([(a,)])
                    else:
                        # last endpoint free: can be internal, or last port.
                        P=[a]+mid+([] if b==-1 else [b])
                        # Empty gap allowed exactly when the two ports are adjacent.
                        gaps=[((),(4,)) if (adj[s]>>((min(i,j)*4+max(i,j)))&1) else ((4,),) for i,j in zip(P,P[1:])]
                        V=[]
                        for gp in product(*gaps):
                            t=(P[0],)
                            for block,i in zip(gp,P[1:]):t+=block+(i,)
                            if b==-1:
                                # An endpoint adjacent to omitted vertex would extend.
                                if not(s!=os and t[-1]==oi) and not(s==os and (adj[s]>>(min(t[-1],oi)*4+max(t[-1],oi)))&1):V.append(t)
                                V.append(t+(4,))
                            else:V.append(t)
                        W.append(V)
                if not good:continue
                for words in product(*W):
                    # at least one actual interior vertex on this shore
                    if not any(4 in w for w in words):continue
                    if s==os:words=words+((oi,),)
                    words=tuple(sorted(min(w,w[::-1]) for w in words))
                    O.add(words)
            opts.append(O)
        for A,B in product(*opts):
            a,b=sig(A,adj[0]),sig(B,adj[1])
            if a<0 or b<0:continue
            if cm(a)&b:continue
            result.setdefault((a,b),(root,omit,A,B,X))
    # Keep minimal signature masks: replacing a mask by a subset weakens
    # nontraceability constraints, so cannot manufacture an obstruction.
    keys=sorted(result,key=lambda p:p[0].bit_count()+p[1].bit_count())
    keep=[]
    for a,b in keys:
        if any(c&a==c and d&b==d for c,d in keep):continue
        keep.append((a,b))
    return {p:result[p] for p in keep}

def demands(adj=(0,0)):
    D=[]
    for a,b in combinations(range(8),2):
        if a//4!=b//4 and a%4==b%4:continue
        if a//4==b//4 and (adj[a//4]>>((a%4)*4+b%4)&1):continue
        P={**patterns(a,b,adj),**patterns(b,a,adj)}
        D.append(((a,b),P))
    return D

# Forbid gluing any A/B witnesses, including from distinct demands.
# States aggregate union of all their local masks.
steps=0
@lru_cache(None)
def solve(D,a=0,b=0):
    global steps
    steps+=1
    if not D:return (a,b,())
    best=None;remain=None
    for i,d in enumerate(D):
        Q=tuple((x,y) for x,y in d if not(cm(a)&y or cm(x)&b))
        if not Q:return None
        if any(x&a==x and y&b==y for x,y in Q):
            return solve(D[:i]+D[i+1:],a,b)
        if best is None or len(Q)<len(best):best=Q;remain=i
    rest=D[:remain]+D[remain+1:]
    for x,y in sorted(best,key=lambda t:(t[0]|a).bit_count()+(t[1]|b).bit_count()):
        z=solve(rest,a|x,b|y)
        if z:return z[0],z[1],((x,y),)+z[2]
    return None

def main():
    E=list(combinations(range(4),2));P=list(permutations(range(4)))
    F=[]
    for m in range(64):
        e=tuple(E[i] for i in range(6) if m>>i&1)
        if any(sum(i in a for a in e)>2 for i in range(4)) or len(e)>3:continue
        if any(all(tuple(sorted((i,j))) in e for i,j in combinations(c,2)) for c in combinations(range(4),3)):continue
        F.append(e)
    def perm(e,p):return tuple(sorted(tuple(sorted((p[i],p[j]))) for i,j in e))
    def valid(e,g):
        # Exact boundary graph including the four crossing edges.
        A=[[] for i in range(8)]
        for i,j in e+tuple((i+4,j+4) for i,j in g)+tuple((i,i+4) for i in range(4)):
            A[i].append(j);A[j].append(i)
        def dfs(s,v,seen):
            for u in A[v]:
                if u==s and 3<=len(seen)<7:return True
                if u not in seen and len(seen)<6 and dfs(s,u,seen|{u}):return True
            return False
        return not any(dfs(i,i,{i}) for i in range(8))
    C=[]
    for e,g in product(F,repeat=2):
        if not valid(e,g):continue
        pair=min(min((perm(e,p),perm(g,p)),(perm(g,p),perm(e,p))) for p in P)
        if (e,g)==pair:C.append(pair)
    print('signatures',len(sigs),'cases',len(C),flush=True)
    assert len(sigs)==42 and len(C)==11
    excluded=0
    for e,g in C:
        adj=tuple(sum(1<<(i*4+j) for i,j in a) for a in (e,g))
        D=demands(adj);D0=tuple(tuple(d) for p,d in D)
        before=steps;z=solve(D0)
        print(e,g,'feasible',bool(z),'steps',steps-before,'options',sum(len(d) for p,d in D),flush=True)
        assert bool(z)==(not e and not g)
        if e or g:
            excluded+=1
            ds=list(D)
            for i in reversed(range(len(ds))):
                q=ds[:i]+ds[i+1:]
                if solve(tuple(tuple(o) for p,o in q)) is None:ds=q
            print('core',[(p,len(o)) for p,o in ds],flush=True)
        else:
            for matching in (((0,1),(2,3)),((0,2),(1,3)),((0,3),(1,2))):
                W=1<<si[(15,matching)]
                for a,b in ((W,0),(0,W)):
                    assert solve(D0,a,b) is None
            print('empty adjacency: all six prescribed through pairings infeasible',flush=True)
    assert excluded==10
    print('PASS: all nonempty adjacency classes and all prescribed through pairings excluded')

if __name__=='__main__':main()
