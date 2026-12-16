#!/usr/bin/env python3
"""Concentrated E_J=2, r=1, genuinely nonclean zero connector.
The two exceptional high uncharged ports lie on a positive square BBCC;
their charged marks p,q are distinct same-hue supports charged at common
B in a zero piece. All remaining charged zero pieces are clean. This
stage enumerates every possible active core; omits ordinary marked
edges and pure links, with only necessary support/defect prunes.
"""
from itertools import combinations, product, permutations
from collections import Counter
from functools import lru_cache
import json, time, sys

def bits(x):
    while x:
        y=x&-x;yield y.bit_length()-1;x-=y

def addv(g):g.append(0);return len(g)-1

def edge(g,a,b):
    assert a!=b
    g[a]|=1<<b;g[b]|=1<<a

def path(g,a,b,k):
    if a==b:return False
    if k==1:return bool(g[a]>>b&1)
    target=1<<b
    def dfs(v,d,seen):
        if d==2:return bool(g[v]&g[b]&~seen)
        for w in bits(g[v]&~seen):
            if dfs(w,d-1,seen|1<<w):return True
        return False
    return dfs(a,k,(1<<a)|target)

def pathmask(g,a,k):
    def dfs(v,d,seen):
        if d==1:return g[v]&~seen
        m=0
        for w in bits(g[v]&~seen):m|=dfs(w,d-1,seen|1<<w)
        return m
    return dfs(a,k,1<<a)

def add_edge_safe(g,a,b):
    if a==b or (g[a]>>b&1) or path(g,a,b,5):return False
    edge(g,a,b);return True

def rank(g,vs):
    unseen=vs;c=0;ed=sum((g[u]&vs).bit_count() for u in bits(vs))//2
    while unseen:
        c+=1;todo=unseen&-unseen;unseen-=todo
        while todo:
            u=todo&-todo;todo-=u;nxt=g[u.bit_length()-1]&unseen;todo|=nxt;unseen-=nxt
    return ed-vs.bit_count()+c

def clone(g,H,T):return g.copy(),H.copy(),T.copy()

def newmark(g,H,T,hue,typ):
    v=addv(g);H[v]=hue;T[v]=typ;edge(g,hue,v);return v

def anchor(a,l,px,py,sx,sy):
    g=[0,0];edge(g,0,1);H={};T={};center=addv(g);H[center]=1;T[center]='A';edge(g,1,center)
    X=[];Y=[]
    for hue,n,p,s in ((0,a,px,sx),(1,l,py,sy)):
        for i in range(n):
            v=addv(g);H[v]=hue;edge(g,hue,v);edge(g,center,v)
            if i<p:T[v]='S'
            elif i<p+s:T[v]='Z';(X if hue==0 else Y).append(v)
            else:T[v]='A'
    return g,H,T,center,tuple(X),tuple(Y)

def free_choices(g,H,T,hue=None):
    for v in H:
        if T[v] in ('A','F') and (hue is None or H[v]==hue):yield g,H,T,v
    for h in (range(2) if hue is None else (hue,)):
        gg,HH,TT=clone(g,H,T);v=newmark(gg,HH,TT,h,'F');yield gg,HH,TT,v

def attach(g,H,T,n,es,bs,ports):
    gg,HH,TT=clone(g,H,T);start=len(gg);gg.extend([0]*n)
    for i,j in es:edge(gg,start+i,start+j)
    B=tuple(start+i for i in bs);C=tuple(start+i for i in range(n) if i not in bs)
    pending=[]
    for u,pp in zip(B,ports):
        for v in pp:
            if v==-1:pending.append(u)
            elif not add_edge_safe(gg,u,v):return
    def rec(i,g,H,T):
        if i==len(pending):yield g,H,T,B,C;return
        for gg,HH,TT,v in free_choices(g,H,T):
            g2=gg.copy()
            if add_edge_safe(g2,pending[i],v):yield from rec(i+1,g2,HH,TT)
    yield from rec(0,gg,HH,TT)

def pathshape(g,H,T,n,bs,ports):
    yield from attach(g,H,T,n,tuple((i,i+1) for i in range(n-1)),bs,ports)

def clean_plans(X,Y,l):
    # Each remaining charged mark is consumed exactly once. Allow both
    # repeated-end and square for X; all possibilities of Y clean types.
    if len(X)>2:return
    xopts=[tuple(('rep',v) for v in X)]
    if len(X)==2:xopts.append((('square',*X),))
    if not Y:yopts=[()]
    elif l==1 and len(Y)==1:yopts=[(('rep',Y[0]),),(('internal',Y[0]),),(('expand1',Y[0]),)]
    elif l==2 and len(Y)==2:yopts=[(('expand2',*Y),)]
    else:return
    for xx in xopts:
        for yy in yopts:yield xx+yy

def clean_attach(g,H,T,center,plan):
    typ,*v=plan
    if typ=='square':
        yield from attach(g,H,T,4,((0,1),(1,2),(2,3),(3,0)),(0,1),((v[0],),(v[1],)))
    elif typ=='rep':
        a=v[0]
        for gg,HH,TT,m in free_choices(g,H,T,H[a]):
            yield from pathshape(gg,HH,TT,3,(0,1,2),((m,),(a,),(m,)))
    elif typ=='internal':
        for c in (1,2):
            n=3+c
            yield from pathshape(g,H,T,n,(0,1,n-1),((center,),(v[0],),(-1,)))
    elif typ=='expand1':
        gg,HH,TT=clone(g,H,T);b=newmark(gg,HH,TT,1,'O')
        for c in range(3):
            n=2+c
            yield from pathshape(gg,HH,TT,n,(0,n-1),((v[0],b),(-1,)))
    elif typ=='expand2':
        for c in range(3):
            n=2+c
            yield from pathshape(g,H,T,n,(0,n-1),((v[0],v[1]),(-1,)))
    else:raise ValueError(typ)

def q_pair_options(g,H,T,X,Y):
    # p,q both X-type (0,1,2 special), or both ordinary Y.
    # Special Y in the positive BBCC square would close a 6-cycle.
    for h in (0,1):
        for k in (range(min(2,len(X))+1) if h==0 else (0,)):
            # Anchor Z vertices are interchangeable before attachments.
            gg,HH,TT=clone(g,H,T);p=list(X[:k]);XX=X[k:] if h==0 else X
            while len(p)<2:p.append(newmark(gg,HH,TT,h,'O'))
            yield gg,HH,TT,tuple(p),XX,Y

def exception_pieces(g,H,T,center,p,X,Y,l):
    """All zero pieces in which the p,q same-B missing support3-path
    is repaired by the positive square. Remaining X,Y passed onward.
    """
    # Singleton: third mark either ordinary hue or a remaining special.
    for v in X+Y:
        XX=tuple(w for w in X if w!=v);YY=tuple(w for w in Y if w!=v)
        for a,b,c,B,C in attach(g,H,T,1,(),(0,),(p+(v,),)):
            yield a,b,c,B,C,XX,YY,'singleton_special'
    for h in (0,1):
        gg,HH,TT=clone(g,H,T);v=newmark(gg,HH,TT,h,'O')
        for a,b,c,B,C in attach(gg,HH,TT,1,(),(0,),(p+(v,),)):
            yield a,b,c,B,C,X,Y,'singleton_ordinary'
    # Expanded end, other end low. 0..2 C between.
    for c0 in range(3):
        n=2+c0
        for a,b,c,B,C in pathshape(g,H,T,n,(0,n-1),(p,(-1,))):
            yield a,b,c,B,C,X,Y,'expand_low'
    # Expanded end, other expanded and clean special Y.
    if l==1 and len(Y)==1:
        gg,HH,TT=clone(g,H,T);v=newmark(gg,HH,TT,1,'O')
        for c0 in range(3):
            n=2+c0
            for a,b,c,B,C in pathshape(gg,HH,TT,n,(0,n-1),(p,(Y[0],v))):
                yield a,b,c,B,C,X,(),'expand_expand1'
    if l==2 and len(Y)==2:
        for c0 in range(3):
            n=2+c0
            for a,b,c,B,C in pathshape(g,H,T,n,(0,n-1),(p,Y)):
                yield a,b,c,B,C,X,(),'expand_expand2'
    # Internal singly charged Y with adjacent C: l=1, low b0 end,
    # then Y B, 1..2 C, and the exceptional expanded end.
    if l==1 and len(Y)==1:
        for c0 in (1,2):
            n=3+c0
            for a,b,c,B,C in pathshape(g,H,T,n,(0,1,n-1),((center,),(Y[0],),p)):
                yield a,b,c,B,C,X,(),'internal_expand'

def clique_max(g,vertices,mandatory=()):
    V=[v for v in vertices if all(path(g,u,v,3) for u in mandatory)]
    compat={u:sum(1<<v for v in V if v!=u and path(g,u,v,3)) for u in V}
    best=0
    def rec(mask,k):
        nonlocal best
        if k+mask.bit_count()<=best:return
        if not mask:best=max(best,k);return
        while mask:
            u=mask&-mask;mask-=u
            rec(mask&compat[u.bit_length()-1],k+1)
            if k+mask.bit_count()<=best:break
    rec(sum(1<<v for v in V),0);return best

def active_filter(g,H,T,B,C,qa,cnt):
    charged=[v for v in H if T[v] in ('Z','O')]
    if any(not path(g,u,v,3) for u,v in combinations(charged,2)):
        cnt['charge3_fail']+=1;return None
    if any(not path(g,u,c,4) for u in charged for c in C):
        cnt['charge4_fail']+=1;return None
    # All S are anchor marked-edge leaf supports, hence fixed B ports=0.
    # Their paths to charged supports/C cannot use unbuilt ordinary groups.
    mandatory=[v for v in H if T[v] in ('Z','O','S')]
    if any(not path(g,u,v,3) for u,v in combinations(mandatory,2)):
        cnt['anchor3_fail']+=1;return None
    if any(not path(g,u,c,4) for u in mandatory for c in C):
        cnt['anchor4_fail']+=1;return None
    cand=[b for b in B if all(g[w].bit_count()>=3 or (w in H and T[w] in ('A','F')) for w in bits(g[b]))]
    rho=rank(g,((1<<len(g))-1)&~3)
    maxQ=len(C)+len(cand)-rho+4
    # Each ordinary free mark in this active skeleton needs a nontrivial
    # ordinary marked group (no multiport activated free ordinary marks).
    free=sum(t=='F' for t in T.values())
    if maxQ<qa+free or maxQ<5:
        cnt['defect_fail']+=1;return None
    # No neutral pure link or unrepresented group can help C-C path,
    # except an edge between represented ordinary marks of common hue.
    aug=g.copy()
    fs=[v for v in H if T[v]=='F']
    for u,v in combinations(fs,2):
        if H[u]==H[v]:edge(aug,u,v)
    if any(not (g[u]>>v&1) and not path(aug,u,v,5) for u,v in combinations(C,2)):
        cnt['C_C_fail']+=1;return None
    return min(9,maxQ)

def anchor_cases():
    for a in range(2,10):
        for l in range(1,10):
            for px in (0,1):
                for py in (range(l+1) if l>=2 else (0,)):
                    qa=2*(a+l)-px-py
                    if not 5<=qa<=9:continue
                    for sx in range(min(3 if px==0 else 0,a-px)+1):
                        # l>=3 has no Y connector charge in clean zeros; even
                        # exceptional zero has only the explicit shapes above.
                        for sy in range(min(2,l-py)+1):
                            yield a,l,px,py,sx,sy,qa

def skeletons(case,cnt):
    a,l,px,py,sx,sy,qa=case
    g,H,T,center,X,Y=anchor(a,l,px,py,sx,sy)
    for g0,H0,T0,p,XX,YY in q_pair_options(g,H,T,X,Y):
        # If both exceptional p,q X-type plus any X marked leaf, support3
        # impossibility is caught exactly later. Positive square fixed.
        for g1,H1,T1,B1,C1 in attach(g0,H0,T0,4,((0,1),(1,2),(2,3),(3,0)),(0,1),((p[0],),(p[1],))):
            cnt['square']+=1
            for g2,H2,T2,B2,C2,X2,Y2,kind in exception_pieces(g1,H1,T1,center,p,XX,YY,l):
                cnt['exception']+=1;cnt['exception_'+kind]+=1
                for plans in clean_plans(X2,Y2,l):
                    def rec(i,g,H,T,B,C):
                        if i==len(plans):
                            cnt['active']+=1
                            cap=active_filter(g,H,T,B,C,qa,cnt)
                            if cap is not None:yield g,H,T,B,C,cap,kind
                            return
                        for gg,HH,TT,b,c in clean_attach(g,H,T,center,plans[i]):
                            yield from rec(i+1,gg,HH,TT,B+b,C+c)
                    yield from rec(0,g2,H2,T2,B1+B2,C1+C2)

def main():
    cases=list(anchor_cases());print('cases',len(cases),flush=True);cnt=Counter();t=time.time()
    seen=set()
    with open(sys.argv[1] if len(sys.argv)>1 else '/tmp/exception114.jsonl','w') as f:
        for i,c in enumerate(cases):
            for g,H,T,B,C,cap,kind in skeletons(c,cnt):
                key=(tuple(g),tuple(sorted(H.items())),tuple(sorted(T.items())),tuple(sorted(B)),tuple(sorted(C)))
                if key in seen:continue
                seen.add(key);cnt['survive']+=1
                # In each remaining base Q is forced equal to qa=6. No
                # ordinary group can be added (zero-cost groups need two
                # uncharged high ports, both already used by p,q). All
                # additional pure links therefore join free anchor marks.
                # Each pays rank at least one; two five-links would cost
                # Q>=8 by the disjoint far-link bound. Replace the +2 pure
                # net allowance in active_filter by +1 to contradict Q>=qa.
                assert c[-1]==cap==6 and 'F' not in T.values()
                assert len(C)+sum(all(g[w].bit_count()>=3 or (w in H and T[w] in ('A','F')) for w in bits(g[b])) for b in B)-rank(g,((1<<len(g))-1)&~3)+3 < c[-1]
                cnt['terminal_fail']+=1
                f.write(json.dumps([i,c,g,H,T,B,C,cap,kind])+'\n')
    print(dict(cnt),round(time.time()-t,3),'seconds',flush=True)
if __name__=='__main__':main()
