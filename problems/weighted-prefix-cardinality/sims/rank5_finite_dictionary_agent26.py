#!/usr/bin/env python3
"""Exact finite-dictionary rational dual replay for singleton-b H5[4].
Python 3, numpy, scipy. The LP solver proposes dual multipliers only;
integer arithmetic and checked necessary inequalities decide each leaf.
"""
import argparse, itertools, math, collections, pathlib, json, time, random
import multiprocessing as mp, os, sys
from fractions import Fraction as F
from functools import lru_cache
from collections import Counter, defaultdict
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix

ROOTS=[([3,34,72,80,96],253),([3,34,65,72,80],253),([3,65,66,68,72,80],239),([3,65,68,72,80],266),([3,65,66,72,80],266),([3,65,72,80],293),([3,66,68,80],293),([3,65,66,68,80],266),([3,65,68,80],293),([3,65,66,80],293),([3,65,66,68,72],266),([3,65,68,72],293),([3,65,66,72],293)]

def decode(v):return bin(v)[3:].translate(str.maketrans('01','ab'))
def typ(w):return w.count('a'),w.count('b')
def g(j,s):return 3**s if j==0 else sum(math.comb(v+j-1,j-1)*3**(s-v) for v in range(s+1))
def score(w):a,b=typ(w);return g(5-a,4-b)

def cmp(x,y):
    if len(x)>len(y):x,y=y,x
    return y[len(x):] if y.startswith(x) else None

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

def pool(base):
    R=sp(base);assert R is not None
    ws=[]
    for a in range(1,6):
        for b in range(2,5):
            if (a,b)==(1,2):continue
            for inds in itertools.combinations(range(a+b),a):
                w=['b']*(a+b)
                for i in inds:w[i]='a'
                w=''.join(w)
                if sp_add(base,R,w) is not None:ws.append(w)
    return ws,R

def partitions(ws,adj):
    # Greedy independent groups in the compatibility graph. Each group
    # is pairwise incompatible and can contain at most one chosen word.
    orders=[list(range(len(ws))),sorted(range(len(ws)),key=lambda i:(len(adj[i]),-score(ws[i]),ws[i])),sorted(range(len(ws)),key=lambda i:(-score(ws[i]),len(adj[i]),ws[i]))]
    for order in orders:
        groups=[];sets=[]
        for i in order:
            # choose the first group in which every member conflicts
            for k,gs in enumerate(sets):
                if gs.isdisjoint(adj[i]):groups[k].append(i);gs.add(i);break
            else:groups.append([i]);sets.append({i})
        yield groups
    groups=collections.defaultdict(list)
    for i,w in enumerate(ws):groups[w.strip('b')].append(i)
    yield list(groups.values())

@lru_cache(maxsize=256)
def automaton(words):
    """Determinize prefixes of the exact finite dictionary's Kleene star."""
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

def certify(rows,x,scale=10**7):
    a,b=x.numerator,x.denominator;maxg=max(g for row in rows for g,_ in row);p=[a**g*b**(maxg-g) for g in range(maxg+1)];den=b**maxg
    q=[10**9]*len(rows)
    for _ in range(40):
        u=[sum(p[g]*q[j] for g,j in row) for row in rows];z=max(u);q=[max(1,v*10**9//z) for v in u]
    v=[sum(p[g]*q[j] for g,j in row) for row in rows];y=F(min(qi*den*scale//vi for qi,vi in zip(q,v) if vi),scale)
    assert 0<y<=1 and all(y.numerator*vi<=y.denominator*qi*den for qi,vi in zip(q,v))
    return y

class Relaxation:
    def __init__(self,words,score,B):
        self.words=words;self.n=len(words);self.score=score;self.B=B;self.types=[typ(w) for w in words];self.rows=[];self.rhs=[];self.scales=[];self.tag=[];self.seen=set()
    def add(self,row,rhs,tag):
        row=tuple(row);rhs=int(rhs);assert rhs>=0 and all(a>=0 for a in row),(tag,rhs)
        if sum(row)<=rhs or (row,rhs) in self.seen:return
        self.seen.add((row,rhs));self.rows.append(row);self.rhs.append(rhs);self.scales.append(max(max(row),rhs,1));self.tag.append(tag)
    def setbound(self,ids,rhs=1,tag='clique'):
        if len(ids)<=rhs:return
        row=[0]*self.n
        for i in ids:row[i]=1
        self.add(row,rhs,tag)
    def lp(self):
        s=np.array(self.scales,float);A=csr_matrix(np.array(self.rows,float)/s[:,None]);b=np.array(self.rhs,float)/s
        r=linprog(-np.array(self.score,float),A_ub=A,b_ub=b,bounds=(0,1),method='highs')
        if not r.success:return r,None,None,None
        D=10**18;L=[max(0,int(round(-v*D/s))) for v,s in zip(r.ineqlin.marginals,self.scales)]
        num=sum(l*b for l,b in zip(L,self.rhs));red=[c*D for c in self.score]
        for l,row in zip(L,self.rows):
            if l:
                for i,c in enumerate(row):red[i]-=l*c
        num+=sum(max(0,t) for t in red)
        return r,num,L,red

def partitions_extra(ws,adj,N=30):
    n=len(ws);rng=random.Random(926)
    yield from partitions(ws,adj)
    for i in range(N):
        if i%3==0:order=sorted(range(n),key=lambda j:(len(adj[j])+rng.randrange(20),-score(ws[j]),j))
        elif i%3==1:order=sorted(range(n),key=lambda j:(-score(ws[j]),len(adj[j])+rng.randrange(50),j))
        else:order=sorted(range(n),key=lambda j:(rng.random()*n/2+len(adj[j]),j))
        groups=[];sets=[]
        for j in order:
            for k,gs in enumerate(sets):
                if gs.isdisjoint(adj[j]):groups[k].append(j);gs.add(j);break
            else:groups.append([j]);sets.append({j})
        yield groups

def addconstraints(R,base,adj):
    ws=R.words;types=R.types
    for p in partitions_extra(ws,adj):
        for color in p:
            assert all(v not in adj[u] for u,v in itertools.combinations(color,2));R.setbound(color)
    cores=defaultdict(list);by=defaultdict(list)
    for i,w in enumerate(ws):
        cores[w.strip('b')].append(i)
        if types[i][0] in (2,3):by[types[i]].append(i)
    for l in list(cores.values())+list(by.values()):R.setbound(l)
    # Full allowed truncated dictionary, not all unbounded high-B blocks.
    rows=automaton(tuple(sorted(base+ws)));scale=10**9
    for x in [F(2,3)]+[F(i,100) for i in range(30,93,2)]:
        y=certify(rows,x);budget=1-sum(x**a*y**b for a,b in map(typ,base))
        assert budget>=0
        R.add([int(scale*x**a*y**b) for a,b in types],int(scale*budget),f'p {x} {y}')
    fixed=Counter(map(typ,base));ts=sorted(set(types)|set(fixed));comb=math.comb
    for a,t in ts:
        for b,u in ts:
            if b<a or u<t or (a,t)==(b,u):continue
            M=(comb(b-a+u-t,b-a)+1)//2;cap=comb(b+u,b)-M*fixed[a,t]-fixed[b,u]
            R.add([M if it==(a,t) else int(it==(b,u)) for it in types],cap,'translate')
    I=15;T=9;G=[[0]*(T+1) for _ in range(I+1)];G[0][0]=1
    basepos=[typ(w) for w in base if 'a' in w]
    for i in range(1,I+1):
        for t in range(T+1):G[i][t]=sum(sum(G[i-k][:t-u+1]) for k,u in basepos if k<=i and u<=t)
    W=[[0]*(T+1) for _ in range(I+1)]
    for i in range(I+1):
        for t in range(T+1):W[i][t]=sum(G[k][v]*sum(G[i-k][:t-v+1]) for k in range(i+1) for v in range(t+1))
    for i in range(1,I+1):
        for t in range(2,T+1):
            cap=comb(t+i-1,i-1)-G[i][t];assert cap>=0
            R.add([W[i-k][t-u] if i>=k and t>=u else 0 for k,u in types],cap,f'corelist {i} {t}')
    trimmed_rows(R,base)
    return len(rows)

def trimmed_rows(R,base,I=15,T=9):
    comb=math.comb
    def zero():return [[0]*(T+1) for _ in range(I+1)]
    def shift(poly,a,b):
        out=zero()
        for i in range(a,I+1):
            for t in range(b,T+1):out[i][t]=poly[i-a][t-b]
        return out
    def add(A,B):return [[a+b for a,b in zip(u,v)] for u,v in zip(A,B)]
    def multiply(A,B):
        C=zero()
        for i in range(I+1):
            for t in range(T+1):
                if A[i][t]:
                    for j in range(I-i+1):
                        for u in range(T-t+1):
                            if B[j][u]:C[i+j][t+u]+=A[i][t]*B[j][u]
        return C
    def info(w):return (*typ(w),len(w)-len(w.lstrip('b')),len(w)-len(w.rstrip('b')))
    pos=[info(w) for w in base if 'a' in w];types=[info(w) for w in R.words];G=zero();G[0][0]=1
    for i in range(I+1):
        for t in range(T+1):
            if i==t==0:continue
            G[i][t]=(G[i][t-1] if t else 0)+sum(G[i-a][t-b] for a,b,l,r in pos if a<=i and b<=t)
    L=zero();RR=zero();FT=zero()
    for a,b,l,r in pos:
        L=add(L,shift(G,a,b-l));RR=add(RR,shift(G,a,b-r))
        if a<=I and b-l-r<=T:FT[a][b-l-r]+=1
    LR=multiply(L,RR);occ=FT
    for a,b,l,r in pos:occ=add(occ,shift(RR,a,b-l))
    def at(A,i,t):return A[i][t] if i>=0 and t>=0 else 0
    for i in range(1,I+1):
        for t in range(T+1):
            cap=(comb(t+i-2,i-2) if i>=2 else int(t==0))-occ[i][t];assert cap>=0,(base,i,t,cap)
            row=[int(i==a and t==b-l-r)+at(RR,i-a,t-b+l)+at(L,i-a,t-b+r)+at(LR,i-a,t-b) for a,b,l,r in types]
            R.add(row,cap,f'trim {i} {t}')

def cut(R,adj,frac):
    N=R.n;V=[i for i in range(N) if frac[i]>1e-7];full=set(V);before=len(R.rows)
    for mode in range(4):
        if mode==0:order=sorted(V,key=lambda v:-frac[v])
        elif mode==1:order=sorted(V,key=lambda v:-frac[v]/max(1,len(adj[v]&full)))
        elif mode==2:order=sorted(V,key=lambda v:-frac[v]*(N-len(adj[v]&full)))
        else:order=sorted(V,key=lambda v:(len(adj[v]&full),-frac[v]))
        for start in [-1]+order[:min(len(order),70)]:
            sel=[];allow=full.copy()
            if start>=0:sel=[start];allow-=adj[start]|{start}
            for v in order:
                if v in allow:sel.append(v);allow-=adj[v]|{v}
            if sum(frac[v] for v in sel)>1.00001:
                assert all(v not in adj[u] for u,v in itertools.combinations(sel,2));R.setbound(sel,tag='cut')
    return len(R.rows)-before

def build(root,excluded=(),selected=(),verbose=True):
    ids,L=ROOTS[root];base=list(map(decode,ids))+list(selected);L-=sum(map(score,selected));ws,R0=pool(base);fixed=Counter(map(typ,base));ws=[w for w in ws if w not in excluded and (typ(w)[0] not in (2,3) or not fixed[typ(w)])];Rs=[sp_add(base,R0,w) for w in ws];adj=[set() for _ in ws]
    for i,w in enumerate(ws):
        for j in range(i):
            v=ws[j];conflict=(typ(w)==typ(v) and typ(w)[0] in (2,3)) or w.strip('b')==v.strip('b') or sp_add(base+[w],Rs[i],v) is None
            if not conflict:adj[i].add(j);adj[j].add(i)
    R=Relaxation(ws,[score(w) for w in ws],L)
    if not ws:return R,adj,None,0,[],[]
    states=addconstraints(R,base,adj)
    if verbose:print('root',root,'base',base,'pool',len(ws),'automaton states',states,'rows',len(R.rows),flush=True)
    for k in range(11):
        r,bound,Ls,red=R.lp()
        if not r.success:print('LP failure',r.message);break
        delta=bound-(L+1)*10**18
        if verbose:print('  iter',k,'exact bound',bound/10**18,'threshold',L+1,'delta',delta/10**18,'fix in/out',sum(v>delta for v in red),sum(v< -delta for v in red),'dual rows',sum(bool(v) for v in Ls),flush=True)
        if delta<0 or k==10 or not cut(R,adj,r.x):break
    return R,adj,r,bound,Ls,red

D=10**18

def close(root,excluded=(),selected=(),maxnodes=500,log=None):
    stats=Counter();seen=set();start=time.monotonic()
    rootbase=list(map(decode,ROOTS[root][0]));budget=ROOTS[root][1]
    def rec(ex,sel,depth):
        stats['nodes']+=1;stats['depth']=max(stats['depth'],depth)
        if stats['nodes']>maxnodes:return False
        key=(tuple(sorted(ex)),tuple(sorted(sel)))
        if key in seen:return True
        B=budget-sum(map(score,sel));base=rootbase+list(sel)
        if sp(base) is None or any(n>1 for (a,b),n in Counter(map(typ,base)).items() if a in (2,3)):
            stats['collision']+=1;return True
        if B<0:
            print('NEGATIVE WITNESS',root,base,B,flush=True);stats['witness']+=1;return False
        if depth>80:return False
        R,adj,r,U,lam,red=build(root,ex,sel,False)
        if U is None:
            print('LP failure',root,depth,r.message,flush=True);return False
        delta=U-(B+1)*D
        if delta<0:
            stats['dual']+=1
            if log is not None:log.write(json.dumps({'depth':depth,'excluded':sorted(ex),'selected':list(sel),'U':U,'B':B,'action':'bound'})+'\n')
            seen.add(key);return True
        fout=[w for w,v in zip(R.words,red) if v< -delta];fin=[w for w,v in zip(R.words,red) if v>delta]
        if fout or fin:
            stats['fixed_out']+=len(fout);stats['fixed_in']+=len(fin)
            if log is not None:log.write(json.dumps({'depth':depth,'excluded':sorted(ex),'selected':list(sel),'U':U,'B':B,'action':'fixed','out':fout,'in':fin})+'\n')
            ok=rec(set(ex)|set(fout),list(sel)+fin,depth+1)
            if ok:seen.add(key)
            return ok
        # All rows with integer slack and positive dual price allow exact tightness.
        options=[];mandatory=[];n=R.n
        for row,b,l in zip(R.rows,R.rhs,lam):
            if b!=1 or max(row)!=1:continue
            group=[i for i,c in enumerate(row) if c]
            if len(group)<2:continue
            if any(j in adj[i] for i,j in itertools.combinations(group,2)):continue
            p=sum(r.x[i] for i in group)
            if l>delta:mandatory.append((len(group),-l,group));continue
            if p<1e-8:continue
            W=sum(R.score[i]*r.x[i] for i in group)
            conflict=sum((n-len(adj[i]))*r.x[i] for i in group)/max(p,1e-10)
            a=min(R.types[i][0] for i in group)
            priority=(6-a)**1.5*W*(1+conflict/max(1,n))/(1+len(group)*0.45)
            options.append((priority,group))
        if mandatory:
            _,_,group=min(mandatory);must=True
        elif options:
            _,group=max(options,key=lambda x:x[0]);must=False
        else:
            # Always a complete binary split on a remaining literal candidate.
            if not R.words:return B>=0
            group=[max(range(n),key=lambda i:(min(r.x[i],1-r.x[i])*R.score[i],R.score[i],-len(adj[i])))];must=False
        ws=[R.words[i] for i in group];newex=set(ex)|set(ws)
        stats['splits']+=1;stats['mandatory']+=int(must)
        if log is not None:log.write(json.dumps({'depth':depth,'excluded':sorted(ex),'selected':list(sel),'U':U,'B':B,'action':'split','group':ws,'must':must})+'\n')
        # Branch on the first selected word in a mutually incompatible group.
        if not must and not rec(newex,sel,depth+1):return False
        for i in sorted(group,key=lambda i:-r.x[i]):
            w=R.words[i]
            if not rec(newex,list(sel)+[w],depth+1):return False
        seen.add(key);return True
    ok=rec(set(excluded),list(selected),0);return {'ok':ok,'root':root,'excluded0':list(excluded),'selected0':list(selected),'stats':dict(stats),'seconds':round(time.monotonic()-start,3)}

def tasks(root):
    base=list(map(decode,ROOTS[root][0]));ws,_=pool(base);low=sorted((w for w in ws if typ(w)[0]<=3),key=lambda w:(typ(w),w))
    # First-selected partition: each feasible code belongs to exactly one
    # branch, indexed by its first chosen low-rank word, or to the none branch.
    yield (root,'none',tuple(low),())
    for i,w in enumerate(low):yield (root,f'low{i}',tuple(low[:i]),(w,))

def worker(task):
    root,name,ex,sel,lim=task;d=pathlib.Path(os.environ.get('H5_REPLAY_DIR','rank5_finite_dictionary_logs'));d.mkdir(exist_ok=True)
    with open(d/f'r{root}-{name}.jsonl','w') as f:
        out=close(root,ex,sel,lim,f);out['name']=name
    (d/f'r{root}-{name}.result.json').write_text(json.dumps(out))
    return out

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--roots',default='1,2,3,4,7,10');ap.add_argument('--workers',type=int,default=3);ap.add_argument('--nodes',type=int,default=150);ap.add_argument('--plain',action='store_true');ap.add_argument('--skip-finished',action='store_true');args=ap.parse_args()
    allts=[];d=pathlib.Path(os.environ.get('H5_REPLAY_DIR','rank5_finite_dictionary_logs'))
    for root in map(int,args.roots.split(',')):
        ts=[(root,'whole',(),())] if args.plain else list(tasks(root));
        for t in ts:
            p=d/f'r{t[0]}-{t[1]}.result.json'
            if args.skip_finished and p.exists() and json.loads(p.read_text())['ok']:continue
            allts.append((*t,args.nodes))
    print('TASKS',len(allts),flush=True)
    # Interleave roots so easy conclusions are not held behind the hardest.
    allts.sort(key=lambda t:(0 if t[1] in ('none','whole') else 1,int(t[1][3:]) if t[1].startswith('low') else 0,t[0]))
    with mp.Pool(args.workers) as pool:
        for z in pool.imap_unordered(worker,allts,chunksize=1):print(json.dumps(z),flush=True)
if __name__=='__main__':main()
