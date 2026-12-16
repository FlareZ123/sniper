#!/usr/bin/env python3
"""Independent exact integer-branch proof for symmetric at-most-five-run rectification.
Z3 only proposes unsat cores; every infeasibility is checked by exact nonnegative
rational linear combinations. Integer branch f<=0 / f>=1 is exhaustive."""
from fractions import Fraction
from itertools import combinations
from math import lcm
import ctypes, hashlib, re, sys, time
class Form(tuple):
    def __add__(self, x):
        if isinstance(x,int):x=Form((0,)*(len(self)-1)+(x,))
        return Form(a+b for a,b in zip(self,x))
    __radd__=__add__
    def __neg__(self):return Form(-a for a in self)
    def __sub__(self,x):return self+-x
    def __rsub__(self,x):return -self+x
    def __mul__(self,x):return Form(a*x for a in self)
    __rmul__=__mul__
    def smt(self,names):
        def num(i):return str(i) if i>=0 else f'(- {-i})'
        terms=[n if a==1 else f'(* {num(a)} {n})' for a,n in zip(self[:-1],names) if a]
        if self[-1] or not terms:terms.append(num(self[-1]))
        return terms[0] if len(terms)==1 else '(+ '+' '.join(terms)+')'
def positive_relation(rows):
    # Find a one-dimensional nullspace of transposed variable coefficients.
    n=len(rows);d=len(rows[0])-1
    A=[[Fraction(row[i]) for row in rows] for i in range(d)]
    piv=[];k=0
    for j in range(n):
        p=next((i for i in range(k,d) if A[i][j]),None)
        if p is None:continue
        A[k],A[p]=A[p],A[k];q=A[k][j]
        A[k]=[x/q for x in A[k]]
        for i in range(k+1,d):
            q=A[i][j]
            if q:A[i]=[x-q*y for x,y in zip(A[i],A[k])]
        piv.append(j);k+=1
        if k==d:break
    if n-k!=1:return None
    j=next(j for j in range(n) if j not in piv)
    v=[Fraction(0)]*n;v[j]=Fraction(1)
    for i,j in reversed(list(enumerate(piv))):v[j]=-sum(A[i][l]*v[l] for l in range(j+1,n))
    if min(v)<0 or sum(a*r[-1] for a,r in zip(v,rows))<=0:return None
    den=lcm(*(x.denominator for x in v))
    return tuple(int(den*x) for x in v)
def cert(rows):
    z=positive_relation(rows)
    if z is not None:return z
    for n in range(1,min(len(rows),len(rows[0]))+1):
        for idx in combinations(range(len(rows)),n):
            v=positive_relation([rows[i] for i in idx])
            if v is not None:
                z=[0]*len(rows)
                for i,x in zip(idx,v):z[i]=x
                return tuple(z)
    raise AssertionError(('unverified infeasibility',rows))
class Solver:
    def __init__(self,names,rows):
        self.z=ctypes.CDLL('libz3.so.4')
        z=self.z;z.Z3_mk_config.restype=ctypes.c_void_p
        z.Z3_mk_context.argtypes=[ctypes.c_void_p];z.Z3_mk_context.restype=ctypes.c_void_p
        z.Z3_eval_smtlib2_string.argtypes=[ctypes.c_void_p,ctypes.c_char_p]
        z.Z3_eval_smtlib2_string.restype=ctypes.c_char_p
        self.ctx=z.Z3_mk_context(z.Z3_mk_config())
        self.names=names;self.serial=0;self.rows={};self.cache={};self.n=0;self.prunes=0;self.terms=0;self.digest=hashlib.sha256()
        self.call('(set-option :produce-unsat-cores true) (set-option :smt.core.minimize true) (set-logic QF_LRA) '+''.join(f'(declare-const {n} Real)' for n in names))
        for r in rows:self.add(r)
    def call(self,s):return self.z.Z3_eval_smtlib2_string(self.ctx,s.encode()).decode().strip()
    def add(self,r):
        name=f'h{self.serial}';self.serial+=1;self.rows[name]=r
        ans=self.call(f'(assert (! (<= {r.smt(self.names)} 0) :named {name}))')
        assert not ans,ans
        return name
    def feasible(self):
        self.n+=1;ans=self.call('(check-sat)')
        if ans=='sat':return True
        assert ans=='unsat',ans
        ids=re.findall(r'h\d+',self.call('(get-unsat-core)'))
        assert ids and all(i in self.rows for i in ids)
        rows=tuple(sorted(self.rows[i] for i in ids))
        if rows not in self.cache:self.cache[rows]=cert(rows)
        v=self.cache[rows]
        assert len(v)==len(rows) and all(isinstance(x,int) and x>=0 for x in v)
        total=[sum(a*r[i] for a,r in zip(v,rows)) for i in range(len(rows[0]))]
        assert not any(total[:-1]) and total[-1]>0,(v,rows,total)
        self.prunes+=1;self.terms+=sum(a>0 for a in v)
        self.digest.update(repr((rows,v)).encode())
        return False
    def enter(self,rows,fn):
        self.call('(push)');ids=[self.add(r) for r in rows]
        if self.feasible():fn()
        for i in ids:del self.rows[i]
        self.call('(pop)')
class Proof:
    def __init__(self,shape,K,R):
        self.shape=shape;self.K=K;self.R=R;self.names=['N','r','l','j','t','a','b','w']
        self.C=lambda c:Form((0,)*8+(c,))
        N,r,l,j,t,a,b,w=[Form(tuple(int(i==q) for i in range(8))+(0,)) for q in range(8)]
        self.N=N;self.P=P=2*N+1;self.target=2*w+4
        base=[K-w,R*w-P,-N,-r,-l,-j,-t,-a,-b,w-r-l-j-t,r+l+j+t-w]
        self.central=[2*r];self.raw=[];self.runs=[(self.C(0),r)]
        def eq(x):base.extend([x,-x])
        # These are precisely the five possible run orbit shapes.
        if shape=='two':
            base.extend([1-l,1-j,r+2-a,a+l+1-b,b+j-N]);eq(t)
            self.central.extend([l-1,j-1])
            self.raw.extend([(a-r,a+l+r-1),(2*a,2*(a+l-1)),(b-r,b+j+r-1),(2*b,2*(b+j-1)),(a+b,a+b+l+j-2),(b-a-l+1,b-a+j-1)])
            self.runs.extend([(a,a+l-1),(b,b+j-1)])
        else:
            hasl=shape in ('one','oneanti');hast=shape in ('anti','oneanti')
            eq(j);eq(b)
            if hasl:
                base.extend([1-l,r+2-a,a+l+t-N])
                self.central.append(l-1)
                self.raw.extend([(a-r,a+l+r-1),(2*a,2*(a+l-1))])
                self.runs.append((a,a+l-1))
            else:eq(l);eq(a)
            if hast:
                base.extend([1-t,r+t+1-N])
                self.central.append(2*t-1)
                self.raw.append((N-t+1-r,N+t+r))
                self.runs.append((N-t+1,N+t))
                if hasl:self.raw.append((a+N-t+1,a+N+t+l-1))
            else:eq(t)
        self.s=Solver(self.names,base);self.foldleaves=0;self.mergeleaves=0;self.good=0
    def split(self,f,yes,no):
        if not any(f[:-1]):
            (yes if f[-1]<=0 else no)();return
        self.s.enter([f],yes);self.s.enter([1-f],no)
    def central_max(self,i,v):
        if i==len(self.central):self.fold(0,[(self.C(0),v)]);return
        x=self.central[i]
        self.split(x-v,lambda:self.central_max(i+1,v),lambda:self.central_max(i+1,x))
    def fold(self,i,rs):
        if i==len(self.raw):self.foldleaves+=1;self.sort(rs,[]);return
        lo,hi=self.raw[i];P,N=self.P,self.N
        go=lambda l,h:self.fold(i+1,rs+[(l,h)])
        self.split(hi-N,lambda:go(lo,hi),lambda:self.split(N+1-lo,lambda:go(P-hi,P-lo),lambda:self.split(lo+hi-P,lambda:go(lo,N),lambda:go(P-hi,N))))
    def sort(self,rem,ordered):
        if not rem:self.merge(ordered[1:],self.C(0),ordered[0]);return
        self.insert(rem[0],rem[1:],ordered,0)
    def insert(self,x,rem,ordered,i):
        if i==len(ordered):self.sort(rem,ordered+[x]);return
        self.split(x[0]-ordered[i][0],lambda:self.sort(rem,ordered[:i]+[x]+ordered[i:]),lambda:self.insert(x,rem,ordered,i+1))
    def merge(self,rem,done,cur):
        total=done+cur[1]-cur[0]+1
        def cont():
            if not rem:self.mergeleaves+=1;self.rect(1,0,0);return
            x=rem[0]
            self.split(x[0]-cur[1]-1,lambda:self.split(x[1]-cur[1],lambda:self.merge(rem[1:],done,cur),lambda:self.merge(rem[1:],done,(cur[0],x[1]))),lambda:self.merge(rem[1:],total,x))
        self.s.enter([total-self.target],cont)
    def rect(self,q,i,v):
        if q>5:raise AssertionError(('nonrectified branch',self.shape,self.s.call('(get-model)')))
        if i==len(self.runs):self.good+=1;return
        if v>q:self.rect(q+1,0,0);return
        lo,hi=self.runs[i]
        fail=lambda:self.rect(q,i,v+1)
        self.split((4*v-1)*self.P-4*q*lo,lambda:self.split(4*q*hi-(4*v+1)*self.P,lambda:self.rect(q,i+1,0),fail),fail)
    def run(self):
        st=time.time()
        if self.s.feasible():self.central_max(1,self.central[0])
        print('PASS',self.shape,'K',self.K,'R',self.R,'queries',self.s.n,'prunes',self.s.prunes,'terms',self.s.terms,'fold',self.foldleaves,'merge',self.mergeleaves,'rect',self.good,'digest',self.s.digest.hexdigest(),'sec',round(time.time()-st,2),flush=True)
if __name__=='__main__':
    K=int(sys.argv[1]) if len(sys.argv)>1 else 36
    R=int(sys.argv[2]) if len(sys.argv)>2 else 12
    cases=sys.argv[3:] or ['zero','anti','one','oneanti','two']
    for case in cases:Proof(case,K,R).run()
