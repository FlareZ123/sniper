#!/usr/bin/env python3
"""Derive exact closed gap-preperiod polynomials from disjoint raw rows."""
from symbolic_count116 import *
import periods116 as per
import json, time

for name,rt,at in [
 ('isl_basic_set_foreach_constraint',C.c_int,[P,CB,P]), # patched below: callback signature differs
 ('isl_constraint_is_equality',C.c_int,[P]),('isl_constraint_free',P,[P]),
 ('isl_constraint_get_constant_val',P,[P]),('isl_constraint_get_coefficient_val',P,[P,C.c_int,C.c_int]),
 ('isl_constraint_dim',C.c_uint,[P,C.c_int]),('isl_basic_set_free',P,[P]),
 ('isl_constraint_get_dim_name',C.c_char_p,[P,C.c_int,C.c_uint])]:
    fn=getattr(lib,name);fn.restype=rt;fn.argtypes=at
CB2=C.CFUNCTYPE(C.c_int,P,P)
lib.isl_basic_set_foreach_constraint.argtypes=[P,CB2,P]


def paramset(cond):return req(lib.isl_set_params(rd(PARAMS,'',cond)))

def canonical(D,p):
    """Reduce by affine equations true on the whole exact domain."""
    hull=req(lib.isl_set_affine_hull(cp(D)));eqs=[];errors=[]
    @CB2
    def fn(c,_):
        try:
            if lib.isl_constraint_is_equality(c)==1:
                if any(val(lib.isl_constraint_get_coefficient_val(c,DIV,i)) for i in range(lib.isl_constraint_dim(c,DIV))):return 0
                q=val(lib.isl_constraint_get_constant_val(c))
                for i in range(lib.isl_constraint_dim(c,PI)):
                    coef=val(lib.isl_constraint_get_coefficient_val(c,PI,i))
                    if coef:q+=coef*sym(lib.isl_constraint_get_dim_name(c,PI,i).decode())
                if q!=0:eqs.append(q)
        except BaseException as e:errors.append(e)
        finally:lib.isl_constraint_free(c)
        return -1 if errors else 0
    status=lib.isl_basic_set_foreach_constraint(hull,fn,None);lib.isl_basic_set_free(hull)
    if errors:raise errors[0]
    if status!=0:raise RuntimeError('constraint callback error')
    if not eqs:return sp.expand(p)
    # Prefer H, then x, then f to eliminate. f=2x-1 => express x in f.
    sol=sp.solve(eqs,[H,X,F],dict=True)
    assert len(sol)==1,(eqs,sol)
    return sp.expand(p.subs(sol[0],simultaneous=True))


def split_floors(D,p):
    fl=p.atoms(sp.floor)
    if not fl:return [(D,sp.expand(p))]
    a=next(a for a in fl if not a.args[0].has(sp.floor));q=sp.together(a.args[0]);num,den=sp.fraction(q)
    assert den.is_Integer and 1<=den<=100,(a,num,den)
    den=int(den);assert sp.Poly(num,H,F,X).total_degree()<=1
    out=[]
    for r in range(den):
        E=inter(cp(D),paramset(f'({num}) % {den} = {r}'))
        if nonempty(E):out.extend(split_floors(E,sp.expand(p.xreplace({a:(num-r)/den}))))
        else:dispose(E)
    dispose(D);return out


def merge_terms(terms):
    groups={}
    for D,p in terms:
        p=sp.expand(p)
        groups[p]=coal(union(groups[p],D)) if p in groups else D
    return [(D,p) for p,D in groups.items()]


def aggregate(domain,terms,verbose=False):
    # Domains in terms are allowed to overlap: each contributes its weight.
    # Maintain a disjoint partition of the parameter domain with accumulated
    # exact count.  Equal polynomials may be merged only AFTER adding weights.
    pieces=[(domain,sp.Integer(0))]
    for idx,(D,p) in enumerate(terms):
        new=[]
        for E,q in pieces:
            A=inter(cp(D),cp(E));B=diff(E,cp(D))
            if nonempty(A):new.append((A,canonical(A,p+q)))
            else:dispose(A)
            if nonempty(B):new.append((B,canonical(B,q)))
            else:dispose(B)
        pieces=merge_terms(new);dispose(D)
        if verbose and idx%20==0:print('aggregate',idx,'/',len(terms),'partitions',len(pieces),flush=True)
    return pieces


def branch(name,domain,Mq,Mr,rows,condition,jstar,qstar,vstar,hpar,verbose=False):
    start=time.monotonic();dom=paramset(substitute(conj(domain,condition),hpar,0))
    if not nonempty(dom):dispose(dom);return []
    terms=[]
    for rn,row in enumerate(rows):
        p=one_row(domain,Mq,Mr,row,condition,jstar,qstar,vstar,hpar)
        for D,W in p:terms.extend(split_floors(D,W))
        if verbose:print(name,'row',rn,'terms',len(terms),flush=True)
    # Merge identical term guards, summing weights; no union before addition.
    # Grouping by domain representation is optional but makes aggregation fast.
    tmp={}
    for D,p in terms:
        k=show(D)
        if k in tmp:
            a,b=tmp[k];tmp[k]=(a,b+p);dispose(D)
        else:tmp[k]=(D,p)
    pieces=aggregate(dom,list(tmp.values()),verbose)
    print(name,condition,'hpar',hpar,'terms',len(terms),'partitions',len(pieces),'sec',round(time.monotonic()-start,2),flush=True)
    h=sym('h');out=[]
    for D,p in pieces:
        pp=sp.expand(p.subs(H,(h-hpar)/2));out.append((show(D),str(pp)))
        if verbose:print(show(D),'=>',pp,flush=True)
        dispose(D)
    return out


def collect():
    args=[]
    def save(*a):args.append(a)
    per.verify_variable_period=save;per.variable_cases();return args

if __name__=='__main__':
    from expected116 import last_rows
    from pathlib import Path
    selector=sys.argv[1] if len(sys.argv)>1 else ''
    out=[]
    for name,domain,Mq,Mr,gq,gr,rows in collect():
        if selector not in name:continue
        for condition,j,q,v in last_rows(name):
            for hpar in (0,1):
                z=branch(name,domain,Mq,Mr,rows,condition,j,q,v,hpar,'--verbose' in sys.argv)
                out.append(dict(name=name,condition=condition,hpar=hpar,pieces=z))
    dest=Path('prefix-'+(selector.replace(' ','-') or 'all')+'.json')
    dest.write_text(json.dumps(out,indent=2)+'\n')
