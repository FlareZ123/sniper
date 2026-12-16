#!/usr/bin/env python3
"""Independent unsplit-coordinate exact replay of A60's greedy 2-sumfree proof.
Run from sims with the five pinned A60 Python modules and libisl installed.
Uses the author's explicit row data, but no author certificate operations.
"""
import ctypes as C
import ctypes.util
import hashlib
import pathlib
import sys
import periodicity_sectors_agent60 as pos
import remaining_sectors_agent60 as rem
import odd_center_agent60 as odd
import small_seeds_agent60 as small

P=C.c_void_p
lib=C.CDLL(ctypes.util.find_library('isl'))
for name, restype, argtypes in [
    ('isl_ctx_alloc',P,[]),('isl_set_read_from_str',P,[P,C.c_char_p]),
    ('isl_map_read_from_str',P,[P,C.c_char_p]),('isl_set_copy',P,[P]),
    ('isl_set_union',P,[P,P]),('isl_set_intersect',P,[P,P]),
    ('isl_set_subtract',P,[P,P]),('isl_set_coalesce',P,[P]),
    ('isl_set_flat_product',P,[P,P]),('isl_set_apply',P,[P,P]),
    ('isl_set_is_empty',C.c_int,[P]),('isl_set_is_equal',C.c_int,[P]),
    ('isl_set_free',P,[P]),('isl_set_to_str',P,[P]),('isl_ctx_free',None,[P]),
    ('isl_set_n_basic_set',C.c_int,[P])]:
    fn=getattr(lib,name);fn.restype=restype;fn.argtypes=argtypes
CTX=lib.isl_ctx_alloc()

def req(p):
    if not p: raise RuntimeError('null libisl object')
    return p

def conj(*xs):return ' and '.join('('+x+')' for x in xs)
def disj(*xs):return ' or '.join('('+x+')' for x in xs)
def rd(param,dims,condition):
    return req(lib.isl_set_read_from_str(CTX,f'[{param}] -> {{ [{dims}] : {condition} }}'.encode()))
def mp(param,src,dst,condition):
    return req(lib.isl_map_read_from_str(CTX,f'[{param}] -> {{ [{src}] -> [{dst}] : {condition} }}'.encode()))
def cp(s):return req(lib.isl_set_copy(s))
def union(a,b):return req(lib.isl_set_union(a,b))
def inter(a,b):return req(lib.isl_set_intersect(a,b))
def diff(a,b):return req(lib.isl_set_subtract(a,b))
def coal(a):return req(lib.isl_set_coalesce(a))
def apply(a,b):return req(lib.isl_set_apply(a,b))
def product(a,b):return req(lib.isl_set_flat_product(a,b))
def empty(a,name):
    n=lib.isl_set_is_empty(a)
    if n!=1:
        msg=C.string_at(req(lib.isl_set_to_str(a))).decode() if n==0 else 'isl error'
        raise AssertionError((name,msg[:4000]))
    lib.isl_set_free(a)
def equal(a,b,name):
    if lib.isl_set_is_equal(a,b)!=1:
        empty(diff(cp(a),cp(b)),name+' left-right')
        empty(diff(cp(b),cp(a)),name+' right-left')
        raise AssertionError(name+' equality error')
def dispose(*ss):
    for s in ss: lib.isl_set_free(s)

var_count=0; fixed_count=0; vacuous=0

def verify_variable(name,domain,Mq,Mr,gq,gr,rows):
    """Use full (block,quotient,digit) coordinates, no even/odd split."""
    global var_count,vacuous
    par='h,f,x'; dims='j,q,r'
    A=f'({Mq[0]}*h+{Mq[1]})'; B=f'({Mr})'; G=f'({gq})'; H=f'({gr})'
    dom=rd(par,'',domain)
    if lib.isl_set_is_empty(dom)==1:vacuous+=1
    bad_params=rd(par,'',conj(domain,disj('f<=0',f'{A}<=0',f'{B}<0',f'{B}>=f',f'{H}<0',f'{H}>=f',f'{G}<1',conj(f'{G}=1',f'{H}<=0'),f'{G}>{A}',conj(f'{G}={A}',f'{H}>={B}'))))
    empty(bad_params,name+' normalized parameters')
    dispose(dom)
    res=conj('q>=0','r>=0','r<f',disj(f'q<{A}',conj(f'q={A}',f'r<{B}')))
    common=conj(domain,'j>=0',res)
    predicates=[]
    for q0,lo,hi,cond in rows:
        for carry in range(-4,5):
            predicates.append('exists (i,v : '+conj(f'q=({q0})+({carry})',f'({lo})<=v',f'v<=({hi})',f'r=v+{-carry}*f',cond)+')')
    S=coal(rd(par,dims,conj(common,disj(*predicates))))
    D=rd(par,dims,conj(common,disj('j>0',conj('j=0',disj(f'q>{G}',conj(f'q={G}',f'r>{H}'))))))
    E=rd(par,dims,conj(common,'j=0',disj(conj('q=1','r=0'),conj(f'q={G}',f'r={H}'))))
    equal(diff(cp(S),cp(D)),E,name+' exact seeds')
    # Use distinct coordinate tuples, not a lex ordering or parity split.
    conds=[]
    for c in (0,1):
        for d in (-1,0,1):
            conds.append(conj('j1!=j2 or q1!=q2 or r1!=r2',f'j=j1+j2+{c}',f'q=q1+q2-{c}*{A}+({d})',f'r=r1+r2-{c}*{B}+{-d}*f',res))
    # ISL permits a constant times an affine expression.
    T=coal(apply(product(cp(S),cp(S)),mp(par,'j1,q1,r1,j2,q2,r2',dims,disj(*conds))))
    empty(inter(cp(D),inter(cp(S),cp(T))),name+' overlap')
    empty(diff(cp(D),union(cp(S),cp(T))),name+' missing')
    # Explicit, machine-checked uniform block stabilization, not an informal
    # assertion about bounded raw row indices.
    after=rd(par,dims,conj(common,'j>=10*h+20'))
    back=apply(cp(S),mp(par,'j0,q0,r0',dims,'j=j0-1 and q=q0 and r=r0'))
    equal(inter(cp(S),cp(after)),inter(back,cp(after)),name+' stable tail')
    print(name,'PASS unsplit exact, j>=10h+20',lib.isl_set_n_basic_set(S),lib.isl_set_n_basic_set(T),flush=True)
    dispose(S,D,E,T,after)
    var_count+=1

# Use the exact original row data, but dispatch to the independent checker.
def variable_cases():
    pos.certify=verify_variable
    rem.certify=verify_variable
    small.certify=verify_variable
    pos.positive();pos.near()
    verify_variable('far-negative','h>=1 and x>=2 and f>=2*x',(6,-1),'2*x-1','2*h','x',rem.far_rows())
    verify_variable('odd-boundary','h>=1 and x>=3 and f=2*x-1',(6,0),'0','2*h','x',rem.boundary_rows())
    verify_variable('even multiple','h>=1 and f>=5 and x=0',(6,-2),'f-1','2*h','0',rem.even_rows(0))
    verify_variable('even+1','h>=1 and f>=4 and x=1 and (h>=2 or f>=5)',(6,-1),'1','2*h','1',rem.even_rows(1))
    rem.simple()
    verify_variable('odd center','h>=1 and f>=4 and x=0',(6,2),'f-1','2*h+1','0',odd.rows(0))
    verify_variable('odd center -1','h>=2 and f>=4 and x=1',(6,2),'f-3','2*h','f-1',odd.rows(-1))
    small.f3mid()

def literal_greedy(f,g,N):
    s=[False]*N;s[f]=s[g]=True
    for n in range(g+1,N):
        s[n]=not any(s[a] and s[n-a] for a in range(1,(n+1)//2))
    return s

def intervals(values):
    out=[]
    for v in values:
        if out and v==out[-1][1]+1:out[-1]=(out[-1][0],v)
        else:out.append((v,v))
    return out

def independent_table(f,G,D,A,B,H,J):
    K=2*f; tables=[]
    for h in (H,H+1,H+2):
        m=A*h+B;g=G*h+D;S=literal_greedy(f,g,(J+1)*m)
        tables.append([[intervals(i for i in range((m-k+K-1)//K) if S[j*m+K*i+k]) for k in range(K)] for j in range(J+1)])
    table=[]
    for j in range(J+1):
        for k in range(K):
            X,Y,Z=[t[j][k] for t in tables]
            assert len(X)==len(Y)==len(Z)
            for (l,u),(l1,u1),(l2,u2) in zip(X,Y,Z):
                a=l1-l;b=u1-u
                assert l2-l1==a and u2-u1==b
                table.append((j,k,a,l-a*H,b,u-b*H))
    return table

def verify_fixed(name,f,G,D,A,B,H,J):
    global fixed_count
    K=2*f; m=f'({A}*h+{B})';g=f'({G}*h+{D})';par='h';dims='j,r'
    dom=f'h>={H}'
    empty(rd(par,'',conj(dom,disj(f'{g}<={f}',f'{m}<={g}'))),name+' parameters')
    common=conj(dom,'j>=0','r>=0',f'r<{m}')
    rows=independent_table(f,G,D,A,B,H,J)
    assert rows==small.infer(f,G,D,A,B,H,J,K),name+' independent table disagreement'
    clause=[]
    for j,k,a,c,b,d in rows:
        clause.append(conj(f'j={j}' if j<J else f'j>={J}',f'exists (u : r={K}*u+{k} and ({a}*h+{c})<=u and u<=({b}*h+{d}))'))
    S=coal(rd(par,dims,conj(common,disj(*clause))))
    Dset=rd(par,dims,conj(common,disj('j>0',conj('j=0',f'r>{g}'))))
    E=rd(par,dims,conj(common,'j=0',disj(f'r={f}',f'r={g}')))
    equal(diff(cp(S),cp(Dset)),E,name+' seeds')
    conds=[conj('j1!=j2 or r1!=r2',f'j=j1+j2+{c}',f'r=r1+r2-{c}*{m}','r>=0',f'r<{m}') for c in (0,1)]
    prod=product(cp(S),cp(S))
    T=rd(par,dims,'1=0')
    for cond in conds:
        T=union(T,apply(cp(prod),mp(par,'j1,r1,j2,r2',dims,cond)))
    T=coal(T)
    dispose(prod)
    empty(inter(cp(Dset),inter(cp(S),cp(T))),name+' overlap')
    empty(diff(cp(Dset),union(cp(S),cp(T))),name+' missing')
    after=rd(par,dims,conj(common,f'j>={J}'))
    back=apply(cp(S),mp(par,'j0,r0',dims,'j=j0-1 and r=r0'))
    equal(inter(cp(S),cp(after)),inter(back,cp(after)),name+' stable tail')
    print(name,'PASS direct remainder, j>='+str(J),lib.isl_set_n_basic_set(S),lib.isl_set_n_basic_set(T),flush=True)
    dispose(S,Dset,E,T,after)
    fixed_count+=1

def finite(f,g,p,t):
    # Independently construct the candidate and the exact sumset as finite
    # points and periodic rays. No bounded empirical periodicity assumption.
    S=literal_greedy(f,g,t+p)
    points=[n for n in range(t) if S[n]]
    rays=[n for n in range(t,t+p) if S[n]]
    assert rays
    sum_points={a+b for i,a in enumerate(points) for b in points[i+1:]}
    starts={}
    def add(a):
        r=a%p;starts[r]=min(a,starts.get(r,a))
    for a in points:
        for b in rays:add(a+b)
    for i,a in enumerate(rays):
        add(2*a+p)
        for b in rays[i+1:]:add(a+b)
    B=max([t,g+1]+[x+1 for x in sum_points]+list(starts.values()))
    def member(n):return S[n] if n<t else S[t+(n-t)%p]
    def represented(n):return n in sum_points or (n%p in starts and n>=starts[n%p])
    assert [n for n in range(g+1) if member(n)]==[f,g]
    assert all(member(n)!=represented(n) for n in range(g+1,B+p)),(f,g,p,t)
    # Minimal numeric period and minimal characteristic onset: a repeating
    # word's least period divides p, and only prefix mismatches matter.
    q=next(q for q in range(1,p+1) if p%q==0 and all(member(t+i)==member(t+i+q) for i in range(p)))
    onset=1+max([-1]+[i for i in range(t) if member(i)!=member(i+q)])
    print('finite',f,g,'PASS exact rays',B,'least modulus',q,'least onset',onset,flush=True)

if __name__=='__main__':
    if len(sys.argv)==1 or 'variable' in sys.argv:variable_cases()
    if len(sys.argv)==1 or 'fixed' in sys.argv:
        for args in small.CASES:verify_fixed(*args)
    if len(sys.argv)==1 or 'finite' in sys.argv:
        for args in small.EXCEPTIONS:finite(*args)
    print('TOTAL',var_count,'variable domains;',vacuous,'vacuous;',fixed_count,'fixed families;',len(small.EXCEPTIONS),'finite entries listed',flush=True)
    lib.isl_ctx_free(CTX)
