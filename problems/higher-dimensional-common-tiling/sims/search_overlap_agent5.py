"""Exploratory finite-region SAT; an independently checked witness is the only success.
Requires python-sat for discovery; --verify requires only the standard library.
Coordinates (x,z,t) use t=2y-b*x-c*z. All five matching constraints are imposed.
"""
import argparse, itertools, json, pathlib, hashlib, sys, time
from collections import Counter
def add(p,d,s=1):return tuple(x+s*y for x,y in zip(p,d))
def dirs(b,c):return ((1,0,0),(0,1,0),(0,0,1),(1,b,0),(0,c,1))
def verify(obj):
    b,c=obj['b'],obj['c']; raw=obj['points']; C={tuple(p) for p in raw}
    assert C and len(C)==len(raw)
    assert all(len(p)==3 and all(type(x) is int for x in p) for p in C)
    for d in dirs(b,c):
        count=0
        for p in C:
            if add(p,d,-1) in C:continue
            q=p; k=0
            while q in C:q=add(q,d);k+=1
            assert k%2==0,(d,p,k);count+=k
        assert count==len(C)
    print("EXACT PASS",b,c,len(C),hashlib.sha256(json.dumps(sorted(C),separators=(',',':')).encode()).hexdigest(),flush=True)
def near(b,c):
    if c!=b+1:return set()
    from overlap_edit_distance_agent49 import ENCODED,D0
    import base64,zlib
    raw=zlib.decompress(base64.b64decode(ENCODED,validate=True))
    assert hashlib.sha256(raw).hexdigest()=="4203389f1b0ceee671cd66a0bf449f4d3b7a7b99bfc027190ad4bcb6eca44932"
    grid=list(itertools.product(range(-4,5),range(-32,33),range(-5,6)))
    A={p for i,p in enumerate(grid) if raw[i//8] & (1<<(i%8))}
    assert len(A)==1248
    adj={p:[] for p in A}
    for d,e in zip(D0,dirs(b,c)):
        rem=set(A)
        for p in sorted(A,key=lambda p:(sum(x*y for x,y in zip(p,d)),p)):
            if p not in rem:continue
            q=add(p,d);assert q in rem
            rem.remove(p);rem.remove(q)
            adj[p].append((q,e));adj[q].append((p,tuple(-v for v in e)))
    p=min(A);pos={p:p};todo=[p]
    while todo:
        p=todo.pop()
        for q,d in adj[p]:
            t=add(pos[p],d)
            if q in pos:assert pos[q]==t
            else:pos[q]=t;todo.append(q)
    assert set(pos)==A
    C=set(pos.values()); sy=(min(p[1] for p in C)+max(p[1] for p in C))//2
    return {(x,z,2*(y-sy)-b*x-c*z) for x,y,z in C}
def search(a):
    from pysat.solvers import Solver
    import pysat
    b,c=a.b,a.c
    D=((1,0,-b),(0,0,2),(0,1,-c),(1,0,b),(0,1,c))
    G=[(1,1,1)]
    if a.sym=='central':G+=[(-1,-1,-1)]
    if a.sym=='pair':G=list((sx,sz,sz) for sx,sz in itertools.product((-1,1),repeat=2))
    if a.sym=='full':G=list(itertools.product((-1,1),repeat=3))
    def act(p,g):return tuple(x*s for x,s in zip(p,g))
    def rep(p):return min(act(p,g) for g in G)
    def er(p,q):return min(tuple(sorted((act(p,g),act(q,g)))) for g in G)
    # Centered alphabet projection, combined with a known projected matching graph
    # when the adjacent parameters permit that lift. The seeds are NOT forced.
    F=(-2,-1,1,2)
    C=set()
    for u,h,d,e,f in itertools.product(F,repeat=5):
        if u==h==d==e==f:continue
        x,y,z=e-u,h+b*e-c*f,d-f
        C.add((x,z,2*y-b*x-c*z))
    N=near(b,c); C|=N
    U={act(p,g) for p in C for g in G}
    for _ in range(a.radius):U|={add(p,d,s) for p in U for d in D for s in (-1,1)}
    assert all((t+b*x+c*z)%2==0 for x,z,t in U)
    if a.box:
        X=max(abs(p[0]) for p in U);Z=max(abs(p[1]) for p in U);T=max(abs(p[2]) for p in U)
        U={(x,z,t) for x in range(-X,X+1) for z in range(-Z,Z+1) for t in range(-T,T+1) if (t+b*x+c*z)%2==0}
    assert all(act(p,g) in U for p in U for g in G)
    sites=sorted({rep(p) for p in U}); xv={p:i+1 for i,p in enumerate(sites)};nv=len(xv);ev={};clauses=set()
    def edge(p,q):
        nonlocal nv
        key=er(p,q)
        if key not in ev:nv+=1;ev[key]=nv
        return ev[key]
    def clause(*lits):
        S=set(lits)
        if any(-x in S for x in S):return
        clauses.add(tuple(sorted(S)))
    for p in sorted(U):
        x=xv[rep(p)]
        for d in D:
            ee=[edge(p,q) for s in (-1,1) if (q:=add(p,d,s)) in U]
            clause(-x,*ee)
            for e in ee:clause(x,-e)
            if len(ee)==2:clause(-ee[0],-ee[1])
    clause(*xv.values())
    if a.anchor:
        # Keep one known bottom z layer; all remaining layers free.
        assert N
        m=min(p[1] for p in N)
        B={p for p in N if p[1]==m}
        for p in B:clause(xv[rep(p)])
    print("MODEL",pysat.__version__,b,c,a.sym,a.radius,a.box,a.anchor,len(U),len(xv),nv,len(clauses),flush=True)
    with Solver(name=a.solver,bootstrap_with=sorted(clauses)) as sol:
        sol.set_phases([i if p in {rep(q) for q in N} else -i for p,i in xv.items()])
        res=sol.solve()
        print("SAT RESULT",res,sol.accum_stats(),flush=True)
        if res:
            truth={x for x in sol.get_model() if x>0}
            P=sorted((x,(t+b*x+c*z)//2,z) for x,z,t in U if xv[rep((x,z,t))] in truth)
            obj=dict(b=b,c=c,points=P)
            verify(obj);pathlib.Path(a.output).write_text(json.dumps(obj,separators=(',',':'))+"\n")
    # UNSAT is scoped to the finite constraints above; no global conclusion.
if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument('--verify');p.add_argument('--b',type=int,default=4);p.add_argument('--c',type=int,default=5)
    p.add_argument('--radius',type=int,default=2);p.add_argument('--sym',choices=['central','pair','full','none'],default='pair')
    p.add_argument('--box',action='store_true');p.add_argument('--anchor',action='store_true')
    p.add_argument('--solver',default='cadical195');p.add_argument('--output',default='witness.json')
    a=p.parse_args()
    if a.verify:verify(json.loads(pathlib.Path(a.verify).read_text()))
    else:search(a)
