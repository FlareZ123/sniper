#!/usr/bin/env python3
"""Exact finite dictionary and grouped packing proof for sparse H5[4].


Integer arithmetic is used for all accepted bounds.
"""
import argparse, itertools, math, random, json, pathlib, time, sys
from functools import lru_cache
from collections import Counter, defaultdict

ROOTS=[([3,34,72,80,96],253),([3,34,65,72,80],253),([3,65,66,68,72,80],239),([3,65,68,72,80],266),([3,65,66,72,80],266),([3,65,72,80],293),([3,66,68,80],293),([3,65,66,68,80],266),([3,65,68,80],293),([3,65,66,80],293),([3,65,66,68,72],266),([3,65,68,72],293),([3,65,66,72],293)]

def decode(v):return bin(v)[3:].translate(str.maketrans('01','ab'))
@lru_cache(None)
def typ(w):return w.count('a'),w.count('b')
@lru_cache(None)
def score(w):
    a,b=typ(w); j=5-a; s=4-b
    return 3**s if not j else sum(math.comb(v+j-1,j-1)*3**(s-v) for v in range(s+1))
@lru_cache(1<<18)
def cmp(u,v):
    if len(u)>len(v):u,v=v,u
    return v[len(u):] if v.startswith(u) else None

def sp_add(C,R,w):
    S=set(R);q=[]
    def push(x):
        if x=='':return False
        if x is not None and x not in S:S.add(x);q.append(x)
        return True
    for v in C:
        if not push(cmp(v,w)):return None
    for r in R:
        if not push(cmp(r,w)):return None
    for r in q:
        if not push(cmp(r,w)):return None
        for v in C:
            if not push(cmp(r,v)):return None
    return S

def sp(C):
    D=[];R=set()
    for w in C:
        R=sp_add(D,R,w)
        if R is None:return None
        D.append(w)
    return R

def full_ud(C):
    S=set();q=[]
    def push(x):
        if x=='':return False
        if x is not None and x not in S:S.add(x);q.append(x)
        return True
    for u,v in itertools.combinations(C,2):
        if not push(cmp(u,v)):return False
    for r in q:
        for w in C:
            if not push(cmp(r,w)):return False
    return True

ALL=[]
for a in range(1,6):
    for b in range(2,5):
        if (a,b)==(1,2):continue
        for inds in itertools.combinations(range(a+b),a):
            w=['b']*(a+b)
            for i in inds:w[i]='a'
            ALL.append(''.join(w))

def pool(base,excluded=()):
    R=sp(base);assert R is not None
    fixed=Counter(map(typ,base));ex=set(excluded)
    return [w for w in ALL if w not in ex and w not in base and (typ(w)[0] not in (2,3) or not fixed[typ(w)]) and sp_add(base,R,w) is not None],R

def adjacency(base,ws,R0):
    Rs=[sp_add(base,R0,w) for w in ws];adj=[0]*len(ws)
    for i,w in enumerate(ws):
        for j in range(i):
            v=ws[j]
            if (typ(w)==typ(v) and typ(w)[0] in (2,3)) or w.strip('b')==v.strip('b') or sp_add(base+[w],Rs[i],v) is None:continue
            adj[i]|=1<<j;adj[j]|=1<<i
    return adj

def greedy_group(order,adj):
    groups=[];masks=[]
    for i in order:
        for k,mask in enumerate(masks):
            if not (mask&adj[i]):groups[k].append(i);masks[k]|=1<<i;break
        else:groups.append([i]);masks.append(1<<i)
    return groups

def partitions(ws,adj,N=250):
    n=len(ws);rng=random.Random(926);out={}
    for i in range(N):
        if i%4==0:order=sorted(range(n),key=lambda j:(adj[j].bit_count()+rng.randrange(20),-score(ws[j]),j))
        elif i%4==1:order=sorted(range(n),key=lambda j:(-score(ws[j]),adj[j].bit_count()+rng.randrange(50),j))
        elif i%4==2:order=sorted(range(n),key=lambda j:(rng.random()*n/2+adj[j].bit_count(),j))
        else:order=sorted(range(n),key=lambda j:(-score(ws[j])+rng.random()*2,adj[j].bit_count(),j))
        gr=greedy_group(order,adj);val=sum(max(score(ws[j]) for j in g) for g in gr)
        key=tuple(sorted(tuple(sorted(g)) for g in gr));out[key]=val
    return sorted(((v,k) for k,v in out.items()))

def tasks(root):
    base=list(map(decode,ROOTS[root][0]));ws,_=pool(base);low=sorted((w for w in ws if typ(w)[0]<=3),key=lambda w:(typ(w),w))
    yield 'none',(),tuple(low)
    for i,w in enumerate(low):yield 'low'+str(i),(w,),tuple(low[:i])


from fractions import Fraction as F
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix

class Relax:
    def __init__(self,ws):
        self.ws=ws;self.n=len(ws);self.sc=np.array([score(w) for w in ws],dtype=np.int64);self.rows=[];self.rhs=[];self.tags=[];self.seen=set()
    def add(self,row,b,tag=''):
        row=np.asarray(row,dtype=np.int64);b=int(b)
        assert b>=0 and np.all(row>=0),(b,tag)
        if int(row.sum())<=b:return False
        key=(row.tobytes(),b)
        if key in self.seen:return False
        self.seen.add(key);self.rows.append(row);self.rhs.append(b);self.tags.append(tag);return True
    def group(self,ids,b=1,tag='clique'):
        if len(ids)<=b:return False
        row=np.zeros(self.n,dtype=np.int64);row[list(ids)]=1;return self.add(row,b,tag)
    def solve(self):
        A=np.array(self.rows);b=np.array(self.rhs);s=np.maximum(A.max(axis=1),b);s=np.maximum(s,1)
        res=linprog(-self.sc.astype(float),A_ub=csr_matrix(A/s[:,None]),b_ub=b/s,bounds=(0,1),method='highs')
        if not res.success:raise RuntimeError(res.message)
        D=10**18;lam=[max(0,int(round(-v*D/u))) for v,u in zip(res.ineqlin.marginals,s)];red=[D*int(v) for v in self.sc];U=sum(l*int(v) for l,v in zip(lam,b))
        for l,row in zip(lam,A):
            if l:
                for j,v in enumerate(row):red[j]-=l*int(v)
        U+=sum(max(0,z) for z in red)
        return res,U,lam,red

def bits(x):
    while x:
        t=x&-x;yield t.bit_length()-1;x^=t

@lru_cache(maxsize=32)
def automaton(words):
    leaves=set(words);pref={''}
    for w in words:pref.update(w[:i] for i in range(1,len(w)+1))
    idx={};nodes=[];at={}
    for w in sorted(pref,key=lambda w:(-len(w),w)):
        sig=(w in leaves,at.get(w+'a',-1),at.get(w+'b',-1))
        if sig not in idx:idx[sig]=len(nodes);nodes.append(sig)
        at[w]=idx[sig]
    root=at[''];init=frozenset({root})
    @lru_cache(None)
    def step(state,c):
        nxt={nodes[w][c] for w in state};nxt.discard(-1)
        if any(nodes[w][0] for w in nxt):nxt.add(root)
        nxt={w for w in nxt if nodes[w][1]>=0 or nodes[w][2]>=0}
        return frozenset(nxt)
    states=[init];idx={init:0};rows=[]
    for st in states:
        row=[]
        for g in range(11):
            dst=step(st,2)
            if dst:
                if dst not in idx:idx[dst]=len(states);states.append(dst)
                row.append((g,idx[dst]))
            st=step(st,1)
            if not st:break
        else:assert not st or not step(st,2)
        rows.append(row)
    return rows

def certify(rows,x,scale=10**8):
    a,b=x.numerator,x.denominator;maxg=max(g for row in rows for g,_ in row);p=[a**g*b**(maxg-g) for g in range(maxg+1)];den=b**maxg
    q=[10**9]*len(rows)
    for _ in range(50):
        u=[sum(p[g]*q[j] for g,j in row) for row in rows];z=max(u);q=[max(1,v*10**9//z) for v in u]
    v=[sum(p[g]*q[j] for g,j in row) for row in rows];y=F(min(qi*den*scale//vi for qi,vi in zip(q,v) if vi),scale)
    assert 0<y<=1 and all(y.numerator*vi<=y.denominator*qi*den for qi,vi in zip(q,v))
    return y

@lru_cache(None)
def info(w):return (*typ(w),len(w)-len(w.lstrip('b')),len(w)-len(w.rstrip('b')))
def full_counts(base,I=15,T=9):
    pos=[info(w) for w in base if 'a' in w]
    D=np.zeros((I+1,T+1),dtype=np.int64);D[0,:]=1
    for i in range(1,I+1):
        for a,b,l,r in pos:
            if i>=a and b<=T:D[i,b:]+=D[i-a,:T+1-b]
        D[i,:]=np.cumsum(D[i,:])
    G=D.copy();G[:,1:]-=D[:,:-1]
    C=np.zeros_like(D)
    for a,b,l,r in pos:
        if a<=I and b-l-r<=T:C[a,b-l-r]+=1
        for aa,bb,ll,rr in pos:
            s=a+aa;t=b-l+bb-rr
            if s<=I and t<=T:C[s:,t:]+=D[:I+1-s,:T+1-t]
    return D,G,C

def rowcounts(base,ws,I=15,T=9):
    old=full_counts(base,I,T);allrows=[[],[],[]]
    for w in ws:
        for j,(A,B) in enumerate(zip(full_counts(base+[w],I,T),old)):
            assert np.all(A>=B);allrows[j].append(A-B)
    caps=[np.array([[math.comb(i+t,i) for t in range(T+1)] for i in range(I+1)],dtype=np.int64),np.array([[math.comb(i+t-1,i-1) if i else int(t==0) for t in range(T+1)] for i in range(I+1)],dtype=np.int64),np.array([[math.comb(i+t-2,i-2) if i>=2 else int(i==1 and t==0) for t in range(T+1)] for i in range(I+1)],dtype=np.int64)]
    for name,A,B,cap in zip('DGC',allrows,old,caps):
        assert np.all(B<=cap);mat=np.array(A);rhs=cap-B
        for i in range(1,I+1):
            for t in range(T+1):
                row=mat[:,i,t];b=rhs[i,t]
                assert np.all(row<=b),(name,i,t,base,ws[np.argmax(row)])
                yield row,b,(name,i,t)

@lru_cache(None)
def intparts(n,low=1):
    if n==0:return ((),)
    return tuple((g,)+tail for g in range(low,n+1) for tail in intparts(n-g,g))
@lru_cache(None)
def profiles(T):
    P=tuple(p for t in range(T+1) for p in intparts(t));return P,{p:i for i,p in enumerate(P)}
@lru_cache(None)
def wordinfo(w):
    l=len(w)-len(w.lstrip('b'));r=len(w)-len(w.rstrip('b'));a=w.count('a');h=tuple(sorted(len(v) for v in w.strip('b').split('a')[1:-1] if v))
    assert sum(h)==w.count('b')-l-r;return a,l,r,h
@lru_cache(None)
def shifts(T,h,g):
    P,ix=profiles(T);u=[];v=[];q=h+((g,) if g else ());s=sum(q)
    for i,p in enumerate(P):
        if sum(p)+s<=T:u.append(i);v.append(ix[tuple(sorted(p+q))])
    return np.array(u,dtype=np.intp),np.array(v,dtype=np.intp)
def gaprows(base,ws,I=12,T=7):
    P,ix=profiles(T);N=len(ws);K=len(P);B=[wordinfo(w) for w in base if 'a' in w];W=[wordinfo(w) for w in ws];R=max(r for _,_,r,_ in B+W)
    D=np.zeros((N+1,I+1,R+1,K),dtype=np.int64)
    for a,l,r,h in B:
        if a<=I and sum(h)<=T:D[:,a,r,ix[h]]+=1
    for k,(a,l,r,h) in enumerate(W,1):
        if a<=I and sum(h)<=T:D[k,a,r,ix[h]]+=1
    C=np.zeros_like(D)
    for i in range(1,I+1):
        for a,l,r,h in B:
            if i<=a:continue
            for g in range(l,T-sum(h)+1):
                u,v=shifts(T,h,g);D[:,i,r,v]+=C[:,i-a,min(R,g-l),u]
        for k,(a,l,r,h) in enumerate(W,1):
            if i<=a:continue
            for g in range(l,T-sum(h)+1):
                u,v=shifts(T,h,g);D[k,i,r,v]+=C[k,i-a,min(R,g-l),u]
        C[:,i,:,:]=np.cumsum(D[:,i,:,:],axis=1)
    C=C[:,:,R,:];A=C[1:]-C[0];assert np.all(A>=0)
    for i in range(1,I+1):
        for j,p in enumerate(P):
            m=len(p);cap=0 if m>i-1 else math.factorial(i-1)//math.factorial(i-1-m)
            for n in Counter(p).values():cap//=math.factorial(n)
            rhs=cap-int(C[0,i,j]);row=A[:,i,j]
            assert rhs>=0 and np.all(row<=rhs),(base,i,p,rhs)
            if int(row.sum())>rhs:yield row,rhs,('gapmultiset',i,p)

def constraints(base,ws,adj,parts):
    R=Relax(ws);n=len(ws);types=list(map(typ,ws));rng=random.Random(926)
    for M,grs in parts[:50]:
        for gr in grs:R.group(gr)
    cores=defaultdict(list);by=defaultdict(list)
    for i,w in enumerate(ws):
        cores[w.strip('b')].append(i)
        if types[i][0] in (2,3):by[types[i]].append(i)
    for gr in list(cores.values())+list(by.values()):R.group(gr)
    for row,rhs,tag in rowcounts(base,ws):R.add(row,rhs,tag)
    for row,rhs,tag in gaprows(base,ws):R.add(row,rhs,tag)
    for Dct in [tuple(sorted(base+ws)),tuple(sorted(w[::-1] for w in base+ws))]:
        rows=automaton(Dct);scale=10**9
        for x in [F(2,3)]+[F(i,100) for i in range(30,93,3)]:
            y=certify(rows,x);budget=1-sum(x**a*y**b for a,b in map(typ,base))
            assert budget>=0
            R.add([int(scale*x**a*y**b) for a,b in types],int(scale*budget),('p',str(x),str(y)))
    fixed=Counter(map(typ,base));ts=sorted(set(types)|set(fixed));comb=math.comb
    for a,t in ts:
        for b,u in ts:
            if b<a or u<t or (a,t)==(b,u):continue
            M=(comb(b-a+u-t,b-a)+1)//2;cap=comb(b+u,b)-M*fixed[a,t]-fixed[b,u]
            R.add([M if it==(a,t) else int(it==(b,u)) for it in types],cap,'translate')
    return R

def separate(R,adj,frac,limit=60):
    n=R.n;V=[i for i in range(n) if frac[i]>1e-8];mask=sum(1<<i for i in V);old=len(R.rows)
    for mode in range(4):
        if mode==0:order=sorted(V,key=lambda v:-frac[v])
        elif mode==1:order=sorted(V,key=lambda v:-frac[v]/max(1,(adj[v]&mask).bit_count()))
        elif mode==2:order=sorted(V,key=lambda v:-frac[v]*(n-(adj[v]&mask).bit_count()))
        else:order=sorted(V,key=lambda v:((adj[v]&mask).bit_count(),-frac[v]))
        for start in [-1]+order[:limit]:
            gr=[];avail=mask
            if start>=0:gr=[start];avail&=~(adj[start]|(1<<start))
            for v in order:
                if (avail>>v)&1:gr.append(v);avail&=~(adj[v]|(1<<v))
            if sum(frac[v] for v in gr)>1.00001:
                assert all(not ((adj[i]>>j)&1) for i,j in itertools.combinations(gr,2));R.group(gr,tag='cut')
    return len(R.rows)-old


D=10**18

import multiprocessing as mp
from pathlib import Path


def combined_row(R,lam,div=10**6):
    """Use arbitrary nonnegative integer multipliers; dropping precision is
    permitted because the combined row is independently necessary."""
    m=[int(v)//div for v in lam];A=[0]*R.n;B=0
    for a,b,l in zip(R.rows,R.rhs,m):
        if l:
            B+=int(b)*l
            for i,z in enumerate(a):A[i]+=int(z)*l
    assert B>=0 and all(a>=0 for a in A)
    return A,B,m


def dp_group(old, options, T, inf):
    """old[s] = minimum cost to achieve score at least s. Each option
    is (positive score or zero, nonnegative cost); one option is chosen."""
    out=np.full(T+1,inf,dtype=np.int64)
    for value,cost in options:
        value=min(value,T);cost=min(cost,inf)
        z=np.empty(T+1,dtype=np.int64)
        z[:value+1]=old[0];z[value+1:]=old[1:T+1-value]
        np.minimum(z+cost,inf,out=z);np.minimum(out,z,out=out)
    return out


def dp_fix(groups,sc,A,B,T,fix=True):
    """Return exact closure or choice eliminations for a single valid row.
    Score threshold T>=1. All groups are disjoint, at most one selection.
    Costs above B can be saturated at B+1 without changing any decision."""
    assert T>0 and B>=0 and all(a>=0 for a in A)
    assert sorted(i for g in groups for i in g)==list(range(len(sc)))
    assert 2*(B+1)<2**63
    inf=B+1;start=np.full(T+1,inf,dtype=np.int64);start[0]=0
    opts=[[(0,0)]+sorted({(sc[i],A[i]) for i in g}) for g in groups]
    F=[start]
    for opt in opts:F.append(dp_group(F[-1],opt,T,inf))
    if int(F[-1][T])>B:return True,set(),set(),[],int(F[-1][T])
    if not fix:return False,set(),set(),[],int(F[-1][T])
    R=[None]*(len(groups)+1);R[-1]=start
    for j in range(len(groups)-1,-1,-1):R[j]=dp_group(R[j+1],opts[j],T,inf)
    fo=set();fi=set();must=[]
    for j,g in enumerate(groups):
        def other(v):
            v=max(0,T-v)
            return int(np.min(F[j][:v+1]+R[j+1][v::-1]))
        good=[i for i in g if A[i]+other(sc[i])<=B]
        fo.update(set(g)-set(good))
        if other(0)>B:
            if not good:return True,set(),set(),[],int(F[-1][T])
            if len(good)==1:fi.add(good[0])
            else:must.append(tuple(good))
    return False,fo,fi,must,int(F[-1][T])


def brute_test():
    rng=random.Random(826)
    for _ in range(1000):
        n=rng.randrange(1,10);g=[]
        for i in range(n):
            if not g or rng.random()<.5:g.append([])
            g[-1].append(i)
        sc=[rng.randrange(1,7) for _ in range(n)];a=[rng.randrange(0,20) for _ in range(n)];B=rng.randrange(0,40);T=rng.randrange(1,20)
        z,fo,fi,must,m=dp_fix(g,sc,a,B,T)
        sat=[{i for i in p if i>=0} for p in itertools.product(*[[-1]+x for x in g]) if sum(sc[i] for i in p if i>=0)>=T and sum(a[i] for i in p if i>=0)<=B]
        assert z==(not sat)
        if sat:
            assert fo==set(range(n))-set.union(*sat)
            assert fi==set.intersection(*sat)
            assert all(all(set(q)&p for p in sat) for q in must)
            assert m==min(sum(a[i] for i in p) for p in sat)
    print('PASS 1000 exhaustive random grouped knapsack comparisons',flush=True)


def knap_cuts(R,adj,parts,lam,T,nparts=8,nrows=8):
    sc=list(map(int,R.sc));A,B,m=combined_row(R,lam)
    combos=[(A,B,'dual',m)]
    # Individual active rows can impose tighter integer effects than the
    # aggregate, and are exact without any numerical certificate.
    for k in sorted(range(len(lam)),key=lambda i:-lam[i]*R.rhs[i]):
        if not lam[k]:continue
        a=list(map(int,R.rows[k]));b=R.rhs[k]
        if max(a)<=1 and b<=1:continue
        combos.append((a,b,('row',k,R.tags[k]),None))
        if len(combos)>=nrows:break
    fo=set();fi=set();must=[];checks=[]
    for a,b,tag,coeff in combos:
        if b>=2**61:continue
        for pi,(M,groups) in enumerate(parts[:nparts]):
            # Partitions are derived from exact incompatibility; assert
            # explicitly for every used group, not only the best partition.
            assert all(not ((adj[i]>>j)&1) for g in groups for i,j in itertools.combinations(g,2))
            closed,out,inc,gr,val=dp_fix(groups,sc,a,b,T)
            checks.append((str(tag),pi,val,b,len(out),len(inc)))
            if closed:return True,set(),set(),[],checks
            fo|=out;fi|=inc;must.extend(gr)
    return False,fo,fi,must,checks


def analyze(root,sel,ex,rounds=10,nparts=8,nrows=8,knap=True):
    ids,L=ROOTS[root];base=list(map(decode,ids))+list(sel);L-=sum(map(score,sel));ws,R0=pool(base,ex)
    if not ws:return {'closed':True,'reason':'empty','L':L,'pool':0},None
    adj=adjacency(base,ws,R0);parts=partitions(ws,adj);R=constraints(base,ws,adj,parts)
    for _ in range(rounds):
        res,U,lam,red=R.solve();delta=U-(L+1)*D
        if delta<0 or not separate(R,adj,res.x):break
    res,U,lam,red=R.solve();delta=U-(L+1)*D
    out={'L':L,'pool':len(ws),'rows':len(R.rows),'U':str(U),'gap':delta/D,'closed':False,'reason':'unresolved','fixed_out':[],'fixed_in':[],'mandatory':[]}
    if delta<0:out.update(closed=True,reason='dual');return out,None
    fo={i for i,r in enumerate(red) if r< -delta};fi={i for i,r in enumerate(red) if r>delta}
    if knap:
        closed,outk,ink,must,checks=knap_cuts(R,adj,parts,lam,L+1,nparts,nrows)
        out['knap_checks']=checks
        if closed:out.update(closed=True,reason='knapsack');return out,None
        out['knap_new_out']=len(outk-fo);out['knap_new_in']=len(ink-fi)
        fo|=outk;fi|=ink
    else:must=[]
    out['fixed_out']=[ws[i] for i in sorted(fo)];out['fixed_in']=[ws[i] for i in sorted(fi)];out['mandatory']=[[ws[i] for i in g] for g in must]
    return out,(ws,adj,parts,R,res,lam,red)


def close(root,sel,ex,maxnodes=100,nparts=8,nrows=8,knap=True,trace=None):
    stats=Counter();seen=set();start=time.monotonic();rootbase=list(map(decode,ROOTS[root][0]));budget=ROOTS[root][1]
    def rec(sel,ex,depth):
        stats['nodes']+=1;stats['depth']=max(stats['depth'],depth)
        if stats['nodes']>maxnodes:return False
        key=(tuple(sorted(sel)),tuple(sorted(ex)))
        if key in seen:return True
        base=rootbase+list(sel);L=budget-sum(map(score,sel))
        if sp(base) is None or any(n>1 for (a,b),n in Counter(map(typ,base)).items() if a in (2,3)):
            stats['collision']+=1;return True
        if L<0:
            assert full_ud(base) and full_ud([w[::-1] for w in base]);print('LITERAL UD WITNESS',root,base,L,flush=True);stats['witness']+=1;return False
        if depth>80:return False
        out,data=analyze(root,sel,ex,nparts=nparts,nrows=nrows,knap=knap)
        if trace is not None:trace.write(json.dumps({'depth':depth,'selected':list(sel),'excluded':sorted(ex),**out},separators=(',',':'))+'\n');trace.flush()
        if out['closed']:stats[out['reason']]+=1;seen.add(key);return True
        fo=out['fixed_out'];fi=out['fixed_in'];stats['knap_new_out']+=out.get('knap_new_out',0);stats['knap_new_in']+=out.get('knap_new_in',0)
        if set(fo)&set(fi):stats['contradiction']+=1;seen.add(key);return True
        if fo or fi:
            stats['fixed_out']+=len(fo);stats['fixed_in']+=len(fi)
            ok=rec(list(sel)+fi,set(ex)|set(fo),depth+1)
            if ok:seen.add(key)
            return ok
        ws,adj,parts,R,res,lam,red=data;delta=int(out['U'])-(L+1)*D;n=len(ws)
        mandatory=[];opts=[]
        for q in out['mandatory']:
            gr=[ws.index(w) for w in q]
            assert all(not ((adj[i]>>j)&1) for i,j in itertools.combinations(gr,2))
            mandatory.append((len(gr),0,gr))
        for row,b,l in zip(R.rows,R.rhs,lam):
            if b!=1 or int(row.max())!=1:continue
            gr=list(map(int,np.flatnonzero(row)));p=sum(res.x[i] for i in gr)
            if len(gr)<2 or any((adj[i]>>j)&1 for i,j in itertools.combinations(gr,2)):continue
            if l>delta:mandatory.append((len(gr),-l,gr));continue
            if p<1e-8:continue
            W=sum(score(ws[i])*res.x[i] for i in gr);conflict=sum((n-adj[i].bit_count())*res.x[i] for i in gr)/max(p,1e-10)
            a=min(typ(ws[i])[0] for i in gr);priority=(6-a)**1.5*W*(1+conflict/max(1,n))/(1+len(gr)*0.45)
            opts.append((priority,gr))
        if mandatory:_,_,gr=min(mandatory);must=True
        elif opts:_,gr=max(opts,key=lambda x:x[0]);must=False
        else:gr=[max(range(n),key=lambda i:(min(res.x[i],1-res.x[i])*score(ws[i]),score(ws[i])))];must=False
        wgr=[ws[i] for i in gr];newex=set(ex)|set(wgr);stats['splits']+=1;stats['mandatory']+=int(must)
        if trace is not None:trace.write(json.dumps({'depth':depth,'selected':list(sel),'excluded':sorted(ex),'split':wgr,'must':must},separators=(',',':'))+'\n');trace.flush()
        # IMPORTANT: if mandatory group is proper subset of original clique,
        # its complement was previously proved impossible by DP. Since all
        # option exclusions are processed first, its remaining members are
        # exactly the valid choices; no omitted branch can be a violator.
        ok=True
        if not must and not rec(sel,newex,depth+1):ok=False
        for i in sorted(gr,key=lambda i:-res.x[i]):
            if not rec(list(sel)+[ws[i]],newex,depth+1):ok=False
            if stats['nodes']>maxnodes:break
        if ok:seen.add(key)
        return ok
    ok=rec(list(sel),set(ex),0);return {'ok':ok,'root':root,'selected0':list(sel),'excluded0':list(ex),'stats':dict(stats),'seconds':round(time.monotonic()-start,3)}


def worker(task):
    root,name,sel,ex,lim,nparts,nrows,knap,dirpath=task
    p=Path(dirpath);p.mkdir(exist_ok=True,parents=True)
    try:
        with open(p/f'r{root}-{name}.jsonl','w') as f:z=close(root,sel,ex,lim,nparts,nrows,knap,f)
    except Exception as e:
        import traceback;traceback.print_exc();z={'ok':False,'root':root,'selected0':list(sel),'excluded0':list(ex),'error':repr(e)}
    z['name']=name;(p/f'r{root}-{name}.result.json').write_text(json.dumps(z));return z


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--roots',default='1,2,3,4,7,10');ap.add_argument('--start',type=int,default=0);ap.add_argument('--stop',type=int,default=1000);ap.add_argument('--nodes',type=int,default=100);ap.add_argument('--parts',type=int,default=8);ap.add_argument('--rows',type=int,default=8);ap.add_argument('--workers',type=int,default=3);ap.add_argument('--dir',default='knaplogs');ap.add_argument('--plain',action='store_true');ap.add_argument('--no-knap',action='store_true');ap.add_argument('--self-test',action='store_true');ap.add_argument('--skip-finished',action='store_true');args=ap.parse_args()
    if args.self_test:brute_test();return
    ts=[]
    for root in map(int,args.roots.split(',')):
        for name,sel,ex in [('whole',(),())] if args.plain else tasks(root):
            if name=='none':i=-1
            elif name=='whole':i=0
            else:i=int(name[3:])
            if not args.start<=i<args.stop:continue
            p=Path(args.dir)/f'r{root}-{name}.result.json'
            if args.skip_finished and p.exists() and json.loads(p.read_text())['ok']:continue
            ts.append((root,name,sel,ex,args.nodes,args.parts,args.rows,not args.no_knap,args.dir))
    ts.sort(key=lambda t:(int(t[1][3:]) if t[1].startswith('low') else -1,t[0]))
    print('TASKS',len(ts),flush=True)
    with mp.Pool(args.workers) as p:
        for z in p.imap_unordered(worker,ts,chunksize=1):print(json.dumps(z),flush=True)
if __name__=='__main__':main()
