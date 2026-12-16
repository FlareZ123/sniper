"""Exact guarded-state branch proof. All closures use integer bounds or
finite graph contradictions; caps are reported as unresolved.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations
import numpy as np
import json,concurrent.futures as cf,time,os,sys,math
from fast_graph import graph,dec,valid,guarded,states
from screen import typ,bits,partition,colors
from prepare import g
from lp_search import D,PRICE,Rows,prices,root_groups,separate,mixed_markov
import markov_returns as mr
from lifted_paths import cut


def solve(t,seconds=12,maxnodes=1000):
    root,ids,S,B,orientation=t;tick=time.monotonic();base=[dec(i) for i in ids];base=[w[::-1] for w in base] if orientation=='column' else base;F=[w for w in base if w!='bb']
    V,bad=graph(F,S);out=dict(root=root,degree=S,orientation=orientation,budget=B)
    if V is None:return dict(out,status='PHASE_CONFLICT')
    T=states(S);score=lambda w:g(5-typ(w)[0],S-typ(w)[1]);stat=Counter();stack=[(F,V,B,(),(0,),0)];best=None
    while stack:
        if time.monotonic()-tick>seconds or stat['nodes']>=maxnodes:return dict(out,status='CAP',stats=dict(stat),frontier=len(stack),seconds=round(time.monotonic()-tick,3),initial_bound=best)
        F,V,B,Y,Z,depth=stack.pop();stat['nodes']+=1;stat['depth']=max(stat['depth'],depth)
        P=guarded(F,V,S,Y,Z)
        if P is None:stat['phase']+=1;continue
        V,bad,re,ki=P;n=len(V);c=[score(w) for w in V]
        if B<0:
            assert valid(F,S);return dict(out,status='WITNESS',words=['bb']+F,score=sum(score(w) for w in ['bb']+F),stats=dict(stat))
        if sum(c)<=B:stat['direct']+=1;continue
        R=Rows(n);close=False;target=D*(B+1)
        # Every partition bound is checked by exact pair incompatibility.
        for U,G in colors(c,bad):
            if U<=B:close=True;break
            for H in G:R.clique(H,bad)
        if close:stat['color']+=1;continue
        for H in root_groups(V,bad,c):R.clique(H,bad)
        xs=[Q(2,3),Q(1,2),Q(3,5),Q(7,10),Q(3,4),Q(4,5),Q(9,10),Q(2,5)] if depth==0 else [Q(2,3),Q(3,5),Q(7,10),Q(4,5)]
        for a,b,cert in prices(['bb']+F,V,xs):R.add(enumerate(a),b,'pressure',cert)
        if depth==0:
            for a,b,cert in mr.rows(F,V,S,L=3):R.add(enumerate(a),b,'markov-return',cert)
        fixed=None;excluded=set();forced=set()
        for it in range(10 if depth==0 else 4):
            U,red,x,lam=R.lp(c);stat['lp']+=1
            if best is None:best=U/D
            if U<target:close=True;stat['dual']+=1;break
            # Clique-enhanced dual residual bound and exact reduced-cost fixes.
            q=[max(0,v) for v in red];p=U-sum(q)
            C=min(colors(q,bad),key=lambda z:z[0]);U2=p+C[0]
            if U2<target:close=True;stat['clique_dual']+=1;break
            slack=U2-target
            for H in C[1]:
                top=max(0,max(red[i] for i in H));allowed=[i for i in H if top-red[i]<=slack]
                excluded.update(i for i in H if i not in allowed)
                if top>slack:
                    if not allowed:close=True;break
                    if len(allowed)==1:forced.add(allowed[0])
            if close:stat['fix_conflict']+=1;break
            if excluded&forced:close=True;stat['fix_conflict']+=1;break
            if excluded or forced:break
            nc=separate(R,bad,x,c,maxrows=500);stat['clique_cuts']+=nc
            # Exact path cut using conditional obligatory/forbidden states.
            z=cut(F,V,bad,x,Y=[T[i] for i in Y],Z=[T[i] for i in Z])
            if z is not None:
                if len(z)==1:close=True;stat['path_conflict']+=1;break
                a,b,cert=z;nn=R.add(a,b,'lifted-path',cert);stat['path_cuts']+=nn;nc+=nn
            if depth==0 and it<2:
                for a,b,cert in mixed_markov(F,V,S,x,L=3):nc+=R.add(a,b,'markov-omission',cert)
            if not nc:break
            if time.monotonic()-tick>seconds:break
        if close:continue
        if excluded or forced:
            stat['fix']+=len(excluded)+len(forced)
            stack.append((F+[V[i] for i in sorted(forced)],[w for i,w in enumerate(V) if i not in excluded and i not in forced],B-sum(c[i] for i in forced),Y,Z,depth+1));continue
        # Any state of the canonical residual closure is either reached or
        # forbidden. Choose a split by fractional mass discarded on each side.
        wt=np.array(c)*x;rs=wt@re;ks=wt@ki;merit=np.minimum(rs,ks)+.04*np.maximum(rs,ks)
        merit[(rs<1e-8)|(ks<1e-8)]=0
        for i in (*Y,*Z):merit[i]=0
        u=int(np.argmax(merit));m=float(merit[u])
        # Word splits are always available, even for integral LP optima.
        choices=[]
        for i in range(n):
            if x[i]>1e-8:
                z=max(.01,min(x[i],1-x[i]));q=c[i]+sum(wt[j] for j in bits(bad[i]));choices.append((z*q,i))
        if m>0.1 and (not choices or m>=.6*max(choices)[0]):
            stat['state_branch']+=1;stack.append((F,V,B,Y+(u,),Z,depth+1));stack.append((F,V,B,Y,Z+(u,),depth+1));continue
        I=[i for i in range(n) if x[i]>.999999]
        if sum(c[i] for i in I)>B and all(not bad[i]>>j&1 for i,j in combinations(I,2)) and valid(F+[V[i] for i in I],S):
            return dict(out,status='WITNESS',words=['bb']+F+[V[i] for i in I],score=sum(score(w) for w in ['bb']+F+[V[i] for i in I]),stats=dict(stat))
        i=max(choices)[1] if choices else max(range(n),key=lambda i:(c[i],bad[i].bit_count()))
        stat['word_branch']+=1;W=[w for j,w in enumerate(V) if j!=i]
        stack.append((F,W,B,Y,Z,depth+1));stack.append((F+[V[i]],[w for j,w in enumerate(V) if j!=i and not bad[i]>>j&1],B-c[i],Y,Z,depth+1))
    return dict(out,status='EXACT_CLOSED',stats=dict(stat),seconds=round(time.monotonic()-tick,3),initial_bound=best)


def jobs(s):
    J=json.load(open('prepare.json'));out=[]
    for z in map(json.loads,open(f'lp{s}.jsonl')):
        if z['status']!='RESIDUAL':continue
        root=z['root'];ids,B,done=J[root];out.append((root,ids,s,B[str(s)],z['orientation']))
    return out

def safe(t):
    t,sec,nodes=t
    try:return solve(t,sec,nodes)
    except Exception as e:
        import traceback
        return dict(root=t[0],degree=t[2],orientation=t[4],status='ERROR',error=repr(e),traceback=traceback.format_exc())

if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser();p.add_argument('degree',type=int);p.add_argument('--seconds',type=int,default=10);p.add_argument('--nodes',type=int,default=400);p.add_argument('--workers',type=int,default=4);p.add_argument('--limit',type=int,default=0);p.add_argument('--retry',action='store_true');p.add_argument('--root',type=int);a=p.parse_args();J=jobs(a.degree);name=f'branch{a.degree}.jsonl';done=set();cnt=Counter()
    if os.path.exists(name):
        for z in map(json.loads,open(name)):
            if not a.retry or z['status']=='EXACT_CLOSED':done.add((z['root'],z['orientation']))
            cnt[z['status']]+=1
    J=[j for j in J if (j[0],j[4]) not in done and (a.root is None or j[0]==a.root)]
    if a.limit:J=J[:a.limit]
    print('jobs',len(J),flush=True);tick=time.monotonic()
    with cf.ProcessPoolExecutor(max_workers=a.workers) as ex,open(name,'a',buffering=1) as f:
        for i,r in enumerate(ex.map(safe,[(j,a.seconds,a.nodes) for j in J],chunksize=1)):
            cnt[r['status']]+=1;f.write(json.dumps(r)+'\n')
            if (i+1)%25==0:print(i+1,dict(cnt),round(time.monotonic()-tick,1),flush=True)
            if r['status'] in ('WITNESS','ERROR'):print(r,flush=True)
    print('done',dict(cnt),round(time.monotonic()-tick,1),flush=True)
