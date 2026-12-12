#!/usr/bin/env python3
"""Exact parametric weighted lattice counting by consecutive-fiber peeling.
All set operations are exact ISL. Polynomial sums use rational arithmetic.
This is tailored to the bounded affine-row lattice sets of A60.  A finite
number of interval pieces is certified at each stage; there is no sampling.
"""
from periods116 import *
import sympy as sp
import re
from collections import defaultdict
from functools import lru_cache

# isl_dim_param=1, isl_dim_in=2, isl_dim_set=3, isl_dim_div=4.
PI=1;IN=2;SET=3;DIV=4
CB=C.CFUNCTYPE(C.c_int,P,P,P)
for name,rt,at in [
 ('isl_set_move_dims',P,[P,C.c_int,C.c_uint,C.c_int,C.c_uint,C.c_uint]),
 ('isl_set_dim',C.c_uint,[P,C.c_int]),
 ('isl_set_get_dim_name',C.c_char_p,[P,C.c_int,C.c_uint]),
 ('isl_set_dim_min',P,[P,C.c_int]),('isl_pw_aff_foreach_piece',C.c_int,[P,CB,P]),
 ('isl_pw_aff_free',P,[P]),('isl_aff_free',P,[P]),('isl_aff_dim',C.c_uint,[P,C.c_int]),
 ('isl_aff_get_dim_name',C.c_char_p,[P,C.c_int,C.c_uint]),
 ('isl_aff_get_constant_val',P,[P]),('isl_aff_get_coefficient_val',P,[P,C.c_int,C.c_int]),
 ('isl_aff_get_div',P,[P,C.c_int]),('isl_val_to_str',P,[P]),('isl_val_free',P,[P]),
 ('isl_aff_to_str',P,[P]),('isl_set_project_out',P,[P,C.c_int,C.c_uint,C.c_uint]),
 ('isl_set_params',P,[P]),('isl_set_from_params',P,[P]),
 ('isl_set_intersect_params',P,[P,P]),
 ('isl_set_affine_hull',P,[P]),('isl_basic_set_to_set',P,[P]),
 ('isl_set_count_val',P,[P])]:
    fn=getattr(lib,name);fn.restype=rt;fn.argtypes=at

sym=lambda name:sp.Symbol(name,integer=True)
H,F,X,U,J,V=map(sym,['H','f','x','u','j','v'])
PARAMS='H,f,x'

def val(v):
    v=req(v);s=C.string_at(req(lib.isl_val_to_str(v))).decode();lib.isl_val_free(v)
    return sp.Rational(s)

def aff_expr(a,depth=0):
    assert depth<20
    r=val(lib.isl_aff_get_constant_val(a))
    for dim in (PI,IN):
        for i in range(lib.isl_aff_dim(a,dim)):
            c=val(lib.isl_aff_get_coefficient_val(a,dim,i))
            if c:
                name=lib.isl_aff_get_dim_name(a,dim,i)
                if name is None:raise AssertionError(('unnamed affine dim',C.string_at(lib.isl_aff_to_str(a))))
                r+=c*sym(name.decode())
    for i in range(lib.isl_aff_dim(a,DIV)):
        c=val(lib.isl_aff_get_coefficient_val(a,DIV,i))
        if c:
            d=req(lib.isl_aff_get_div(a,i));t=aff_expr(d,depth+1);lib.isl_aff_free(d)
            r+=c*sp.floor(t)
    return sp.expand(r)

def affine_pieces(graph):
    """One-dimensional single-valued graph -> exact (domain, affine expr)."""
    pw=req(lib.isl_set_dim_min(cp(graph),0));pieces=[];errors=[]
    @CB
    def callback(s,a,_):
        try:pieces.append((s,aff_expr(a)))
        except BaseException as e:errors.append(e);dispose(s)
        finally:lib.isl_aff_free(a)
        return -1 if errors else 0
    status=lib.isl_pw_aff_foreach_piece(pw,callback,None);lib.isl_pw_aff_free(pw)
    if errors:raise errors[0]
    if status!=0:raise RuntimeError('pw_aff callback failure')
    # Independently reconstruct the graph from the extracted expressions.
    # This checks both the exact rational coefficient/floor conversion and
    # pairwise disjointness of all parameter domains used in the summation.
    pn=','.join(names(graph,PI));zn=names(graph,SET)[0]
    seen=rd(pn,zn,'1=0')
    for dom,expr in pieces:
        num,den=sp.fraction(sp.together(expr))
        assert den.is_Integer and den>0
        part=req(lib.isl_set_intersect_params(rd(pn,zn,f'{den}*{zn} = ({num})'),req(lib.isl_set_params(cp(dom)))))
        empty(inter(cp(seen),cp(part)),'affine piece overlap')
        seen=union(seen,part)
    equal(seen,graph,'extracted affine graph exact');dispose(seen)
    return pieces

def nonempty(s):
    k=lib.isl_set_is_empty(s)
    if k not in (0,1):raise RuntimeError('emptiness error')
    return k==0

def move(s,dst,dp,src,sp0,n):
    return req(lib.isl_set_move_dims(s,dst,dp,src,sp0,n)) if n else s

def names(s,dim):return [lib.isl_set_get_dim_name(s,dim,i).decode() for i in range(lib.isl_set_dim(s,dim))]

@lru_cache(maxsize=64)
def power_sum(k):
    z=sym('_sum_z');n=sym('_sum_n')
    # Sum z^k for z=0,...,n-1 as an exact polynomial in n. It extends
    # to negative endpoints because its first difference is n^k.
    p=sp.expand(sp.summation(z**k,(z,0,n-1)))
    assert sp.expand(p.subs(n,n+1)-p-n**k)==0 and p.subs(n,0)==0
    return n,p

def weighted_sum(W,z,a,b):
    """Sum W(z) for a<=z<b, with exact symbolic endpoints."""
    poly=sp.Poly(W,z);out=0
    for (k,),c in poly.terms():
        n,p=power_sum(k)
        out+=c*(p.subs(n,b)-p.subs(n,a))
    return sp.expand(out)


def eliminate(D,W,verbose=False):
    """Eliminate last set dimension, return weighted domains on remaining dims.
    D has fixed global parameters (H,f,x).  W is polynomial in the eliminated
    variable (coefficients may be quasi-polynomials in remaining coordinates).
    """
    pnames=names(D,PI);dnames=names(D,SET);assert len(dnames)>=1
    pcount=len(pnames);n=len(dnames)-1;z=sym(dnames[-1]);pall=','.join(pnames+dnames[:-1]);zn=dnames[-1]
    D=move(D,PI,pcount,SET,0,n)
    # If libisl uses parameter-only local divisions, affine pieces may have
    # floors, extracted exactly.  The sentinel complement is unbounded, but
    # the condition b>a guarantees a finite first gap for each bounded fiber.
    out=[];peels=0
    while nonempty(D):
        peels+=1
        if peels>40:raise RuntimeError(('non-interval fibers?',pall,zn,show(D)[:1000]))
        start=lexmin(cp(D))
        missing=diff(rd(pall,zn,'1=1'),cp(D))
        gap=lexmin(apply(product(cp(start),missing),mp(pall,'a,b',zn,'b>a and '+zn+'=b')))
        I=apply(product(cp(start),cp(gap)),mp(pall,'a,b',zn,f'a<={zn} and {zn}<b'))
        empty(diff(cp(I),cp(D)),'peel interval subset')
        if not nonempty(I):raise AssertionError('empty peel')
        # Every active parameter fiber must have exactly one start and gap.
        sd=req(lib.isl_set_project_out(cp(start),SET,0,1));gd=req(lib.isl_set_project_out(cp(gap),SET,0,1));dd=req(lib.isl_set_project_out(cp(D),SET,0,1))
        equal(sd,dd,'start fiber cover');equal(gd,dd,'gap fiber cover');dispose(sd,gd,dd)
        A=affine_pieces(start);B=affine_pieces(gap)
        for ca,a in A:
            for cb,b in B:
                C0=inter(cp(ca),cp(cb))
                if not nonempty(C0):dispose(C0);continue
                expr=weighted_sum(W,z,a,b)
                if z in expr.free_symbols:raise AssertionError(('remaining variable',expr,z))
                C0=move(C0,SET,0,PI,pcount,n)
                if expr!=0:out.append((coal(C0),expr))
                else:dispose(C0)
        for q,_ in A+B:dispose(q)
        D=coal(diff(D,I));dispose(start,gap)
    dispose(D)
    if verbose:print('eliminate',zn,'peels',peels,'pieces',len(out),flush=True)
    return out

def eliminate_all(D,W=sp.Integer(1),verbose=False):
    pieces=[(D,W)]
    for _ in range(lib.isl_set_dim(D,SET)):
        nxt=[]
        for C0,p in pieces:nxt.extend(eliminate(C0,p,verbose))
        pieces=nxt
        if verbose:print('total pieces',len(pieces),flush=True)
    return pieces

def substitute(s,hpar,ipar):
    return re.sub(r'\bi\b',f'(2*u+{ipar})',re.sub(r'\bh\b',f'(2*H+{hpar})',s))

def row_set(domain,Mq,Mr,row,condition,jstar,qstar,vstar,hpar,ipar):
    q,lo,hi,c=row
    A=f'({Mq[0]}*h+{Mq[1]})';B=f'({Mr})'
    # Normalized cutoff for L; raw row normalization and disjointness were
    # proved separately. Include explicit i bound to remove vacuous i.
    ibound='0<=i<=3*h' if re.search(r'\bi\b',' '.join(row)) else 'i=0'
    # Compare (q+carry,v-carry*f) to normalized L by carrying its raw digit.
    cuts=[]
    for a in range(-4,5):
        for b in range(-4,5):
            r=f'(v+{-a}*f)';R=f'(({vstar})+{-b}*f)';Q=f'(({q})+{a})';QQ=f'(({qstar})+{b})'
            cuts.append(conj(f'0<={r}<f',f'0<={R}<f',disj(f'{Q}<{QQ}',conj(f'{Q}={QQ}',f'{r}<={R}'))))
    z=conj(domain,condition,'j>=0',ibound,c,f'({lo})<=v<=({hi})',disj(f'j<({jstar})',conj(f'j=({jstar})',disj(*cuts))))
    # h parity and i parity remove all nontrivial j-floors depending on u.
    return coal(rd(PARAMS,'u,j,v',substitute(z,hpar,ipar)))

def one_row(domain,Mq,Mr,row,condition,jstar,qstar,vstar,hpar,verbose=False):
    out=[]
    for ipar in (0,1):
        D=row_set(domain,Mq,Mr,row,condition,jstar,qstar,vstar,hpar,ipar)
        out.extend(eliminate_all(D,verbose=verbose))
    return out

if __name__=='__main__':
    D=rd(PARAMS,'u,j,v','H>=1 and f>=3 and x=2 and 0<=u<H and 0<=j<=2*u+H and -f<=v<=f-1')
    pieces=eliminate_all(D,verbose=True)
    for D,p in pieces:print(show(D),p)
