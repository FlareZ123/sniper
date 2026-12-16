#!/usr/bin/env python3
from tailcounts116 import *
import periods116 as per
import re

def disjoint_rows(name,domain,Mq,Mr,gq,gr,rows):
    par,dims,A,B,res,common,S=make_variable(domain,Mq,Mr,rows)
    seen=rd(par,dims,'1=0'); overlap=[]; incomplete=[]; noninjective=[]
    for number,(q0,l,u,c) in enumerate(rows):
        raw=rd(par,'j,i,v',conj(domain,'j>=0',('0<=i<=3*h' if re.search(r'\bi\b',' '.join((q0,l,u,c))) else 'i=0'),c,f'({l})<=v',f'v<=({u})'))
        rules=[conj('j=j0',f'q=({q0})+({d})',f'r=v+{-d}*f',res) for d in range(-4,5)]
        M=req(lib.isl_map_intersect_domain(mp(par,'j0,i,v',dims,disj(*rules)),cp(raw)))
        # Raw predicates use j, map has source j0; ensure expressions above refer only i/v/q etc
        cover=req(lib.isl_map_domain(req(lib.isl_map_copy(M))))
        if lib.isl_set_is_equal(raw,cover)!=1: incomplete.append((number,show(diff(cp(raw),cp(cover)))[:300]))
        if lib.isl_map_is_injective(M)!=1 or lib.isl_map_is_single_valued(M)!=1: noninjective.append(number)
        Rbox=req(lib.isl_map_range(M))
        ov=inter(cp(seen),cp(Rbox))
        if lib.isl_set_is_empty(ov)!=1: overlap.append((number,show(ov)[:300]))
        seen=coal(union(seen,Rbox))
        dispose(raw,cover,ov)
    equal(seen,S,name+' exact')
    dispose(seen,S)
    assert not incomplete and not noninjective and not overlap,(name,incomplete,noninjective,overlap)
    print(name,'PASS disjoint normalized raw rows',len(rows),flush=True)
per.verify_variable_period=disjoint_rows
per.variable_cases()
