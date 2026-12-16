#!/usr/bin/env python3
"""Exact branch/Farkas certificate for five-run cyclic rectification.
Z3 supplies candidate infeasible cores only. Every pruned branch is
verified by nonnegative integer linear combinations, using exact Python
integers and fractions. Sat is merely permission to explore a branch.
No Z3 proof or model is trusted. Failure to find a certificate aborts.
"""
from fractions import Fraction as Q
from itertools import combinations
from functools import reduce
from math import gcd,lcm
import ctypes, sys, time, re, hashlib

class F(tuple):
    def __add__(self,other):
        if isinstance(other,int): other=F((0,)*(len(self)-1)+(other,))
        return F(a+b for a,b in zip(self,other))
    __radd__=__add__
    def __neg__(self):return F(-a for a in self)
    def __sub__(self,other):return self+-other
    def __rsub__(self,other):return -self+other
    def __mul__(self,n):return F(a*n for a in self)
    __rmul__=__mul__
    def smt(self,names):
        def I(x):return str(x) if x>=0 else f'(- {-x})'
        terms=[n if a==1 else f'(* {I(a)} {n})' for a,n in zip(self[:-1],names) if a]
        if self[-1] or not terms:terms.append(I(self[-1]))
        return terms[0] if len(terms)==1 else '(+ '+' '.join(terms)+')'

def nullvec(rows):
    """One-dimensional kernel of the coefficient transpose, if any."""
    n=len(rows);d=len(rows[0])-1
    a=[[Q(rows[j][i]) for j in range(n)] for i in range(d)]
    piv=[];k=0
    for j in range(n):
        p=next((i for i in range(k,d) if a[i][j]),None)
        if p is None:continue
        a[k],a[p]=a[p],a[k];v=a[k][j];a[k]=[x/v for x in a[k]]
        for i in range(k+1,d):
            v=a[i][j]
            if v:a[i]=[x-v*y for x,y in zip(a[i],a[k])]
        piv.append(j);k+=1
        if k==d:break
    if n-k!=1:return None
    f=next(j for j in range(n) if j not in piv);v=[Q(0)]*n;v[f]=Q(1)
    for i,j in reversed(list(enumerate(piv))):v[j]=-sum(a[i][l]*v[l] for l in range(j+1,n))
    if min(v)<0:return None
    if sum(c*r[-1] for c,r in zip(v,rows))<=0:return None
    scale=lcm(*(c.denominator for c in v));return [int(c*scale) for c in v]

def farkas(rows):
    """Find a positive constant combination of rows f<=0."""
    c=nullvec(rows)
    if c is not None:return c
    # A minimal real-infeasible core has a positive dependence on <=d+1 rows.
    for n in range(1,min(len(rows),len(rows[0]))+1):
        for inds in combinations(range(len(rows)),n):
            c=nullvec([rows[i] for i in inds])
            if c is not None:
                out=[0]*len(rows)
                for i,x in zip(inds,c):out[i]=x
                return out
    raise AssertionError(('no exact Farkas certificate',rows))

class Oracle:
    def __init__(self,names,base):
        self.names=names;self.rows={};self.serial=0;self.queries=0;self.pruned=0;self.certrows=0;self.sha=hashlib.sha256();self.cache={}
        z=ctypes.CDLL('libz3.so.4');z.Z3_mk_config.restype=ctypes.c_void_p
        z.Z3_mk_context.argtypes=[ctypes.c_void_p];z.Z3_mk_context.restype=ctypes.c_void_p
        z.Z3_eval_smtlib2_string.argtypes=[ctypes.c_void_p,ctypes.c_char_p];z.Z3_eval_smtlib2_string.restype=ctypes.c_char_p
        self.z=z;self.c=z.Z3_mk_context(z.Z3_mk_config())
        self.call('(set-option :produce-unsat-cores true) (set-option :smt.core.minimize true) (set-logic QF_LRA) '+''.join(f'(declare-const {n} Real)' for n in names))
        for f in base:self.assertrow(f)
    def call(self,s):return self.z.Z3_eval_smtlib2_string(self.c,s.encode()).decode().strip()
    def assertrow(self,f):
        assert len(f)==len(self.names)+1
        n='h'+str(self.serial);self.serial+=1;self.rows[n]=f
        ans=self.call(f'(assert (! (<= {f.smt(self.names)} 0) :named {n}))');assert not ans,ans
        return n
    def feasible(self):
        self.queries+=1
        res=self.call('(check-sat)')
        if res=='sat':return True
        assert res=='unsat',res
        core=re.findall(r'h\d+',self.call('(get-unsat-core)'));assert core and all(n in self.rows for n in core)
        rows=[self.rows[n] for n in core]
        key=tuple(sorted(rows));cs=self.cache.get(key)
        if cs is None:
            cs=farkas(key);self.cache[key]=cs
        assert all(isinstance(c,int) and c>=0 for c in cs)
        out=[sum(c*r[i] for c,r in zip(cs,key)) for i in range(len(key[0]))]
        assert all(x==0 for x in out[:-1]) and out[-1]>0,(key,cs,out)
        self.pruned+=1;self.certrows+=sum(c>0 for c in cs)
        self.sha.update(repr((key,cs)).encode())
        return False
    def enter(self,fs,fn):
        self.call('(push)');ns=[self.assertrow(f) for f in fs]
        if self.feasible():fn()
        for n in ns:del self.rows[n]
        self.call('(pop)')

class Cert:
    def __init__(self,case,K=7,R=20):
        self.case=case;self.K=K;self.R=R;self.n=8;self.names=['N','r','l','j','t','a','b','k']
        self.C=lambda c:F((0,)*self.n+(c,))
        N,r,l,j,t,a,b,k=[F(tuple(int(i==q) for i in range(self.n))+(0,)) for q in range(self.n)]
        self.N=N;self.M=M=2*N+1;self.k=k;self.target=2*k+2
        base=[K-k,R*k-M,-N,-r,-l,-j,-t,-a,-b,k-r-l-j-t,r+l+j+t-k]
        self.raw=[];self.runs=[(self.C(0),r)];self.central=[2*r]
        def eq(x):base.extend([x,-x])
        if case=='two':
            base.extend([1-l,1-j,r+2-a,a+l+1-b,b+j-N]);eq(t)
            self.central.extend([l-1,j-1]);self.raw.extend([(a-r,a+l+r-1),(2*a,2*(a+l-1)),(b-r,b+j+r-1),(2*b,2*(b+j-1)),(a+b,a+b+l+j-2),(b-a-l+1,b-a+j-1)])
            self.runs.extend([(a,a+l-1),(b,b+j-1)])
        else:
            hasl=case.startswith('one');hast=case in ('anti','oneanti');eq(j);eq(b)
            if hasl:
                base.extend([1-l,r+2-a,a+l+t-N]);self.central.append(l-1);self.raw.extend([(a-r,a+l+r-1),(2*a,2*(a+l-1))]);self.runs.append((a,a+l-1))
            else:eq(l);eq(a)
            if hast:
                base.append(1-t);self.central.append(2*t-1);self.raw.append((N-t+1-r,N+t+r));self.runs.append((N-t+1,N+t))
                if hasl:self.raw.append((a+N-t+1,a+N+t+l-1))
            else:eq(t)
        self.o=Oracle(self.names,base);self.fold_leaves=0;self.merge_leaves=0;self.rect_leaves=0;self.nodes=0;self.start=time.time()
    def branch(self,f,yes,no):
        # f is integer at all intended inputs. f<=0 and f>=1 partition them.
        self.nodes+=1
        if all(x==0 for x in f[:-1]):
            (yes if f[-1]<=0 else no)();return
        self.o.enter([f],yes);self.o.enter([1-f],no)
    def max_central(self,i,z):
        if i==len(self.central):self.fold(0,[(self.C(0),z)]);return
        x=self.central[i];self.branch(x-z,lambda:self.max_central(i+1,z),lambda:self.max_central(i+1,x))
    def fold(self,i,rs):
        if i==len(self.raw):
            self.fold_leaves+=1;self.insert(rs,[],0,0);return
        lo,hi=self.raw[i];M,N=self.M,self.N
        def go(x,y):self.fold(i+1,rs+[(x,y)])
        self.branch(hi-N,lambda:go(lo,hi),lambda:self.branch(N+1-lo,lambda:go(M-hi,M-lo),lambda:self.branch(lo+hi-M,lambda:go(lo,N),lambda:go(M-hi,N))))
    def insert(self,rs,sorted,i,pos):
        if i==len(rs):self.merge(sorted,1,self.C(0),sorted[0]);return
        z=rs[i]
        if pos==len(sorted):self.insert(rs,sorted+[z],i+1,0);return
        self.branch(z[0]-sorted[pos][0],lambda:self.insert(rs,sorted[:pos]+[z]+sorted[pos:],i+1,0),lambda:self.insert(rs,sorted,i,pos+1))
    def merge(self,rs,i,acc,cur):
        # Every already merged prefix union is a subset of the full union.
        # Its cardinality is <= target in any putative counterexample.
        partial=acc+cur[1]-cur[0]+1
        def next_():
            if i==len(rs):
                self.merge_leaves+=1;self.o.enter([self.target-partial],lambda:self.rect(1,0,0));return
            z=rs[i]
            self.branch(z[0]-cur[1]-1,lambda:self.branch(z[1]-cur[1],lambda:self.merge(rs,i+1,acc,cur),lambda:self.merge(rs,i+1,acc,(cur[0],z[1]))),lambda:self.merge(rs,i+1,partial,z))
        self.o.enter([partial-self.target],next_)
    def rect(self,q,i,w):
        if q>5:raise AssertionError(('feasible nonrectified branch',self.o.call('(get-model)')))
        if i==len(self.runs):self.rect_leaves+=1;return
        if w>q:self.rect(q+1,0,0);return
        lo,hi=self.runs[i];M=self.M
        # <= is sufficient: M is odd, so equality to +/-M is impossible
        # for the integer quantity divisible by four.
        lower=(4*w-1)*M-4*q*lo;upper=4*q*hi-(4*w+1)*M
        self.branch(lower,lambda:self.branch(upper,lambda:self.rect(q,i+1,0),lambda:self.rect(q,i,w+1)),lambda:self.rect(q,i,w+1))
    def run(self):
        assert self.o.feasible();self.max_central(1,self.central[0]);print('PASS',self.case,'K',self.K,'R',self.R,'nodes',self.nodes,'fold',self.fold_leaves,'merge',self.merge_leaves,'rect',self.rect_leaves,'queries',self.o.queries,'Farkas',self.o.pruned,'terms',self.o.certrows,'digest',self.o.sha.hexdigest(),'sec',round(time.time()-self.start,2),flush=True)

if __name__=='__main__':
    case=sys.argv[1];K=int(sys.argv[2]) if len(sys.argv)>2 else 7;R=int(sys.argv[3]) if len(sys.argv)>3 else 20
    Cert(case,K,R).run()
