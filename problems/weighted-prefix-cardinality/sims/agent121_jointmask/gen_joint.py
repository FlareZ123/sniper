#!/usr/bin/env python3
"""General marker cyclic-phase and joint pure-a mask finite tail census."""
from h54_joint import *
from masks import words
from phases import phase_pairs,phase_members,phase_compat
from histpad_gen import rows_for,scalar
from cliques import compatible,max_cliques
from refine import bits,greed_cliques,add_cliques
from pressure import pressure_rows
from branch import bound2
import random

@lru_cache(None)
def pool(S):return tuple(w for a in range(1,6)for b in range(2,S+1)for w in words(a,b))
@lru_cache(None)
def type_of(w):return w.count('a'),w.count('b')
def weight(w,S):
    a,b=type_of(w);return g(5-a,S-b)

def add3(C,R,w,am,bm,m):
    seen=set(R);q=[]
    def push(u,v):
        if u.startswith(v):r=u[len(v):]
        elif v.startswith(u):r=v[len(u):]
        else:return True
        if not r:return False
        if 'b' not in r and not(am>>len(r)&1):return False
        if 'a' not in r and bm is not None:
            h=len(r)%m if m else len(r)
            if not bm>>h&1:return False
        if r not in seen:seen.add(r);q.append(r)
        return True
    if any(not push(v,w)for v in C)or any(not push(r,w)for r in R):return None
    D=C+[w]
    for r in q:
        if any(not push(r,v)for v in D):return None
    return frozenset(seen)
def sp3(C,am,bm,m,S):
    D=[];r=frozenset(['a'*i for i in range(1,6)if am>>i&1]+(['b'*i for i in range(1,m if m else S+1)if bm>>i&1]if bm is not None else []))
    for w in C:
        r=add3(D,r,w,am,bm,m)
        if r is None:return None
        D.append(w)
    return r

@lru_cache(None)
def linear_members(d,f,r):
    P=list(__import__('itertools').product(range(d+1),repeat=2))
    G=[sum(1<<j for j,q in enumerate(P)if j!=i and not compatible(p,q,f,r))for i,p in enumerate(P)]
    C=max_cliques(G)
    return tuple(tuple(i for i,c in enumerate(C)if c>>p&1)for p in range(len(P)))

@lru_cache(120000)
def sig(w):
    l=len(w)-len(w.lstrip('a'));r=len(w)-len(w.rstrip('a'));L=len(w)-len(w.lstrip('b'));R=len(w)-len(w.rstrip('b'))
    assert l<=5 and r<=5
    return w.strip('a'),6*l+r,w.strip('b'),L,R

def keys3(w,normalized,A,B,m,S):
    ac,p,bc,l,r=sig(w)
    for j in A[p]:yield ('a',ac,j)
    if B is not None and normalized and bc:
        p=m*(l%m)+(r%m)if m else (S+1)*l+r
        for j in B[p]:yield ('b',bc,j)

@lru_cache(128)
def base_layers(i,m,L):
    marker='b'*m if m else None;F=list(BS[i])+([marker]if marker else []);out=[[]for _ in range(L+1)];out[0]=[('',False,False)]
    for b in range(1,L+1):
        for w in F:
            h=w.count('b')
            if h<=b:
                for u,first,last in out[b-h]:out[b].append((u+w,(w==marker)if not u else first,w==marker))
    return out

def optional_layers(F,base,v,L,marker):
    B=v.count('b');out=[[]for _ in range(L+1)]
    for b in range(B,L+1):
        for u,first,last in base[b-B]:out[b].append((u+v,first if u else False,False))
        for u,first,last in out[b-B]:out[b].append((u+v,first,False))
        for w in F:
            h=w.count('b')
            if h<=b:
                for u,first,last in out[b-h]:out[b].append((u+w,first,w==marker))
    return out

def keyrows3(i,F,V,f,r,bf,br,m,S,L):
    A=clique_members(f,r);B=phase_members(m,bf,br)if m else (linear_members(S,bf,br)if bf is not None else None)
    fixed=Counter();marker='b'*m if m else None;base=base_layers(i,m,L)if L else None
    if L:
        for b in range(1,L+1):
            for w,first,last in base[b]:fixed.update(keys3(w,not first and not last,A,B,m,S))
    else:
        for w in F:fixed.update(keys3(w,w!=marker,A,B,m,S))
    if any(n>1 for n in fixed.values()):return None,None
    occ=defaultdict(list);keep=[];types=defaultdict(list)
    for v in V:
        own=Counter();b=v.count('b')
        if L and b<=L:
            O=optional_layers(F,base,v,L,marker)
            for layer in O[b:]:
                for w,first,last in layer:own.update(keys3(w,not first and not last,A,B,m,S))
        else:own.update(keys3(v,True,A,B,m,S))
        if any(n>1 or key in fixed for key,n in own.items()):continue
        j=len(keep);keep.append(v)
        for key in own:occ[key].append(j)
        a,b=type_of(v)
        if a<=3:types[a,b].append(j)
    groups={tuple(v)for v in list(occ.values())+list(types.values())if len(v)>1}
    rows=[({i:1 for i in group},1)for group in sorted(groups)]
    return keep,rows

@lru_cache(128)
def hist_rows(H,f,r,k,S,m):return rows_for(H,f,r,k,S,m=m)[:6]
def hist_check(V,Hrows,W,target,types):
    C=Counter(type_of(v)for v in V);caps=[min(1,C[t])if t[0]<=3 else C[t]for t in types]
    return row_bound(Hrows,W,target,caps)

def prepare3(i,f,r,k,bf,br,S,m,upto=4):
    F=list(BS[i])+(['b'*m]if m else []);rev=[w[::-1]for w in F];target=g(5,S)+1-sum(weight(w,S)for w in F);assert target>0
    R=sp3(F,f,bf,m,S);T=sp3(rev,r,br,m,S)
    if R is None or T is None:return None,'phase'
    V=[v for v in pool(S)if add3(F,R,v,f,bf,m)is not None and add3(rev,T,v[::-1],r,br,m)is not None]
    H=tuple(sum(w.count('a')==a for w in BS[i])for a in range(1,6));Hrows,HW,HT,HC,types,HF=hist_rows(H,f,r,k,S,m);assert HT==target
    ok,U,sol=hist_check(V,Hrows,HW,target,types)
    if ok:return None,'literal-hist'
    for L in sorted({0,min(4,upto),upto}):
        V,rows=keyrows3(i,F,V,f,r,bf,br,m,S,L)
        if V is None:return None,'fixed'
        W=[weight(v,S)for v in V]
        if sum(W)<target:return None,'sum'
        ok,U,sol=hist_check(V,Hrows,HW,target,types)
        if ok:return None,'core-hist'+str(L)
        rows+=mass_rows(F,V,k)
        ok,U,sol=row_bound(rows,W,target)
        if ok:return None,'dual'+str(L)
        if L==upto:
            TI={t:j for j,t in enumerate(types)};ix=defaultdict(list)
            for j,v in enumerate(V):ix[TI[type_of(v)]].append(j)
            for a,b in Hrows:
                if sum(c*len(ix[j])for j,c in a.items())<=b:continue
                rows.append(({i:c for j,c in a.items()for i in ix[j]},b))
            ok,U,sol=row_bound(rows,W,target)
            if ok:return None,'lifted'+str(L)
            return (F,V,rows,W,target,U,sol),'open'
    raise AssertionError('bad stage')

def job3gen(t):
    i,f,r,k,S,m=t;H=Counter();opened=[]
    for bf,br in phase_pairs(m)if m else [(None,None)]:
        prep,st=prepare3(i,f,r,k,bf,br,S,m,min(4,S));H[st]+=1
        if prep is not None:
            F,V,rows,W,target,U,sol=prep;opened.append((i,f,r,k,bf,br,S,m,U,target,len(V),len(rows)))
    return H,opened

def graph3(F,V,f,r,bf,br,S,m):
    rev=[w[::-1]for w in F];R=sp3(F,f,bf,m,S);T=sp3(rev,r,br,m,S);rv=[v[::-1]for v in V];n=len(V);G=[0]*n
    for i,v in enumerate(V):
        A=F+[v];B=rev+[rv[i]];U=add3(F,R,v,f,bf,m);W=add3(rev,T,rv[i],r,br,m)
        assert U is not None and W is not None
        for j in range(i+1,n):
            w=V[j]
            if (v.count('a')<=3 and type_of(v)==type_of(w)) or add3(A,U,w,f,bf,m)is None or add3(B,W,rv[j],r,br,m)is None:G[i]|=1<<j;G[j]|=1<<i
    return G

def refine3(F,V,rows,W,target,f,r,bf,br,S,m,limit=20):
    G=graph3(F,V,f,r,bf,br,S,m);n=len(V);seen=set();rng=random.Random(121)
    orders=[sorted(range(n),key=lambda i:G[i].bit_count(),reverse=True),sorted(range(n),key=lambda i:W[i],reverse=True)]
    for order in orders:add_cliques(rows,greed_cliques(G,order),seen)
    for it in range(limit):
        ok,U,sol=row_bound(rows,W,target)
        if ok:return True,U,('pair-dual',it,len(rows))
        if sol is None:return False,U,('no-dual',it,len(rows))
        orders=[sorted(range(n),key=lambda i:(sol[i],G[i].bit_count()),reverse=True)]
        for _ in range(3):orders.append(sorted(range(n),key=lambda i:sol[i]*(0.7+0.6*rng.random()),reverse=True))
        new=set()
        for order in orders:new.update(C for C in greed_cliques(G,order)if C not in seen and sum(sol[i]for i in bits(C))>1.0000001)
        if new:add_cliques(rows,new,seen);continue
        def bad(J):
            A=F+[V[i]for i in J];return sp3(A,f,bf,m,S)is None or sp3([w[::-1]for w in A],r,br,m,S)is None
        for trial in range(10):
            order=sorted(range(n),key=lambda i:sol[i]+rng.random()*0.02,reverse=True);J=[];mask=0
            for i in order:
                if sol[i]>0.05 and not G[i]&mask:J.append(i);mask|=1<<i
            if len(J)>1 and bad(J):
                for i in J[:]:
                    K=[j for j in J if j!=i]
                    if bad(K):J=K
                if sum(sol[i]for i in J)>len(J)-1+1e-7:rows.append(({i:1 for i in J},len(J)-1));break
        else:return False,U,('pair-open',it,len(rows))
    return False,U,('limit',limit,len(rows))

def refjob(t):
    i,f,r,k,bf,br,S,m,*_=t;prep,st=prepare3(i,f,r,k,bf,br,S,m,S)
    if prep is None:return t,True,None,st
    F,V,rows,W,target,U,sol=prep
    PR,N=pressure_rows(F,V,k);rows+=PR
    ok,U,sol=row_bound(rows,W,target)
    if ok:return t,True,U,('pressure',N,len(PR))
    ok,U,report=refine3(F,V,rows,W,target,f,r,bf,br,S,m)
    return t,ok,U,report

if __name__=='__main__':
    import os,time
    if sys.argv[1]=='refine':
        R=json.load(open(sys.argv[2]));start=time.time();counts=Counter();opened=[];workers=int(os.environ.get('WORKERS','1'))
        with ProcessPoolExecutor(max_workers=workers)as e:
            for j,(t,ok,U,st)in enumerate(e.map(refjob,R,chunksize=1),1):
                counts[str(st[0]if isinstance(st,tuple)else st)]+=1
                if not ok:opened.append(t[:8]+[U,st])
                print(j,len(R),t[:8],ok,U,st,'elapsed',round(time.time()-start,1),flush=True)
        json.dump(opened,open(sys.argv[2]+'.refine.json','w'));print('OPEN',len(opened),counts,flush=True)
    else:
        S,m=int(sys.argv[1]),int(sys.argv[2]);ks=set(map(int,sys.argv[3].split(',')));name=f'{S}_{m}_{"-".join(map(str,sorted(ks)))}';R=json.load(open('gen_open_'+name+'.json'));lo=int(sys.argv[4])if len(sys.argv)>4 else 0;hi=int(sys.argv[5])if len(sys.argv)>5 else len(R)
        R=[tuple(t)+(S,m)for t in R[lo:hi]];start=time.time();counts=Counter();opened=[];workers=int(os.environ.get('WORKERS','1'))
        with ProcessPoolExecutor(max_workers=workers)as e:
            for j,(h,o)in enumerate(e.map(job3gen,R,chunksize=4),1):
                counts.update(h);opened+=o
                if j%100==0 or j==len(R):print(j,len(R),counts,'elapsed',round(time.time()-start,1),flush=True)
        json.dump(opened,open(f'gen_litopen_{name}_{lo}_{hi}.json','w'));print('OPEN',len(opened),counts,flush=True)
