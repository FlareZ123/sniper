#!/usr/bin/env python3
"""All-4-row six-column support-graph classification for m=14.
Enumerate edge-colorings (absent, unique, repeated) of K6 modulo S6,
use literal C2/C3 to get exact endpoint-type compatibility, and exact
rational LP refutation or integer row-assignment branches.
"""
from high37 import *
from itertools import permutations
from functools import lru_cache
from collections import Counter
from highbranch37 import matching
from exact37 import check
from pathlib import Path

S=tuple(63^p for p in P);E=range(15);ALL=(1<<15)-1
PP=tuple(tuple(PI[sum(1<<p[j] for j in SCOLS[e])] for e in P) for p in permutations(range(6)))

def bits(a):
    while a:
        q=a&-a;yield q.bit_length()-1;a^=q

def act(a,p):return sum(1<<p[i] for i in bits(a))

# A missing support edge e corresponds to the occupied four-set S[e].
# For a row containing a set H, its missing edge is disjoint from H.
contain={h:sum(1<<e for e in E if S[e]&h==h) for h in G.ss}
EPS=[(e,j) for e in E for j in SCOLS[S[e]]]
DESC=[]
for i,(e,j) in enumerate(EPS):
    for f,q in EPS[i+1:]:
        A,B=S[e],S[f];end=(1<<e)|(1<<f);w=0;vertical=0;horizontal=False
        if e==f:
            if j==q:continue
            horizontal=True
            for l in SCOLS[A]:
                if l not in (j,q):w|=contain[(1<<j)|(1<<q)|(1<<l)]
        elif j==q:
            c=A&B
            if c.bit_count()!=2:continue
            vertical=c;w=contain[c]
        else:
            if A>>q&1 and B>>j&1:continue
            for l in SCOLS[A&B]:
                if l not in (j,q):w|=contain[(1<<j)|(1<<q)|(1<<l)]
        DESC.append((e,j,f,q,end,w&~end,w&end,vertical,horizontal))

def profiles(m=14):
    # First quotient the present edge graph, then the repeated subset by
    # its exact stabilizer. This covers all ternary edge colorings.
    todo=set(range(1,1<<15));stats=Counter()
    while todo:
        a=min(todo);images=[act(a,p) for p in PP];todo.difference_update(images);stats['present_orbits']+=1
        k=a.bit_count()
        if k>m:continue
        es=list(bits(a));auto=[p for p,b in zip(PP,images) if b==a]
        uncovered=[p for p in P if not contain[p]&a]
        if len(uncovered)>1:continue
        cand=set(sum(1<<e for e in r) for k0 in range(m-k+1) if k0 or k==m for r in combinations(es,k0))
        desc=[d for d in DESC if d[4]&a==d[4] and not d[5]&a]
        while cand:
            r=min(cand);cand.difference_update(act(r,p) for p in auto);stats['status_orbits']+=1
            for regime in (0,1):
                if regime and uncovered:continue
                y=[d for d in desc if not d[6]&r and (not d[7] or (not regime and (not uncovered or uncovered[0]==d[7])))]
                allow=[0]*15
                for e,j,f,q,*_ in y:allow[e]|=1<<j;allow[f]|=1<<q
                # Columns without any possible partner must be base cells in every row of that type.
                if any((S[e]^allow[e]).bit_count()>1 for e in bits(r)):continue
                need=[(S[e]^allow[e]).bit_count() for e in es]
                if max(need)>2+regime or sum(n==3 for n in need)>regime:continue
                # In all-double regime every base pair must itself contain
                # all forced base columns of some occupied support.
                if not regime:
                    miss=[p for p in P if not any(p&S[e]==p and (S[e]^allow[e])&p==S[e]^allow[e] for e in es)]
                    if len(miss)>1:continue
                else:
                    if any(not any(p&S[e]==p and (p|(S[e]^allow[e])).bit_count()<=3 for e in es) for p in P):continue
                stats['after_endpoint_filter']+=1
                yield a,r,regime,y,allow
    print('PROFILE_STATS',dict(stats),flush=True)

def build_four(a,r,regime,Y,allow):
    es=list(bits(a));X=[]
    for e in es:
        s=S[e];need=s^allow[e]
        for b in G.ss:
            if b&s!=b or b&need!=need or b.bit_count()>2+regime or (not regime and b.bit_count()!=2):continue
            X.append((e,b))
    ep=sorted({(e,j) for e,b in X for j in SCOLS[S[e]] if not b>>j&1});ep0=set(ep)
    Y=[d for d in Y if (d[0],d[1]) in ep0 and (d[2],d[3]) in ep0]
    eq=[('ep',e,j) for e,j in ep]+[('total',),('triple',),('single',)]+[('unique',e) for e in es if not r>>e&1]
    be=[0]*len(ep)+[14,regime,regime]+[1 for e in es if not r>>e&1]
    ineq=[('pair',p) for p in P]+[('repeat',e) for e in es if r>>e&1]
    bu=[1]*15+[-2 for e in es if r>>e&1]
    for p in P:
        if any(d[7]==p for d in Y):ineq.append(('vert',p));bu.append(2)
    for e,j,f,q,_,_,_,v,ho in Y:
        if ho:ineq.append(('hor',e,j,q));bu.append(0)
    en={a:i for i,a in enumerate(eq)};un={a:i for i,a in enumerate(ineq)}
    A=[];B=[];N=[];c=[]
    for e,b in X:
        s=S[e];aa={en['ep',e,j]:-1 for j in SCOLS[s] if not b>>j&1};aa[en['total',]]=1
        if b.bit_count()==3:aa[en['triple',]]=1
        if b.bit_count()==1:aa[en['single',]]=1
        if ('unique',e) in en:aa[en['unique',e]]=1
        bb={un['pair',p]:1 for p in P if p&b==p}
        if ('repeat',e) in un:bb[un['repeat',e]]=-1
        for p in P:
            if p&b==p and ('vert',p) in un:bb[un['vert',p]]=2
        for j,q in combinations(SCOLS[s],2):
            if not (b>>j&1 or b>>q&1) and ('hor',e,j,q) in un:bb[un['hor',e,j,q]]=-1
        A.append(aa);B.append(bb);N.append(('x',e,b));c.append(0)
    for e,j,f,q,_,_,_,v,ho in Y:
        aa={en['ep',e,j]:1,en['ep',f,q]:1};bb={}
        if v:bb[un['vert',v]]=1
        if ho:bb[un['hor',e,j,q]]=1
        A.append(aa);B.append(bb);N.append(('y',e,j,f,q));c.append(1)
    def mat(L,nd):
        a=[];b=[];c=[]
        for j,d in enumerate(L):
            for i,v in d.items():a.append(i);b.append(j);c.append(v)
        return coo_matrix((c,(a,b)),shape=(nd,len(L)),dtype=np.int64).tocsc()
    return mat(A,len(be)),mat(B,len(bu)),be,bu,np.array(c,dtype=np.int64),N

def solve_four(task):
    a,r,regime,Y,allow=task;A,B,be,bu,c,N=build_four(*task)
    if len(c)==0:return a,r,regime,'empty',[]
    A=vstack([A,csc_matrix(c.reshape(1,-1))],format='csc');be=be+[14]
    trace=[];nodes=0
    def rec(B,bu,lo,hi):
        nonlocal nodes
        nodes+=1;bd,ce,x=solve(A,B,be,bu,c,True)
        if bd is None:trace.append(['leaf','infeasible',ce]);return
        if bd<14:trace.append(['leaf',str(bd),ce]);return
        frac=[(i,w) for i,w in enumerate(x) if N[i][0]=='x' and abs(w-round(w))>1e-7]
        if frac:
            i,w=max(frac,key=lambda q:min(q[1]%1,1-q[1]%1));k=int(np.floor(w))
            assert lo.get(i,0)<=k<hi.get(i,14)
            row=csc_matrix(([1],([0],[i])),shape=(1,len(c)),dtype=np.int64)
            trace.append(['split',i,k]);rec(vstack([B,row],format='csc'),bu+[k],lo,{**hi,i:k});rec(vstack([B,-row],format='csc'),bu+[-k-1],{**lo,i:k+1},hi);return
        # Integer row assignment: geometry is fixed; solve exact matching.
        values={i:round(float(w)) for i,w in enumerate(x) if N[i][0]=='x' and round(float(w))>0};base=[];rows=[]
        for i,v in values.items():_,e,b=N[i];base.extend([b]*v);rows.extend([S[e]]*v)
        assert len(base)==14 and sum(b.bit_count() for b in base)==28 and all((b&c).bit_count()<=1 for b,c in combinations(base,2))
        E,n=matching(base,rows)
        if E is not None:
            check(base,E,14);result={'base':base,'edges':E,'rows':rows,'profile':(a,r,regime)}
            Path('four14-witness.json').write_text(json.dumps(result));print('FOUND',result,flush=True);raise RuntimeError('F14 witness')
        trace.append(['nomatch',sorted(values.items()),n])
        # Exhaustive first differing positive coordinate; row total is 14.
        aa=dict(lo);bb=dict(hi);C=B;rhs=list(bu)
        for i,v in sorted(values.items()):
            row=csc_matrix(([1],([0],[i])),shape=(1,len(c)),dtype=np.int64)
            if aa.get(i,0)<v:rec(vstack([C,row],format='csc'),rhs+[v-1],aa,{**bb,i:v-1})
            if bb.get(i,14)>v:rec(vstack([C,-row],format='csc'),rhs+[-v-1],{**aa,i:v+1},bb)
            aa={**aa,i:v};bb={**bb,i:v};C=vstack([C,row,-row],format='csc');rhs=rhs+[v,-v]
    rec(B,bu,{},{});return a,r,regime,nodes,trace

if __name__=='__main__':
    assert __debug__;t=time.time();tasks=list(profiles());print('TASKS',len(tasks),'seconds',round(time.time()-t),flush=True)
    with open('four14.jsonl','w') as f,ProcessPoolExecutor(max_workers=3) as pool:
        for i,z in enumerate(pool.map(solve_four,tasks,chunksize=1)):
            f.write(json.dumps(z,separators=(',',':'))+'\n')
            if i%50==0:print('at',i,'seconds',round(time.time()-t),flush=True)
    print('PASS four14',len(tasks),'seconds',round(time.time()-t),flush=True)
