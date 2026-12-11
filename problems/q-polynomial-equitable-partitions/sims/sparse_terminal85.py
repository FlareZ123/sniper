#!/usr/bin/env python3
"""Sparse terminal mixed grade-six necessary-condition certificate.
See sparse-terminal-six-agent85.md for the four canonical word reductions.
All order ranks are retained relative ranks, never numeric exponent bounds.
A surviving rank spec is NOT a graph. Python standard library only.
"""
from itertools import product, combinations
from collections import Counter, defaultdict, deque
from functools import lru_cache
import argparse, json, time

D=6
# (name,target mask,selected orbit masks,word of type indices)
# P (the last type) is the external p-unit witness, first on sheet 0.
CASES=[('high4',4,(8,12,2,1),(0,0,1,2,2)),
       ('high12',12,(4,8,2,1),(0,0,1,2,2)),
       ('low4',4,(0,12,2,1),(0,1,1,2,2)),
       ('low12',12,(0,4,8,2,1),(0,1,2,3,3))]

def parts(n):
    def go(p):
        if len(p)==n: yield tuple(p);return
        for x in range(max(p)+2):yield from go(p+[x])
    yield from go([0])
P=[p for p in parts(D) if max(p)>0]
E=list(combinations(range(5),2)); ED={(a,b):1<<i for i,(a,b) in enumerate(E)}
PE=[sum(ED[a,b] for a,b in E if sorted(p[a:a+2])==sorted(p[b:b+2])) for p in P]
PM=[sum(1<<j for j,(a,b) in enumerate(combinations(range(D),2)) if p[a]==p[b]) for p in P]
COARSE=[[PM[j]&~PM[i]==0 for j in range(len(P))] for i in range(len(P))]
@lru_cache(None)
def domain(e):return tuple(i for i in range(len(P)) if e&~PE[i]==0)
@lru_cache(None)
def trace_ok(edges):
    par=list(range(5))
    def root(x):
        while par[x]!=x:x=par[x]
        return x
    for j,(a,b) in enumerate(E):
        if edges>>j&1:par[root(a)]=root(b)
    for a,b in combinations(range(D),2):
        if (b-a)%2:continue
        q=[0]*5
        for t in range(a,b):q[root(t)]+=(-1)**(t-a)
        if not any(q):return False
    return True

def partition_exists(ds,tr,limit=None):
    order=sorted(range(4),key=lambda i:len(ds[i]));v=[-1]*4;out=[]
    def rec(k,te):
        if k==4:
            if any(all(i==j or COARSE[v[i]][v[j]] for j in range(4)) for i in range(4)):return False
            out.append((tuple(v),te));return limit is not None and len(out)>=limit
        i=order[k]
        for p in ds[i]:
            t=te
            for j in order[:k]:
                if COARSE[p][v[j]]:t|=tr[4*i+j]
                if COARSE[v[j]][p]:t|=tr[4*j+i]
            if not trace_ok(t):continue
            v[i]=p
            if rec(k+1,t):return True
        return False
    rec(0,0)
    return out

def sums(rs):
    if not rs:return (0,)
    h=max(rs)
    return (h,) if rs.count(h)==1 else tuple(range(h+1))
def add(a,b,z):return z==max(a,b) if a!=b else z<=a

@lru_cache(None)
def weak(n):
    # all contiguous relative rank orders, 0 always retained (even if unused)
    return tuple((a,vs) for a in range(1,n+2) for vs in product(range(a),repeat=n)
                 if set(range(1,a)).issubset(vs))

def rank_spec(case,i):
    name,t,masks,w=case;k=len(masks)
    unit=[bool(h>>i&1) for h in masks]+[bool(t>>i&1)]
    if i>=2:
        yield 1,tuple(int(x) for x in unit);return
    low=[j for j,x in enumerate(unit) if not x]
    for a,vs in weak(len(low)):
        r=[a]*(k+1)
        for j,x in zip(low,vs):r[j]=x
        b=r[-1];qidx=k-2;pidx=k-1
        if i==1:
            # every non-q witness has q-rank below the target, including P
            if b==0 or any(r[j]>=b for j in range(k) if j!=qidx):continue
        elif name.startswith('high'):
            # high thin C reaches strictly above the target and the other thin B.
            if not(r[0]>b and r[0]>r[1] and r[0]>r[qidx]):continue
            if name=='high4' and not(b>0 and r[1]<b and r[qidx]<b):continue
        else:
            # C equals target rank; all other non-p witnesses below it.
            if not(b>0 and r[0]==b and all(r[j]<b for j in range(1,k-1))):continue
        yield a,tuple(r)

@lru_cache(None)
def subset_data(w,r):
    z=r[-1];N=1<<len(w)
    sm=[sums([r[w[i]] for i in range(len(w)) if m>>i&1]) for m in range(N)]
    return tuple(tuple(a for a in sm[m] if any(add(a,b,z) for b in sm[(N-1)^m])) for m in range(N))

def forced(case,spec):
    name,t,masks,w=case;top=tuple(a for a,r in spec);sd=[subset_data(w,r) for a,r in spec]
    if any(not a[-1] for a in sd):return None
    st={};
    for m in range(1,1<<len(w)):
        h=m.bit_count()-1
        for c in product(*(a[m] for a in sd)):
            if not any(c) or c in st and st[c]!=h:return None
            st[c]=h
    # The sole all-nonunit selected C may have excess two in its first space;
    # exclude it from the consecutive-pair residue tests, but force its mixed
    # shape and earliest grade in full-grid domains.
    ex=None
    if name.startswith('low'):
        ex=tuple(r[0] for a,r in spec)
        assert st.get(ex)==0
    return st,ex

# state = earliest,terminal,projection0,projection1,purity0,purity1,shape
S=[]
for a in range(1,6):
    S.append((a,a,a,a,a,a,'S'))
    for b in range(a+1,7):
        if b<=5:S.extend(((a,b,a,b,a,b,'L'),(a,b,b,a,b,a,'R')))
        if b<=a+2:S.append((a,b,a,a,b,b,'M'))

def edges_and_dist(cells,idx,orb):
    adj=[set() for v in cells]
    for i,v in enumerate(cells):
        for a in orb:
            for h in product(*(sums([v[j],a[j]]) for j in range(4))):adj[i].add(idx[h])
    def dist(k):
        d=[99]*len(cells);d[k]=0;q=[k]
        for a in q:
            for b in adj[a]:
                if d[b]==99:d[b]=d[a]+1;q.append(b)
        return d
    return adj,dist

def grids(case,spec,st,ex):
    name,t,masks,w=case;top=tuple(a for a,r in spec)
    orbs=[tuple(rs[j] for a,rs in spec) for j in range(len(masks))]
    g=tuple(rs[-1] for a,rs in spec);cells=list(product(*(range(a+1) for a in top)))
    idx={v:i for i,v in enumerate(cells)};n=len(cells)
    sel=orbs[:-1];px=idx[orbs[-1]]
    adj,dist=edges_and_dist(cells,idx,sel)
    # selected word gives all mixed products; a shortest path using only C
    # may need W2(0) for purity, so use general +2 bound.  If a path uses an
    # upgraded unit-containing factor, it needs only +1.  Compute separately.
    d=dist(0);e=dist(idx[g]);adju,_=edges_and_dist(cells,idx,[a for a in sel if a!=ex])
    du=[99]*n;queue=deque()
    # Starting with any upgraded factor (commutativity permits it first)
    for i in adju[0]:du[i]=1;queue.append(i)
    while queue:
        i=queue.popleft()
        for j in adj[i]:
            if du[j]>du[i]+1:du[j]=du[i]+1;queue.append(j)
    # External P has at least sheet-0 first projection.  Its products give
    # stronger lower/upper projection and purity propagation on sheet 0.
    adjp,distp=edges_and_dist(cells,idx,orbs)
    dp=distp(0);ep=distp(idx[g]);
    if dp[idx[g]]!=5:return None
    # both sheets have sparse first unit masks, per A106 classification
    allowed={1,2,8,12} if t==4 else {1,2,4,8}
    dom=[None]*n
    for i,v in enumerate(cells[1:],1):
        u=sum(1<<j for j in range(4) if v[j]==top[j]);axis=sum(x!=0 for x in v)==1
        a_=[]
        for s in S:
            a,b,x,y,p,q,sh=s
            if v in st:
                h=st[v]+1
                if sh!='M' or a!=h or (v!=ex and b!=h+1) or (v==ex and b not in (2,3)):continue
            if i==px and x!=1:continue
            if x<max(1,5-ep[i]) or y<max(1,5-e[i]) or p<max(1,6-ep[i]) or q<max(1,6-e[i]):continue
            if x>dp[i] or y>d[i] or p>min(d[i]+2,du[i]+1) or q>min(d[i]+2,du[i]+1):continue
            if sh=='M' and (u or axis) and b!=a+1:continue
            if axis and (max(x,y)>2 or b>3):continue
            if axis and u&12 and a==b:continue
            if a==1 and u and u not in allowed:continue
            if b==6 and (u not in (4,8,12) or (a,sh)!=(5,'M')):continue
            a_.append(s)
        if not a_:return None
        dom[i]=a_
    return cells,idx,dom,top,adj,adjp

def prime_ok(grid,j,p):
    cells,idx,dom,top,_,_=grid;p=P[p]
    for v in cells:
        if v[j]:continue
        common=None
        for k in range(top[j]+1):
            i=idx[v[:j]+(k,)+v[j+1:]]
            if not i:continue
            sig=set()
            for a,b,x,y,u,w,sh in dom[i]:
                if sh=='M':sig.update(((p[a-1],p[b-1]),(p[b-1],p[a-1])))
                elif any(v) or p[x-1]==p[y-1]:sig.add((p[x-1],p[y-1]))
            common=sig if common is None else common&sig
            if not common:return False
    return True

# Optional arc consistency under selected first translation (both sheets)
# and external P translation (sheet 0).  Pure vector costs propagate by 1.
def arcs(grid):
    cells,idx,dom,top,adj,adjp=grid
    q=deque((i,j,True) for i in range(1,len(cells)) for j in adj[i] if j and j!=i)
    q.extend((i,j,False) for i in range(1,len(cells)) for j in adjp[i]-adj[i] if j and j!=i)
    while q:
        i,j,both=q.popleft();ix=(2,3,4,5) if both else (2,4)
        out=[s for s in dom[i] if any(all(abs(s[k]-t[k])<=1 for k in ix) for t in dom[j])]
        if not out:return False
        if len(out)==len(dom[i]):continue
        dom[i]=out
        q.extend((k,i,True) for k in adj[i] if k and k!=j and k!=i)
        q.extend((k,i,False) for k in adjp[i]-adj[i] if k and k!=j and k!=i)
    return True

def test(case,max_surv,save,do_arcs):
    counts=Counter();name,t,masks,w=case;start=time.monotonic()
    for spec in product(*(rank_spec(case,i) for i in range(4))):
        counts['spec']+=1;top=tuple(a for a,r in spec);fo=forced(case,spec)
        if fo is None:counts['short']+=1;continue
        st,ex=fo;eq=[0]*4;tr=[0]*16
        for j in range(4):
            fib=defaultdict(list)
            for c,h in st.items():
                if c!=ex:fib[c[:j]+c[j+1:]].append((c,h))
            for cells in fib.values():
                for (a,x),(b,y) in combinations(cells,2):
                    if x==y:continue
                    e=ED[min(x,y),max(x,y)];eq[j]|=e
                    for i in range(4):
                        if i!=j and a[i]==top[i]:tr[4*i+j]|=e
        ds=[domain(e) for e in eq]
        if not partition_exists(ds,tr,1):counts['prefix']+=1;continue
        grid=grids(case,spec,st,ex)
        if grid is None:counts['initial']+=1;continue
        if do_arcs and not arcs(grid):counts['arcs']+=1;continue
        ds=[tuple(p for p in ds[j] if prime_ok(grid,j,p)) for j in range(4)]
        if not partition_exists(ds,tr,1):counts['fiber']+=1;continue
        counts['survivors']+=1
        with open(save,'a') as f:f.write(json.dumps({'case':name,'spec':spec,'domains':[len(x) for x in ds]})+'\n')
        if max_surv and counts['survivors']>=max_surv:break
    print('case',name,dict(counts),'seconds',round(time.monotonic()-start,3),flush=True)
    return counts

if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--case',choices=[c[0] for c in CASES]);ap.add_argument('--max-survivors',type=int,default=0);ap.add_argument('--save',default='sparse-terminal85-survivors.jsonl');ap.add_argument('--no-arcs',action='store_true');a=ap.parse_args()
    tot=Counter()
    for c in CASES:
        if a.case and c[0]!=a.case:continue
        print('rank counts',c[0],[sum(1 for _ in rank_spec(c,i)) for i in range(4)],flush=True)
        tot.update(test(c,a.max_survivors,a.save,not a.no_arcs))
    print('TOTAL',dict(tot),flush=True)
