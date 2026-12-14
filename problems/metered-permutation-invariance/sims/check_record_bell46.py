#!/usr/bin/env python3
import itertools as it, subprocess,random,sys,os
from functools import lru_cache
exe=sys.argv[1] if len(sys.argv)>1 else '/tmp/a46/record_bell46'
@lru_cache(None)
def partitions(a):
    out=[]
    def rec(b,k):
        if len(b)==a:out.append(tuple(b));return
        for x in range(k+1):rec(b+[x],max(k,x+1))
    rec([],0);return {v:i for i,v in enumerate(out)}
def projector(p,q):
    off=[];total=0
    for M in range(1<<p):
        off.append(total);a=M.bit_count();total+=len(partitions(a))*q**(p-a)
    def project(Q,n):
        run=0;blocks=[];d={};M=0;mn=p
        age={x:a for a,x in enumerate(Q)}
        for x in range(n):
            if x not in age:run+=1;continue
            a=age[x]
            if run==0:
                M|=1<<a
                if a<mn:blocks.append([]);mn=a
                blocks[-1].append(a)
            else:d[a]=min(run-1,q-1)
        blocks.reverse();group={a:j for j,block in enumerate(blocks) for a in block}
        rgs=tuple(group[a] for a in sorted(group));rank=partitions(len(rgs))[rgs]
        code=sum(d[a]*q**j for j,a in enumerate(sorted(d)))
        return off[M]+rank*q**len(d)+code
    return total,project

def check(n,t,q,seed):
    rng=random.Random(seed);PP=[projector(p,q) for p in range(t+1)]
    f=[[rng.randint(-80,80) for _ in range(total)] for total,_ in PP]
    result=[[10**9]*total for total,_ in PP];literal=0
    for p,(total,proj) in enumerate(PP):
        pr1=PP[min(p+1,t)][1]
        for Q in it.permutations(range(n),p):
            occ=set(Q);S=0
            for x in range(n):
                y=next((y for y in range(x,-1,-1) if y not in occ),None)
                if y is None:continue
                q1=Q+(y,) if p<t else Q[1:]+(y,)
                S+=f[min(p+1,t)][pr1(q1,n)]
            z=proj(Q,n);result[p][z]=min(result[p][z],S);literal+=1
    inp='\n'.join(' '.join(map(str,v)) for v in f)+'\n'
    out=subprocess.check_output([exe,str(n),str(t),str(q),'1','1','1','1','oracle'],input=inp.encode(),env={**os.environ,'OMP_NUM_THREADS':'1'}).decode().splitlines()
    actual=[list(map(int,l.split())) for l in out[t+1:]]
    assert actual==result,(n,t,q,[(p,next((i for i,(a,b) in enumerate(zip(x,y)) if a!=b),None)) for p,(x,y) in enumerate(zip(actual,result)) if x!=y])
    return sum(len(x) for x in result),literal
cnt=rows=literal=0
for n in range(2,9):
    for t in range(1,min(n,6)):
        for q in range(1,n-t+1):
            r,l=check(n,t,q,460900+cnt);cnt+=1;rows+=r;literal+=l
print('PASS',cnt,'configurations,',rows,'projected rows,',literal,'literal queues')
