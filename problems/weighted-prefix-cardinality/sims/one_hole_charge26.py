#!/usr/bin/env python3
"""Finite relative-gap symbolic exclusion, Agent 26. Solver-backed, not a proof certificate."""
from itertools import combinations
import ctypes as C, ctypes.util, sys, time

def tilings(L):
    def walk(s,A,B):
        if s>L:
            da={abs(a-b) for a,b in combinations(A,2)};db={abs(a-b) for a,b in combinations(B,2)}
            if not da&db:yield A,B
            return
        n=sum(a+b==s for a in A for b in B)
        if n>1:return
        if n==1:yield from walk(s+1,A,B)
        else:
            yield from walk(s+1,A+[s],B)
            if s!=1:yield from walk(s+1,A,B+[s])
    yield from walk(1,[0],[0])

def AND(*v):return '(and '+' '.join(v)+')' if v else 'true'
def OR(*v):return '(or '+' '.join(v)+')' if v else 'false'
def eq(a,b):return f'(= {a} {b})'
def add(a,b):return f'(+ {a} {b})'
def sub(a,b):return f'(- {a} {b})'
def lt(a,b):return f'(< {a} {b})'
def le(a,b):return f'(<= {a} {b})'
def NOT(a):return f'(not {a})'
def neq(a,b):return NOT(eq(a,b))
def imp(a,b):return f'(=> {a} {b})'
def cp(i,j,k,l):return f'(compat {i} {j} {k} {l})'
def count(b):return '(+ 0 '+' '.join(f'(ite {x} 1 0)' for x in b)+')'
def atmost1(v):return AND(*[NOT(AND(x,y)) for x,y in combinations(v,2)])

class Model:
    def __init__(self,timeout):
        self.txt=[f'(set-option :timeout {timeout})',
          '(declare-fun S (Int) Bool)','(assert (not (S 0)))',
          '(define-fun ad ((x Int)(y Int)) Int (ite (>= x y) (- x y) (- y x)))',
          '(define-fun compat ((i Int)(j Int)(k Int)(l Int)) Bool (or (and (not (= i k)) (not (S (ad i k)))) (and (not (= j l)) (S (ad j l)))))']
    def dec(self,name,kind='Int'):
        self.txt.append(f'(declare-const {name} {kind})');return name
    def ass(self,*forms):
        for f in forms:self.txt.append(f'(assert {f})')
    def solve(self):
        z=C.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
        z.Z3_mk_config.restype=C.c_void_p
        z.Z3_mk_context.argtypes=[C.c_void_p];z.Z3_mk_context.restype=C.c_void_p
        z.Z3_del_context.argtypes=[C.c_void_p];z.Z3_del_config.argtypes=[C.c_void_p]
        z.Z3_eval_smtlib2_string.argtypes=[C.c_void_p,C.c_char_p]
        z.Z3_eval_smtlib2_string.restype=C.c_char_p
        cfg=z.Z3_mk_config();ctx=z.Z3_mk_context(cfg);z.Z3_del_config(cfg)
        out=z.Z3_eval_smtlib2_string(ctx,('\n'.join(self.txt)+'\n(check-sat)').encode()).decode().strip()
        z.Z3_del_context(ctx);return out

def profile(s,t):
    if t==0:return [0]+[1]*(s-2)+[0,6]
    if t==1:return [0]+[1]*(s-3)+[0,1,6]
    if t==2:return [0]+[1]*(s-3)+[0,0,7]
    raise ValueError(t)

def symbolic(prof,A0,B0,timeout):
    L=len(prof)-1;M=Model(timeout);m=M.dec('m')
    M.ass(lt(L,m),NOT('(S 1)'))
    A=[(str(a),'true') for a in A0];B=[(str(b),'true') for b in B0]
    rows={s:[] for s in range(L+1)};allrows=[];charges={}
    def put(s,i,j,key,t):
        u=M.dec(key,'Bool');row=(i,j,u);rows[s].append(row);allrows.append(row);charges.setdefault((s,t),[]).append(u);return u
    for s,n in enumerate(prof):
        if n==0:continue
        for x in range(s+1):
            y=s-x
            u=put(s,add(m,x),str(y),f'x{s}_{x}',y)
            v=put(s,str(y),add(m,x),f'y{s}_{x}',y)
            if y==0:A.append((add(m,x),u));B.append((add(m,x),v))
    for d in range(L+1):
        possible=[]
        for s in range(d,L+1):
            if not prof[s]:continue
            shifts=[(u,v) for u in B0 for v in A0 if u+v==s-d]
            assert len(shifts)==1
            possible.append((s,*shifts[0]))
        if not possible:continue
        a=M.dec(f'a{d}');b=sub(add(m,d),a);cs=[]
        for s,u,v in possible:
            i=add(a,u);j=add(b,v);z=put(s,i,j,f'z{d}_{s}',s-d);cs.append(z)
            M.ass(imp(z,AND(lt(0,a),lt(0,b),lt(i,m),lt(j,m))))
        M.ass(atmost1(cs));active=OR(*cs);A.append((a,active));B.append((b,active))
    for s,n in enumerate(prof):M.ass(eq(count([u for i,j,u in rows[s]]),n))
    for (s,t),v in charges.items():
        M.ass(atmost1(v))
        if prof[s]==s+1:M.ass(OR(*v))
    for T,small,inside in [(A,A0,False),(B,B0,True)]:
        for x,c in T:
            M.ass(imp(c,le(0,x)))
            M.ass(imp(AND(c,le(x,L)),OR(*[eq(x,y) for y in small])))
        for (x,c),(y,d) in combinations(T,2):
            val=f'(S (ad {x} {y}))'
            M.ass(imp(AND(c,d,neq(x,y)),val if inside else NOT(val)))
    for a,c in A:
        for b,d in B:
            cond=AND(c,d,lt(add(a,b),m))
            for i,j,u in allrows:M.ass(imp(AND(cond,u),cp(i,j,a,b)))
    for (i,j,u),(k,l,v) in combinations(allrows,2):
        M.ass(imp(AND(u,v),AND(OR(neq(i,k),neq(j,l)),cp(i,j,k,l))))
    return M.solve()

def main(start,stop,timeout=30000):
    for s in range(start,stop):
        for t in (0,1,2):
            if s<(6 if t==2 else 5):continue
            tic=time.time();counts={}
            for A,B in tilings(s):
                status=symbolic(profile(s,t),A,B,timeout)
                counts[status]=counts.get(status,0)+1
                print(s,t,A,B,status,'elapsed',round(time.time()-tic,2),flush=True)
            print('SUMMARY',s,t,counts,flush=True)
            if counts!={'unsat':sum(counts.values())}:raise SystemExit(1)
if __name__=='__main__':main(int(sys.argv[1]),int(sys.argv[2]),int(sys.argv[3]) if len(sys.argv)>3 else 30000)
