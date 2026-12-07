"""Option-specific switch-pattern populations.

Each maximal mask is a safe upper set of recoveries of a single mark clique.
The disaggregated state population is an exact necessary relaxation of one
actual attachment option and one common-neighborhood pattern per mark clique.
"""
import os
from collections import Counter,defaultdict
from itertools import combinations
from check_golden_switch_cover_agent51 import states

def read_table(path,code):
    out=defaultdict(list)
    with open(path) as f:
        for line in f:
            h=line.split();assert h[0]=='O' and len(h)==14
            e,a,b,*rest=map(int,h[1:]);g=tuple(rest[:8]);m,n=rest[8:]
            assert e==code and g[0]==1 and 0<=m<=127 and n>0
            d=next(f).split();assert d[0]=='D' and len(d)==1+2*m
            switches=tuple((int(d[1+2*i]),int(d[2+2*i]))for i in range(m))
            assert len({s for s,j in switches})==m and all(0<s<127 and 1<=j<=3 for s,j in switches)
            tab={}
            for _ in range(n):
                p=next(f).split();assert p[0]=='P'
                A,u,v,w,k=map(int,p[1:6]);assert k>0 and len(p)==6+2*k
                masks=tuple(sorted(int(p[6+2*i])+(int(p[7+2*i])<<64)for i in range(k)))
                assert len(set(masks))==k and all(0<=x<(1<<m)for x in masks)
                assert all(x&y!=x for x in masks for y in masks if x!=y)
                key=A,u,v,w;assert key not in tab;tab[key]=masks
            out[g,a,b].append((switches,tab))
    assert out
    return out

def families(switches):
    m=len(switches);full=(1<<m)-1
    if m<=10:return range(1,full+1)
    H={full,*[1<<i for i in range(m)]}
    if m<=20:H.update((1<<i)|(1<<j)for i,j in combinations(range(m),2))
    for k in range(1,7):
        for d in range(1,4):
            for op in ('eq','le','ge'):
                mask=sum(1<<i for i,(s,j)in enumerate(switches)
                         if j>=d and (s.bit_count()==k if op=='eq' else s.bit_count()<=k if op=='le' else s.bit_count()>=k))
                H.add(mask)
    for d in range(1,4):H.add(sum(1<<i for i,(s,j)in enumerate(switches)if j>=d))
    return sorted(H-{0})

def add_pattern_rows(S,lin,r,q,e,orb,omega,shape_lam):
    tab=read_table(os.environ['AGENT93_PATTERN_RECOVERY_TABLE'],e)
    mode=os.environ.get('AGENT93_PATTERN_MODE','population')
    assert mode in ('population','cuts')
    sizes=Counter(orb.values());N=Counter();state_vars=defaultdict(list)
    for A,L in sorted(sizes.items()):
        a=A.bit_count()
        if not a or omega[A]!=a:continue
        N[a]+=L
        for u in range(r-a+1):
            for v in range(q-a+1):
                for p in states(r,q,u,v):
                    state_vars[a,u,v,p].append(S.var(('fixed-overlap',A,u,v,p)))
    before=len(S.rows);before_vars=len(S.indices)
    # Exact disjunction over the previously merged shape/attachment alternatives.
    opts=[];optvars=[]
    for g,a,b,sel in shape_lam:
        options=tab[g,a,b];assert options
        unique=[];seen=set()
        for sw,z in options:
            key=sw,tuple(sorted(z.items()))
            if key not in seen:seen.add(key);unique.append((sw,z))
        ids=[]
        for sw,z in unique:
            i=len(opts);opts.append((sw,z));ids.append(i)
            x=sel if len(unique)==1 else S.var(('pattern-option',i))
            if len(unique)>1:S.add(x,1)
            optvars.append(x)
        if len(unique)>1:S.eq(lin(*[(1,optvars[i])for i in ids],(-1,sel)))
    # The exterior table is also necessary for nonclique subsets: such a
    # subset contains a clique of size omega, whose common neighborhood
    # contains that of the subset. All support tests are hereditary.
    extrows=0
    if os.environ.get('AGENT93_PATTERN_EXTERIOR')=='1':
        for A,L in sorted(sizes.items()):
            if not A or A.bit_count()==omega[A]:continue
            a=omega[A];groups=defaultdict(list)
            for u in range(r-a+1):
                for v in range(q-a+1):
                    for p in states(r,q,u,v):
                        z=(a,u,v,p);allowed=tuple(i for i,(_,c) in enumerate(opts) if z in c)
                        groups[allowed].append(S.var(('fixed-overlap',A,u,v,p)))
            for allowed,xs in groups.items():
                if len(allowed)<len(opts):
                    S.add(lin(*[(1,x)for x in xs],*[(-L,optvars[i])for i in allowed]));extrows+=1
    # Compress states with identical maximal-mask support for every option.
    # This preserves the complete population relaxation and every old moment.
    groups=defaultdict(list)
    for z,xs in sorted(state_vars.items()):
        sig=(z[0],tuple(c.get(z,())for sw,c in opts))
        groups[sig].extend(xs)
    groups=list(groups.items())
    by_size=[defaultdict(list)for _ in opts]
    by_switch=[[[]for _ in sw]for sw,c in opts]
    cut_groups=[[]for _ in opts]
    popvars=0
    for j,((a,options),xs)in enumerate(groups):
        allvars=[]
        for i,masks in enumerate(options):
            if not masks:continue
            if mode=='cuts':
                x=S.var(('pattern-state-pop',i,j));S.add(x,N[a])
                allvars.append(x);by_size[i][a].append(x);cut_groups[i].append((x,masks));popvars+=1
            else:
                for mask in masks:
                    x=S.var(('pattern-mask-pop',i,j,mask));S.add(x,N[a])
                    allvars.append(x);by_size[i][a].append(x);popvars+=1
                    for k in range(len(by_switch[i])):
                        if mask>>k&1:by_switch[i][k].append(x)
        S.eq(lin(*[(1,x)for x in allvars],*[(-1,x)for x in xs]))
    ncuts=0
    for i,((sw,z),sel)in enumerate(zip(opts,optvars)):
        for a,n in sorted(N.items()):
            S.eq(lin(*[(1,x)for x in by_size[i][a]],(-n,sel)))
        if mode=='population':
            for xs in by_switch[i]:
                S.add(lin((1,sel),*[(-1,x)for x in xs]));ncuts+=1
        else:
            gs=cut_groups[i];dedup={}
            for H in families(sw):
                caps=tuple(max((m&H).bit_count()for m in masks)for x,masks in gs)
                dedup[caps]=max(dedup.get(caps,0),H.bit_count())
            for caps,d in dedup.items():
                S.add(lin((d,sel),*[(-c,x)for c,(x,ms)in zip(caps,gs)if c]));ncuts+=1
    print('PATTERN RECOVERY',r,q,e,'mode',mode,'options',len(opts),'state groups',len(groups),'population vars',popvars,'coverage rows',ncuts,'nonclique exterior rows',extrows,'new vars',len(S.indices)-before_vars,'new rows',len(S.rows)-before,flush=True)
