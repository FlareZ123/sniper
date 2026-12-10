#!/usr/bin/env python3
"""Standalone exact checker for saturated residual branch certificates.
Uses only the Python standard library. No optimizer, no solver imports.
The prior root enumeration and the row/column dichotomy are external premises.
"""
import argparse,collections,functools,gzip,hashlib,itertools,json,math,sys
from fractions import Fraction
D=10**14;PRICE=10**8
ROOT_HASH='173970e304f68730e60caf647abcdaab9217e8747ae794ad42683fda9e132e09'

def check(p,msg='certificate failure'):
    if not p:raise ValueError(msg)

def dec(i):return ''.join('a' if c=='0' else 'b' for c in bin(i)[3:])
@functools.lru_cache(None)
def data(w):
    p=w.split('a');return (len(p)-1,w.count('b'),len(p[0]),tuple(len(q) for q in p[1:-1]),len(p[-1]))
def g(j,s):
    if s<0:return 0
    if not j:return 3**s
    return sum(math.comb(j+k-1,k)*3**(s-k) for k in range(s+1))
def score(w):
    a,b,*_=data(w)
    return g(4-a,4-b) if a<4 else 2**(a-4)*g(0,8-a-b)
def sparse(W):
    L=[data(w)[:2] for w in W if 1<=data(w)[0]<=2]
    return len(L)==len(set(L))

def residual(g,r,h,s):
    # Compare exact internal b gaps from the aligned first a.
    if g==h:return ()
    if len(g)<len(h) and h[:len(g)]==g and h[len(g)]>=r:return (h[len(g)]-r,h[len(g)+1:],s)
    if len(h)<len(g) and g[:len(h)]==h and g[len(h)]>=s:return (g[len(h)]-s,g[len(h)+1:],r)
    return None

def start(w,v):
    _,_,l,g,r=data(w);_,_,k,h,s=data(v)
    return residual(g,r,h,s) if l%2==k%2 else None

def step(u,w):
    d,g,s=u;_,_,l,h,r=data(w)
    return residual(g,s,h,r) if d>=l and (d-l)%2==0 else None

def literal_hit(W):
    """Independent unguarded reachability on only the actual selected words."""
    todo=[u for w,v in itertools.combinations(W,2) if (u:=start(w,v)) is not None];seen=set()
    while todo:
        u=todo.pop()
        if u==():return True
        if u in seen:continue
        seen.add(u)
        for w in W:
            v=step(u,w)
            if v is not None and v not in seen:todo.append(v)
    return False

def fullpool(base):
    fixed={data(w)[:2] for w in base if 1<=data(w)[0]<=2}
    # Direct position enumeration, rather than the search's product loop.
    out=set()
    for a in range(1,6):
        for b in range(2,5):
            if (a,b) in fixed:continue
            for I in itertools.combinations(range(a+b),a):
                I=set(I);w=''.join('a' if j in I else 'b' for j in range(a+b))
                if w not in base and score(w)>0:out.add(w)
    return out

def indices(mask):
    while mask:
        bit=mask&-mask;yield bit.bit_length()-1;mask^=bit

class Graph:
    def __init__(self,F,V,states):
        self.F=F;self.V=V;self.N=len(V);self.M=len(states);self.K=self.N+self.M-1
        self.states=states;idx={s:i for i,s in enumerate(states)};check(len(idx)==len(states) and states[0]==(),'state index')
        W=F+V;K=len(F);N=len(V);M=len(states)
        self.base_edges=[0]*M;self.word_edges=[[0]*M for _ in V];self.s0=0;self.s1=[0]*N;self.s2=[[0]*N for _ in V]
        reached={()};todo=[]
        def add(s):
            check(s in idx,'missing state')
            if s not in reached:reached.add(s);todo.append(s)
            return 1<<idx[s]
        for i,j in itertools.combinations(range(len(W)),2):
            t=start(W[i],W[j])
            if t is None:continue
            b=add(t)
            if j<K:self.s0|=b
            elif i<K:self.s1[j-K]|=b
            else:self.s2[i-K][j-K]|=b;self.s2[j-K][i-K]|=b
        while todo:
            u=todo.pop();p=idx[u]
            for i,w in enumerate(W):
                t=step(u,w)
                if t is None:continue
                b=add(t)
                if i<K:self.base_edges[p]|=b
                else:self.word_edges[i-K][p]|=b
        check(reached==set(states),'extraneous state')
        self.fr=self.reach(())
    def closure(self,edges,seed):
        seen=0
        while seed:
            b=seed&-seed;seed^=b
            if seen&b:continue
            seen|=b;seed|=edges[b.bit_length()-1]&~seen
        return seen
    @functools.lru_cache(maxsize=6000)
    def edges(self,sel):
        A=self.base_edges.copy()
        for i in sel:
            for k,b in enumerate(self.word_edges[i]):A[k]|=b
        return tuple(A)
    @functools.lru_cache(maxsize=30000)
    def starts(self,sel):
        seed=self.s0
        for i in sel:seed|=self.s1[i]
        for i,j in itertools.combinations(sel,2):seed|=self.s2[i][j]
        return seed
    def reach(self,sel,extra=0):return self.closure(self.edges(sel),self.starts(sel)|extra)
    @functools.lru_cache(maxsize=60000)
    def one(self,i,u):return self.closure(self.edges((i,)),1<<u)
    @functools.lru_cache(maxsize=6000)
    def r1(self,i):return self.reach((i,))
    @functools.lru_cache(maxsize=60000)
    def r2(self,i,j):return self.reach(tuple(sorted((i,j))))
    def bad(self,i,j):
        a,b,*_=data(self.V[i]);return (a<=2 and (a,b)==data(self.V[j])[:2]) or bool(self.r2(i,j)&1)
    def clique(self,I):return all(self.bad(i,j) for i,j in itertools.combinations(I,2))
    def ctx(self,B):
        sel=tuple(i for i in range(self.N) if B[i]==1)
        one=sum(1<<u for u in range(1,self.M) if B[self.N+u-1]==1)
        zero=1+sum(1<<u for u in range(1,self.M) if B[self.N+u-1]==0)
        return sel,one,zero
    def conflict(self,B):
        sel,one,zero=self.ctx(B)
        return not sparse(self.F+[self.V[i] for i in sel]) or bool(self.reach(sel,one)&zero)
    def extension(self,sel,extra,one=0):
        # Independently traverse the union of enabled edge lists, without
        # rebuilding a large cached union for each candidate exclusion.
        A=self.edges(sel);seed=self.starts(sel)|one
        for i in extra:
            seed|=self.s1[i]
            for j in sel:seed|=self.s2[i][j]
        for i,j in itertools.combinations(extra,2):seed|=self.s2[i][j]
        E=[self.word_edges[i] for i in extra];seen=0
        while seed:
            b=seed&-seed;seed^=b
            if seen&b:continue
            seen|=b;u=b.bit_length()-1
            seed|=A[u]&~seen
            for a in E:seed|=a[u]&~seen
        return seen
    def conditional_clique(self,I,B):
        sel,one,zero=self.ctx(B)
        check(all(B[i] is None for i in I),'conditional clique fixed word')
        for i,j in itertools.combinations(I,2):
            if sparse(self.F+[self.V[k] for k in (*sel,i,j)]) and not self.extension(sel,(i,j),one)&zero:return False
        return True
    def propagate(self,B,prop):
        check(not self.conflict(B),'non-conflict event on contradictory branch')
        sel,one,zero=self.ctx(B);rr=self.reach(sel,one);A=self.edges(sel);C=B.copy();seen=set()
        # Verify state fixes independently from word exclusions.
        for i,v in prop:
            check(0<=i<self.K and v in (0,1) and B[i] is None and i not in seen,'propagation index');seen.add(i)
            if i>=self.N:
                u=i-self.N+1
                check(bool(rr>>u&1) if v else bool(self.closure(A,1<<u)&zero),'unjustified state fix');C[i]=v
        sel,one,zero=self.ctx(C)
        occupied={data(w)[:2] for w in self.F+[self.V[j] for j in sel] if 1<=data(w)[0]<=2}
        for i,v in prop:
            if i>=self.N:continue
            check(v==0,'unexpected semantic inclusion')
            check(data(self.V[i])[:2] in occupied or bool(self.extension(sel,(i,),one)&zero),'unjustified word exclusion');C[i]=0
        return C

@functools.lru_cache(maxsize=64)
def dfa(W):
    """Determinize via suffix languages, independently of the proposal trie."""
    root=frozenset(W);initial=frozenset([root]);S=[initial];idx={initial:0};E=[]
    @functools.lru_cache(None)
    def move(st,c):
        out=set()
        for lang in st:
            rest=frozenset(w[1:] for w in lang if w.startswith(c))
            if '' in rest:out.add(root)
            if any(rest):out.add(rest)
        return frozenset(out)
    for st in S:
        e=[];r=st
        for k in range(12):
            v=move(r,'b')
            if v:
                check(k<=10,'long a-run')
                if v not in idx:idx[v]=len(S);S.append(v)
                e.append((k,idx[v]))
            r=move(r,'a')
            if not r:break
        else:raise ValueError('long a-run')
        E.append(tuple(e))
    return tuple(E)

def integer(x):return type(x) is int

def pressure(row,rhs,cert,fixed,V,free):
    check(len(cert)==4,'pressure format');a,b,yi,q=cert
    check(all(integer(n) for n in (a,b,yi)) and a>0 and b>0 and 0<yi<=PRICE,'pressure rational')
    check(all(integer(t) and t>0 for t in q),'potential positivity')
    E=dfa(tuple(fixed+[V[i] for i in free]));check(len(E)==len(q),'potential length')
    for i,e in enumerate(E):
        check(yi*sum(a**k*b**(10-k)*q[j] for k,j in e)<=PRICE*b**10*q[i],'potential inequality')
    # Clear the common denominator exactly. Degree bounds 5 and 4
    # are part of the checked root and candidate shape.
    den=b**5*PRICE**4
    mass={(j,k):a**j*b**(5-j)*yi**k*PRICE**(4-k) for j in range(6) for k in range(5)}
    exp={i:PRICE*mass[data(V[i])[:2]]//den for i in free};exp={i:c for i,c in exp.items() if c}
    check(row==exp and rhs==PRICE*(den-sum(mass[data(w)[:2]] for w in fixed))//den,'pressure row')

class Checker:
    def __init__(self,T,roots):
        self.T=T;root=T['root'];orient=T['orientation'];ids,B,_=roots[root]
        check(T['ids']==ids and T['budget']==B and orient in ('row','column'),'root mismatch')
        base=[dec(i) for i in ids];check(B==g(4,4)-1-sum(map(score,base)) and 'bb' in base and len(base)==len(set(base)) and sparse(base),'base mismatch')
        check(all((w=='bb' or (1<=w.count('a')<=5 and w.count('b')==1)) for w in base),'base shape')
        if orient=='column':base=[w[::-1] for w in base]
        self.base=base;F=[w for w in base if 'a' in w];V=T['words']
        check(not literal_hit(F),'base already nonfunctional')
        expected={w for w in fullpool(base) if not literal_hit(F+[w])}
        check(len(V)==len(set(V)) and set(V)==expected,'candidate coverage')
        states=[() if not s else (s[0],tuple(s[1]),s[2]) for s in T['states']]
        self.G=Graph(F,V,states);self.V=V;self.N=len(V);self.K=self.G.K;self.target=B+1
        self.c=list(map(score,V))+[0]*(self.G.M-1);self.checked=set();self.counts=collections.Counter()
        self.rows=T['rows']
    def row(self,k,B):
        check(integer(k) and 0<=k<len(self.rows),'row index');terms,rhs,tag,cert=self.rows[k]
        row=dict(terms);check(len(row)==len(terms) and integer(rhs) and all(integer(i) and integer(c) and 0<=i<self.K and c for i,c in terms),'row syntax')
        local=tag=='conditional-pressure'
        context=tuple(B[:self.N]) if local else tuple(B) if tag.startswith('conditional-') else None
        key=k,context
        if key in self.checked:return terms,rhs
        N=self.N;G=self.G;I=sorted(i for i in row if i<N);Z={i-N+1:c for i,c in row.items() if i>=N}
        if tag in ('finite-pressure','conditional-pressure'):
            if local:
                sel=[i for i in range(N) if B[i]==1];free=[i for i in range(N) if B[i] is None]
            else:sel=[];free=list(range(N))
            pressure(row,rhs,cert,self.base+[self.V[i] for i in sel],self.V,free)
        else:
            check(cert is None and all(row[i]==1 for i in I),'non-pressure coefficient')
            if tag in ('pair-conflict','slot/type','fractional-clique','clique'):
                check(rhs==1 and not Z and G.clique(I),'incompatible clique')
            elif tag=='conditional-clique':
                check(rhs==1 and not Z and G.conditional_clique(I,B),'conditional incompatible clique')
            elif tag=='conditional-start':
                check(rhs==0 and len(Z)==1 and G.conditional_clique(I,B),'conditional start form');u,c=next(iter(Z.items()));sel,one,zero=G.ctx(B)
                check(c==-1 and all(G.extension(sel,(i,),one)>>u&1 for i in I),'conditional start')
            elif tag=='base-start':
                check(not I and rhs==-1 and len(Z)==1,'base start form');u,c=next(iter(Z.items()));check(c==-1 and G.fr>>u&1,'base start')
            elif tag=='base-kill':
                check(not I and rhs==0 and len(Z)==1,'base kill form');u,c=next(iter(Z.items()));check(c==1 and G.closure(G.edges(()),1<<u)&1,'base kill')
            elif tag=='base-trans':
                check(not I and rhs==0 and sorted(Z.values())==[-1,1],'base transition form');u=next(i for i,c in Z.items() if c==1);v=next(i for i,c in Z.items() if c==-1);check(G.closure(G.edges(()),1<<u)>>v&1,'base transition')
            elif tag=='group-start':
                check(rhs==0 and len(Z)==1 and G.clique(I),'group start form');u,c=next(iter(Z.items()));check(c==-1 and all(G.r1(i)>>u&1 for i in I),'group start')
            elif tag=='group-kill':
                check(rhs==1 and len(Z)==1 and G.clique(I),'group kill form');u,c=next(iter(Z.items()));check(c==1 and all(G.one(i,u)&1 for i in I),'group kill')
            elif tag=='group-trans':
                check(rhs==1 and sorted(Z.values()) in ([1],[-1,1]) and G.clique(I),'group transition form');u=next(i for i,c in Z.items() if c==1);v=next((i for i,c in Z.items() if c==-1),0);check(all(G.one(i,u)>>v&1 for i in I),'group transition')
            elif tag=='pair-start':
                check(rhs==1 and len(I)==2 and len(Z)<=1,'pair start form');u,c=next(iter(Z.items()),(0,-1));check(c==-1 and G.r2(*I)>>u&1,'pair start')
            else:raise ValueError('unknown row tag '+tag)
        self.checked.add(key);self.counts[tag]+=1
        return terms,rhs
    def bound(self,proof,B,farkas=False):
        c=[0]*self.K if farkas else [D*v for v in self.c];u=0
        for k,l in proof:
            check(integer(l) and l>0,'negative/noninteger multiplier');row,b=self.row(k,B);u+=l*b
            for i,a in row:c[i]-=l*a
        u+=sum(max(0,v) if B[i] is None else B[i]*v for i,v in enumerate(c))
        return u,c
    def verify(self):
        stack=[[None]*self.K];G=self.G;leaves=0
        for n,event in enumerate(self.T['events']):
            check(bool(stack),'extraneous event');B=stack.pop();prop,tag,*args=event;self.counts['event-'+tag]+=1
            try:
                if tag=='conflict':check(not prop and G.conflict(B),'unjustified conflict');leaves+=1;continue
                B=G.propagate(B,prop)
                if tag=='empty':check(all(v is not None for v in B[:self.N]) and sum(self.c[i] for i in range(self.N) if B[i]==1)<self.target,'empty leaf');leaves+=1
                elif tag=='empty-hit':check(all(v is not None for v in B[:self.N]) and G.conflict(B),'empty hit');leaves+=1
                elif tag in ('dual','farkas'):
                    u,c=self.bound(args[0],B,tag=='farkas');check(u<(0 if tag=='farkas' else D*self.target),'dual bound');leaves+=1
                elif tag=='fix':
                    u,c=self.bound(args[0],B);s=u-D*self.target;check(s>=0 and bool(args[1]),'fix slack');C=B.copy()
                    for i,v in args[1]:
                        check(0<=i<self.K and v in (0,1) and C[i] is None,'fix index');check((c[i] if v else -c[i])>s,'unjustified reduced-cost fix');C[i]=v
                    stack.append(C)
                elif tag=='branch':
                    i=args[0];check(0<=i<self.K and B[i] is None,'branch index')
                    for v in (0,1):C=B.copy();C[i]=v;stack.append(C)
                else:raise ValueError('unknown event '+tag)
            except Exception as e:raise ValueError(f'event {n} ({tag}): {e}') from e
        check(not stack,'incomplete tree')
        return dict(root=self.T['root'],orientation=self.T['orientation'],events=len(self.T['events']),leaves=leaves,unique_rows=len(self.checked),counts=dict(self.counts))

def main():
    p=argparse.ArgumentParser();p.add_argument('traces',nargs='+');p.add_argument('--roots',default='roots_s4.json');a=p.parse_args()
    raw=open(a.roots,'rb').read();roots=json.loads(raw)['roots'];check(len(roots)==396,'root count');idx=json.dumps([[ids,B] for ids,B,_ in roots],separators=(',',':')).encode();check(hashlib.sha256(idx).hexdigest()=='685eb3aecd50e4913556938b461218840898e99d4823d82c293b94bc3522c197','root index hash')
    for f in a.traces:
        with gzip.open(f,'rt') as h:T=json.load(h)
        res=Checker(T,roots).verify();
        for fun in (Graph.edges,Graph.starts,Graph.one,Graph.r1,Graph.r2,dfa):fun.cache_clear()
        res['status']='CHECKED';res['content_sha256']=hashlib.sha256(gzip.decompress(open(f,'rb').read())).hexdigest();print(json.dumps(res),flush=True)
if __name__=='__main__':main()
