#!/usr/bin/env python3
"""Exact stabilizer and last-mismatch classification for the A60 block families.
See review116.py for literal recurrence checks.  No finite sampling is used for
minimal-period or onset claims on unbounded domains.
"""
from review116 import *
from expected116 import last_rows, FIXED
for name,restype,argtypes in [('isl_set_lexmin',P,[P]),('isl_set_lexmax',P,[P]),('isl_set_is_subset',C.c_int,[P,P])]:
    fn=getattr(lib,name);fn.restype=restype;fn.argtypes=argtypes

def show(s): return C.string_at(req(lib.isl_set_to_str(s))).decode()
def lexmin(s):return req(lib.isl_set_lexmin(s))
def lexmax(s):return req(lib.isl_set_lexmax(s))

def make_variable(domain,Mq,Mr,rows):
    par='h,f,x'; dims='j,q,r';A=f'({Mq[0]}*h+{Mq[1]})';B=f'({Mr})'
    res=conj('q>=0','r>=0','r<f',disj(f'q<{A}',conj(f'q={A}',f'r<{B}')))
    common=conj(domain,'j>=0',res)
    predicates=[]
    for q0,lo,hi,cond in rows:
        for carry in range(-4,5):
            predicates.append('exists (i,v : '+conj(f'q=({q0})+({carry})',f'({lo})<=v',f'v<=({hi})',f'r=v+{-carry}*f',cond)+')')
    S=coal(rd(par,dims,conj(common,disj(*predicates))))
    return par,dims,A,B,res,common,S

def verify_variable_period(name,domain,Mq,Mr,gq,gr,rows):
    par,dims,A,B,res,common,S=make_variable(domain,Mq,Mr,rows)
    U=rd(par,'q,r',conj(domain,res))
    R=coal(apply(cp(S),mp(par,'j,q0,r0','q,r','j=10*h+20 and q=q0 and r=r0')))
    # The integer shift is deltaq*f+deltar with normalized 0<=delta<m.
    # Translate each present residue and record which delta sends it absent.
    C=diff(cp(U),cp(R));raw=product(cp(R),cp(U))
    M=rd(par,'dq,dr,q,r','1=0')
    for c in (0,1):
        for d in (-1,0,1):
            cond=conj('dq=dq0','dr=dr0',f'q=aq+dq0-{c}*{A}+({d})',f'r=ar+dr0-{c}*{B}+{-d}*f',res)
            M=union(M,apply(cp(raw),mp(par,'aq,ar,dq0,dr0','dq,dr,q,r',cond)))
    bad=coal(apply(inter(coal(M),product(cp(U),C)),mp(par,'dq,dr,q,r','q0,r0','q0=dq and r0=dr')))
    good=coal(diff(cp(U),bad))
    endpoint=rd(par,'q,r',conj(domain,f'q={A}',f'r={B}'))
    least=coal(lexmin(union(diff(cp(good),rd(par,'q,r','q=0 and r=0')),endpoint)))
    expected=rd(par,'q,r',conj(domain,'q=2','r=0')) if name in ('odd-boundary','f3 midpoint') else rd(par,'q,r',conj(domain,f'q={A}',f'r={B}'))
    equal(least,expected,name+' exact least modulus');dispose(expected)
    print(name,'LEAST',show(least),flush=True)
    # Period shifts form a finite cyclic subgroup. A smallest positive delta
    # is exact, with m included as the identity's positive representative.
    # For onset, compare the actual S against S shifted by the least period.
    # Need map of each n to n+delta in full coordinates. Build image of S under
    # subtraction of delta instead, permitting original block j0 and result j>=0.
    V=rd(par,dims,'1=0')
    raw2=product(cp(S),cp(least))
    # To invert translation, use the same normalized forward equation, with
    # input n represented by output j,q,r and n+delta by j0,q0,r0.
    for c in (0,1):
        for d in (-1,0,1):
            cond=conj(f'j0=j+{c}',f'q0=q+dq-{c}*{A}+({d})',f'r0=r+dr-{c}*{B}+{-d}*f','j>=0',res)
            V=union(V,apply(cp(raw2),mp(par,'j0,q0,r0,dq,dr',dims,cond)))
    V=coal(V)
    mismatch=coal(union(diff(cp(S),cp(V)),diff(V,cp(S))))
    last=coal(lexmax(mismatch))
    clauses=[]
    for c,j,q,v in last_rows(name):
        for d in range(-4,5):
            clauses.append(conj(c,f'j={j}',f'q=({q})+({d})',f'r=({v})+{-d}*f',res))
    expected=coal(rd(par,dims,conj(domain,disj(*clauses))))
    equal(last,expected,name+' closed last mismatch');dispose(expected)
    print(name,'LAST',show(last),flush=True)
    dispose(U,R,raw,good,least,S,raw2,last)


def variable_cases():
    pos.certify=verify_variable_period
    rem.certify=verify_variable_period
    small.certify=verify_variable_period
    pos.positive();pos.near()
    verify_variable_period('far-negative','h>=1 and x>=2 and f>=2*x',(6,-1),'2*x-1','2*h','x',rem.far_rows())
    verify_variable_period('odd-boundary','h>=1 and x>=3 and f=2*x-1',(6,0),'0','2*h','x',rem.boundary_rows())
    verify_variable_period('even multiple','h>=1 and f>=5 and x=0',(6,-2),'f-1','2*h','0',rem.even_rows(0))
    verify_variable_period('even+1','h>=1 and f>=4 and x=1 and (h>=2 or f>=5)',(6,-1),'1','2*h','1',rem.even_rows(1))
    rem.simple()
    verify_variable_period('odd center','h>=1 and f>=4 and x=0',(6,2),'f-1','2*h+1','0',odd.rows(0))
    verify_variable_period('odd center -1','h>=2 and f>=4 and x=1',(6,2),'f-3','2*h','f-1',odd.rows(-1))
    small.f3mid()

def fixed_case(name,f,G,D,A,B,H,J):
    K=2*f;m=f'({A}*h+{B})';g=f'({G}*h+{D})';par='h';dims='j,r';dom=f'h>={H}'
    common=conj(dom,'j>=0','r>=0',f'r<{m}')
    rows=independent_table(f,G,D,A,B,H,J)
    clause=[]
    for j,k,a,c,b,d in rows:
        clause.append(conj(f'j={j}' if j<J else f'j>={J}',f'exists (u : r={K}*u+{k} and ({a}*h+{c})<=u and u<=({b}*h+{d}))'))
    S=coal(rd(par,dims,conj(common,disj(*clause))))
    U=rd(par,'r',conj(dom,'r>=0',f'r<{m}'))
    R=coal(apply(cp(S),mp(par,'j,r0','r',f'j={J} and r=r0')))
    C=diff(cp(U),cp(R));raw=product(cp(R),cp(U))
    M=rd(par,'dr,r','1=0')
    for c in (0,1):
        cond=conj('dr=dr0',f'r=ar+dr0-{c}*{m}','r>=0',f'r<{m}')
        M=union(M,apply(cp(raw),mp(par,'ar,dr0','dr,r',cond)))
    bad=coal(apply(inter(coal(M),product(cp(U),C)),mp(par,'dr,r','r0','r0=dr')))
    good=coal(diff(cp(U),bad))
    endpoint=rd(par,'r',conj(dom,f'r={m}'))
    least=coal(lexmin(union(diff(cp(good),rd(par,'r','r=0')),endpoint)))
    expected=rd(par,'r',conj(dom,f'r={m}'))
    equal(least,expected,name+' exact least modulus');dispose(expected)
    print(name,'LEAST',show(least),flush=True)
    raw2=product(cp(S),cp(least));V=rd(par,dims,'1=0')
    for c in (0,1):
        cond=conj(f'j0=j+{c}',f'r0=r+dr-{c}*{m}','j>=0','r>=0',f'r<{m}')
        V=union(V,apply(cp(raw2),mp(par,'j0,r0,dr',dims,cond)))
    V=coal(V)
    mismatch=coal(union(diff(cp(S),cp(V)),diff(V,cp(S))))
    last=coal(lexmax(mismatch))
    j0,r0,_,_=FIXED[name]
    expected=rd(par,dims,conj(dom,f'j={j0}',f'r={r0}'))
    equal(last,expected,name+' closed last mismatch');dispose(expected)
    print(name,'LAST',show(last),flush=True)
    dispose(U,R,raw,good,least,S,raw2,last)

if __name__=='__main__':
    if len(sys.argv)==1 or 'variable' in sys.argv:variable_cases()
    if len(sys.argv)==1 or 'fixed' in sys.argv:
        for args in small.CASES:fixed_case(*args)
    lib.isl_ctx_free(CTX)
