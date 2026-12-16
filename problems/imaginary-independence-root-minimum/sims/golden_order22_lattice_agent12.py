#!/usr/bin/env python3
"""Exact switch-lattice constraints on the unmarked two-clique profile."""
import inspect,os,sys,subprocess
import golden_order22_matching_agent12 as M
from active_solver_agent17 import Active
from check_golden_switch_lattice_agent12 import parse_table
B=M.B
lin=B.lin

# Expose the exact profile while retaining all existing matching rows.
ns=dict(M.__dict__)
source=inspect.getsource(M.build)
assert source.count("return S,cc,cl,moments")==1
exec(compile(source.replace("return S,cc,cl,moments",
                            "return S,cc,cl,moments,profiles"),
             "matching_exposed.py","exec"),ns)

def build(r,q,e):
    S,cc,cl,moments,profiles=ns["build"](r,q,e)
    X,F,Y,T,U=profiles[0]
    table=parse_table(r,q,subprocess.check_output(
        [os.environ["AGENT12_LATTICE_EXE"],str(r),str(q)],text=True))
    assert q==7 and len(table)==1833
    prev=len(S.rows)
    lam=[]
    for i,(g,record) in enumerate(sorted(table.items())):
        w=S.var(("switch-lattice",i));S.add(w,1)
        lam.append((g,record,w))
    S.eq(lin(*[(1,w) for g,record,w in lam]),1)
    for s in range(1,q+1):
        S.eq(lin((1,X(s,r-s)),*[(-g[s],w) for g,record,w in lam if g[s]]))
    S.add(lin((1,F(1,1)),*[(-record[0],w) for g,record,w in lam if record[0]]))
    for s in range(1,q):
        S.add(lin((-1,X(s,r-s-1)),*[(record[1][s],w) for g,record,w in lam if record[1][s]]))
    for s in range(1,q+1):
        for k in range(1,r-s+1):
            for Z,lo,hi in ((T,0,1),(F,2,3)):
                S.add(lin((-1,Z(s,k)),*[(record[2][s,k][lo],w) for g,record,w in lam if record[2][s,k][lo]]))
                S.add(lin((1,Z(s,k)),*[(-record[2][s,k][hi],w) for g,record,w in lam if record[2][s,k][hi]]))
    print('SWITCH LATTICE',r,q,e,'signatures',len(lam),'vars',len(S.indices),'extra rows',len(S.rows)-prev,flush=True)
    return S,cc,cl,moments

if __name__=='__main__':
    M.H.CB.T=sys.modules[__name__]
    M.H.CB.linprog=Active()
    r,q,e,sec=map(int,sys.argv[1:5])
    ok=M.H.CB.run(r,q,e,sec,sys.argv[5],len(sys.argv)>6 and sys.argv[6]=='--verify')
    sys.exit(0 if ok else 2)
