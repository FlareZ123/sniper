#!/usr/bin/env python3
"""All-integer certificates; Python 3 and libz3 (e.g. apt install libz3-4).
No finite search bound on the grid dimensions. Run with no arguments.
The collision-cover projection is elementary integer octagon elimination;
only the final quantifier-free infeasibility tests call Z3.
"""
import ctypes as C
import ctypes.util
from collections import defaultdict
from itertools import permutations

z=C.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
for f,args,ret in [('Z3_mk_config',[],C.c_void_p),('Z3_del_config',[C.c_void_p],None),('Z3_mk_context',[C.c_void_p],C.c_void_p),('Z3_del_context',[C.c_void_p],None),('Z3_eval_smtlib2_string',[C.c_void_p,C.c_char_p],C.c_char_p)]:
    a=getattr(z,f);a.argtypes=args;a.restype=ret

def unsat(formula):
    cfg=z.Z3_mk_config();ctx=z.Z3_mk_context(cfg);z.Z3_del_config(cfg)
    try:
        out=z.Z3_eval_smtlib2_string(ctx,(formula+'\n(check-sat)').encode()).decode().strip()
        if out!='unsat':raise RuntimeError('Expected unsat, got '+out)
    finally:z.Z3_del_context(ctx)

def AND(xs):return '(and '+' '.join(xs)+')' if xs else 'true'
def OR(xs):return '(or '+' '.join(xs)+')' if xs else 'false'
def eq(a,b):return f'(= {a} {b})'
def le(a,b):return f'(<= {a} {b})'
def lt(a,b):return f'(< {a} {b})'
def sub(a,b):return f'(- {a} {b})'
def add(a,b):return f'(+ {a} {b})'
def ge(a,b):return le(b,a)
def decl(vs):return ' '.join(f'(declare-const {x} Int)' for x in vs)
def params(m):return ['L','B']+[s+str(i) for i in range(m) for s in 'ab']

def domain(m):
    cs=[ge('L',4),ge('B','L'),le('B','(+ (* 2 L) 1)')]
    if m==3:cs.append(ge(sub('a2','a0'),'(+ L 1)'))
    elif m==4:cs.append(ge('(* 2 B)','(* 3 L)'))
    else:raise ValueError(m)
    for i in range(m):
        cs.extend([ge(f'a{i}',0),le(f'a{i}','B'),ge(f'b{i}',0),le(f'b{i}','L')])
        if i:cs.extend([OR([lt(f'a{i-1}',f'a{i}'),AND([eq(f'a{i-1}',f'a{i}'),lt(f'b{i-1}',f'b{i}')])]),le(sub(f'a{i}',f'a{i-1}'),'L')])
    cs.extend([le('(* 2 b0)','L'),le('a0',sub('B',f'a{m-1}')),le('(* 2 a0)','L'),le(f'(* 2 (- B a{m-1}))','L')])
    cs.extend([OR([eq('a0',0),lt('a1','L')]),OR([eq(f'a{m-1}','B'),lt(sub('B',f'a{m-2}'),'L')])])
    u=[add(f'a{i}',f'b{i}') for i in range(m)];v=[sub(f'a{i}',f'b{i}') for i in range(m)]
    cs.extend([OR([le(add(x,y),0) for x in u for y in v]),OR([ge(add(x,y),'(* 2 B)') for x in u for y in v]),OR([le(x,y) for x in u for y in v]),OR([ge(sub(x,y),'(* 2 L)') for x in u for y in v])])
    return AND(cs)

def vadd(a,b):return tuple(x+y for x,y in zip(a,b))
def vsub(a,b):return tuple(x-y for x,y in zip(a,b))
def vmul(a,c):return tuple(c*x for x in a)
def branch_constraints(m,br):
    """Affine forms: parameter coefficients, witness x,y,X,Y, constant.
    Return equalities e=0 and inequalities v>=0."""
    pd,qd,perm,order=br
    assert len(pd)==len(qd)==len(perm)==m and sorted(perm)==list(range(m))
    assert all(0<=d<4 for d in pd+qd) and order in (0,1)
    vs=params(m)+['x','y','X','Y'];K=len(vs)+1
    def unit(i):return tuple(int(j==i) for j in range(K))
    V={x:unit(i) for i,x in enumerate(vs)};one=unit(K-1)
    L,B,x,y,X,Y=(V[k] for k in ['L','B','x','y','X','Y'])
    eqs=[];ineq=[x,vsub(B,x),y,vsub(L,y),X,vsub(B,X),Y,vsub(L,Y)]
    if order==0:ineq.append(vsub(vsub(X,x),one))
    else:eqs.append(vsub(x,X));ineq.append(vsub(vsub(Y,y),one))
    def chosen(x,y,ds):
        vals=[]
        for i,k in enumerate(ds):
            a,b=V[f'a{i}'],V[f'b{i}']
            dirs=[vsub(x,a),vsub(a,x),vsub(y,b),vsub(b,y)]
            vals.append(dirs[k]);ineq.extend(vsub(dirs[k],dirs[j]) for j in range(4) if j!=k)
        return vals
    p=chosen(x,y,pd);q=chosen(X,Y,qd)
    eqs.extend(vsub(p[i],q[perm[i]]) for i in range(m))
    return eqs,ineq

def lin(v,vs):
    s=[x if c==1 else f'(* {c} {x})' for c,x in zip(v[:-1],vs) if c]
    if v[-1]:s.append(str(v[-1]))
    return '0' if not s else s[0] if len(s)==1 else '(+ '+' '.join(s)+')'
# RHS expressions are (affine vector, sorted tuple of floor(expr/2) terms).
def plus(a,b):return (vadd(a[0],b[0]),tuple(sorted(a[1]+b[1])))
def half(a):
    if not a[1] and all(x%2==0 for x in a[0]):return (tuple(x//2 for x in a[0]),())
    q=tuple(x//2 for x in a[0]);r=tuple(x%2 for x in a[0]);return (q,((r,a[1]),))
def fmt(a,vs):
    v=lin(a[0],vs);s=[] if v=='0' else [v]
    s.extend(f'(div {fmt(d,vs)} 2)' for d in a[1])
    return '0' if not s else s[0] if len(s)==1 else '(+ '+' '.join(s)+')'

def projection(m,br):
    vs=params(m);n=len(vs);eqs,ineq=branch_constraints(m,br);active=set(range(4))
    # Substitute a unit-coefficient witness variable from an equality.
    while True:
        found=next(((i,j) for i,e in enumerate(eqs) for j in sorted(active) if abs(e[n+j])==1),None)
        if found is None:break
        i,j=found;e=eqs.pop(i);c=e[n+j]
        def subst(v):return vsub(v,vmul(e,v[n+j]*c)) if v[n+j] else v
        eqs=list(map(subst,eqs));ineq=list(map(subst,ineq));active.remove(j)
    for e in eqs:ineq.extend([e,vmul(e,-1)])
    D=defaultdict(set)
    def insert(k,rhs,dest):
        nz=[x for x in k if x]
        assert (len(nz)<=2 and all(abs(x)==1 for x in nz)) or (len(nz)==1 and abs(nz[0])==2),(k,rhs)
        if len(nz)==1 and abs(nz[0])==2:k=tuple(x//2 for x in k);rhs=half(rhs)
        if not any(k) and not rhs[1] and not any(rhs[0][:-1]) and rhs[0][-1]>=0:return
        dest[k].add(rhs)
    for v in ineq:insert(tuple(-x for x in v[n:n+4]),(v[:n]+(v[-1],),()),D)
    # Pair lower and upper bounds on one integer variable. Unary +/-2
    # coefficients are rounded before elimination; no relaxation occurs.
    while active:
        def cost(j):return sum(len(v) for k,v in D.items() if k[j]==1)*sum(len(v) for k,v in D.items() if k[j]==-1)
        j=min(active,key=lambda j:(cost(j),j));active.remove(j)
        low=[(k,v) for k,v in D.items() if k[j]==-1];high=[(k,v) for k,v in D.items() if k[j]==1];E=defaultdict(set)
        for k,v in D.items():
            if k[j]==0:E[k].update(v)
        for k,rs in low:
            for l,ss in high:
                kk=vadd(k,l)
                for r in rs:
                    for s in ss:insert(kk,plus(r,s),E)
        D=E
    assert all(not any(k) for k in D)
    return AND([f'(>= {fmt(r,vs)} 0)' for r in sorted(D.get((0,0,0,0),[]))])

COVER3=[
    [[0,1,1],[0,1,1],[0,1,2],1],
    [[3,1,1],[2,1,1],[0,1,2],1],
    [[0,1,1],[0,3,1],[2,1,0],0],
    [[0,3,1],[0,0,2],[0,2,1],1],
    [[0,3,1],[0,3,1],[2,1,0],0],
    [[2,1,1],[0,0,2],[1,2,0],0],
    [[0,1,1],[0,0,2],[1,2,0],0],
    [[0,1,1],[0,1,2],[1,0,2],0],
    [[0,0,1],[0,0,1],[0,1,2],1],
    [[0,0,3],[0,0,2],[0,1,2],1],
    [[0,2,1],[0,0,1],[2,1,0],0],
    [[0,2,1],[0,2,1],[1,2,0],0],
    [[0,2,1],[0,2,1],[2,1,0],0],
    [[0,2,1],[0,0,3],[2,0,1],0],
    [[0,2,1],[0,0,3],[1,0,2],0],
    [[2,2,1],[0,2,2],[2,0,1],0],
    [[2,2,1],[0,0,3],[1,2,0],0],
    [[0,0,3],[0,0,1],[1,2,0],0],
    [[0,0,3],[0,0,3],[1,2,0],0],
    [[2,2,1],[0,0,3],[0,2,1],0],
    [[2,1,1],[0,3,3],[1,2,0],0],
    [[2,1,1],[2,1,1],[1,2,0],0],
    [[0,1,1],[2,1,1],[1,2,0],0],
    [[2,1,1],[0,3,3],[1,0,2],0],
]

def check_three():
    m=3;cs=[domain(m)]+['(not '+projection(m,br)+')' for br in COVER3]
    unsat(decl(params(m))+' (assert '+AND(cs)+')')
    print('No resolving triple in symbolic domain; 24 exact collision branches.')

FAMILIES=[
 ('4-even-L', '(and (>= L 4) (= (mod L 2) 0) (>= B L) (< (* 2 B) (* 3 L)))', [('0','0'),('(- L 1)','0'),('L','0'),('L','L')]),
 ('4-odd-L', '(and (>= L 5) (= (mod L 2) 1) (> B L) (< (* 2 B) (* 3 L)))', [('0','0'),('L','L'),('(+ L 1)','1'),('(+ L 1)','2')]),
 ('5-even-L', '(and (>= L 4) (= (mod L 2) 0) (>= (* 2 B) (* 3 L)) (< B (* 2 L)))', [('0','0'),('1','0'),('L','L'),('B','0'),('B','1')]),
 ('5-odd-near-threshold','(and (>= L 5) (= (mod L 2) 1) (>= (* 2 B) (+ (* 3 L) 1)) (<= (* 2 B) (+ (* 3 L) 3)))',[('0','0'),('L','L'),('(+ L 1)','1'),('(+ L 1)','2'),('(+ L 3)','0')]),
 ('5-odd-middle','(and (>= L 5) (= (mod L 2) 1) (>= (* 2 B) (+ (* 3 L) 5)) (< B (* 2 L)))',[('0','0'),('2','1'),('L','L'),('(- B 1)','1'),('B','0')]),
 ('5-odd-double','(and (>= L 7) (= (mod L 2) 1) (= B (* 2 L)))',[('0','0'),('L','L'),('(- B 2)','1'),('(- B 2)','2'),('(- B 1)','(- L 2)')]),
 ('5-small-double','(and (= L 5) (= B 10))',[('0','0'),('5','5'),('8','1'),('8','2'),('9','5')]),
 ('5-odd-double-plus-one','(and (>= L 5) (= (mod L 2) 1) (= B (+ (* 2 L) 1)))',[('0','0'),('L','L'),('(- B 1)','0'),('B','0'),('B','L')]),
]

def collision_query(dom,marks):
    m=len(marks);vs=['L','B','x','y','X','Y']+[p+str(i) for p in ['d','e'] for i in range(m)]
    cs=[dom,ge('x',0),le('x','B'),ge('X',0),le('X','B'),ge('y',0),le('y','L'),ge('Y',0),le('Y','L'),OR([lt('x','X'),AND([eq('x','X'),lt('y','Y')])])]
    for x,y,p in [('x','y','d'),('X','Y','e')]:
        for i,(a,b) in enumerate(marks):
            ds=[sub(x,a),sub(a,x),sub(y,b),sub(b,y)];v=p+str(i)
            cs.extend(ge(v,d) for d in ds);cs.append(OR([eq(v,d) for d in ds]))
    cs.append(OR([AND([eq('d'+str(i),'e'+str(j)) for i,j in enumerate(perm)]) for perm in permutations(range(m))]))
    return decl(vs)+' (assert '+AND(cs)+')'

def check_upper():
    for name,dom,marks in FAMILIES:
        unsat(collision_query(dom,marks));print(name+': no collision for any admissible integers.')
if __name__=='__main__':
    check_three();check_upper()
