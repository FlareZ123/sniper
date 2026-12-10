#!/usr/bin/env python3
"""Necessary-condition solver for the sole-present squarefree frontier.
Uses A8's pinned gradecube8.py and A65's analytic gates. Unknown != UNSAT.
"""
import argparse, concurrent.futures, itertools, json, time
from gradecube8 import build, solve, And, Or, Not, Imp, Eq, Ne, Ite, targets

def augmented(w,d,common,timeout,mode='any',norm=True):
    s,names=build(w,d,w-1,common,timeout,True,None if common else 'L',not common,False,True,True)
    width=max(4,(2*d+2).bit_length()); B=lambda i:f'(_ bv{i} {width})'
    add=lambda a,b:f'(bvadd {a} {b})'; le=lambda a,b:f'(bvule {a} {b})'
    Q=1<<(w-1); A=Q-1; full=2*Q-1; bits=[1<<i for i in range(w-1)]
    F=lambda m:f'first{m}'; L=lambda m:f'x{m}' if common else f'l{m}'; H=lambda m:f'h{m}'
    f=lambda i,j:f'f{i}_{j}'; sep=lambda i:Ne(f(i,1),f(i,2)); q=w-1
    xs=[]
    def ass(c):xs.append('(assert '+c+')')
    def df(n,c):xs.append(f'(define-fun {n} () Bool {c})');return n
    # Distinct nonprincipal labels cannot collide at every prime (strict gap < n).
    for i,j in itertools.combinations(range(1,d+1),2):ass(Or(*(Ne(f(p,i),f(p,j)) for p in range(w))))
    # All-separated sole-present theorem.
    ass(Or(*(Not(sep(i)) for i in range(w-1))))
    # Present-prime residue gate (even if q is pure) and mixed-axis paired gate.
    ass(Or(Not(sep(q)),Eq(f(q,1),f(q,3))))
    if common:ass(Or(*(Ne(F(m),F(m|Q)) for m in range(1,Q))))
    # Absence projector congruence, and companion/pure exclusion.
    for i,p in enumerate(bits):
        ass(Imp(sep(i),And(Eq(f(i,0),f(i,2)),Eq(f(i,3),Ite(Eq('sigma',B(1)),f(i,1),f(i,2))))))
        for m in range(1,full+1):
            if not m&p or m==p:continue
            ass(Imp(And(sep(i),Eq('sigma',B(2)),F(m)),F(m^p)))
            if not common and m&Q:ass(Imp(sep(i),Not(F(m))))
    # A missing-only connected component may not contain the whole complement
    # of q and have a two-prime first mask {p,q} (extended contrast divisor).
    cuts=[]
    for c in range(1,A):
        if not c&1:continue
        cuts.append(Or(*(F(m) for m in range(1,full) if m&c and m&(A^c))))
    conn=df('absConnected',And(*cuts))
    for p in bits:ass(Imp(conn,Not(F(p|Q))))
    # Each absent-only component needs a nonseparated prime in sigma=eta.
    # For every closed nonempty union C of absent components, not all p in C can be separated.
    for c in range(1,Q):
        crosses=Or(*(F(m) for m in range(1,full) if m&c and m&(A^c)))
        ass(Imp(And(Eq('sigma',B(2)),Not(crosses)),Or(*(Not(sep(i)) for i,p in enumerate(bits) if p&c))))
    if common:
        # Separated present-axis switch: if lengths differ, both states are mixed
        # and all residues through the higher top alternate (A8 prefix lemma).
        for m in range(1,Q):
            for u,v in [(m,m|Q),(m|Q,m)]:
                jump=And(sep(q),Eq(L(v),add(L(u),B(1))))
                ass(Imp(jump,And(Eq(H(u),add(L(u),B(1))),Eq(H(v),add(L(v),B(1))))))
                for t in range(3,d+1):ass(Imp(And(jump,le(B(t),H(v))),Eq(f(q,t),f(q,t-2))))
        # Conditional connected-component norm mismatch gate, justified in
        # accompanying manuscript. All absent first factors have one norm m;
        # q-axis norm != m when q is separated. No on-only projection, and a
        # shortest q-on word at a length increase cannot use only absent factors.
        if norm:
            cn=df('connectedSepQ',And(conn,sep(q)))
            for m in range(1,Q):ass(Imp(And(cn,F(m|Q)),F(m)))
            for b in range(1,Q):
                if b.bit_count()<2:continue
                for c in range(1,Q):
                    for m in targets(b,c):
                        ass(Imp(And(cn,F(b),F(b|Q),Eq(L(m|Q),add(L(m),B(1)))),Ne(add(L(c),B(1)),L(m|Q))))
    if mode=='sep':ass(sep(q))
    if mode=='nonsep':ass(Not(sep(q)))
    if mode=='topsep':ass(And(Not(sep(q)),Ne(f(q,2),f(q,3))))
    if mode=='triple':ass(And(Not(sep(q)),Eq(f(q,2),f(q,3))))
    assert s.endswith('(check-sat)\n')
    return s[:-len('(check-sat)\n')]+'\n'.join(xs)+'\n(check-sat)\n',names

def check(t):
    w,d,common,timeout,mode,norm=t
    start=time.monotonic(); s,names=augmented(*t);res=solve(s).strip();row=dict(w=w,d=d,common=common,mode=mode,norm=norm,result=res,seconds=round(time.monotonic()-start,3),bytes=len(s))
    if res=='sat':
        row['model']=solve(s+'(get-value ('+' '.join(names)+'))\n')
    return row

def main():
    p=argparse.ArgumentParser();p.add_argument('--w',type=int,default=6);p.add_argument('--d',type=int,nargs='+');p.add_argument('--shape',choices=['mixed','pure','both'],default='both');p.add_argument('--mode',choices=['any','sep','nonsep','topsep','triple'],default='any');p.add_argument('--timeout',type=int,default=120000);p.add_argument('--workers',type=int,default=2);p.add_argument('--no-norm',action='store_true');a=p.parse_args()
    ts=[]
    for common in (True,False):
        if a.shape=='mixed' and not common or a.shape=='pure' and common:continue
        for d in (a.d or range(4,2*a.w+1+(not common))):ts.append((a.w,d,common,a.timeout,a.mode,not a.no_norm))
    with concurrent.futures.ProcessPoolExecutor(max_workers=a.workers) as e:
        for fut in concurrent.futures.as_completed([e.submit(check,t) for t in ts]):print(json.dumps(fut.result(),sort_keys=True),flush=True)
if __name__=='__main__':main()
