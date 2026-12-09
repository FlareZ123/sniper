#!/usr/bin/env python3
"""Exact symbolic compressed-chain enumerator using the installed libisl C API.
Each valid combinatorial table code yields an integer polyhedral set in (ell,t).
No projection, division, numerical feasibility or interpolation assumption.
"""
import ctypes as C
import ctypes.util
from functools import lru_cache
from itertools import combinations, combinations_with_replacement
import json, sys, time, math
from fractions import Fraction as Q

lib=C.CDLL(ctypes.util.find_library('isl'))
libc=C.CDLL(None)
P=C.c_void_p; I=C.c_int; S=C.c_char_p

def fun(name, restype, *args):
    f=getattr(lib,'isl_'+name); f.restype=restype; f.argtypes=args; return f
ctx=fun('ctx_alloc',P)()
read=fun('set_read_from_str',P,P,S)
copy=fun('set_copy',P,P)
free=fun('set_free',P,P)
inter=fun('set_intersect',P,P,P)
union=fun('set_union',P,P,P)
subtract=fun('set_subtract',P,P,P)
empty=fun('set_is_empty',I,P)
coalesce=fun('set_coalesce',P,P)
disjoint=fun('set_make_disjoint',P,P)
strset=fun('set_to_str',P,P)
strbasic=fun('basic_set_to_str',P,P)
freebasic=fun('basic_set_free',P,P)
dimbasic=fun('basic_set_dim',I,P,I)
callback=C.CFUNCTYPE(I,P,P)
foreachbasic=fun('set_foreach_basic_set',I,P,callback,P)
foreachconstraint=fun('basic_set_foreach_constraint',I,P,callback,P)
getcoef=fun('constraint_get_coefficient_val',P,P,I,I)
getconst=fun('constraint_get_constant_val',P,P)
is_eq=fun('constraint_is_equality',I,P)
freeconstraint=fun('constraint_free',P,P)
valstr=fun('val_to_str',P,P)
valfree=fun('val_free',P,P)
libc.free.argtypes=[P]

def take_string(p):
    assert p
    s=C.string_at(p).decode();libc.free(p);return s

def intval(p):
    s=take_string(valstr(p));valfree(p);return int(s)

class Set:
    __slots__=('ptr',)
    def __init__(self,p):
        if not p: raise RuntimeError('libisl error')
        self.ptr=p
    def __del__(self):
        if getattr(self,'ptr',None):free(self.ptr)
    def __and__(self,o):return Set(inter(copy(self.ptr),copy(o.ptr)))
    def __or__(self,o):return Set(union(copy(self.ptr),copy(o.ptr)))
    def __sub__(self,o):return Set(subtract(copy(self.ptr),copy(o.ptr)))
    def empty(self):
        r=empty(self.ptr)
        if r<0:raise RuntimeError('libisl empty error')
        return bool(r)
    def __str__(self):return take_string(strset(self.ptr))
    def basic(self):
        ds=Set(disjoint(copy(self.ptr)));result=[];errors=[]
        @callback
        def getb(b,_):
            try:
                assert dimbasic(b,4)==0, take_string(strbasic(b)) # isl_dim_div
                rows=[]
                @callback
                def getc(c,_):
                    try:
                        row=tuple(intval(getcoef(c,3,i)) for i in range(D+1))+(intval(getconst(c)),)
                        rows.append(row)
                        if is_eq(c): rows.append(tuple(-x for x in row))
                    except Exception as e:errors.append(e)
                    finally:freeconstraint(c)
                    return 0
                assert foreachconstraint(b,getc,None)==0
                result.append(tuple(sorted(set(rows))))
            except Exception as e: errors.append(e)
            finally:freebasic(b)
            return 0
        assert foreachbasic(ds.ptr,getb,None)==0
        if errors:raise errors[0]
        return result

D=int(sys.argv[1]) if len(sys.argv)>1 else 3
NAMES=['ell']+['t'+str(i) for i in range(D)]
ZERO=(0,)*(D+2); E=(1,)+(0,)*(D+1)
T=[tuple(int(i==j+1) for i in range(D+2)) for j in range(D)]
def const(c):return ZERO[:-1]+(c,)
def plus(a,b):return tuple(x+y for x,y in zip(a,b))
def neg(a):return tuple(-x for x in a)
def minus(a,b):return plus(a,neg(b))
def shift(a,c):return plus(a,const(c))
def fmt(a):
    terms=[str(c)+'*'+v for c,v in zip(a,NAMES) if c]+([str(a[-1])] if a[-1] else [])
    return ' + '.join(terms) or '0'

def make(s):return Set(read(ctx,('{ ['+','.join(NAMES)+'] : '+s+' }').encode()))
ALL=make('1=1');EMPTY=make('1=0')
@lru_cache(None)
def ge0(a):return make(fmt(a)+' >= 0')
@lru_cache(None)
def eq0(a):return make(fmt(a)+' = 0')
def le(a,b):return ge0(minus(b,a))
def lt(a,b):return ge0(shift(minus(b,a),-1))
def eq(a,b):return eq0(minus(a,b))
def A(a):return (0,a)
def X(i):return (1,i)

def rankle(x,y):
    k,a=x;l,b=y
    if k==0 and l==0:return le(a,b)
    if k==1 and l==1:return ALL if a<=b else EMPTY
    if k==0:return le(a,T[b])
    return lt(T[a],b)

def rankeq(x,y):
    k,a=x;l,b=y
    if k!=l:return EMPTY
    if k:return ALL if a==b else EMPTY
    return eq(a,b)

def one(x):return ((ALL,x),)
def cap(a):return ((lt(a,E),A(a)),(le(E,a),A(E)))

def satisfy(s,p,q,pred):
    if len(p)==len(q)==1 and p[0][0] is ALL and q[0][0] is ALL:return s&pred(p[0][1],q[0][1])
    u=EMPTY
    for a,x in p:
        for b,y in q:
            v=s&a&b&pred(x,y)
            if not v.empty():u=u|v
    return u

class Solver:
    def __init__(self):
        self.trans=[None]*D; self.Q={};self.pairs=sorted(combinations_with_replacement(range(D),2),key=lambda p:-sum(p))
        self.count=0;self.marked=0;self.basic_count=0;self.trans_count=0;self.nodes=0
        self.cells=[];self.marked_cells=[];self.start=time.monotonic()
        self.base=make(f'ell >= {2*D+3}' + ''.join(' and 0 <= '+v+' <= ell' for v in NAMES[1:]) + ''.join(' and '+NAMES[i+1]+' <= '+NAMES[i+2] for i in range(D-1)))
    def tr(self,x):
        if x[0]:return one(self.trans[x[1]])
        return cap(shift(x[1],1))
    def get(self,i,j):return self.Q[min(i,j),max(i,j)]
    def it(self,i,p):
        path=self.paths[i]; depth=len(path)-1; z=path[-1]
        out=[(eq(p,const(k)),x) for k,x in enumerate(path[:-1])]
        cond=le(const(depth),p)
        if z[0]:out.append((cond,z))
        else:
            for b,w in cap(shift(plus(z[1],p),-depth)):out.append((cond&b,w))
        return tuple(out)
    def add(self,x,y):
        if x[0] and y[0]:return one(self.get(x[1],y[1]))
        if x[0]:x,y=y,x
        if y[0]:return self.it(y[1],x[1])
        return cap(plus(x[1],y[1]))
    def nested(self,p,y):
        return tuple((a&b,z) for a,x in p for b,z in self.add(x,y))
    def choose_trans(self,i,s):
        if i==D:
            self.trans_count+=1
            self.paths=[]
            for j in range(D):
                x=X(j);path=[x]
                while x[0] and self.trans[x[1]]!=x:
                    x=self.trans[x[1]];path.append(x)
                    assert len(path)<=D+1
                self.paths.append(path)
            self.choose_pairs(0,s);return
        for z in [A(shift(T[i],1)),A(shift(T[i],2)),A(E)]+[X(j) for j in range(i,D)]:
            u=s
            if z[0]==0 and z[1]!=E:u=u&lt(z[1],E)
            u=u&rankle(X(i),z)
            if i:u=u&rankle(self.trans[i-1],z)
            low=u&lt(T[i],E)&rankle(A(shift(T[i],1)),z)&rankle(z,A(shift(T[i],2)))&rankle(z,A(E))
            high=u&eq(T[i],E)
            u=low|high
            if u.empty():continue
            self.trans[i]=z;self.choose_trans(i+1,u)
    def choose_pairs(self,k,s):
        self.nodes+=1
        if k==len(self.pairs):self.finish(s);return
        i,j=self.pairs[k]; x,y=X(i),X(j)
        cand=[A(shift(plus(T[i],T[j]),a)) for a in range(3)]+[A(E)]+[X(l) for l in range(j,D)]
        for z in cand:
            u=s&rankle(y,z)
            if z[0]==0 and z[1]!=E:u=u&lt(z[1],E)
            if i+1<D:u=u&rankle(z,self.get(i+1,j))
            if j+1<D:u=u&rankle(z,self.get(i,j+1))
            if u.empty():continue
            u=satisfy(u,self.it(j,T[i]),one(z),rankle)
            if i!=j:u=satisfy(u,self.it(i,T[j]),one(z),rankle)
            if u.empty():continue
            for a,b in [(i,j),(j,i)] if i!=j else [(i,j)]:
                hi=u&eq(T[a],E)
                lo=u&lt(T[a],E)
                if not lo.empty():hi=hi|satisfy(lo,one(z),self.it(b,shift(T[a],1)),rankle)
                u=hi
                if u.empty():break
            if u.empty():continue
            for a,b in [(i,j),(j,i)] if i!=j else [(i,j)]:
                w=self.trans[a]
                rhs=one(z) if w==X(a) else self.add(w,X(b))
                u=satisfy(u,self.tr(z),rhs,rankeq)
                if u.empty():break
            if u.empty():continue
            self.Q[i,j]=z;self.choose_pairs(k+1,u)
    def finish(self,s):
        for i,j,k in combinations_with_replacement(range(D),3):
            if i==k:continue
            p=self.add(self.get(i,j),X(k))
            s=satisfy(s,p,self.add(self.get(i,k),X(j)),rankeq)
            if s.empty():return
            s=satisfy(s,p,self.add(self.get(j,k),X(i)),rankeq)
            if s.empty():return
        self.marked+=1
        # Marked counts can be retained as a separate exact certificate.
        if '--marked' in sys.argv:self.marked_cells.extend(s.basic())
        for i in range(D):
            low=s&eq(T[i],ZERO)
            if not low.empty():
                s=(s&lt(ZERO,T[i]))|self.canonical_low(i,X(i),1,low)
                if s.empty():return
        self.count+=1
        cells=s.basic();self.basic_count+=len(cells);self.cells.extend(cells)
        if self.count%100==0:print('codes',self.count,'marked',self.marked,'cells',self.basic_count,'nodes',self.nodes,'sec',round(time.monotonic()-self.start,2),file=sys.stderr,flush=True)
    def canonical_low(self,i,z,p,s):
        # ell>=2D+3. There are only D off-chain and D low anchors.
        if s.empty():return EMPTY
        if p>2*D+1:raise AssertionError(('unroll',i,z,p,str(s)))
        out=EMPTY
        if not z[0]:
            high=s&le(const(D+1),z[1]);s=s&lt(z[1],const(D+1))
            if not high.empty():
                path=self.paths[i];depth=len(path)-1;terminal=path[-1]
                assert not terminal[0]
                delta=shift(terminal[1],-depth)
                # For t_i=0 the offset is 0 or 1; cap cannot have occurred this early.
                assert (high-eq(delta,ZERO)-eq(delta,const(1))).empty()
                out=(high&eq(delta,ZERO))|(high&eq(delta,const(1))&lt(const(p),z[1]))
        if s.empty():return out
        for a,w in self.add(z,X(i)):
            v=s&a
            if v.empty():continue
            done=v&rankeq(z,w)
            out=out|done
            rem=v-done
            if not rem.empty():out=out|self.canonical_low(i,w,p+1,rem)
        return out
    def run(self):
        self.choose_trans(0,self.base)
        print('DONE',self.count,self.marked,self.trans_count,self.nodes,self.basic_count,'seconds',round(time.monotonic()-self.start,3),file=sys.stderr)
        json.dump({'d':D,'min_ell':2*D+3,'codes':self.count,'marked_codes':self.marked,'trans_codes':self.trans_count,'nodes':self.nodes,'cells':self.cells,'marked_cells':self.marked_cells},open(f'defect{D}_cells.json','w'),separators=(',',':'))

if __name__=='__main__':Solver().run()
