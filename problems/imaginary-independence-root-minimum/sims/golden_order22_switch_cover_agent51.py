#!/usr/bin/env python3
"""Necessary complementary-clique recovery constraints for order 22."""
import inspect,os,sys,subprocess
from functools import lru_cache
import golden_order22_global_matching_agent12 as G
from active_solver_agent17 import Active
from check_golden_switch_lattice_agent12 import parse_table
from check_golden_switch_cover_agent51 import parse,fields,capacity,weightcap,states
B=G.B
lin=B.lin
ns=dict(G.__dict__)
source=inspect.getsource(G.build)
assert source.count('return S,cc,cl,moments')==1
exec(compile(source.replace('return S,cc,cl,moments','return S,cc,cl,moments,profiles'),
             'global_matching_exposed.py','exec'),ns)

@lru_cache(None)
def cap(*args):return capacity(*args)
@lru_cache(None)
def weight(*args):return weightcap(*args)

def build(r,q,e):
    S,cc,cl,moments,profiles=ns['build'](r,q,e)
    t=22-r-q
    _,orb,omega=G.M.H.M.graph(t,e)
    W=omega[(1<<t)-1];w=min(W,q//2)
    canonical=os.environ.get('AGENT51_CANONICAL','0')=='1'
    table=parse(q,w,subprocess.check_output([os.environ['AGENT51_SWITCH_EXE'],str(q),str(w)],text=True))
    lattice=parse_table(r,q,subprocess.check_output([os.environ['AGENT12_LATTICE_EXE'],str(r),str(q)],text=True))
    assert set(table)<=set(lattice)
    assert len(table)==[45,529,1412,1833][w] and q==7
    prev=len(S.rows)
    X,F,Y,T,U=profiles[0]
    lam=[]
    for i,g in enumerate(sorted(table)):
        x=S.var(('switch-cover',i));S.add(x,1);lam.append((g,table[g],lattice[g],x))
    S.eq(lin(*[(1,x)for g,a,b,x in lam]),1)
    for s in range(1,q+1):
        S.eq(lin((1,X(s,r-s)),*[(-g[s],x)for g,a,b,x in lam if g[s]]))
    S.add(lin((1,F(1,1)),*[(-b[0],x)for g,a,b,x in lam if b[0]]))
    for s in range(1,q):
        S.add(lin((-1,X(s,r-s-1)),*[(b[1][s],x)for g,a,b,x in lam if b[1][s]]))
    for s in range(1,q+1):
        for k in range(1,r-s+1):
            for Z,lo,hi in ((T,0,1),(F,2,3)):
                S.add(lin((-1,Z(s,k)),*[(b[2][s,k][lo],x)for g,a,b,x in lam if b[2][s,k][lo]]))
                S.add(lin((1,Z(s,k)),*[(-b[2][s,k][hi],x)for g,a,b,x in lam if b[2][s,k][hi]]))
    entries=[]
    for A in sorted(set(orb.values())):
        a=A.bit_count()
        if a==0 or omega[A]!=a:continue
        for u in range(r-a+1):
            for v in range(q-a+1):
                for p in states(r,q,u,v):
                    entries.append((a,u,v,p,S.var(('fixed-overlap',A,u,v,p))))
    for s,d,c in fields(q,w):
        lhs=[(z[0][s,d,c],x)for g,z,b,x in lam if z[0][s,d,c]]
        if not lhs:continue
        rhs=[(-cap(r,q,u,v,p,a,s,c,canonical),x)for a,u,v,p,x in entries if a>=d]
        S.add(lin(*lhs,*[(h,x)for h,x in rhs if h]))
    if canonical:
        for s in range(1,q):
            lhs=[(z[1][s],x)for g,z,b,x in lam if z[1][s]]
            if not lhs:continue
            rhs=[(-weight(r,q,u,v,p,W,s),x)for a,u,v,p,x in entries if a==1]
            S.add(lin(*lhs,*[(h,x)for h,x in rhs if h]))
    print('SWITCH COVER',r,q,e,'mark omega',W,'canonical',canonical,'signatures',len(lam),'extra rows',len(S.rows)-prev,flush=True)
    return S,cc,cl,moments

if __name__=='__main__':
    G.M.H.CB.T=sys.modules[__name__]
    G.M.H.CB.linprog=Active()
    r,q,e,sec=map(int,sys.argv[1:5])
    ok=G.M.H.CB.run(r,q,e,sec,sys.argv[5],len(sys.argv)>6 and sys.argv[6]=='--verify')
    sys.exit(0 if ok else 2)
