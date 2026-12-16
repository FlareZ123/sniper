#!/usr/bin/env python3
"""Independent unbounded QF_LIA collision test, using direct max and order-statistic sorting networks."""
import ctypes as C, ctypes.util, itertools, time
z=C.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
for f,args,ret in [('Z3_mk_config',[],C.c_void_p),('Z3_del_config',[C.c_void_p],None),('Z3_mk_context',[C.c_void_p],C.c_void_p),('Z3_del_context',[C.c_void_p],None),('Z3_eval_smtlib2_string',[C.c_void_p,C.c_char_p],C.c_char_p)]:
    g=getattr(z,f);g.argtypes=args;g.restype=ret

def run(q):
    cfg=z.Z3_mk_config();ctx=z.Z3_mk_context(cfg);z.Z3_del_config(cfg)
    try:return z.Z3_eval_smtlib2_string(ctx,q.encode()).decode().strip()
    finally:z.Z3_del_context(ctx)

def check(cs,vs):
    q='(set-option :timeout 120000)\n'+''.join(f'(declare-const {v} Int)\n' for v in vs)+''.join(f'(assert {c})\n' for c in cs)+'(check-sat)'
    out=run(q)
    assert out=='unsat',out

def call(op,*args):return '('+op+' '+' '.join(str(x) for x in args)+')'
def add(*a):return call('+',*a)
def sub(a,b):return call('-',a,b)
def ge(a,b):return call('>=',a,b)
def le(a,b):return call('<=',a,b)
def eq(a,b):return call('=',a,b)
def mx(a,b):return call('ite',ge(a,b),a,b)
def mn(a,b):return call('ite',le(a,b),a,b)
def abs_(a):return mx(a,call('-',a))
def inside(x,y):return [ge(x,0),le(x,'B'),ge(y,0),le(y,'L')]
# Rather than copy the original all-permutation encoding, compare sorted distance
# vectors produced by an insertion sorting network of definitional auxiliaries.
def query(dom,marks):
    vs=['L','B','x','y','X','Y']; cs=[dom]+inside('x','y')+inside('X','Y')+[call('or',call('<','x','X'),call('and',eq('x','X'),call('<','y','Y')))]
    def sorted_dists(x,y,prefix):
        ds=[]
        for k,(a,b) in enumerate(marks):
            v=f'{prefix}d{k}'; vs.append(v);cs.append(eq(v,mx(abs_(sub(x,a)),abs_(sub(y,b)))));ds.append(v)
        n=len(ds);j=0
        for i in range(1,n):
            for k in range(i,0,-1):
                lo,hi=f'{prefix}s{j}l',f'{prefix}s{j}h';j+=1
                vs.extend([lo,hi]);cs.extend([eq(lo,mn(ds[k-1],ds[k])),eq(hi,mx(ds[k-1],ds[k]))]);ds[k-1],ds[k]=lo,hi
        return ds
    p=sorted_dists('x','y','p');q=sorted_dists('X','Y','q');cs += [eq(a,b) for a,b in zip(p,q)]
    # Independently certify the marks are legal and distinct for every parameter.
    bad=[]
    for a,b in marks:bad += [call('<',a,0),call('>',a,'B'),call('<',b,0),call('>',b,'L')]
    for (a,b),(c,d) in itertools.combinations(marks,2):bad.append(call('and',eq(a,c),eq(b,d)))
    check([dom,call('or',*bad)],['L','B'])
    check(cs,vs)

FAMILIES=[
 ('4-even', '(and (>= L 4) (= (mod L 2) 0) (>= B L) (< (* 2 B) (* 3 L)))',[(0,0),('(- L 1)',0),('L',0),('L','L')]),
 ('4-odd', '(and (>= L 5) (= (mod L 2) 1) (> B L) (< (* 2 B) (* 3 L)))',[(0,0),('L','L'),('(+ L 1)',1),('(+ L 1)',2)]),
 ('5-even', '(and (>= L 4) (= (mod L 2) 0) (>= (* 2 B) (* 3 L)) (< B (* 2 L)))',[(0,0),(1,0),('L','L'),('B',0),('B',1)]),
 ('5-odd-near','(and (>= L 5) (= (mod L 2) 1) (>= (* 2 B) (+ (* 3 L) 1)) (<= (* 2 B) (+ (* 3 L) 3)))',[(0,0),('L','L'),('(+ L 1)',1),('(+ L 1)',2),('(+ L 3)',0)]),
 ('5-odd-middle','(and (>= L 5) (= (mod L 2) 1) (>= (* 2 B) (+ (* 3 L) 5)) (< B (* 2 L)))',[(0,0),(2,1),('L','L'),('(- B 1)',1),('B',0)]),
 ('5-odd-double','(and (>= L 7) (= (mod L 2) 1) (= B (* 2 L)))',[(0,0),('L','L'),('(- B 2)',1),('(- B 2)',2),('(- B 1)','(- L 2)')]),
 ('5-small-double','(and (= L 5) (= B 10))',[(0,0),(5,5),(8,1),(8,2),(9,5)]),
 ('5-odd-double-plus-one','(and (>= L 5) (= (mod L 2) 1) (= B (+ (* 2 L) 1)))',[(0,0),('L','L'),('(- B 1)',0),('B',0),('B','L')])]

if __name__=='__main__':
    for name,dom,marks in FAMILIES:
        t=time.monotonic();query(dom,marks);print(name,'legality and no collision UNSAT',round(time.monotonic()-t,3),'s',flush=True)
