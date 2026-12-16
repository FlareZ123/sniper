"""Enumerate all finite clipped profiles, omitting only proved groups.
Use: python prism_fixedq_groups32.py q [first_k [exclusive_last_k]]
If splitting into k-shards, the proven-group cache is reset per shard:
this changes counts of trial groups, not the set of checked profiles.
"""
from prism_fixedq_cert32 import *
from collections import Counter
from functools import lru_cache
@lru_cache(None)
def partitions(n,lo=1):
    if n==0:return ((),)
    return tuple((a,)+p for a in range(lo,n+1) for p in partitions(n-a,a))

def easy(q,k,C,a):
    if not a:return True
    K=F(2*k-C,2)
    if a[0]==a[-1] and q<=(3*K if a[0]==1 else K):return True
    tau=min(F(1),F(2,a[-1]))
    if k*tau>=q+sum(min(F(1),v*tau) for v in a):return True
    return False

def run(q,k0,first=1,last=None):
    if last is None:last=k0
    assert 1<=first<last<=k0
    proven=set();total=direct=groups=checks=0
    path=f'residual{q}.txt' if first==1 and last==k0 else f'residual{q}_{first}_{last}.txt'
    with open(path,'w') as f:
        for k in range(first,last):
            cc=Counter();before=direct;gc=0;tc=0
            for C in range(k+1):
                for a in partitions(C):
                    if a and a[-1]>=k:continue
                    total+=1;tc+=1
                    if easy(q,k,C,a):cc['easy']+=1;continue
                    key=(C,len(a),min(a[0],2))
                    if key in proven:cc['monotone']+=1;continue
                    if key not in cc:
                        ok,c,w=finite_group(q,k,C,len(a),min(a[0],2))
                        cc[key]=1 if ok else -1;groups+=1;checks+=c;gc+=1
                        if ok:proven.add(key)
                    if cc[key]==1:continue
                    direct+=1
                    f.write(str(k)+' '+str(len(a))+' '+ ' '.join(map(str,a))+'\n')
            print('q',q,'k',k,'profiles',tc,'direct',direct-before,'groups',gc,'total',direct,flush=True)
    print('GROUP SUMMARY',q,k0,total,direct,groups,checks,flush=True)
if __name__=='__main__':
    q=int(sys.argv[1]);k0=dict(THRESHOLDS)[q]
    run(q,k0,*map(int,sys.argv[2:]))
