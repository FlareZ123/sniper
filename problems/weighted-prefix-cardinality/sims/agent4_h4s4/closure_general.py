#!/usr/bin/env python3
"""Exact degree-four pressure certificates using saturated residual guards.
SciPy only proposes nonnegative integer duals and branch decisions.
Every closure is from an integer dual or exact finite phase propagation.
"""
import argparse,json,math,time,itertools,collections,heapq,random,os
from trace_support import Trace
from conditional_sep import separate as conditional_separate
from fractions import Fraction as Q
from functools import lru_cache
import numpy as np
from scipy.sparse import csr_matrix
from scipy.optimize import linprog
from math import comb
J,S,SPARSE,STRICT=5,2,3,0
D=10**14
PRICE=10**8
HIT=()
DEAD=None

def bits(z):
    while z:
        k=z&-z; yield k.bit_length()-1; z-=k

def dec(n):return bin(n)[3:].translate(str.maketrans('01','ab'))
@lru_cache(None)
def info(w):
    s=w.split('a');return w.count('a'),w.count('b'),len(s[0]),tuple(map(len,s[1:-1])),len(s[-1])

def g(j,s):return 0 if s<0 else 3**s if not j else sum(comb(k+j-1,j-1)*3**(s-k) for k in range(s+1))
def score(w):
    a,b,*_=info(w);return g(J-a,S-b) if a<J else 2**(a-J)*g(0,S-b-a+J)

def reduce_pair(g,r,h,s):
    k=0
    while k<min(len(g),len(h)) and g[k]==h[k]:k+=1
    if k<min(len(g),len(h)):return DEAD
    if len(g)==len(h):return HIT
    if len(g)==k:return (h[k]-r,h[k+1:],s) if h[k]>=r else DEAD
    return (g[k]-s,g[k+1:],r) if g[k]>=s else DEAD

def raw_graph(W):
    data=[info(w)[2:] for w in W];states={HIT:0};adj=[];starts=[];todo=[]
    def ix(t):
        if t not in states:states[t]=len(states);todo.append(t)
        return states[t]
    for i,j in itertools.combinations(range(len(W)),2):
        l,g,r=data[i];k,h,s=data[j]
        if (l-k)%2:continue
        t=reduce_pair(g,r,h,s)
        if t is not DEAD:starts.append((i,j,ix(t)))
    while todo:
        u=todo.pop();d,g,s=u
        for i,(l,h,v) in enumerate(data):
            if d<l or (d-l)%2:continue
            t=reduce_pair(h,v,g,s)
            if t is not DEAD:adj.append((states[u],i,ix(t)))
    return states,starts,adj

def closure(A):
    n=len(A);A=[row|(1<<i) for i,row in enumerate(A)]
    for k in range(n):
        b=1<<k;v=A[k]
        for i in range(n):
            if A[i]&b:A[i]|=v
    return A

def spread(seed,*arrays):
    seen=0
    while seed:
        b=seed&-seed;k=b.bit_length()-1;seed-=b
        if seen&b:continue
        seen|=b
        if k==0:return 1
        for a in arrays:seed|=a[k]&~seen
    return seen

class Phase:
    def __init__(self,F,V):
        self.F=F;self.V=V;K=len(F);N=len(V)
        self.states,starts,adj=raw_graph(F+V);M=len(self.states);self.M=M
        self.Fadj=[0]*M;self.Vadj=[[0]*M for _ in V];self.s0=0;self.s1=[0]*N;self.s2=[[0]*N for _ in V]
        for i,j,t in starts:
            if j<K:self.s0|=1<<t
            elif i<K:self.s1[j-K]|=1<<t
            else:self.s2[i-K][j-K]|=1<<t;self.s2[j-K][i-K]|=1<<t
        for u,i,v in adj:
            if i<K:self.Fadj[u]|=1<<v
            else:self.Vadj[i-K][u]|=1<<v
        self.Fcl=closure(self.Fadj);self.Freach=spread(self.s0,self.Fcl)
        self.Fkill=sum(1<<u for u in range(M) if self.Fcl[u]&1)
        if self.Freach&1:self.valid=[];return
        self.single=[];self.reach=[];self.kill=[];self.valid=[]
        for i in range(N):
            cl=closure([a|b for a,b in zip(self.Fadj,self.Vadj[i])]);self.single.append(cl)
            rr=spread(self.s0|self.s1[i],cl);self.reach.append(rr)
            self.kill.append(sum(1<<u for u in range(M) if cl[u]&1))
            if not rr&1:self.valid.append(i)
    def restrict(self):
        if len(self.valid)==len(self.V):return self
        return Phase(self.F,[self.V[i] for i in self.valid])
    def exact_set(self,chosen):
        A=self.Fadj.copy();seed=self.s0
        for i in chosen:
            A=[a|b for a,b in zip(A,self.Vadj[i])];seed|=self.s1[i]
        for i,j in itertools.combinations(chosen,2):seed|=self.s2[i][j]
        return spread(seed,A)
    def pair_graph(self):
        N=len(self.V);bad=[0]*N;typ=[info(w)[:2] for w in self.V]
        for i,j in itertools.combinations(range(N),2):
            if (typ[i][0]<=SPARSE and typ[i]==typ[j]) or (self.reach[i]&self.kill[j]) or (self.reach[j]&self.kill[i]) or spread(self.reach[i]|self.reach[j]|self.s2[i][j],self.single[i],self.single[j])&1:
                bad[i]|=1<<j;bad[j]|=1<<i
        return bad

    def propagate(self,bounds,bad):
        """Necessary exact propagation under arbitrary fixed reachability bits."""
        N=len(self.V);M=self.M;bounds=bounds.copy()
        selected=[i for i in range(N) if bounds[i]==(1,1)]
        if any(bad[i]>>j&1 for i,j in itertools.combinations(selected,2)):return None,0
        A=self.Fadj.copy();seed=self.s0;zero=1
        for i in selected:
            A=[a|b for a,b in zip(A,self.Vadj[i])];seed|=self.s1[i]
        for i,j in itertools.combinations(selected,2):seed|=self.s2[i][j]
        for u in range(1,M):
            lo,hi=bounds[N+u-1]
            if lo:seed|=1<<u
            if not hi:zero|=1<<u
        C=closure(A);rr=spread(seed,C)
        if rr&zero:return None,0
        dead=sum(1<<u for u in range(M) if C[u]&zero)
        if dead&rr:return None,0
        changed=0
        for u in range(1,M):
            v=1 if rr>>u&1 else 0 if dead>>u&1 else None
            if v is not None and bounds[N+u-1]!=(v,v):bounds[N+u-1]=(v,v);changed+=1
        prohibited=0
        for i in selected:prohibited|=bad[i]
        for i in range(N):
            if bounds[i]!=(0,1):continue
            if prohibited>>i&1 or self.kill[i]&rr or self.reach[i]&dead:
                bounds[i]=(0,0);changed+=1;continue
            si=rr|self.s1[i]
            for j in selected:si|=self.s2[i][j]
            if spread(si,C,self.single[i])&dead:
                bounds[i]=(0,0);changed+=1
        return bounds,changed

def pool(base):
    fixed={info(w)[:2] for w in base if 1<=info(w)[0]<=SPARSE}
    return [w for k in range(3,6+S) for seq in itertools.product('ab',repeat=k) if (w:=''.join(seq)) not in base and 1<=info(w)[0]<=5 and 2<=info(w)[1]<=S and score(w)>0 and info(w)[:2] not in fixed]

def automaton(W):
    root={}
    for w in W:
        t=root
        for a in w:t=t.setdefault(a,{})
        t['!']=True
    table=[];dic={}
    def sig(t):
        key=tuple(sig(t[a]) if a in t else -1 for a in 'ab')+(int('!' in t),)
        if key not in dic:dic[key]=len(table);table.append(key)
        return dic[key]
    start=sig(root)
    @lru_cache(None)
    def move(st,l):
        out=set()
        for v in st:
            u=table[v][l]
            if u<0:continue
            if table[u][2]:out.add(start)
            if table[u][0]>=0 or table[u][1]>=0:out.add(u)
        return tuple(sorted(out))
    states=[(start,)];idx={states[0]:0};edges=[]
    for st in states:
        ed=[];r=st
        for k in range(12):
            v=move(r,1)
            if v:
                if v not in idx:idx[v]=len(states);states.append(v)
                ed.append((k,idx[v]))
            r=move(r,0)
            if not r:break
        else:raise ValueError('unexpected a-run')
        edges.append(ed)
    return edges

def prices(base,V,xs=None):
    if xs is None:xs=[Q(k,1000) for k in range(450,851,20)]+[Q(2,3),Q(2,5),Q(9,10)]
    ed=automaton(base+V);n=len(ed);rr=[];cc=[];kk=[]
    for i,e in enumerate(ed):
        for k,j in e:
            assert 0<=k<=10
            rr.append(i);cc.append(j);kk.append(k)
    kk=np.array(kk)
    for x in xs:
        A=csr_matrix((float(x)**kk,(rr,cc)),shape=(n,n));q=np.ones(n)
        for _ in range(80):
            z=A@q;mx=max(z)
            if mx==0:break
            q=np.maximum(z/mx,1e-10)
        q=[max(1,round(v*10**10)) for v in q];a,b=x.numerator,x.denominator
        v=[sum(a**k*b**(10-k)*q[j] for k,j in e) for e in ed]
        yi=min((PRICE*b**10*q[i]//t for i,t in enumerate(v) if t),default=PRICE)
        yi=min(yi,PRICE);assert yi>0
        assert all(yi*t<=PRICE*b**10*q[i] for i,t in enumerate(v))
        y=Q(yi,PRICE)
        def mass(w):a,b,*_=info(w);return x**a*y**b
        rhs=(PRICE*(1-sum(mass(w) for w in base)))//1
        row=[int(PRICE*mass(w)) for w in V]
        yield row,int(rhs),(a,b,yi,tuple(q))

class Rows:
    def __init__(self,N,M):
        self.N=N;self.M=M;self.K=N+M-1;self.rows=[];self.rhs=[];self.keys=set();self.tags=[];self.certs=[];self.matrix=None
    def add(self,terms,rhs,tag,cert=None):
        d=collections.Counter()
        for i,c in terms:d[int(i)]+=int(c)
        key=tuple(sorted((i,c) for i,c in d.items() if c));rhs=int(rhs)
        if sum(max(0,c) for _,c in key)<=rhs:return False
        key2=key,rhs
        if key2 in self.keys:return False
        self.keys.add(key2);self.rows.append(key);self.rhs.append(rhs);self.tags.append(tag);self.certs.append(cert);self.matrix=None;return True
    def z(self,u):assert u>0;return self.N+u-1
    def unit(self,L,b=1,tag='clique'):return self.add(((i,1) for i in L),b,tag)
    def reach(self,L,u):return self.add([(i,1) for i in L]+([] if u==0 else [(self.z(u),-1)]),0,'group-start')
    def kill(self,L,u):return self.add([(i,1) for i in L]+([(self.z(u),1)] if u else []),1,'group-kill')
    def trans(self,L,u,v):
        if u==v:return False
        return self.add([(i,1) for i in L]+([(self.z(u),1)] if u else [])+([(self.z(v),-1)] if v else []),1,'group-trans')
    def start2(self,i,j,u):return self.add([(i,1),(j,1)]+([(self.z(u),-1)] if u else []),1,'pair-start')
    def build(self):
        if self.matrix is not None:return self.matrix
        ir=[];jc=[];vals=[];sc=[]
        for i,(r,b) in enumerate(zip(self.rows,self.rhs)):
            s=max(1,abs(b),*(abs(c) for _,c in r));sc.append(s)
            for j,c in r:ir.append(i);jc.append(j);vals.append(c/s)
        self.matrix=csr_matrix((vals,(ir,jc)),shape=(len(self.rows),self.K)),np.array(self.rhs,dtype=float)/np.array(sc),sc
        return self.matrix
    def dual(self,c,bounds,local=None):
        A,b,sc=self.build()
        if local is not None and local.rows:
            from scipy.sparse import vstack
            A2,b2,s2=local.build();A=vstack([A,A2],format="csr");b=np.r_[b,b2];sc=sc+s2
        p=linprog(-np.array(c,dtype=float),A_ub=A,b_ub=b,bounds=bounds,method='highs')
        if not p.success:
            # Exact Farkas alternative. Floating LP only proposes multipliers.
            if p.status!=2:raise RuntimeError(p.message)
            from scipy.sparse import hstack,vstack,eye
            m=A.shape[0];K=self.K
            lo=np.array([q[0] for q in bounds]);hi=np.array([q[1] for q in bounds]);AA=hstack([A.T,eye(K),-eye(K)],format='csr')
            eq=vstack([AA,csr_matrix(np.ones((1,m+2*K)))],format='csr');obj=np.r_[b,hi,-lo]
            pp=linprog(obj,A_eq=eq,b_eq=np.r_[np.zeros(K),1.],bounds=(0,None),method='highs')
            if not pp.success:raise RuntimeError(('Farkas proposal failed',pp.message))
            lam=[max(0,round(float(z)*D/s)) for z,s in zip(pp.x[:m],sc)]
            U,red=self.bound([0]*K,lam,bounds,local)
            if U<0:return U,None,lam,True
            raise RuntimeError(('Farkas exact failed',pp.fun,U))
        lam=[max(0,round(-float(z)*D/s)) for z,s in zip(p.ineqlin.marginals,sc)]
        U,red=self.bound(c,lam,bounds,local)
        return U,p.x,lam,False
    def bound(self,c,lam,bounds,local=None):
        red=[D*x for x in c];u=0
        rows=self.rows+(local.rows if local is not None else []);rhs=self.rhs+(local.rhs if local is not None else [])
        assert len(rows)==len(lam),(len(rows),len(lam))
        for r,b,l in zip(rows,rhs,lam):
            if l:
                assert l>=0;u+=b*l
                for i,a in r:red[i]-=l*a
        u+=sum(v*(hi if v>0 else lo) for v,(lo,hi) in zip(red,bounds))
        return u,red

def clique_greedy(mask,bad,order):
    G=[]
    for j in order:
        if mask>>j&1:G.append(j);mask&=bad[j]
    return G

def cliques(P,bad):
    V=P.V;groups=collections.defaultdict(list)
    for i,w in enumerate(V):
        a,b,l,g,r=info(w);groups['slot',l%2,g].append(i)
        if a<=SPARSE:groups['type',a,b].append(i)
    out=[];seen=set()
    for G in groups.values():
        if len(G)>1:
            key=tuple(G);assert all(bad[i]>>j&1 for i,j in itertools.combinations(G,2))
            if key not in seen:out.append(G);seen.add(key)
    return out

def add_base_rows(P,R,bad,G):
    N=len(P.V);M=P.M
    for i in range(N):
        for j in bits(bad[i]&~((1<<(i+1))-1)):R.unit([i,j],tag='pair-conflict')
    for group in G:R.unit(group,tag='slot/type')
    for u in range(1,M):
        if P.Freach>>u&1:R.add([(R.z(u),-1)],-1,'base-start')
        if P.Fkill>>u&1:R.add([(R.z(u),1)],0,'base-kill')
        for v in bits(P.Fcl[u]&~(1<<u)):
            if v:R.add([(R.z(u),1),(R.z(v),-1)],0,'base-trans')
    # All raw start/transition constraints, sufficient for exact binary phase model.
    for i in range(N):
        for u in bits(P.s1[i]):R.reach([i],u)
        for j in range(i+1,N):
            if bad[i]>>j&1:continue
            for u in bits(P.s2[i][j]):R.start2(i,j,u)
        for u in range(1,M):
            for v in bits(P.Vadj[i][u]):R.trans([i],u,v)
    for u in range(1,M):
        if not P.Freach>>u&1:
            for i in range(N):
                if P.reach[i]>>u&1:R.reach([i],u)
        if not P.Fkill>>u&1:
            for i in range(N):
                if P.kill[i]>>u&1:R.kill([i],u)
    for group in G:
        for u in range(1,M):
            L=[i for i in group if P.reach[i]>>u&1]
            if len(L)>1:R.reach(L,u)
            L=[i for i in group if P.kill[i]>>u&1]
            if len(L)>1:R.kill(L,u)

def sep(P,R,bad,G,x,maxrows=4000):
    N=len(P.V);M=P.M;xv=x[:N];z=np.r_[0.,x[N:]];eps=1e-7
    order=sorted([i for i in range(N) if xv[i]>eps],key=lambda i:(-xv[i],-bad[i].bit_count(),i))
    active=sum(1<<i for i in order);added=0;known={tuple(sorted(H)) for H in G}
    for i in order:
        H=[i]+clique_greedy(bad[i]&active,bad,order)
        if sum(xv[j] for j in H)>1+eps:added+=R.unit(H,tag='fractional-clique')
        key=tuple(sorted(H))
        if len(H)>1 and key not in known:G.append(list(key));known.add(key)
    # Aggregate interchangeable choices whose saturated paths need not coincide.
    for u in range(1,M):
        reachmask=sum(1<<i for i in order if P.reach[i]>>u&1);killmask=sum(1<<i for i in order if P.kill[i]>>u&1)
        for mask,limit,fun in [(reachmask,z[u],R.reach),(killmask,1-z[u],R.kill)]:
            if sum(xv[i] for i in bits(mask))<=limit+eps:continue
            for i in bits(mask):
                H=[i]+clique_greedy(mask&bad[i],bad,order)
                if sum(xv[j] for j in H)>limit+eps:added+=fun(H,u)
    cand=[]
    for H in G:
        H=[i for i in H if xv[i]>eps]
        if not H:continue
        total=sum(xv[i] for i in H)
        for u in range(1,M):
            if z[u]<eps:continue
            mask=0
            for i in H:mask|=P.single[i][u]
            for v in bits(mask&~(1<<u)):
                limit=1+z[v]-z[u]
                if limit>=total-eps:continue
                A=[i for i in H if P.single[i][u]>>v&1];viol=sum(xv[i] for i in A)-limit
                if viol>eps:cand.append((viol,A,u,v))
    for _,H,u,v in sorted(cand,key=lambda q:-q[0])[:maxrows]:added+=R.trans(H,u,v)
    for ii,i in enumerate(order):
        for j in order[ii+1:]:
            p=xv[i]+xv[j]-1
            if p<=eps:break
            if bad[i]>>j&1:continue
            rr=spread(P.reach[i]|P.reach[j]|P.s2[i][j],P.single[i],P.single[j]);assert not rr&1
            for u in bits(rr):
                if z[u]+eps<p:added+=R.start2(i,j,u)
    return added

def solve(root,ids,B,orient,seconds=60,maxnodes=300,cutrounds=10,detail=False,tracepath=None):
    tick=time.monotonic();base=[dec(i) for i in ids];assert B==g(J,S)-STRICT-sum(map(score,base));F=[w for w in base if 'a' in w]
    if orient=='column':base=[w[::-1] for w in base];F=[w[::-1] for w in F]
    P=Phase(F,pool(base))
    if P.Freach&1:return dict(root=root,orientation=orient,status='PHASE_CONFLICT')
    P=P.restrict();assert len(P.valid)==len(P.V);V=P.V;N=len(V);M=P.M;target=B+1
    stat=collections.Counter();R=Rows(N,M);bad=P.pair_graph();G=cliques(P,bad)
    add_base_rows(P,R,bad,G)
    for row,rhs,cert in prices(base,V):R.add(enumerate(row),rhs,'finite-pressure',cert)
    c=list(map(score,V))+[0]*(M-1);bounds=[(0,1)]*R.K
    if detail:print('SETUP',root,orient,'N',N,'M',M,'rows',len(R.rows),'elapsed',round(time.monotonic()-tick,2),flush=True)
    best=None;stack=[(bounds,0)];closed=True;trace=Trace(root,ids,B,orient,P) if tracepath else None
    while stack:
        if time.monotonic()-tick>seconds or stat['nodes']>=maxnodes:closed=False;break
        bounds,depth=stack.pop();stat['nodes']+=1
        before=bounds;bounds,nprop=P.propagate(bounds,bad);stat['prop']+=nprop
        if bounds is None:
            if trace:trace.add([],'conflict')
            stat['prop_conflict']+=1;stat['leaves']+=1;continue
        prop=trace.prop(before,bounds) if trace else None
        local=None
        # Recompute pressure in the strictly smaller, node-local admissible dictionary.
        if depth:
            free=[i for i in range(N) if bounds[i]==(0,1)];sel=[i for i in range(N) if bounds[i]==(1,1)]
            if not free:
                if sum(c[i] for i in sel)<target:
                    if trace:trace.add(prop,'empty')
                    stat['empty']+=1;stat['leaves']+=1;continue
                if not P.exact_set(sel)&1:return dict(root=root,orientation=orient,status='WITNESS',words=base+[V[i] for i in sel])
                if trace:trace.add(prop,'empty-hit')
                stat['leaves']+=1;continue
            local=Rows(N,M)
            for row,rhs,cert in prices(base+[V[i] for i in sel],[V[i] for i in free],xs=[Q(11,20),Q(3,5),Q(13,20),Q(2,3),Q(7,10),Q(3,4),Q(4,5)]):
                local.add(zip(free,row),rhs,'conditional-pressure',cert)
            stat['reprices']+=1
        for it in range(cutrounds if depth==0 else 3):
            U,x,lam,farkas=R.dual(c,bounds,local);stat['LP']+=1
            if best is None:best=U
            if detail and depth==0:print('LP',root,orient,it,'upper',U/D,'target',target,'rows',len(R.rows),'time',round(time.monotonic()-tick,2),flush=True)
            if farkas or U<D*target:break
            oldlen=len(R.rows);nc=sep(P,R,bad,G,x);stat['cuts']+=nc
            if nc:lam=lam[:oldlen]+[0]*nc+lam[oldlen:]
            lc=conditional_separate(P,local,bad,bounds,x,c) if depth else 0
            if lc:lam=lam+[0]*lc;stat['conditional_cuts']+=lc
            if not nc and not lc:break
            if time.monotonic()-tick>seconds:break
        assert len(lam)==len(R.rows)+(len(local.rows) if local is not None else 0)
        if farkas or U<D*target:
            U0,_=R.bound([0]*R.K if farkas else c,lam,bounds,local);assert U0==U
            assert U<0 if farkas else U<D*target
            if trace:trace.add(prop,'farkas' if farkas else 'dual',trace.proof(R,local,lam))
            stat['leaves']+=1;stat['farkas']+=int(farkas);continue
        if time.monotonic()-tick>seconds:closed=False;break
        red=R.bound(c,lam,bounds,local)[1];slack=U-D*target;fixes=[]
        for i,(lo,hi) in enumerate(bounds):
            if lo==hi:continue
            if red[i]>slack:fixes.append((i,1))
            elif -red[i]>slack:fixes.append((i,0))
        if fixes:
            nb=bounds.copy()
            for i,v in fixes:nb[i]=(v,v)
            if trace:trace.add(prop,'fix',trace.proof(R,local,lam),fixes)
            stat['fix']+=len(fixes);stack.append((nb,depth+1));continue
        choices=[]
        for u in range(1,M):
            k=R.z(u)
            if bounds[k][0]==bounds[k][1]:continue
            p=x[k]
            if p<1e-6 or p>1-1e-6:continue
            l=sum(x[i]*score(V[i]) for i in range(N) if P.reach[i]>>u&1);r=sum(x[i]*score(V[i]) for i in range(N) if P.kill[i]>>u&1)
            merit=(min(l,r)+0.05*max(l,r))*min(p,1-p)
            if merit>0:choices.append((merit,k))
        for i in range(N):
            if bounds[i][0]==bounds[i][1] or x[i]<1e-6 or x[i]>1-1e-6:continue
            merit=0.1*min(x[i],1-x[i])*(score(V[i])+sum(x[j]*score(V[j]) for j in bits(bad[i])))
            choices.append((merit,i))
        if not choices:
            sel=[i for i in range(N) if x[i]>.5];rr=P.exact_set(sel)
            if not rr&1 and sum(c[i] for i in sel)>=target:return dict(root=root,orientation=orient,status='WITNESS',words=base+[V[i] for i in sel],score=sum(c[i] for i in sel),stats=dict(stat))
            closed=False;stat['integral_unresolved']+=1;break
        _,i=max(choices);stat['state_branch' if i>=N else 'word_branch']+=1
        if trace:trace.add(prop,'branch',i)
        for v in [0,1]:
            nb=bounds.copy();nb[i]=(v,v);stack.append((nb,depth+1))
    if closed and trace:trace.write(tracepath)
    if not closed and trace and tracepath:
        trace.write(tracepath+'.partial')
        with open(tracepath+'.frontier.json','w') as f:json.dump(stack,f)
    return dict(root=root,orientation=orient,status='EXACT_CLOSED' if closed else 'CAP',pool=N,states=M,rows=len(R.rows),budget=B,initial_bound=None if best is None else best/D,stats=dict(stat),seconds=round(time.monotonic()-tick,2),frontier=len(stack))

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--roots',default='roots_s4.json');ap.add_argument('--root',type=int,required=True);ap.add_argument('--orientation',choices=['row','column'],default='row');ap.add_argument('--seconds',type=int,default=90);ap.add_argument('--nodes',type=int,default=500);ap.add_argument('--detail',action='store_true');ap.add_argument('--trace',default=None);a=ap.parse_args()
    roots=json.load(open(a.roots))['roots'];ids,B,_=roots[a.root];r=solve(a.root,ids,B,a.orientation,a.seconds,a.nodes,detail=a.detail,tracepath=a.trace or (f'traces/{a.root}-{a.orientation}.json.gz' if os.path.isdir('traces') else None));print(json.dumps(r),flush=True)
if __name__=='__main__':main()
