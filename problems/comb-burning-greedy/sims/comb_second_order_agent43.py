"""Constructive mesoscopic comb bound and displacement matching; stdlib only."""
from collections import defaultdict
from math import sqrt, ceil, floor

ALPHA=sqrt(5)-2
KAPPA=(10*sqrt(5)-16)/3

def demand_pairs(demands, step):
    """Return pairs of the first 2b odds, in demand order, with sums >=4b+2d."""
    b=len(demands)
    pos=defaultdict(list); neg=defaultdict(list); zero=[]
    for i,d in enumerate(demands):
        d=step*((d+step-1)//step)
        if d>0:pos[d].append(i)
        elif d<0:neg[-d].append(i)
        else:zero.append(i)
    out=[None]*b; start=0
    for D,items in sorted(pos.items(),reverse=True):
        while items:
            candidates=[E for E,ls in neg.items() if len(ls)>=D]
            if not candidates:raise ValueError('finite rounding/packing slack insufficient')
            E=max(candidates,key=lambda E:E*len(neg[E]))
            neg_ids=[neg[E].pop() for _ in range(D)]
            plus_ids=[items.pop() for _ in range(min(E,len(items)))]
            while len(plus_ids)<E:
                if zero:plus_ids.append(zero.pop())
                else:
                    choices=[v for v in neg if neg[v]]
                    if not choices:raise ValueError('finite filler shortage')
                    v=min(choices);plus_ids.append(neg[v].pop())
            for i,j in enumerate(neg_ids+plus_ids):
                u=start+i; v=start+(i-D)%(D+E)
                out[j]=(2*u+1,4*b-1-2*v)
            start+=D+E
    for j in zero+[j for ls in neg.values() for j in ls]:
        out[j]=(2*start+1,4*b-1-2*start);start+=1
    assert start==b
    assert all(g and sum(g)>=4*b+2*d for g,d in zip(out,demands))
    assert sorted(w for g in out for w in g)==list(range(1,4*b,2))
    return out

def construct(n,h,epsilon=.25):
    T=n+h;k=max(1,floor(ALPHA*sqrt(h)));b=h-k
    assert b>=k and n>=h
    x=max(k-1,(b+k*k-2*k+2*k-1)//(2*k))
    sizes=[2*(x-i)+1 for i in range(k)]
    extra=sum(sizes)-b
    for i in range(k-1,-1,-1):
        d=min(extra,sizes[i]-1);sizes[i]-=d;extra-=d
    assert extra==0 and sum(sizes)==b
    roots=[];z=0
    for size in sizes:roots.append(z+(size-1)//2);z+=size
    C=[n+T]*n
    for i,p in enumerate(roots):C[p]=i
    for i in range(1,n):C[i]=min(C[i],C[i-1]+1)
    for i in range(n-2,-1,-1):C[i]=min(C[i],C[i+1]+1)
    order=sorted(range(n),key=C.__getitem__)
    costs=[C[j] for j in order]
    assert costs[b-1]<=x
    assert sum(costs[:b])<=k*(x*x+x)-sum(i*i for i in range(k))
    f=1/(4*ALPHA)+ALPHA/2-ALPHA**3/12
    tau=ceil((f+epsilon)*sqrt(h))
    q=max(0,x-tau)
    assert q+b<=n and (not q or costs[q-1]<=tau)
    ds=[(cost-tau+1)//2 for cost in costs[q:q+b]]
    step=max(1,floor(epsilon*sqrt(b)/16))
    pairs=demand_pairs(ds,step)
    groups=[]
    for i in range(q):groups.append((4*b+1+2*i,))
    groups.extend(pairs)
    for i in range(q,n-b):groups.append((4*b+1+2*i,))
    m=T+4*b-tau
    assert len(groups)==n
    assert sorted(w for g in groups for w in g)==list(range(1,2*(T-k),2))
    assert all(T-cost+sum(g)>=m for cost,g in zip(costs,groups))
    return (5*h-(m-n))/sqrt(h),k,x,tau,q

def run():
    for h in (1000,3000,10000,30000,100000,300000):
        for eps in (.5,.25,.125):
            try:
                ans=construct(3*h,h,eps)
                print('h',h,'epsilon',eps,'deficit/sqrt(h)',round(ans[0],6),'k,x,tau,q',ans[1:])
            except ValueError as e:
                print('finite packing failed:',h,eps,e)
    print('limit coefficient',KAPPA)
if __name__=='__main__':run()
