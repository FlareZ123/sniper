from collections import Counter
from itertools import combinations
from math import comb
import sys

def upper(n,r):
    groups=[sum(1<<j for j in range(i,n,r)) for i in range(r)]
    masks=[[] for _ in range(r+1)]
    for mask in range(1<<n):
        if all((mask&g).bit_count()<=1 for g in groups):masks[mask.bit_count()].append(mask)
    U={}
    for k in range(1,r):
        rank={v:i+1 for i,v in enumerate(masks[k])}
        count=[0]*(len(masks[k])+1)
        for v in masks[k+1]:count[rank[v&(v-1)]]+=1
        for i in range(1,len(count)):count[i]+=count[i-1]
        U[k]=count
    return U

def check(v,U):
    return all(v[k]<len(a) and v[k+1]<=a[v[k]] for k,a in U.items())

def filter_file(n,fn,out):
    us={};cnt=Counter();got=Counter();p3=Counter()
    with open(out,'w') as f:
        for l in open(fn):
            r,d,a,b,*v=map(int,l.split());key=(r,d,a,b);cnt[key]+=1
            if r not in us:us[r]=upper(n,r)
            if not check(v,us[r]):continue
            got[key]+=1
            e,t=v[2:4];q,k=divmod(2*e,n);minimum=(n-k)*q*q+k*(q+1)**2
            if 3*t-minimum+n*e<n-2:continue
            p3[key]+=1;f.write(l)
    print('before',cnt,'FFK',got,'connected P3',p3)

if __name__=='__main__':filter_file(int(sys.argv[1]),sys.argv[2],sys.argv[3])
