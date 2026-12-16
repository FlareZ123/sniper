"""Full-family marked hits and shape-conditioned recovery incidence.
All rows are necessary for the one-hot shape selector; no canonical assumption.
"""
import os
from collections import Counter,defaultdict
from check_golden_switch_cover_agent51 import states

def read_table(path,code):
    out={}
    with open(path) as f:
        for line in f:
            h=line.split();assert h[0]=='H' and len(h)==16
            e,a,b,*rest=map(int,h[1:]);g=tuple(rest[:8]);D=tuple(rest[8:11]);n=rest[11]
            assert e==code and g[0]==1 and D[0]>=D[1]>=D[2]>=0 and D[0]<=sum(g)-1
            key=(g,a,b);assert key not in out
            caps={}
            for _ in range(n):
                x=list(map(int,next(f).split()));assert len(x)==7
                k=tuple(x[:4]);c=tuple(x[4:]);assert k not in caps and c[0]>=c[1]>=c[2]>=0
                caps[k]=c
            out[key]=(D,caps)
    assert out
    return out

def add_mark_rows(S,lin,r,q,e,orb,omega,shape_lam):
    tab=read_table(os.environ['AGENT93_MARK_RECOVERY_TABLE'],e)
    sel=[x for g,a,b,x in shape_lam];vals=[tab[g,a,b]for g,a,b,x in shape_lam]
    D=[z[0]for z in vals];cap=[z[1]for z in vals];n=len(sel);assert n
    sizes=Counter(orb.values());cliques=Counter();clique_states=defaultdict(list)
    before=len(S.rows);hitrows=0
    for A,L in sorted(sizes.items()):
        if not A:continue
        a=omega[A];groups=defaultdict(list);isclique=A.bit_count()==a
        if isclique:cliques[a]+=L
        for u in range(r-a+1):
            for v in range(q-a+1):
                for p in states(r,q,u,v):
                    key=(a,u,v,p);x=S.var(('fixed-overlap',A,u,v,p))
                    allowed=tuple(i for i,c in enumerate(cap)if key in c)
                    groups[allowed].append(x)
                    if isclique:clique_states[key].append(x)
        for allowed,xs in groups.items():
            if len(allowed)<n:
                S.add(lin(*[(1,x)for x in xs],*[(-L,sel[i])for i in allowed]));hitrows+=1
    # Aggregate only states of the same mark size and identical capacity vector
    # across every retained shape and all three nested demand thresholds.
    groups=defaultdict(list)
    for key,xs in sorted(clique_states.items()):
        a=key[0];cv=tuple(c.get(key,(0,0,0))for c in cap)
        groups[a,cv].extend(xs)
    incid=[[],[],[]];made=0;rows=0
    for i,((a,cv),xs)in enumerate(groups.items()):
        N=cliques[a];prev=None
        for d in range(3):
            v=tuple(z[d]for z in cv);mx=max(v)
            if mx==0:break
            y=S.var(('mark-recovery-incidence',i,d+1));S.add(y,N*mx);made+=1;incid[d].append(y)
            # Exact upper envelope of y<=cap(selected shape)*W for integer
            # one-hot shapes, and all breakpoints of its lifted linear relaxation.
            for k in sorted({0,*v}):
                S.add(lin((1,y),*[(-k,x)for x in xs if k],*[(-N*(c-k),sel[j])for j,c in enumerate(v)if c>k]));rows+=1
            if prev is not None:S.add(lin((1,y),(-1,prev)));rows+=1
            prev=y
    for d in range(3):
        if any(z[d]for z in D):
            S.add(lin(*[(z[d],sel[i])for i,z in enumerate(D)if z[d]],*[(-1,y)for y in incid[d]]));rows+=1
    print('MARK RECOVERY',r,q,e,'shapes',n,'hit rows',hitrows,'groups',len(groups),'incidence vars',made,'incidence rows',rows,'total new rows',len(S.rows)-before,flush=True)
