"""Construct the quantitative smallest-job insertion repair.
All weights and capacity may be integers or Fraction objects.
Input B contains 2*k old jobs and one designated smallest job.
An explicit feasible partition of B is required; finding it is not part of this algorithm.
"""
from random import Random
from fractions import Fraction

def repair(weights, feasible, added, T):
    n=len(weights); assert n%2==1 and n>=3
    k=n//2; s=weights[added]
    assert s>0 and all(w>=s for w in weights)
    W=lambda b:sum(weights[i] for i in b)
    bins=[list(b) for b in feasible]
    assert len(bins)==k and sorted(i for b in bins for i in b)==list(range(n))
    assert all(W(b)<=T for b in bins)
    order=sorted((i for i in range(n) if i!=added),key=lambda i:(-weights[i],i))
    pairs=list(zip(order[:k],reversed(order[k:])))
    oldQ=sum(W(b)**2 for b in pairs)
    def finish(ans,case):
        assert len(ans)==k and sorted(i for b in ans for i in b)==list(range(n))
        Q=sum(W(b)**2 for b in ans)
        assert k*(Q-oldQ-2*T*s)<=-s*s,(weights,feasible,ans,T,oldQ,Q,case)
        return ans,case
    for i,b in enumerate(pairs):
        if W(b)<=T-s:
            ans=[list(b) for b in pairs];ans[i].append(added)
            return finish(ans,'direct')
    keep=[]
    while True:
        idx=next((i for i,b in enumerate(bins) if sum(j!=added for j in b)<=1),None)
        if idx is None:break
        b=bins[idx];old=[i for i in b if i!=added]
        if not old:
            donor=next(c for c in bins if sum(i!=added for i in c)>=3)
            x=next(i for i in donor if i!=added)
            donor.remove(x);b.append(x);old=[x];assert W(b)<=T
        x=old[0];pair=next(p for p in pairs if x in p);y=pair[1] if pair[0]==x else pair[0]
        pairs.remove(pair);keep.append(list(pair));bins.pop(idx)
        partner_bin=next(c for c in bins if y in c);partner_bin.remove(y)
        if added in b:partner_bin.append(added)
        assert len(bins)==len(pairs) and all(W(c)<=T for c in bins)
    r=len(pairs);assert r>=2 and all(sum(i!=added for i in b)==2 for b in bins)
    assert all(W(b)<=T for b in pairs)
    us=[u for u,v in pairs];vs=[v for u,v in pairs]
    special=next(b for b in bins if added in b);x,y=[i for i in special if i!=added]
    assert not (x in us and y in us)
    if x in us or y in us:
        v=y if x in us else x
        bundles=[[i,added] if i==v else [i] for i in vs]
        bundles.sort(key=W);ans=[[u]+b for u,b in zip(us,bundles)]
        assert all(W(b)<=T for b in ans)
        return finish(keep+ans,'anchor-small')
    j,l=sorted([vs.index(x),vs.index(y)])
    def make(j,l):
        small=[v for i,v in enumerate(vs) if i not in (j,l)]
        out=[[u,v] for u,v in zip(us,small)]+[[us[-2],us[-1]],[vs[j],vs[l],added]]
        assert len(out)==r and all(W(b)<=T for b in out[:-1])
        return out
    ans=make(j,l);assert W(ans[-1])<=T
    while (j,l)!=(r-2,r-1):
        if l<r-1:l+=1
        else:j+=1
        new=make(j,l)
        if W(new[-1])>T:return finish(keep+ans,'small-crossing')
        ans=new
    assert W(ans[-1])<=T
    return finish(keep+ans,'small-endpoint')

if __name__=='__main__':
    rng=Random(3614);counts={};N=100000
    for _ in range(N):
        k=rng.randrange(2,15);s=rng.randrange(1,21)
        # Half exact-balanced old pairs, half independent old weights.
        if rng.randrange(2):
            p=rng.randrange(2*s,8*s+1);w=[]
            for i in range(k):
                v=rng.randrange(s,p//2+1);w += [v,p-v]
        else:w=[rng.randrange(s,7*s+1) for i in range(2*k)]
        w.append(s);rng.shuffle(w);a=w.index(s)
        # LPT feasible input, with randomized feasible inputs in other trials.
        b=[[] for i in range(k)]
        for i in sorted(range(len(w)),key=lambda i:-w[i]):
            j=min(range(k),key=lambda j:sum(w[t] for t in b[j]))
            b[j].append(i)
        T=max(sum(w[t] for t in c) for c in b)
        if rng.randrange(5)==0:
            b=[[] for i in range(k)]
            for i in range(len(w)):b[rng.randrange(k)].append(i)
            T=max(sum(w[t] for t in c) for c in b)
        ans,case=repair(w,b,a,T);counts[case]=counts.get(case,0)+1
    print('PASS',N,counts)
