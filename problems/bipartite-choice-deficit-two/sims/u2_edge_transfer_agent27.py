#!/usr/bin/env python3
"""Exact local minimal-star-forest diagnostics for four marks and two columns.
Only arithmetic is integer/Fraction. This is not a continuous-domain proof.
"""
from itertools import combinations, product
from functools import lru_cache
from fractions import Fraction as F
import random

LAM=F(1024,343)
MARKS=range(4)
EDGES=list(combinations(MARKS,2))

def edge(i,j): return ('x',min(i,j),max(i,j)) if i<4 and j<4 else ('c',min(i,j),max(i,j)-4)

@lru_cache(None)
def partitions(mask):
    if not mask: return ((),)
    i=(mask & -mask).bit_length()-1
    rest=mask^(1<<i)
    ans=[]
    sub=rest
    while True:
        block=sub|(1<<i)
        for p in partitions(rest^sub): ans.append((block,)+p)
        if sub==0: break
        sub=(sub-1)&rest
    return tuple(ans)

@lru_cache(None)
def structural_terms():
    ans=[]
    for blocks in partitions(63):
        opts=[]
        for b in blocks:
            vs=[i for i in range(6) if b>>i&1]
            if len(vs)==1:
                i=vs[0]
                if i>=4: break
                opts.append([((('a',i),),0,True),((('r',i),),1<<i,False)])
            else:
                o=[]
                for center in (vs[:1] if len(vs)==2 else vs):
                    if center>=4 and any(j>=4 and j!=center for j in vs): continue
                    leaves=[j for j in vs if j!=center]
                    opt=tuple(edge(center,j) for j in leaves)
                    loss=sum(1<<j for j in leaves if j<4) if len(vs)>=3 else 0
                    o.append((opt,loss,False))
                if not o: break
                opts.append(o)
        else:
            for choice in product(*opts):
                ls=0; marked=False; selected=[]
                for o,m,h in choice: selected.extend(o);ls|=m;marked|=h
                ans.append((tuple(selected),0 if marked else ls))
    assert len(set(ans))==len(ans)
    return tuple(ans)

def raw_product(rows,raw,conflicts):
    z=0
    for opts in product(*(raw[i] for i in rows)):
        ids=[o[0] for o in opts]
        if any(frozenset((i,j)) in conflicts for i,j in combinations(ids,2)): continue
        w=1
        for _,q in opts: w*=q
        z+=w
    return z

def evaluate(a,u,v,raw,edges,conflicts,D):
    weights={('a',i):a[i] for i in MARKS}
    weights.update({('c',i,0):u[i] for i in MARKS})
    weights.update({('c',i,1):v[i] for i in MARKS})
    weights.update({('x',i,j):edges.get((i,j),0) for i,j in EDGES})
    raws={m:raw_product([i for i in MARKS if m>>i&1],raw,conflicts) for m in range(16)}
    losses={m:sum(a[i] for i in MARKS if m>>i&1) for m in range(16)}
    # Common scale 343*D^7, since each forest monomial has at most six options.
    z=0
    for term,m in structural_terms():
        w=1; rr=0
        for k in term:
            if k[0]=='r':rr|=1<<k[1]
            else:w*=weights[k]
            if not w:break
        if w: z+=w*raws[rr]*(343*D-1024*losses[m])*D**(6-len(term))
    return F(z,343*D**7)

def exact_transfer_delta(a,u,v,raw,edges,conflicts,e,D):
    # Formula uses normalized masses. T_{ih} includes private attachments to fixed center f.
    j,k=e; f,h=[i for i in MARKS if i not in e]
    a,u,v=([F(q,D) for q in w] for w in (a,u,v))
    X=lambda i,j:F(edges.get(tuple(sorted((i,j))),0),D)
    r=[F(sum(w for _,w in raw[i]),D) for i in MARKS]
    x=X(j,k); s=a[j]+a[k]; t=sum(a)
    z=lambda i,centers:r[i]+sum(X(i,b) for b in centers)
    C=u[f]*v[h]+v[f]*u[h]
    E=C*(1-s+(LAM*s-1)*(z(j,(f,h))+z(k,(f,h))))
    B=C*(1-LAM*s)
    for leaf in e:
        for other,m in ((f,h),(h,f)):
            E+=(u[leaf]*u[other]*v[m]+v[leaf]*v[other]*u[m])*(LAM*(t-a[m])-1)
    for center,third in ((f,h),(h,f)):
        rho={i:z(i,(center,)) for i in (j,k,third)}
        def T(i,l):
            raw_i=[(q,F(w,D)) for q,w in raw[i]]+[(('attach',i,center),X(i,center))]
            raw_l=[(q,F(w,D)) for q,w in raw[l]]+[(('attach',l,center),X(l,center))]
            return sum(w1*w2 for (q1,w1),(q2,w2) in product(raw_i,raw_l) if frozenset((q1,q2)) not in conflicts)
        c=a[third]; p=X(j,third); q=X(k,third)
        H=c*(1-s-rho[j]-rho[k]-LAM*(p+q))+rho[third]*(1-s-LAM*c)+(LAM*(s+c)-1)*(T(j,third)+T(k,third))
        E+=u[center]*v[center]*H
        B+=u[center]*v[center]*(c+(1-LAM*(s+c))*rho[third])
    return x*E,x*x*B

def changed(a,u,v,raw,edges,conflicts,e,D,mode):
    x=edges[e]; ee=dict(edges);ee[e]=0; rr=[list(z) for z in raw]; cc=set(conflicts)
    j,k=e; jj=('new',j,k,j); kk=('new',j,k,k)
    if mode in ('j','conf','ind'): rr[j].append((jj,x))
    if mode in ('k','conf','ind'): rr[k].append((kk,x))
    if mode=='conf':cc.add(frozenset((jj,kk)))
    return evaluate(a,u,v,rr,ee,cc,D)

def random_model(rng,D):
    caps=[D]*4
    a=[0]*4
    for _ in range(rng.randrange(D//2,D+1)):
        i=rng.randrange(4);a[i]+=1;caps[i]-=1
    # Fill or partially fill both cross columns, then randomly insert internal edges and raw options.
    cols=[]
    for col in range(2):
        w=[0]*4
        for _ in range(rng.randrange(D//2,D+1) if rng.random()<.35 else D):
            avail=[i for i in MARKS if caps[i]]
            if not avail: break
            i=rng.choice(avail);w[i]+=1;caps[i]-=1
        cols.append(w)
    ee={e:0 for e in EDGES}
    for _ in range(rng.randrange(1,D+1)):
        avail=[e for e in EDGES if caps[e[0]] and caps[e[1]]]
        if not avail:break
        j,k=rng.choice(avail);ee[j,k]+=1;caps[j]-=1;caps[k]-=1
    raw=[[(('base',i),rng.randrange(caps[i]+1) if rng.random()<.4 else caps[i])] for i in MARKS]
    # Raw conflict graph arising by assigning each raw to one side of a covered dimer, or a private choice.
    labels=[rng.choice([(-1,0),(0,0),(0,1),(1,0),(1,1)]) for i in MARKS]
    conflicts={frozenset((('base',i),('base',j))) for i,j in EDGES if labels[i][0]>=0 and labels[i][0]==labels[j][0] and labels[i][1]!=labels[j][1]}
    return a,cols[0],cols[1],raw,ee,conflicts,D

def run(n=1000,seed=20261205):
    rng=random.Random(seed);total=0;conf_safe=0;opt_safe=0;all_unsafe=0;one_example=None;all_example=None;cond=0
    for i in range(n):
        a,u,v,raw,ee,H,D=random_model(rng,32)
        old=evaluate(a,u,v,raw,ee,H,D)
        safe=[]
        for e,x in ee.items():
            if not x:continue
            total+=1
            delta,b=exact_transfer_delta(a,u,v,raw,ee,H,e,D)
            pv=changed(a,u,v,raw,ee,H,e,D,'conf');pi=changed(a,u,v,raw,ee,H,e,D,'ind')
            assert old-pv==delta,(i,e,old,pv,delta)
            assert pi-pv==b,(i,e,pi,pv,b)
            j,k=e; aa=F(a[j]+a[k],D); outs=[h for h in MARKS if h not in e]
            R=lambda i:sum(w for _,w in raw[i])+sum(w for e2,w in ee.items() if i in e2)
            if aa>=1/LAM and all(aa+LAM*F(a[h],D)<=1 for h in outs) and all(F(R(j)+R(k)-2*x,D)+(LAM-1)*F(sum(ee[tuple(sorted((b,h)))] for b in e),D)<=1-aa for h in outs):
                cond+=1;assert delta>=0
            if delta>=0:conf_safe+=1
            opts=[pv,pi]+[changed(a,u,v,raw,ee,H,e,D,m) for m in ('none','j','k')]
            ok=min(opts)<=old;safe.append(ok)
            if ok:opt_safe+=1
            if not ok and one_example is None:one_example=(a,u,v,raw,ee,H,D,e,old,opts)
        if safe and not any(safe):
            all_unsafe+=1
            if all_example is None:all_example=(a,u,v,raw,ee,H,D,old)
    print('terms',len(structural_terms()),'models',n,'edges',total,'conf_safe',conf_safe,'some_safe',opt_safe,'all_edges_unsafe_models',all_unsafe,'strong_sufficient_condition',cond)
    print('one unsafe example',one_example)
    print('all unsafe example',all_example)

def verify_global_obstructions():
    D=1000
    a=[350,390,250,10];u=[293,282,10,415];v=[302,281,1,416];r=[15,7,739,159]
    x={e:40 if e==(0,1) else 0 for e in EDGES};raw=[[(('base',i),w)] for i,w in enumerate(r)]
    old=evaluate(a,u,v,raw,x,set(),D)
    assert old==F(9542864619490373,122500000000000000)
    assert sum(a)==sum(u)==sum(v)==D
    for i in MARKS:
        C=D-a[i]
        assert a[i]+u[i]+v[i]+r[i]+sum(w for p,w in x.items() if i in p)==D
        assert min(a[i],u[i],v[i])>0 and 5*C*D+1029*a[i]*D-3072*a[i]*C<0
    expected=[F(30628048836141,6699218750000000),F(40301193991033,10718750000000000),
              F(60910018465259,26796875000000000),F(15660323239311,10718750000000000),
              F(12026798580331,10718750000000000)]
    for mode,gap in zip(('none','j','k','conf','ind'),expected):
        assert gap>0 and changed(a,u,v,raw,x,set(),(0,1),D,mode)-old==gap
    R=[r[i]+sum(w for p,w in x.items() if i in p) for i in MARKS]
    recoupled=[[(('base',i),R[i])] for i in MARKS]
    star={frozenset((('base',i),('base',3))) for i in range(3)}
    z=evaluate(a,u,v,recoupled,{},star,D)
    assert z==F(5818403046247051,85750000000000000)<old
    print('single-edge five-replacement obstruction and positive recoupling PASS')

    a=[258,299,433,10];u=[253,203,5,539];v=[268,277,5,450];r=[3,3,557,1]
    x={e:218 if e==(0,1) else 0 for e in EDGES};raw=[[(('base',i),w)] for i,w in enumerate(r)]
    R=[r[i]+sum(w for p,w in x.items() if i in p) for i in MARKS]
    assert sum(a)==sum(u)==sum(v)==D
    for i in MARKS:
        C=D-a[i]
        assert a[i]+u[i]+v[i]+R[i]==D
        assert min(a[i],u[i],v[i])>0 and 5*C*D+1029*a[i]*D-3072*a[i]*C<0
    old=evaluate(a,u,v,raw,x,set(),D)
    assert old==F(899795891414184329,10718750000000000000)
    cases=[]
    # Enumerate precisely the disjoint complete-bipartite component graphs.
    for b in range(64):
        edges={e for k,e in enumerate(EDGES) if b>>k&1}
        remain=set(MARKS);valid=True
        while remain:
            root=min(remain);colour={root:0};stack=[root]
            while stack and valid:
                i=stack.pop()
                for j in MARKS:
                    if tuple(sorted((i,j))) not in edges:continue
                    if j in colour:
                        if colour[j]==colour[i]:valid=False;break
                    else:colour[j]=1-colour[i];stack.append(j)
            if not valid:break
            if any(colour[i]!=colour[j] and (i,j) not in edges for i,j in combinations(sorted(colour),2)):
                valid=False;break
            remain.difference_update(colour)
        if not valid:continue
        H={frozenset((('base',i),('base',j))) for i,j in edges}
        for m in range(16):
            raw=[[(('base',i),R[i]*(m>>i&1))] for i in MARKS]
            val=evaluate(a,u,v,raw,{},H,D)
            assert val>old
            cases.append((val,b,m))
    assert len(cases)==464
    assert min(cases)==(F(1525041727612013,17150000000000000),0,7)
    assert min(cases)[0]-old==F(13338797085830949,2679687500000000000)
    print('global recoupling dominance obstruction PASS, 464 exact endpoint cases')

if __name__=='__main__':
    import sys
    verify_global_obstructions()
    run(int(sys.argv[1]) if len(sys.argv)>1 else 1000)
