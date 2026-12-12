#!/usr/bin/env python3
"""Exact equality of the compact closed table and the derived count cells.
Run derive_prefix116.py (no selector) first. No point sampling establishes
any of the unbounded table equalities.
"""
from derive_prefix116 import *
from closed_preperiod116 import VAR,FIXED_Q,FINITE_Q,key,preperiod
from expected116 import last_rows
from fixedcounts116 import PRE,check_prefix
from collections import Counter


def verify_variable():
    cases=collect();data=json.load(open('prefix-all.json'))
    expected=Counter((name,c,hpar) for name,domain,Mq,Mr,gq,gr,rows in cases for c,j,q,v in last_rows(name) for hpar in (0,1))
    assert Counter((a['name'],a['condition'],a['hpar']) for a in data)==expected
    idx=0;cells=0;nonempty_branches=0
    for name,domain,Mq,Mr,gq,gr,rows in cases:
        for cond,j,q,v in last_rows(name):
            for hpar in (0,1):
                record=data[idx];idx+=1
                assert (record['name'],record['condition'],record['hpar'])==(name,cond,hpar)
                base=paramset(substitute(conj(domain,cond),hpar,0))
                if nonempty(base):nonempty_branches+=1
                covered=paramset('1=0');guards=[]
                for guard,poly,den in VAR[key(name)]:
                    D=inter(cp(base),paramset(substitute(guard,hpar,0)))
                    if not nonempty(D):dispose(D);continue
                    empty(inter(cp(covered),cp(D)),'compact table disjoint')
                    covered=union(covered,cp(D));p=sp.sympify(poly,locals={'h':2*H+hpar,'f':F,'x':X})/den
                    guards.append((D,p))
                equal(covered,base,'compact table exact domain');dispose(covered)
                seen=paramset('1=0')
                for d0,p0 in record['pieces']:
                    D=req(lib.isl_set_read_from_str(CTX,d0.encode()))
                    empty(diff(cp(D),cp(base)),'derived cell within domain')
                    empty(inter(cp(D),cp(seen)),'derived cell disjoint')
                    seen=union(seen,cp(D));cells+=1
                    p=sp.sympify(p0,locals={'h':2*H+hpar,'f':F,'x':X})
                    for E,q in guards:
                        A=inter(cp(E),cp(D))
                        if nonempty(A):assert canonical(A,p-q)==0,(name,cond,hpar,show(A),p,q)
                        dispose(A)
                    dispose(D)
                equal(seen,base,'derived cells exactly cover domain');dispose(seen,base)
                for E,_ in guards:dispose(E)
        print(name,'PASS compact polynomial equality',flush=True)
    print('ALL VARIABLE',len(cases),'calls',nonempty_branches,'nonempty parity branches',cells,'exact cells',flush=True)

def verify_fixed_finite():
    assert len(FIXED_Q)==len(small.CASES)
    for args in small.CASES:
        n,f,G,D,A,B,H,J=args
        assert G==2*f and FIXED_Q[f,D]==(H,*PRE[n])
        check_prefix(*args)
    assert set(FINITE_Q)=={(f,g) for f,g,m,t in small.EXCEPTIONS}
    for f,g,m,t in small.EXCEPTIONS:
        assert FINITE_Q[f,g]==sum(literal_greedy(f,g,t+m)[:t])
    print('ALL FIXED AND FINITE PASS',flush=True)

if __name__=='__main__':
    verify_variable();verify_fixed_finite()
