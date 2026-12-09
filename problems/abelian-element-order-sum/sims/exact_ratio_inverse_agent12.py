#!/usr/bin/env python3
"""Exact all-exponent inverse at every prime q >= 2 for equal-order local psi ratios.

Uses finite residual transducers, ultimately periodic input-block schemas,
then existential Presburger constraints. Requires a QF_LIA solver. The
included adapter uses the libz3 C interface (Linux); sat witnesses are
also checked directly using integer group-order sums. No exponent cutoff.
"""
from dataclasses import dataclass
from functools import reduce
from itertools import product
from math import gcd
from fractions import Fraction
import argparse
import ctypes as C
import ctypes.util
import re


def valuation(n, q):
    assert n != 0
    k = 0
    while n % q == 0:
        k += 1
        n //= q
    return k


def psi(lam, q):
    e = sum(lam)
    return q**(2*e) - (q-1)*sum(q**(j+sum(min(j,l) for l in lam)) for j in range(e))


def marks(lam):
    L, e = max(lam), sum(lam)
    m = [e-sum(min(L-t,l) for l in lam)+t-1 for t in range(1,L+1)]
    s = ['0']*m[-1]
    for t in m: s[t-1] = '1'
    return ''.join(s)


def partition(word):
    m = [i+1 for i,c in enumerate(word) if c=='1']
    if not m: return None
    c = [m[0]] + [y-x-1 for x,y in zip(m,m[1:])]
    if any(x<1 for x in c) or any(x>y for x,y in zip(c,c[1:])): return None
    return tuple(sum(i<=r for r in c) for i in range(1,c[-1]+1))


@dataclass(frozen=True)
class L:
    """Affine integer expression: constant and coefficients sorted by id."""
    c: int = 0
    v: tuple = ()
    def __add__(self, x):
        x = x if isinstance(x,L) else L(x)
        z = dict(self.v)
        for i,k in x.v: z[i] = z.get(i,0)+k
        return L(self.c+x.c,tuple(sorted((i,k) for i,k in z.items() if k)))
    __radd__=__add__
    def __neg__(self): return self*(-1)
    def __sub__(self,x): return self+-x
    def __mul__(self,k): return L(self.c*k,tuple((i,k*a) for i,a in self.v if k*a))
    __rmul__=__mul__
    def smt(self):
        def integer(n): return str(n) if n>=0 else f'(- {-n})'
        terms = [integer(self.c)] + [f'(* {integer(k)} v{i})' for i,k in self.v]
        return terms[0] if len(terms)==1 else '(+ '+' '.join(terms)+')'
    def val(self,m): return self.c+sum(k*m[i] for i,k in self.v)


def var(i): return L(0,((i,1),))


class Z3:
    """Small SMT-LIB adapter; solves quantifier-free integer linear arithmetic."""
    def __init__(self):
        name=ctypes.util.find_library('z3')
        if not name: raise RuntimeError('libz3 not available; use another exact QF_LIA solver')
        self.lib=C.CDLL(name)
        f=self.lib
        f.Z3_mk_config.restype=C.c_void_p
        f.Z3_del_config.argtypes=[C.c_void_p]
        f.Z3_mk_context.argtypes=[C.c_void_p]; f.Z3_mk_context.restype=C.c_void_p
        f.Z3_del_context.argtypes=[C.c_void_p]
        f.Z3_eval_smtlib2_string.argtypes=[C.c_void_p,C.c_char_p]; f.Z3_eval_smtlib2_string.restype=C.c_char_p
    def solve(self,n,ineq,eq):
        # Every expression in ineq is required >=0, every eq is =0.
        if any(not x.v and x.c<0 for x in ineq) or any(not x.v and x.c!=0 for x in eq): return None
        if n==0: return {}
        cmd=['(set-logic QF_LIA)']+[f'(declare-const v{i} Int)' for i in range(n)]
        cmd += [f'(assert (>= {x.smt()} 0))' for x in ineq if x.v]
        cmd += [f'(assert (= {x.smt()} 0))' for x in eq if x.v]
        cfg=self.lib.Z3_mk_config(); ctx=self.lib.Z3_mk_context(cfg); self.lib.Z3_del_config(cfg)
        try:
            out=self.lib.Z3_eval_smtlib2_string(ctx,('\n'.join(cmd+['(check-sat)'])).encode()).decode().strip()
            if out=='unsat': return None
            if out!='sat': raise RuntimeError('solver did not decide: '+out)
            query='(get-value ('+' '.join(f'v{i}' for i in range(n))+'))'
            model=self.lib.Z3_eval_smtlib2_string(ctx,query.encode()).decode()
            m={int(i):int(v) for i,v in re.findall(r'\(v(\d+) (\d+)\)',model)}
            assert len(m)==n,model
            assert all(x.val(m)>=0 for x in ineq) and all(x.val(m)==0 for x in eq)
            return m
        finally: self.lib.Z3_del_context(ctx)


class Transducer:
    def __init__(self,q,alpha,beta,inputA):
        self.q,self.alpha,self.beta,self.inputA=q,alpha,beta,inputA
        self.lo=-(beta*q//(q*q-1)); self.hi=alpha*q//(q*q-1)
        assert self.hi-self.lo<min(alpha,beta)
        self.cache={}
    def initial(self,r):
        return r if self.lo<=r<=self.hi else None
    def final(self,r):
        return r==0
    lookahead_padding=0
    def word(self,r,w):
        key=(r,w)
        if key in self.cache: return self.cache[key]
        out=[]; s=r
        for x in w:
            x=int(x)
            poss=[]
            for y in (0,1):
                A,B=(x,y) if self.inputA else (y,x)
                t=self.q*s-self.alpha*B+self.beta*A
                if self.lo<=t<=self.hi: poss.append((t,y))
            assert len(poss)<=1
            if not poss: self.cache[key]=None; return None
            s,y=poss[0]; out.append(str(y))
        ans=(s,''.join(out)); self.cache[key]=ans; return ans
    def power_schemas(self,r,w,nvars):
        """All w^n with n>=0, in finitely many prefix/cycle/suffix schemas.
        Returns end state, list (input,output,exponent affine), next var id.
        """
        states=[r]; outs=[]; seen={r:0}
        while True:
            z=self.word(states[-1],w)
            if z is None:
                for n,s in enumerate(states):
                    yield s,[(w*n,''.join(outs[:n]),L(1))] if n else [],nvars
                return
            s,o=z; outs.append(o)
            if s in seen: break
            seen[s]=len(states); states.append(s)
        h=seen[s]; period=len(outs)-h
        for n in range(h):
            yield states[n],[(w*n,''.join(outs[:n]),L(1))] if n else [],nvars
        prefix=[(w*h,''.join(outs[:h]),L(1))] if h else []
        cycle=[(w*period,''.join(outs[h:]),var(nvars))]
        for j in range(period):
            suffix=[(w*j,''.join(outs[h:h+j]),L(1))] if j else []
            yield states[h+j],prefix+cycle+suffix,nvars+1


class LookaheadTransducer(Transducer):
    """For q=2, read four input digits before deciding the next output digit.
    More generally the same construction works for every q>=2. A finite
    buffer makes this a deterministic transducer with three-symbol delay.
    """
    lookahead_padding=3
    def __init__(self,q,alpha,beta,inputA):
        self.q,self.alpha,self.beta,self.inputA=q,alpha,beta,inputA
        self.lo=-(beta*q//(q*q-1));self.hi=alpha*q//(q*q-1)
        self.cache={}
        self.ranges=[(Fraction(0),Fraction(1,q*q-1)),(Fraction(1,q),Fraction(q,q*q-1))]
        width=Fraction(max(alpha,beta),min(alpha,beta)*q**4*(q-1))
        assert width<self.ranges[1][0]-self.ranges[0][1]
    def initial(self,r):
        return (r,'') if self.lo<=r<=self.hi else None
    def final(self,r):
        return r[0]==0 and set(r[1])<=set('0')
    def word(self,state,w):
        key=(state,w)
        if key in self.cache:return self.cache[key]
        r,buf=state;out=[];q=self.q;alpha,beta=self.alpha,self.beta
        for x in w:
            buf+=x
            if len(buf)<4:continue
            v=Fraction(sum(int(c)*q**(3-i) for i,c in enumerate(buf)),q**4)
            u=v+Fraction(1,q**4*(q-1))
            if self.inputA:lo,hi=(r+beta*v)/alpha,(r+beta*u)/alpha
            else:lo,hi=(alpha*v-r)/beta,(alpha*u-r)/beta
            poss=[i for i,(l,h) in enumerate(self.ranges) if max(l,lo)<=min(h,hi)]
            assert len(poss)<=1
            if not poss:self.cache[key]=None;return None
            y=poss[0];x=int(buf[0]);buf=buf[1:]
            A,B=(x,y) if self.inputA else (y,x)
            r=q*r-alpha*B+beta*A
            if not self.lo<=r<=self.hi:self.cache[key]=None;return None
            out.append(str(y))
        ans=((r,buf),''.join(out));self.cache[key]=ans;return ans


def variants(pieces,n):
    """For a marked repeated output block split repetitions 0,1,2,>=3.
    In the last case all cyclic gaps must coincide. Unmarked blocks keep
    their arbitrary repetition count. Return affine lower bounds and
    pieces whose variable marked blocks have uniform internal gaps.
    """
    def go(i,acc,ineq,eq):
        if i==len(pieces):
            yield acc,ineq,eq;return
        x,y,k=pieces[i]
        if not k.v or '1' not in y:
            yield from go(i+1,acc+[(x,y,k)],ineq,eq);return
        for t in range(3):
            yield from go(i+1,acc+[(x*t,y*t,L(1))],ineq,eq+[k-t])
        m=[j for j,c in enumerate(y) if c=='1']
        gaps=[b-a for a,b in zip(m,m[1:])]+[len(y)+m[0]-m[-1]]
        if len(set(gaps))==1:
            yield from go(i+1,acc+[(x,y,k)],ineq+[k-3],eq)
    yield from go(0,[],[var(i) for i in range(n)],[])


def schema_constraints(pieces,inputA,d,ineq,eq):
    pos=L(); in_count=L(); out_count=L(); prev=None; first=None; gaps=[]
    for x,y,k in pieces:
        in_count+=k*x.count('1'); out_count+=k*y.count('1')
        ms=[i+1 for i,c in enumerate(y) if c=='1']
        if ms:
            f=pos+ms[0]; last=pos+(k-1)*len(y)+ms[-1]
            if prev is None: first=f
            else: gaps.append(f-prev)
            if k.v:
                gs=[b-a for a,b in zip(ms,ms[1:])]+[len(y)+ms[0]-ms[-1]]
                assert len(set(gs))==1
                gaps.append(L(gs[0]))
            else:
                assert k==L(1)
                gaps.extend(L(b-a) for a,b in zip(ms,ms[1:]))
            prev=last
        pos+=k*len(y)
    if prev is None: return None
    # Required output maximum-part count and final mark position.
    eq=eq+[in_count-out_count-(d if inputA else -d),prev-pos+(d if inputA else 0)]
    ineq=ineq+[first-1]
    if gaps:
        ineq.append(gaps[0]-first-1)
        ineq.extend(b-a for a,b in zip(gaps,gaps[1:]))
    return ineq,eq


def inverse(q,a,b,solver=None,stats=None):
    """Return a pair of partitions of equal size realizing raw a/b, else None.
    Mathematical completeness holds for prime q>=2, a>b>0, gcd(a,b)=1.
    This implementation is finite but no efficient complexity is claimed.
    """
    assert q>=2 and a>b>0 and gcd(a,b)==1
    if stats is None: stats={}
    delta=a-b
    if gcd(a*b,q*(q-1))!=1 or delta%(q-1)**2: return None
    k=valuation(delta,q)
    if k<2:return None
    if solver is None:solver=Z3()
    d=0
    while True:
        alpha,beta=a,b*q**d
        if alpha*(q+1)<=beta*q:return None
        if alpha*q<beta*(q+1) and (d!=0 or k>=3):
            ans=_inverse_gap(q,a,b,k,d,alpha,beta,solver,stats)
            if ans is not None:return ans
        d+=1


def _inverse_gap(q,a,b,k,d,alpha,beta,solver,stats):
    assert (alpha-beta)*q%(q-1)==0
    start=(alpha-beta)*q//(q-1)
    for inputA in (True,False):
        T=(Transducer if q>=3 else LookaheadTransducer)(q,alpha,beta,inputA)
        initial=T.initial(start)
        if initial is None:continue
        def dfs(g,r,pieces,nvars):
            if g>k:
                pad='0'* ((0 if inputA else d)+T.lookahead_padding)
                z=T.word(r,pad)
                if z is None or not T.final(z[0]):return None
                p=pieces+([(pad,z[1],L(1))] if pad else [])
                for v,ineq,eq in variants(p,nvars):
                    stats['schemas']=stats.get('schemas',0)+1
                    cc=schema_constraints(v,inputA,d,ineq,eq)
                    if cc is None:continue
                    m=solver.solve(nvars,*cc)
                    if m is None:continue
                    x=''.join(w*t.val(m) for w,y,t in v)
                    y=''.join(y*t.val(m) for w,y,t in v)
                    A,B=(x,y) if inputA else (y,x)
                    la,lb=partition(A),partition(B)
                    assert la and lb and sum(la)==sum(lb) and max(la)-max(lb)==d
                    assert psi(la,q)*b==psi(lb,q)*a
                    return la,lb
                return None
            w='0'*(g-1)+'1'
            for s,p,n in T.power_schemas(r,w,nvars):
                ans=dfs(g+1,s,pieces+p,n)
                if ans is not None:return ans
            return None
        for m1 in range(1,k):
            w='0'*(m1-1)+'1';z=T.word(initial,w)
            if z is None:continue
            ans=dfs(m1+1,z[0],[(w,z[1],L(1))],0)
            if ans is not None:return ans
    return None


def partitions(n,m=None):
    if n==0:yield ();return
    if m is None:m=n
    for a in range(min(n,m),1-1,-1):
        for p in partitions(n-a,a):yield (a,)+p


def test():
    from itertools import combinations
    Z=Z3();count=0;zero=0;schemas=0
    for q in (2,3,5,7):
        for e in range(2,8):
            ps=list(partitions(e)); vals=[psi(p,q) for p in ps]
            for i,j in combinations(range(len(ps)),2):
                A,B=vals[i],vals[j]
                if A<B:A,B=B,A
                g=gcd(A,B);a,b=A//g,B//g
                stats={};w=inverse(q,a,b,Z,stats)
                assert w is not None,(q,e,ps[i],ps[j],a,b)
                assert psi(w[0],q)*b==psi(w[1],q)*a
                assert sum(w[0])==sum(w[1])
                count+=1;zero+=max(ps[i])==max(ps[j]);schemas+=stats.get('schemas',0)
        print('prime',q,'positive witnesses so far',count,flush=True)
    assert inverse(3,28087,22255,Z) is None
    for a,b in [(437,329),(2131,2023),(2131,1699),(2005,1681),(6559,6019)]:
        assert inverse(3,a,b,Z) is None
    assert Z.solve(2,[var(0),var(1),var(0)-3],[var(0)+var(1)-8]) is not None
    print('PASS',count,'ratios incl',zero,'zero-gap;',schemas,'terminal schemas; Director residual rejected')


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('q',type=int,nargs='?');p.add_argument('a',type=int,nargs='?');p.add_argument('b',type=int,nargs='?');p.add_argument('--test',action='store_true');args=p.parse_args()
    if args.test:test()
    else:
        s={};print(inverse(args.q,args.a,args.b,stats=s));print(s)
