#!/usr/bin/env python3
"""Symbolic row-run templates for rank-two, two-leaf nonblock cacti with m3=m6=0.
All entries and lengths are affine integer functions. Equality of selected
histograms reduces to finite QF_LIA endpoint equations (no order bound).
"""
from dataclasses import dataclass
from collections import Counter, defaultdict
from itertools import combinations
import random, sys, time
import ctypes as C
lib=C.CDLL('/usr/lib/x86_64-linux-gnu/libz3.so.4')
lib.Z3_mk_config.restype=C.c_void_p
lib.Z3_mk_context.argtypes=[C.c_void_p];lib.Z3_mk_context.restype=C.c_void_p
lib.Z3_del_config.argtypes=[C.c_void_p]
lib.Z3_del_context.argtypes=[C.c_void_p]
lib.Z3_eval_smtlib2_string.argtypes=[C.c_void_p,C.c_char_p];lib.Z3_eval_smtlib2_string.restype=C.c_char_p

def evaluate(s):
 c=lib.Z3_mk_config();ctx=lib.Z3_mk_context(c);lib.Z3_del_config(c)
 try:return lib.Z3_eval_smtlib2_string(ctx,s.encode()).decode()
 finally:lib.Z3_del_context(ctx)



@dataclass(frozen=True)
class L:
    terms: tuple=()
    c: int=0
    def __add__(self,o):
        o=lin(o); d=defaultdict(int,self.terms)
        for k,v in o.terms:d[k]+=v
        return L(tuple(sorted((k,v) for k,v in d.items() if v)),self.c+o.c)
    __radd__=__add__
    def __neg__(self):return self*(-1)
    def __sub__(self,o):return self+-lin(o)
    def __rsub__(self,o):return lin(o)+-self
    def __mul__(self,n):
        assert isinstance(n,int);return L(tuple((k,v*n) for k,v in self.terms if v*n),self.c*n)
    __rmul__=__mul__
    def smt(self):
        t=[k if v==1 else f'(* {v} {k})' for k,v in self.terms]
        if self.c or not t:t.append(str(self.c))
        return t[0] if len(t)==1 else '(+ '+' '.join(t)+')'
    def val(self,d):return self.c+sum(d[k]*v for k,v in self.terms)
    def split(self):return L(tuple((k,v) for k,v in self.terms if k!='z'),self.c),dict(self.terms).get('z',0)

def lin(x):return x if isinstance(x,L) else L((),x)
def var(s):return L(((s,1),),0)
Z=var('z')
def pred(op,a,b):return f'({op} {lin(a).smt()} {lin(b).smt()})'
def eq(a,b):return pred('=',a,b)
def ge(a,b):return pred('>=',a,b)
def le(a,b):return pred('<=',a,b)
def neq(a,b):return f'(not {eq(a,b)})'
def AND(xs):
    xs=list(xs);return 'true' if not xs else xs[0] if len(xs)==1 else '(and '+' '.join(xs)+')'
def OR(xs):
    xs=list(xs);return 'false' if not xs else xs[0] if len(xs)==1 else '(or '+' '.join(xs)+')'

@dataclass
class Site:
    loc:int # 0 cycle A, 1 cycle B, 2 connector
    pos:object
    rad:object # distance from port, or connector coordinate
    gate:int # number of antipodal marked neighbors
@dataclass
class Run:
    length:L
    entries:tuple # (base, slope)
    mult:int

class Model:
    def __init__(self,name,prefix):
        self.name=name;self.prefix=prefix;self.vars={};self.cs=[];self.runs=[]
        def V(x,lo=1):
            v=var(prefix+x);self.vars[x]=v;self.cs.append(ge(v,lo));return v
        h=k=d=a=b=u=s=None
        # name AA two distinct antipodal; TY triangle Y; TP triangle/connector;
        # TC triangle/nonadjacent nonantipodal; D1..3 small same-cycle patterns;
        # G1,G3 no port-antipodal marks.
        if name=='AA':
            h=V('h',2);k=V('k',2);d=V('d');a=V('a');b=V('b');self.cs+=[le(h,k),OR([pred('<',h,k),le(a,b)])]
            self.Atype=self.Btype='anti';self.sites=[Site(0,h,h,1),Site(1,k,k,1)];self.e=[1,1]
        elif name in ('TY','TP','TC'):
            h=1;k=V('k',3 if name=='TC' else 2);d=V('d');a=V('a');b=V('b');self.Atype='fixed';self.e=[1,0]
            if name=='TY':
                s=V('s');self.cs.append(le(a,b));self.Btype='unmarked';self.sites=[Site(0,1,1,1)]
            elif name=='TP':
                u=V('u');self.cs.append(le(u,d-1));self.Btype='unmarked';self.sites=[Site(0,1,1,1),Site(2,u,u,0)]
            else:
                u=V('u',2);self.cs.append(le(u,k-1));self.Btype='nonanti';self.sites=[Site(0,1,1,1),Site(1,u,u,0)]
        elif name in ('D1','D2','D3','G1','G3'):
            h={'D1':2,'D2':2,'D3':3,'G1':2,'G3':3}[name];d=1 if name[0]=='G' else V('d');k=1 if name[0]=='G' else V('k');a=1 if name in ('D1','D3') else V('a');b=V('b')
            st={'D1':(1,2),'D2':(1,3),'D3':(2,4),'G1':(1,4),'G3':(2,5)}[name];p=2*h+1;M={0,*st}
            dist=lambda x,y:min((x-y)%p,(y-x)%p)
            self.sites=[Site(0,i,dist(i,0),sum(dist(i,j)==h for j in M)) for i in st];self.e=[sum(dist(i,0)==h for i in st),0]
            self.Atype='fixed';self.Btype='unmarked'
            if name[0]=='G':self.cs.append(le(a,b))
        else:raise ValueError(name)
        self.h,self.k,self.d,self.a,self.b,self.u,self.s=h,k,d,a,b,u,s
        self.n=2*h+2*k+d+1+a+b+(s if s is not None else 0)
        self.cs.append(ge(self.n,48))
        self.make_runs()
    def add(self,length,entries,mult=1):
        length=lin(length)
        if not length.terms and length.c==0:return
        entries=tuple(lin(x).split() for x in entries)
        assert len(entries) in (4,5),(self.name,length,entries)
        self.runs.append(Run(length,entries,mult))
    def cdist(self,rLoc,rPos,rRad,site,own):
        # rRad distance to port on cycle, coordinate on connector.
        if rLoc==site.loc:
            if rLoc==2:return own # signed by connector segment
            return own
        if rLoc==0:return rRad+(self.d+site.rad if site.loc==1 else site.rad)
        if rLoc==1:return rRad+(self.d+site.rad if site.loc==0 else self.d-site.rad)
        return rRad+site.rad if site.loc==0 else self.d-rRad+site.rad
    def fake(self,loc,r,c):
        h,k,d=self.h,self.k,self.d;e,f=self.e
        if loc==0:return [h]*(2-c)+[k+d+r]*(2-f)
        if loc==1:return [h+d+r]*(2-e)+[k]*(2-c)
        return [h+r]*(2-e)+[k+d-r]*(2-f)
    def root(self,length,loc,r,own,c,mult=1):
        # own: map site index to distance for sites in the root's region
        ds=[self.cdist(loc,None,r,t,own.get(i)) for i,t in enumerate(self.sites)]
        assert all(x is not None for x in ds)
        if self.s is not None:tr=[ds[0]+self.s+self.a,ds[0]+self.s+self.b]
        else:tr=[ds[0]+self.a,ds[1]+self.b]
        self.add(length,tr+self.fake(loc,r,c),mult)
    def fixed(self,loc,h):
        p=2*h+1;inds=[i for i,t in enumerate(self.sites) if t.loc==loc];M={0,*[self.sites[i].pos for i in inds]}
        dist=lambda x,y:min((x-y)%p,(y-x)%p)
        for r in range(p):
            if r in M:continue
            self.root(1,loc,dist(r,0),{i:dist(r,self.sites[i].pos) for i in inds},sum(dist(r,m)==h for m in M))
    def unmarked(self,loc,h):
        self.root(h-1,loc,1+Z,{},0,2)
        self.root(1,loc,h,{},1,2)
    def anti(self,loc,h):
        i=next(i for i,s in enumerate(self.sites) if s.loc==loc)
        self.root(h-1,loc,1+Z,{i:h-1-Z},0)
        self.root(h-2,loc,2+Z,{i:h-1-Z},0)
        self.root(1,loc,h,{i:1},1)
        self.root(1,loc,1,{i:h},1)
    def nonanti(self,loc,h,u):
        i=next(i for i,s in enumerate(self.sites) if s.loc==loc)
        self.root(u-1,loc,1+Z,{i:u-1-Z},0)
        self.root(h-u-1,loc,u+1+Z,{i:1+Z},0)
        self.root(1,loc,h,{i:h-u},1)
        self.root(1,loc,h,{i:h+1-u},1)
        self.root(u-2,loc,h-1-Z,{i:h+2-u+Z},0)
        self.root(1,loc,h+1-u,{i:h},1)
        self.root(1,loc,h-u,{i:h},1)
        self.root(h-u-1,loc,h-u-1-Z,{i:h-1-Z},0)
    def make_runs(self):
        for loc,typ,h in [(0,self.Atype,self.h),(1,self.Btype,self.k)]:
            if typ=='fixed':self.fixed(loc,h)
            elif typ=='unmarked':self.unmarked(loc,h)
            elif typ=='anti':self.anti(loc,h)
            elif typ=='nonanti':self.nonanti(loc,h,self.u)
        if self.name=='TP':
            self.root(self.u-1,2,1+Z,{1:self.u-1-Z},0)
            self.root(self.d-self.u-1,2,self.u+1+Z,{1:1+Z},0)
        else:self.root(self.d-1,2,1+Z,{},0)
        a,b,d,s=self.a,self.b,self.d,self.s
        if s is not None:
            site=self.sites[0];F=self.fake(site.loc,site.rad,site.gate)
            self.add(s-1,[s-1-Z+a,s-1-Z+b]+[v+1+Z for v in F])
            self.add(a-1,[a-1-Z,b+1+Z]+[v+s+1+Z for v in F])
            self.add(b-1,[a+1+Z,b-1-Z]+[v+s+1+Z for v in F])
        else:
            S,T=self.sites
            if S.loc==T.loc:
                p=2*self.h+1;D=min((S.pos-T.pos)%p,(T.pos-S.pos)%p)
            elif T.loc==1:D=S.rad+d+T.rad
            else:D=S.rad+T.rad
            for site,l,other in [(S,a,b),(T,b,a)]:
                F=self.fake(site.loc,site.rad,site.gate)
                self.add(l-1,[l-1-Z,D+other+1+Z]+[v+1+Z for v in F])
    def size(self,k):return sum(r.length*r.mult for r in self.runs if len(r.entries)==k)
    def rows(self,vals):
        d={self.prefix+k:v for k,v in vals.items()};rows=[]
        for r in self.runs:
            L=r.length.val(d);assert L>=0
            for z in range(L):rows.extend([tuple(sorted(b.val(d)+a*z for b,a in r.entries))]*r.mult)
        return tuple(sorted(rows))
    def actual(self,vals):
        # literal BFS, independent of all symbolic metric formulas.
        from collections import deque
        D={self.prefix+k:v for k,v in vals.items()};v=lambda x:lin(x).val(D)
        h,k,d,a,b=map(v,(self.h,self.k,self.d,self.a,self.b));p,q=2*h+1,2*k+1;m=p+q+d-1
        adj=[[] for _ in range(m)]
        def edge(i,j):adj[i].append(j);adj[j].append(i)
        for i in range(p):edge(i,(i+1)%p)
        for i in range(q):edge(p+i,p+(i+1)%q)
        c=0
        for i in range(1,d):t=p+q+i-1;edge(c,t);c=t
        edge(c,p)
        def path(i,l):
            for _ in range(l):j=len(adj);adj.append([]);edge(i,j);i=j
            return i
        sites=[v(t.pos)+(0 if t.loc==0 else p if t.loc==1 else p+q-1) for t in self.sites]
        if self.s is not None:
            f=path(sites[0],v(self.s));path(f,a);path(f,b)
        else:path(sites[0],a);path(sites[1],b)
        rows=[]
        for r in range(len(adj)):
            if len(adj[r])!=2:continue
            dd=[-1]*len(adj);dd[r]=0;Q=deque([r]);ch=[0]*len(adj)
            while Q:
                i=Q.popleft()
                for j in adj[i]:
                    if dd[j]<0:dd[j]=dd[i]+1;Q.append(j)
            for i in range(len(adj)):
                if i==r:continue
                P=[j for j in adj[i] if dd[j]+1==dd[i]];assert len(P)==1;ch[P[0]]+=1
            rows.append(tuple(sorted(dd[i] for i in range(len(adj)) if i!=r and not ch[i])))
        return tuple(sorted(rows))

NAMES=['AA','TY','TP','TC','D1','D2','D3','G1','G3']
# polynomial endpoints: multiply by 1-X^period, using Laurent polynomials.
def add_run(out,base,slope,length,mult,period):
    if slope<0:base=base+slope*(length-1);slope=-slope
    if slope==0:
        out[base]+=length*mult;out[base+period]-=length*mult
    else:
        assert period%slope==0,(period,slope)
        for j in range(0,period,slope):out[base+j]+=lin(mult);out[base+slope*length+j]-=lin(mult)
def hist(M,k,kind):
    out=defaultdict(L)
    for r in M.runs:
        if len(r.entries)!=k:continue
        L0=r.length;m=r.mult
        if kind=='sum':
            a=sum(x for x,y in r.entries);b=sum(y for x,y in r.entries);add_run(out,a,b,L0,m,6)
        elif kind=='entry':
            for a,b in r.entries:add_run(out,a,b,L0,m,1)
        elif kind=='diff':
            for (a,b),(c,d) in combinations(r.entries,2):
                add_run(out,a-c,b-d,L0,m,2);add_run(out,c-a,d-b,L0,m,2)
    return {e:w for e,w in out.items() if w.terms or w.c}

def equal_hist(a,b,tag,mode='exact'):
    out=defaultdict(L,a)
    for e,w in b.items():out[e]-=w
    terms=[(e,w) for e,w in out.items() if w.terms or w.c]
    # use shared named exponent and coefficient expressions, then test each
    # possible coefficient support point; no quantifiers or bounded values.
    lines=[]
    for i,(e,w) in enumerate(terms):
        lines.append(f'(define-fun {tag}e{i} () Int {e.smt()})')
        lines.append(f'(define-fun {tag}w{i} () Int {w.smt()})')
    for i,(e,w) in enumerate(terms):
        eqs=[]
        for j,(ee,ww) in enumerate(terms):
            if i==j:eqs.append(f'{tag}w{j}')
            elif e.terms==ee.terms and e.c!=ee.c:continue
            else:eqs.append(f'(ite (= {tag}e{i} {tag}e{j}) {tag}w{j} 0)')
        lines.append('(assert (= 0 (+ 0 '+' '.join(eqs)+')))')
    return lines,len(terms)

def smt(X,Y,kinds=('sum',),timeout=10000,model=False):
    lines=['(set-option :timeout %d)'%timeout,'(set-logic QF_LIA)']
    lines+=['(declare-const '+v.smt()+' Int)' for v in list(X.vars.values())+list(Y.vars.values())]
    lines+=['(assert '+c+')' for c in X.cs+Y.cs+[eq(X.n,Y.n),eq(X.size(4),Y.size(4)),eq(X.size(5),Y.size(5))]]
    if X.name==Y.name:lines.append('(assert '+OR(neq(X.vars[k],Y.vars[k]) for k in X.vars)+')')
    counts=[]
    for kind in kinds:
        for k in (4,5):
            l,n=equal_hist(hist(X,k,kind),hist(Y,k,kind),f'{kind}{k}');lines+=l;counts.append((kind,k,n))
    lines.append('(check-sat)')
    if model:lines.append('(get-model)')
    return '\n'.join(lines)+'\n',counts

def regression():
    rng=random.Random(102)
    for name in NAMES:
        M=Model(name,'x');n=0
        for _ in range(100):
            h,k=sorted([rng.randrange(2,9),rng.randrange(2,9)]);d=rng.randrange(2,8);a,b=rng.randrange(1,9),rng.randrange(1,9);u=rng.randrange(1,d);s=rng.randrange(1,6)
            if name=='TC':k=max(k,3);u=rng.randrange(2,k)
            if name in ('TY','G1','G3') or (name=='AA' and h==k):a,b=sorted([a,b])
            vals=dict(h=h,k=k,d=d,a=a,b=b,u=u,s=s)
            r=M.rows(vals);l=M.actual(vals)
            assert r==l,(name,vals,r,l);assert all(len(x) in (4,5) for x in r);n+=1
        print('template',name,'PASS',n,flush=True)

def all_pairs(timeout=60000):
    from itertools import combinations_with_replacement
    # Minimal invariant set found experimentally; each assertion is unbounded.
    sums={0,3,4,5,9,10,13,17,20,24,26,30,31,35,36,37,39,40,42,44}
    entries={0,9,17,24}
    for i,(a,b) in enumerate(combinations_with_replacement(NAMES,2)):
        kinds=('sum','entry') if i in entries else ('sum',) if i in sums else ()
        q,counts=smt(Model(a,'x'),Model(b,'y'),kinds,timeout)
        t=time.monotonic();out=evaluate(q).strip()
        print(i,a,b,','.join(kinds) or 'sizes',out,round(time.monotonic()-t,3),flush=True)
        assert out=='unsat',(i,a,b,out)
    print('PASS all 45 unbounded QF_LIA cases',flush=True)

if __name__=='__main__':
    if len(sys.argv)==1:regression()
    elif sys.argv[1]=='--all':all_pairs(int(sys.argv[2]) if len(sys.argv)>2 else 60000)
    else:
        X,Y=map(lambda z:Model(z[1],z[0]),zip('xy',sys.argv[1:3]));kinds=tuple(sys.argv[3].split(',')) if len(sys.argv)>3 else ('sum',);timeout=int(sys.argv[4]) if len(sys.argv)>4 else 10000
        text,counts=smt(X,Y,kinds,timeout);open('pair.smt2','w').write(text)
        t=time.monotonic();print(X.name,Y.name,kinds,counts,'bytes',len(text),flush=True);print(evaluate(text).strip(),time.monotonic()-t,flush=True)
