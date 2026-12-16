#!/usr/bin/env python3
import argparse
from collections import defaultdict, Counter
from mask_forest_automaton137 import Automaton

def minimize(A):
    d=A.d; n=len(A.profiles)
    dead={v:n+v for v in range(2*d+1)}
    states=[list(A.by_v[v])+[dead[v]] for v in range(2*d+1)]
    sort={i:v for v,ss in enumerate(states) for i in ss}
    def trans(label,a,b):
        v=sort[a]+(label=='V')
        if a>=n or b>=n:return dead[v]
        x=A.node(label,a,b)
        return dead[v] if x is None else x
    def flag(i):return (i<n and A.accepts(i),i<n and A.accepts(i,True))
    def refine(sigs):
        classes={};mapping={}
        for v,ss in enumerate(states):
            for i in ss:
                sig=sigs(i)
                if sig not in classes:classes[sig]=len(classes)
                mapping[i]=classes[sig]
        return mapping
    c=refine(lambda i:(sort[i],flag(i)))
    while True:
        def sig(i):
            v=sort[i];s=[v,flag(i),c[i]]
            if v==0:
                for b in states[0]:s.extend((c[trans('R',i,b)],c[trans('R',b,i)]))
                for a in range(2*d):
                    for j in states[a]:s.append(c[trans('V',j,i)])
            if v<2*d:
                for b in states[0]:s.append(c[trans('V',i,b)])
            return tuple(s)
        c2=refine(sig)
        if c2==c:break
        c=c2
        print('min refinement',len(set(c.values())),flush=True)
    groups=defaultdict(list)
    for i,cl in c.items():groups[cl].append(i)
    reps={cl:min(ss) for cl,ss in groups.items()}
    print('min groups',len(groups),'by sort',dict(Counter(sort[i] for i in reps.values())),flush=True)
    # produce equations in minimized states, including dead
    eq=defaultdict(Counter)
    clsort={cl:sort[i] for cl,i in reps.items()}
    pure=[cl for cl,v in clsort.items() if not v]
    for a,i in reps.items():
        v=sort[i]
        for b in pure:
            j=reps[b]
            if not v:
                q=c[trans('R',i,j)]
                eq[q][tuple(sorted((a,b)))]+=1
            if v<2*d:
                q=c[trans('V',i,j)]
                eq[q][tuple(sorted((a,b)))]+=1
    start=c[A.empty]
    accept={cl for cl,i in reps.items() if flag(i)[0]}
    print('empty',start,'accept',accept,'dead classes',[c[dead[v]] for v in range(2*d+1)])
    for cl in sorted(groups):
        print('F'+str(cl),'sort',clsort[cl],'group',len(groups[cl]),'=',int(cl==start),'+ z *', ' + '.join((str(m)+'*' if m!=1 else '')+'F'+str(a)+'*F'+str(b) for (a,b),m in sorted(eq[cl].items())))
    return c,groups,eq,start,accept,clsort

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('d',type=int);a=p.parse_args()
    A=Automaton(a.d);ok,_=A.close(verbose=False);assert ok
    minimize(A)
