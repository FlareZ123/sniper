"""Literal all-update distributions versus the exact rank-one theorem."""
from random import Random
from collections import Counter
from rankone117 import distributions
from test_nilpotent117 import rank

def transpose(rows,d):
    return [sum(((rows[j]>>i)&1)<<j for j in range(d)) for i in range(d)]

def common(rows,d):
    return d-rank(rows+transpose(rows,d))

def forms(d,r,rng):
    m=(d-r)//2
    polar=[0]*d
    for i in range(m):polar[2*i]=1<<(2*i+1);polar[2*i+1]=1<<(2*i)
    slots=[(i,j) for i in range(d) for j in range(i,d)]
    seeds=range(1<<len(slots)) if d<=4 else [rng.randrange(1<<len(slots)) for _ in range(100)]
    for seed in seeds:
        rows=[0]*d
        for b,(i,j) in enumerate(slots):
            v=seed>>b&1
            rows[i]|=v<<j
            if j!=i:rows[j]|=(v^((polar[i]>>j)&1))<<i
        yield rows

if __name__=='__main__':
    rng=Random(117)
    total=0;nf=0
    for d in range(9):
        for r in range(d%2,d+1,2):
            local=0
            for h in forms(d,r,rng):
                a=d-rank(h);s=common(h,d)
                actual=Counter()
                for phi in range(1<<d):
                    updated=[row^(phi if phi>>i&1 else 0) for i,row in enumerate(h)]
                    actual[d-rank(updated),common(updated,d)]+=1
                options=[Counter({(aa,ss):cnt for aa,ss,cnt in opt}) for opt in distributions(d,r,a,s)]
                assert actual in options,(d,r,h,a,s,actual,options)
                total+=1<<d;nf+=1;local+=1
            print('dimension',d,'polar_radical',r,'forms',local,'PASS',flush=True)
    print('TOTAL',nf,'forms',total,'rank_one_updates')
