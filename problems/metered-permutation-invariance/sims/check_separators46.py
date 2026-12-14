#!/usr/bin/env python3
import itertools as it, subprocess,random,sys,os
exe=sys.argv[1] if len(sys.argv)>1 else '/tmp/a46/separators46'

def projector(p,q,K):
    k=min(p,K); off={};total=0
    def generate(m,a):
        nonlocal total
        if a==k:
            base=q+1+sum(map(len,m[:-1]));key=tuple(map(tuple,m));off[key]=(total,base);total+=base**(p-k);return
        for r in range(q):
            for j in range(len(m[r])+1):
                m[r].insert(j,a);generate(m,a+1);m[r].pop(j)
        m[q].append(a);generate(m,a+1);m[q].pop()
    generate([[] for _ in range(q+1)],0)
    def project(Q,n):
        m=[[] for _ in range(q+1)];d=[-1]*(p-k);r=slot=0
        age={x:a for a,x in enumerate(Q)}
        for x in range(n):
            if x not in age:
                if r<q:r+=1;slot+=1
            elif age[x]<k:
                m[r].append(age[x]);slot+=r<q
            else:d[age[x]-k]=slot
        m[q].sort();base_offset,b=off[tuple(map(tuple,m))]
        return base_offset+sum(x*b**j for j,x in enumerate(d))
    return total,project

def check(n,t,q,K,seed):
    rng=random.Random(seed)
    PP=[projector(p,q,K) for p in range(t+1)]
    f=[[rng.randint(-80,80) for _ in range(total)] for total,_ in PP]
    result=[[10**9]*total for total,_ in PP]
    literal=0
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
    out=subprocess.check_output([exe,str(n),str(t),str(q),str(K),'1','1','1','1','oracle'],input=inp.encode(),env={**os.environ,'OMP_NUM_THREADS':'1'}).decode().splitlines()
    actual=[list(map(int,l.split())) for l in out[t+2:]]
    assert actual==result,(n,t,q,K,[(p,next((i for i,(a,b) in enumerate(zip(x,y)) if a!=b),None)) for p,(x,y) in enumerate(zip(actual,result)) if x!=y])
    return sum(len(x) for x in result),literal

cnt=rows=literal=0
for n in range(2,8):
    for t in range(1,min(n,5)):
        for q in range(1,n-t+1):
            for K in sorted(set([0,1,min(2,t),t])):
                r,l=check(n,t,q,K,463000+cnt);cnt+=1;rows+=r;literal+=l
print('PASS',cnt,'configurations,',rows,'projected rows,',literal,'literal queues')
