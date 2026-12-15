"""Exact arithmetic checks for the higher-degree stable profile decomposition."""
from itertools import product

def alternate(a):return sum((-1)**i*x for i,x in enumerate(a))

def decompose(profiles):
    n=len(profiles[0]);assert all(alternate(a)==alternate(profiles[0]) for a in profiles)
    delta=[]
    for a in profiles:
        row=[0]
        for x,y in zip(a,profiles[0]):row.append(x-y-row[-1])
        assert row[-1]==0;delta.append(row)
    c=[0]+[1-min(row[k] for row in delta) for k in range(1,n)]+[0]
    r=[[d+e for d,e in zip(row,c)] for row in delta]
    assert all(row[0]==row[-1]==0 and all(x>=1 for x in row[1:-1]) for row in r)
    q=[[row[k]+row[k+1] for k in range(n)] for row in r]
    K=[max(row[k] for row in q) for k in range(n)]
    residual=[[x+K[k]-q[j][k] for k,x in enumerate(a)] for j,a in enumerate(profiles)]
    assert all(row==residual[0] for row in residual)
    assert all(K[k]>=q[j][k] for j in range(len(profiles)) for k in range(n))
    return r,K,residual

def test():
    cases=0
    for n in range(1,6):
        buckets={}
        for a in product(range(4),repeat=n):buckets.setdefault(alternate(a),[]).append(a)
        for bucket in buckets.values():
            for i,a in enumerate(bucket):
                for b in bucket[i:]:decompose((a,b));cases+=1
            decompose(bucket);cases+=1
    print('PASS:',cases,'exact profile decompositions (pairs plus full equal-alternating-order buckets)')
    cnt=0
    for m in range(1,7):
        for n in range(1,6):
            for rest in product(range(1,m+1),repeat=n-1):
                a=(m,)+rest
                for pad in range(10):
                    T=(m+pad,)+rest
                    assert tuple(min(x,m) for x in T)==a and sum(T)==sum(a)+pad
                    cnt+=1
    print('PASS:',cnt,'exact common-exponent padding/truncation cases')
if __name__=='__main__':test()
