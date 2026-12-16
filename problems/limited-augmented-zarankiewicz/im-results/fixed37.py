#!/usr/bin/env python3
"""Exact support profiles for one five-row and at most one three-row.
For m=12,target=12, or m=14,target=14, exact occupied mass determines
all exceptional rows. The remaining rows have occupied size four.
Enumerate their absent/unique/repeated profiles modulo the stabilizer
of the fixed exceptional supports; check exact rational LP certificates.
"""
from high37 import *
from highbranch37 import matching
from four37 import S,E,PP,bits,act
from itertools import permutations
from collections import Counter
from pathlib import Path

PERMS=list(permutations(range(6)))

def descriptors(supports):
    n=len(supports);contain={H:sum(1<<i for i,s in enumerate(supports) if s&H==H) for H in G.ss}
    ep=[(i,j) for i,s in enumerate(supports) for j in SCOLS[s]];out=[]
    for k,(i,j) in enumerate(ep):
        for p,q in ep[k+1:]:
            A,B=supports[i],supports[p];end=(1<<i)|(1<<p);w=0;v=0;ho=False
            if i==p:
                ho=True
                for l in SCOLS[A]:
                    if l not in (j,q):w|=contain[(1<<j)|(1<<q)|(1<<l)]
            elif j==q:
                C=A&B
                if C==1<<j:pass
                elif C.bit_count()==2:v=C;w=contain[C]
                else:continue
            else:
                if A>>q&1 and B>>j&1:continue
                for l in SCOLS.get(A&B,()):
                    if l not in (j,q):w|=contain[(1<<j)|(1<<q)|(1<<l)]
            out.append((i,j,p,q,end,w&~end,w&end,v,ho))
    return contain,out

def cases(m,target):
    assert (m,target) in ((12,12),(14,14))
    # Fix omitted column 0 of the unique size-five row; 3-row either
    # contains it or does not, and these are its two stabilizer orbits.
    return [(62,)] if m==12 else [(62,7),(62,14)]

def profiles(m,target,fixed):
    supports=S+fixed;fixedmask=((1<<len(fixed))-1)<<15
    contain,DESC=descriptors(supports)
    autos=[pp for p,pp in zip(PERMS,PP) if all(sum(1<<p[j] for j in SCOLS[s])==s for s in fixed)]
    krows=m-len(fixed);todo=set(range(1,1<<15));stats=Counter()
    while todo:
        a=min(todo);images=[act(a,p) for p in autos];todo.difference_update(images);stats['present_orbits']+=1
        k=a.bit_count()
        if k>krows:continue
        es=list(bits(a));auto=[p for p,b in zip(autos,images) if b==a];present=a|fixedmask;all_es=list(bits(present))
        uncovered=[p for p in P if not contain[p]&present]
        if len(uncovered)>1:continue
        cand=set(sum(1<<e for e in rr) for k0 in range(krows-k+1) if k0 or k==krows for rr in combinations(es,k0))
        desc=[d for d in DESC if d[4]&present==d[4] and not d[5]&present]
        while cand:
            r=min(cand);cand.difference_update(act(r,p) for p in auto);stats['status_orbits']+=1
            for regime in (0,1):
                if regime and uncovered:continue
                t=(14-m)//2+regime;s=regime
                y=[d for d in desc if not d[6]&r and (not d[7] or (not regime and (not uncovered or uncovered[0]==d[7])))]
                allow=[0]*len(supports)
                for e,j,f,q,*_ in y:allow[e]|=1<<j;allow[f]|=1<<q
                # If >=2 forced base columns in a repeated support, the base has a rectangle.
                if any((supports[e]^allow[e]).bit_count()>1 for e in bits(r)):continue
                need=[(supports[e]^allow[e]).bit_count() for e in all_es]
                if max(need)>2+int(t>0) or sum(n==3 for n in need)>t:continue
                # Every used base pair must have a host containing it AND the forced columns.
                miss=[p for p in P if not any(p&supports[e]==p and (p|(supports[e]^allow[e])).bit_count()<=2+int(t>0) for e in all_es)]
                if len(miss)>1-regime:continue
                stats['after_endpoint_filter']+=1
                yield m,target,fixed,a,r,regime,y,allow
    print('PROFILE_STATS',m,target,fixed,dict(stats),flush=True)

def model(m,target,fixed,a,r,regime,Y,allow):
    supports=S+fixed;present=a|(((1<<len(fixed))-1)<<15);es=list(bits(present));t=(14-m)//2+regime;s=regime;X=[]
    for e in es:
        v=supports[e];need=v^allow[e]
        for b in G.ss:
            d=b.bit_count()
            if b&v!=b or b&need!=need or d>3 or d==3 and not t or d==1 and not s:continue
            X.append((e,b))
    ep=sorted({(e,j) for e,b in X for j in SCOLS[supports[e]] if not b>>j&1});ep0=set(ep)
    Y=[d for d in Y if (d[0],d[1]) in ep0 and (d[2],d[3]) in ep0]
    eq=[('ep',e,j) for e,j in ep]+[('total',),('triple',),('single',)]+[('unique',e) for e in es if not r>>e&1]
    be=[0]*len(ep)+[m,t,s]+[1 for e in es if not r>>e&1]
    ineq=[('pair',p) for p in P]+[('repeat',e) for e in es if r>>e&1]
    bu=[1]*15+[-2 for e in es if r>>e&1]
    for p in P:
        if any(d[7]==p for d in Y):ineq.append(('vert',p));bu.append(2)
    for e,j,f,q,_,_,_,v,ho in Y:
        if ho:ineq.append(('hor',e,j,q));bu.append(0)
    en={a:i for i,a in enumerate(eq)};un={a:i for i,a in enumerate(ineq)}
    A=[];B=[];N=[];c=[]
    for e,b in X:
        v=supports[e];aa={en['ep',e,j]:-1 for j in SCOLS[v] if not b>>j&1};aa[en['total',]]=1
        if b.bit_count()==3:aa[en['triple',]]=1
        if b.bit_count()==1:aa[en['single',]]=1
        if ('unique',e) in en:aa[en['unique',e]]=1
        bb={un['pair',p]:1 for p in P if p&b==p}
        if ('repeat',e) in un:bb[un['repeat',e]]=-1
        for p in P:
            if p&b==p and ('vert',p) in un:bb[un['vert',p]]=2
        for j,q in combinations(SCOLS[v],2):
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

def solve_fixed(task):
    m,target,fixed,a,r,regime,Y,allow=task;A,B,be,bu,c,N=model(*task);supports=S+fixed
    if len(c)==0:return fixed,a,r,regime,'empty',[]
    A=vstack([A,csc_matrix(c.reshape(1,-1))],format='csc');be=be+[target]
    trace=[];nodes=0
    def rec(B,bu,lo,hi):
        nonlocal nodes
        nodes+=1;bd,ce,x=solve(A,B,be,bu,c,True)
        if bd is None:trace.append(['leaf','infeasible',ce]);return
        if bd<target:trace.append(['leaf',str(bd),ce]);return
        frac=[(i,w) for i,w in enumerate(x) if N[i][0]=='x' and abs(w-round(w))>1e-7]
        if frac:
            i,w=max(frac,key=lambda q:min(q[1]%1,1-q[1]%1));k=int(np.floor(w))
            assert lo.get(i,0)<=k<hi.get(i,m)
            row=csc_matrix(([1],([0],[i])),shape=(1,len(c)),dtype=np.int64)
            trace.append(['split',i,k]);rec(vstack([B,row],format='csc'),bu+[k],lo,{**hi,i:k});rec(vstack([B,-row],format='csc'),bu+[-k-1],{**lo,i:k+1},hi);return
        values={i:round(float(w)) for i,w in enumerate(x) if N[i][0]=='x' and round(float(w))>0};base=[];rows=[]
        for i,v in values.items():_,e,b=N[i];base.extend([b]*v);rows.extend([supports[e]]*v)
        assert len(base)==m and sum(b.bit_count() for b in base)==(3*m+15)//2 and all((b&c).bit_count()<=1 for b,c in combinations(base,2))
        E,n=matching(base,rows)
        if E is not None:
            from exact37 import check
            check(base,E,target);result={'base':base,'edges':E,'rows':rows,'profile':(fixed,a,r,regime)}
            Path(f'fixed{m}-witness.json').write_text(json.dumps(result));print('FOUND',result,flush=True);raise RuntimeError('witness')
        trace.append(['nomatch',sorted(values.items()),n])
        aa=dict(lo);bb=dict(hi);C=B;rhs=list(bu)
        for i,v in sorted(values.items()):
            row=csc_matrix(([1],([0],[i])),shape=(1,len(c)),dtype=np.int64)
            if aa.get(i,0)<v:rec(vstack([C,row],format='csc'),rhs+[v-1],aa,{**bb,i:v-1})
            if bb.get(i,m)>v:rec(vstack([C,-row],format='csc'),rhs+[-v-1],{**aa,i:v+1},bb)
            aa={**aa,i:v};bb={**bb,i:v};C=vstack([C,row,-row],format='csc');rhs=rhs+[v,-v]
    rec(B,bu,{},{});return fixed,a,r,regime,nodes,trace

if __name__=='__main__':
    assert __debug__;m,target=map(int,sys.argv[1:]);t=time.time();tasks=[v for f in cases(m,target) for v in profiles(m,target,f)];print('TASKS',len(tasks),'seconds',round(time.time()-t),flush=True)
    with open(f'fixed{m}.jsonl','w') as f,ProcessPoolExecutor(max_workers=2) as pool:
        for i,z in enumerate(pool.map(solve_fixed,tasks,chunksize=1)):
            f.write(json.dumps(z,separators=(',',':'))+'\n')
            if i%50==0:print('at',i,'seconds',round(time.time()-t),flush=True)
    print('PASS fixed',m,len(tasks),'seconds',round(time.time()-t),flush=True)
