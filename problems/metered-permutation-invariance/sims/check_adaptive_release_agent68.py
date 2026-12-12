#!/usr/bin/env python3
"""Independent literal queue diagnostic for exact adaptive release quotient."""
import itertools as it
import math,os,re,subprocess,sys
from collections import defaultdict

def key(q,n,K,r):
    p=len(q);occ=set(q);holes=sorted(set(range(n))-occ)[:K];h=holes[-1]
    mask=sum(1<<j for j,x in enumerate(q) if x<=h)
    hm=sum(1<<x for x in holes)
    vis=tuple(sorted((j for j,x in enumerate(q) if x<=h),key=q.__getitem__))
    hid=tuple(q[j] for j in range(min(r,p)) if q[j]>h)
    return mask,hm,vis,hid

def expected_size(n,p,K,r):
    r=min(p,r)
    return sum(math.comb(v+K-1,K-1)*sum(math.comb(r,a)*math.comb(p-r,v-a)*math.factorial(v)*math.perm(n-v-K,r-a) for a in range(min(r,v)+1) if 0<=v-a<=p-r) for v in range(p+1))

def check(n,t,K,r,sign,a,b,H,cap,exe):
    groups=[];links=[];keys=[];index=[]
    for p in range(t+1):
        d=defaultdict(list);l={}
        for q in it.permutations(range(n),p):
            d[key(q,n,K,r)].append(q)
            vac=set(range(n))-set(q)
            l[q]=[(q[1:] if p==t else q)+(y,) for x in range(n) for y in [max((z for z in vac if z<=x),default=-1)] if y>=0]
        ks=sorted(d);assert len(ks)==expected_size(n,p,K,r)
        groups.append(d);keys.append(ks);links.append(l);index.append({q:k for k,qs in d.items() for q in qs})
    sc=cap//max(1,a,abs(a-b*t));f=[{k:sc*sign*(a-b*((k[1]&-k[1]).bit_length()-1)) for k in ks} for ks in keys]
    env=dict(os.environ,OMP_NUM_THREADS='1')
    lines=subprocess.check_output([exe,*map(str,(n,t,K,r,sign,a,b,H))],env=env,text=True,stderr=subprocess.DEVNULL).splitlines()
    at=0;rows=0;steps=0;literal=0
    for h in range(1,H+1):
        mx=max(abs(v) for d in f for v in d.values());D=max(1,(n*mx+cap-1)//cap)
        new=[]
        for p in range(t+1):
            dest=min(t,p+1);out={}
            for k,qs in groups[p].items():
                out[k]=min(sum(f[dest][index[dest][w]] for w in links[p][q]) for q in qs)//D
            new.append(out)
        f=new;mn=min(v for d in f for v in d.values());mx=max(abs(v) for d in f for v in d.values());fsmin=min(f[t].values());fsmax=max(f[t].values());empty=next(iter(f[0].values()));cnt=sum(len(d) for d in f)
        expected=f'h={h} min={mn} fullmin={fsmin} fullmax={fsmax} empty={empty} div={D} absmax={mx} rows={cnt}'
        assert lines[at].startswith(expected+' reveals='),(n,t,K,r,sign,h,lines[at],expected);at+=1
        for p in range(t+1):
            expect='rows '+str(p)+' '+' '.join(str(f[p][k]) for k in keys[p]);assert lines[at]==expect,(n,t,K,r,sign,h,p);at+=1
        rows+=cnt;steps+=1;literal+=sum(len(l) for l in links)
        if mn>0 and b:break
    assert lines[at]==f'{"POSITIVE" if mn>0 and b else "NO_CERTIFICATE"} H={steps}'
    return rows,steps,literal

def main():
    exe=sys.argv[1];cap=int(sys.argv[2]);rows=steps=cases=literal=0
    for n in range(4,8):
        for t in range(2,min(5,n-2)+1):
            for K in range(1,min(3,n-t-1)+1):
                for r in range(t):
                    for sign,a,b in [(-1,2,3),(1,3,2)]:
                        R,S,L=check(n,t,K,r,sign,a,b,5,cap,exe);rows+=R;steps+=S;literal+=L;cases+=1
    print('ALL PASS',cases,'cases',steps,'steps',rows,'projected rows',literal,'literal rows')
if __name__=='__main__':main()
