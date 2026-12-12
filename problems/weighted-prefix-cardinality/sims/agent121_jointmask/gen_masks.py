from masks import *
import json,sys
from concurrent.futures import ProcessPoolExecutor
from histpad_gen import task

def census(m,ks):
    M=[(f,r,safe(f,r))for z in product(range(3),repeat=5)for f in [sum(1<<i for i,t in enumerate(z,1)if t==1)]for r in [sum(1<<i for i,t in enumerate(z,1)if t==2)]if safe(f,r)in ks]
    bs=bases();H=Counter();out=[]
    for i,B in enumerate(bs):
        C=list(B)+(['b'*m]if m else []);rev=[w[::-1]for w in C]
        f0,r0=sp(C),sp(rev)
        if f0 is None or r0 is None:H['base-reject']+=1;continue
        ff,rr=pure_mask(f0),pure_mask(r0)
        for f,r,k in M:
            if ff&~f or rr&~r:continue
            if sp(C,f)is not None and sp(rev,r)is not None:out.append((i,f,r,k));H[k]+=1
    return out,H

if __name__=='__main__':
    import os,time
    S,m=int(sys.argv[1]),int(sys.argv[2]);ks=set(map(int,sys.argv[3].split(',')))
    name=f'{S}_{m}_{"-".join(map(str,sorted(ks)))}';start=time.time();fn='gen_masks_'+name+'.json'
    if os.path.exists(fn):R=json.load(open(fn))
    else:
        R,H=census(m,ks);json.dump(R,open(fn,'w'));print('mask census',H,'time',time.time()-start,flush=True)
    bs=bases();H=[tuple(sum(w.count('a')==a for w in b)for a in range(1,6))for b in bs]
    data=sorted({(H[i],f,r,k,S,m)for i,f,r,k in R});print('hist classes',len(data),flush=True)
    opened=set();C=Counter();workers=int(os.environ.get('WORKERS','1'))
    with ProcessPoolExecutor(max_workers=workers)as e:
        for j,(t,ok,st,U) in enumerate(e.map(task,data,chunksize=4),1):
            C[st]+=1
            if not ok:opened.add(t[:4])
            if j%100==0 or j==len(data):print(j,len(data),C,'elapsed',round(time.time()-start,1),flush=True)
    remaining=[t for t in R if (H[t[0]],*t[1:])in opened]
    json.dump(remaining,open('gen_open_'+name+'.json','w'));print('remaining',len(remaining),Counter(t[-1]for t in remaining),flush=True)
