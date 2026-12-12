import ctypes as C, itertools as it, sys, time, argparse, re

# SMT-LIB construction: Boolean variables and pseudo-Boolean cardinality.
def AND(*xs):
    xs=[x for x in xs if x!='true']
    if 'false' in xs:return 'false'
    return 'true' if not xs else xs[0] if len(xs)==1 else '(and '+' '.join(xs)+')'
def OR(*xs):
    xs=[x for x in xs if x!='false']
    if 'true' in xs:return 'true'
    return 'false' if not xs else xs[0] if len(xs)==1 else '(or '+' '.join(xs)+')'
def NOT(x):return 'false' if x=='true' else 'true' if x=='false' else f'(not {x})'
def IMP(x,y):return OR(NOT(x),y)
def IFF(x,y):return f'(= {x} {y})'
def XOR(x,y):return f'(xor {x} {y})'
def ATLEAST(k,xs):
    xs=list(xs);k-=xs.count('true');xs=[x for x in xs if x not in ('true','false')]
    if k<=0:return 'true'
    if k>len(xs):return 'false'
    if k==1:return OR(*xs)
    if k==len(xs):return AND(*xs)
    return f'((_ at-least {k}) '+' '.join(xs)+')'
def ATMOST(k,xs):
    xs=list(xs);k-=xs.count('true');xs=[x for x in xs if x not in ('true','false')]
    if k<0:return 'false'
    if k>=len(xs):return 'true'
    if k==0:return AND(*[NOT(x) for x in xs])
    return f'((_ at-most {k}) '+' '.join(xs)+')'
def EXACT(k,xs):return AND(ATLEAST(k,xs),ATMOST(k,xs))
def EVEN(xs):
    xs=list(xs)
    return NOT('(xor '+' '.join(xs)+')') if len(xs)>1 else NOT(xs[0]) if xs else 'true'

def solve_smt(s):
    z=C.CDLL('libz3.so.4')
    for name,args,restype in [('Z3_mk_config',[],C.c_void_p),('Z3_mk_context',[C.c_void_p],C.c_void_p),('Z3_del_config',[C.c_void_p],None),('Z3_eval_smtlib2_string',[C.c_void_p,C.c_char_p],C.c_char_p),('Z3_del_context',[C.c_void_p],None)]:
        f=getattr(z,name); f.argtypes=args;f.restype=restype
    cfg=z.Z3_mk_config();ctx=z.Z3_mk_context(cfg);z.Z3_del_config(cfg)
    ans=z.Z3_eval_smtlib2_string(ctx,s.encode()).decode();z.Z3_del_context(ctx);return ans

def build(N=21, timeout=60000, pattern=None, extra=True):
    V=range(N); sites=range(3); sat=range(3,N)
    st=['(set-option :timeout %d)'%timeout,'(set-logic QF_FD)']
    def var(s):st.append('(declare-const '+s+' Bool)');return s
    def add(s):
        if s!='true':st.append('(assert '+s+')')
    E={(a,b):var(f'e_{a}_{b}') for a,b in it.combinations(V,2)}
    def e(a,b):return E[tuple(sorted((a,b)))] if a!=b else 'false'
    R={(i,j):var(f'r_{i}_{j}') for i in sites for j in V if i!=j}
    def r(i,j):return R.get((i,j),'false')
    F={(a,b,c):var(f'f_{a}_{b}_{c}') for a,b in it.combinations(V,2) for c in V if c not in (a,b)}
    def f(a,b,c):
        if len({a,b,c})<3:return 'false'
        a,b=sorted((a,b));return F[(a,b,c)]
    S={(v,a,b):var(f's_{v}_{a}_{b}') for v in V for a,b in it.combinations([a for a in V if a!=v],2)}
    def g(v,a,b):
        if len({v,a,b})<3:return 'false'
        a,b=sorted((a,b));return S[(v,a,b)]
    odd={v:var(f'odd_{v}') for v in V}
    def good(v,a):return AND(e(v,a),NOT(r(a,v)))
    for (i,j),q in R.items(): add(IMP(q,e(i,j)))
    for i in sites:add(EXACT(4,[r(i,j) for j in V if i!=j]))
    # Fix site-site directed residual graph, or ask for at least one arc.
    if pattern is None:add(OR(*[r(i,j) for i in sites for j in sites if i!=j]))
    else:
        for k,(i,j) in enumerate((i,j) for i in sites for j in sites if i!=j):add(r(i,j) if pattern>>k&1 else NOT(r(i,j)))
    # Sat labels sorted by membership bitmask (3 bits), breaks relabeling symmetry.
    # All actual residual leaves first. Other represented vertices are external targets or dummies.
    for a in range(3,N-1):
        b=a+1
        for i in sites:
            higher=AND(*[IFF(r(j,a),r(j,b)) for j in range(i+1,3)])
            add(IMP(AND(higher,r(i,b)),r(i,a)))
    # Image slots: all residual-source edges have their two true endpoints represented.
    for a,b in it.combinations(V,2):
        xs=[f(a,b,c) for c in V if c not in (a,b)]
        add(ATMOST(2,xs));add(IMP(OR(r(a,b),r(b,a)),ATLEAST(2,xs)))
        for c in V:
            if c in (a,b):continue
            hit=f(a,b,c);add(IMP(hit,e(a,b)))
            add(IMP(AND(hit,NOT(r(a,b))),g(a,b,c)))
            add(IMP(AND(hit,NOT(r(b,a))),g(b,a,c)))
    # Same-K5 membership on the represented part: equivalence and exact pair orientation.
    for v in V:
        leaves=[a for a in V if a!=v]
        for a,b in it.combinations(leaves,2):
            s=g(v,a,b);p,q=f(v,a,b),f(v,b,a)
            add(IMP(s,AND(e(v,a),e(v,b),NOT(r(v,a)),NOT(r(v,b)),XOR(p,q))))
            add(IMP(AND(r(v,a),r(v,b)),OR(p,q)))
        for a in leaves:
            add(ATMOST(4,[g(v,a,b) for b in leaves if b!=a]))
        for a,b,c in it.combinations(leaves,3):
            p,q,t=g(v,a,b),g(v,a,c),g(v,b,c)
            add(IMP(AND(p,q),t));add(IMP(AND(p,t),q));add(IMP(AND(q,t),p))
    # Exact unmatched tag counts; an internal tag has a bad/residual center for the target.
    U={};X={};B={}
    for v in V:
        tags=[];ext=[]
        for i in sites:
            if i==v:continue
            for a in V:
                if a in (i,v):continue
                t=var(f't_{i}_{a}_{v}');add(IFF(t,AND(r(i,a),NOT(r(a,i)),f(i,a,v))))
                tags.append(t)
                x=var(f'x_{i}_{a}_{v}');add(IFF(x,AND(t,NOT(r(i,v)))));ext.append(x)
        U[v]=tags;X[v]=ext;B[v]=[r(i,v) for i in sites if i!=v]
        # Tag parity for every center.
        add(EVEN(tags))
        if v>=3:
            r1,r2,r3=(EXACT(k,B[v]) for k in (1,2,3))
            add(IMP(OR(r1,r3),ATLEAST(2,tags)))
            # r=2 in a single group gives capacity 3, with no cycle partner.
            for i,j in it.combinations(sites,2):
                add(IMP(AND(r2,r(i,v),r(j,v),g(v,i,j)),ATLEAST(2,tags)))
            add(IMP(AND(odd[v],ATMOST(1,B[v])),ATLEAST(4,tags)))
            add(IMP(AND(odd[v],r2),OR(ATLEAST(4,tags),ATLEAST(2,ext))))
            add(IMP(AND(odd[v],r3),OR(ATLEAST(4,tags),AND(ATLEAST(2,tags),ATLEAST(1,ext)))))
        else:
            # u=0 only if a single asymmetric incoming hole is in a K5 and t even.
            a=[AND(r(i,v),NOT(r(v,i))) for i in sites if i!=v]
            b=[AND(r(i,v),r(v,i)) for i in sites if i!=v]
            add(IMP(NOT(AND(EXACT(1,a),EXACT(0,b),NOT(odd[v]))),ATLEAST(2,tags)))
    add(ATLEAST(5,odd.values()))
    # All t are integers, and total deficit 3 implies O is odd.
    add(NOT(EVEN(odd.values())))
    # No vertex not present in the residual/image union can have an odd alpha by r=u=0.
    # Optional additional necessary local paired-graph relations on the finite projection.
    if extra:
        P={}
        for v in V:
            leaves=[a for a in V if a!=v]
            for a,b in it.combinations(leaves,2):
                p=var(f'p_{v}_{a}_{b}');P[v,a,b]=p
                add(IFF(p,AND(f(a,b,v),good(v,a),good(v,b),NOT(r(a,b)),NOT(r(b,a)))))
            def pair(a,b):return P[v,*sorted((a,b))]
            for a in leaves:
                # Two extras, shared between paired good vertices and actual unmatched tags.
                tags=[f't_{i}_{a}_{v}' for i in sites if i not in (a,v)]
                add(ATMOST(2,[pair(a,b) for b in leaves if a!=b]+tags))
            # No paired triangle: flag parity; no paired four-cycle (known lemma).
            for a,b,c in it.combinations(leaves,3):add(NOT(AND(pair(a,b),pair(a,c),pair(b,c))))
            # A four-cycle can't use a vertex more than once. Encode using common neighbors.
            for a,b in it.combinations(leaves,2):
                add(ATMOST(1,[AND(pair(a,c),pair(b,c)) for c in leaves if c not in (a,b)]))
    st.extend(['(check-sat)','(get-info :reason-unknown)'])
    # Print only relevant values; Z3 returns an error on get-value if unsat; omit by default.
    return '\n'.join(st), (E,R,F,S,odd,U,X)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--n',type=int,default=21);p.add_argument('--pattern',type=int);p.add_argument('--timeout',type=int,default=60000);p.add_argument('--no-extra',action='store_true');p.add_argument('--model',action='store_true');p.add_argument('--emit');a=p.parse_args()
    s,data=build(a.n,a.timeout,a.pattern,not a.no_extra)
    if a.model:s+='\n(get-model)'
    if a.emit:open(a.emit,'w').write(s)
    t=time.monotonic();print('bytes',len(s),'pattern',a.pattern,'N',a.n,flush=True);ans=solve_smt(s);print(ans,flush=True);print('elapsed',time.monotonic()-t)
