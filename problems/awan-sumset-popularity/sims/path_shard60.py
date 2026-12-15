"""Exact replay of M=7 normalized path type 3 at n=5, by four support shards."""
from bounded_fan60 import *
from branching_fan60 import balanced_conditions, balanced_fast
import sys
def run_shard(shard):
    n,M,fi=5,7,3
    P=fans(M)[fi];ge=geom(P);st=Counter();seen=set()
    assert P==((1,0),(1,1),(1,2),(2,5),(3,8),(1,3),(0,1))
    for m in range(3,n+2):
        for si,ss in enumerate(combinations(range(2*M),m)):
            if si%4!=shard or M not in ss or any(set(ss)<=set((a+j)%(2*M)for j in range(M))for a in range(2*M)):continue
            cond=None
            for fs,on,wf,pf,tf in model(P,ss,ge):
                if cond is None:cond=balanced_conditions(P,ss,ge,wf,pf,tf)
                st['patterns']+=1
                key=tuple(sorted(fs.items()))
                if key in seen:st['duplicates']+=1;continue
                seen.add(key)
                if balanced_fast(cond,on):st['star']+=1;continue
                c=constant_jet(fs,n)
                if c:st[c+'_jet']+=1;continue
                c=private_certificate(key,n)
                if c:st['private_'+c]+=1;continue
                if ff_certificate(fs,n):st['finite_field']+=1;continue
                c=private_search(key,n)
                if c:st['projected_'+c[1]]+=1;continue
                raise AssertionError((P,ss,fs))
    assert st['patterns']==[121590,102676,104027,122941][shard]
    print(shard,dict(st),flush=True)
if __name__=='__main__':
    run_shard(int(sys.argv[1]))
