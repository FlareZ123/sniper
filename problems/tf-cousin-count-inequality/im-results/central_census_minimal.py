"""Exact central C2-extension census of (finite 2-group, index-two character)."""
from collections import Counter, defaultdict
from central_extension_search import cocycle_space, masks, parity, lift, classes
import argparse
import time
import pickle


def subgroup(T, gens):
    H={0}; q=[0]
    for g in q:
        for s in gens:
            v=T[g][s]
            if v not in H:H.add(v);q.append(v)
    return H


def labels(T, outside):
    n=len(T);sq=[T[g][g] for g in range(n)];roots=Counter(sq)
    def order(g):
        k=1
        while g:g=sq[g];k*=2
        return k
    def compress(features):
        ordered=sorted(set(features));ids={f:i for i,f in enumerate(ordered)}
        return [ids[f] for f in features],tuple(ordered)
    base=[(outside[g],order(g),roots[g],sum(T[g][h]==T[h][g] for h in range(n))) for g in range(n)]
    c,history=compress(base); history=[history]
    while True:
        features=[(c[g],tuple(sorted(Counter((c[h],c[T[g][h]],T[g][h]==T[h][g]) for h in range(n)).items()))) for g in range(n)]
        d,f=compress(features);history.append(f)
        if len(set(d))==len(set(c)):
            c=d;break
        c=d
    return c,(tuple(history),tuple(sorted(Counter(c).items())))


def plan(T,c):
    n=len(T);counts=Counter(c);gens=[];H={0};steps=[]
    phi=subgroup(T,sorted({T[g][g] for g in range(n)})); modphi=set(phi)
    while len(H)<n:
        s=min((g for g in range(n) if g not in modphi),key=lambda g:(counts[c[g]],-len(subgroup(T,gens+[g])),g))
        gens.append(s);modphi=subgroup(T,list(phi)+gens);seen=set(H);q=sorted(H);tree=[];checks=[]
        for g in q:
            for j,a in enumerate(gens):
                h=T[g][a]
                if h not in seen:
                    seen.add(h);q.append(h);tree.append((g,j,h))
                else:checks.append((g,j,h))
        H=seen;steps.append((s,tree,checks,sorted(H)))
    return gens,steps


def equivalent(T,c,U,d,steps):
    buckets=defaultdict(list)
    for g,k in enumerate(d):buckets[k].append(g)
    def rec(k,M,gs,used):
        if k==len(steps):return True
        s,tree,checks,H=steps[k]
        for t in buckets[c[s]]:
            if t in used:continue
            a=gs+[t];N=M.copy();newused=used.copy();ok=True
            for g,j,h in tree:
                v=U[N[g]][a[j]]
                if v in newused or c[h]!=d[v]:ok=False;break
                N[h]=v;newused.add(v)
            if not ok or N[s]!=t:continue
            if any(U[N[g]][a[j]]!=N[h] for g,j,h in checks):continue
            if rec(k+1,N,a,newused):return True
        return False
    return rec(0,{0:0},[],{0})


def enumerate_lifts(T,gens,outside,cap,minimum_h=1):
    C,d=cocycle_space(T,gens);ms=masks(T,outside,C)
    for a in range(1<<d):
        h=0;fmin=None
        for y,lf,sp,f,sz in ms:
            if parity(a&lf):continue
            split=not any(parity(a&s) for s in sp);h+=2 if split else 1;F=f*(2 if split else 1)
            if fmin is None or F<fmin:fmin=F
        if fmin is not None and fmin<=cap and h>=minimum_h:
            yield a,h,fmin,lift(T,C,a,gens,outside)


def run(target,cap,pickle_path=None,verify=True):
    parents=[([[0,1],[1,0]],[1],[False,True],1,1)]
    for n in (1<<i for i in range(2,target.bit_length())):
        start=time.monotonic();buckets=defaultdict(list);count=0;violations=[];new=[]
        for ip,(T,gens,outside,h0,F0) in enumerate(parents):
            for a,h,F,(U,ug,uo) in enumerate_lifts(T,gens,outside,cap):
                count+=1
                if verify and n<=32:
                    cc=classes(U,uo);assert len(cc)==h and min(sum(not uo[g] for g in c) for _,c,_ in cc)==F
                colors,key=labels(U,uo)
                key=(h,F,key)
                for V,vg,vo,vh,vF,vc,vplan in buckets[key]:
                    if equivalent(V,vc,U,colors,vplan):break
                else:
                    ng,pl=plan(U,colors);entry=(U,ng,uo,h,F,colors,pl);buckets[key].append(entry);new.append(entry[:5])
                    if 4*(h-1)>F*F:
                        violations.append((len(new)-1,h,F,ip,a));print('VIOLATION',violations[-1],flush=True)
        parents=new
        print('CENSUS',n,'raw assignments',count,'types',len(new),'distribution',dict(sorted(Counter((F,h) for T,g,o,h,F in new).items())),'violations',violations,'seconds',round(time.monotonic()-start,2),flush=True)
        if pickle_path:
            with open(f'{pickle_path}-{n}.pkl','wb') as f:pickle.dump(new,f)
    return parents

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--order',type=int,default=128);p.add_argument('--fixed-cap',type=int,default=4);p.add_argument('--checkpoint');args=p.parse_args()
    assert args.order>=4 and args.order&(args.order-1)==0
    run(args.order,args.fixed_cap,args.checkpoint)
