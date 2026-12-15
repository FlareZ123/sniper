from check_pair_overlap11 import graph_certificate,F,local_repair,repair,p,t
from itertools import product,combinations
from math import gcd
import random

def fixture(M=128,loops=True):
    assert M>=128 and M%2==0
    m=M//2;adj={}
    def add(x,y):
        assert x!=y and y not in adj.get(x,set())
        adj.setdefault(x,set()).add(y);adj.setdefault(y,set()).add(x)
    def rem(x,y):adj[x].remove(y);adj[y].remove(x)
    for a in range(3,7):
        for i in range(m):add((a,2*i),(a,2*i+1))
    specs={7:(3,3,(1,2)),8:(4,4,(1,2)),9:(4,5,(0,1)),10:(5,5,(1,2)),11:(5,6,(0,1)),12:(6,6,(1,2)),13:(6,6,(3,4))}
    for d,(a,b,steps) in specs.items():
        for i,k in product(range(m),range(2)):
            h=(d,2*i+k);s=steps[k]
            if loops and d==7 and k==0:
                x,y=(a,2*i),(a,2*i+1)
            elif a==b:
                x,y=(a,2*i),(a,2*((i+s)%m)+1)
            else:
                x,y=(a,2*i+k),(b,2*((i+s)%m)+k)
            add(h,x);add(h,y)
    high=[(d,i) for d in range(7,31) for i in range(M)]
    high_set=set(high)
    conf={v:set() for v in high}
    for a in range(3,7):
        for i in range(m):
            supp=(adj[(a,2*i)]|adj[(a,2*i+1)])&high_set
            for x,y in combinations(supp,2):conf[x].add(y);conf[y].add(x)
    spare={}
    for d in range(7,31):
        deg=d-2 if d<=13 else d
        good=[s for s in range(1,m) if all((d,(i+s)%M) not in conf[d,i] for i in range(M))]
        cycle=next(s for s in good if gcd(s,M)==1)
        shifts=[cycle]+[s for s in good if s!=cycle][:deg//2-1]
        assert len(shifts)==deg//2
        extra=[]
        for s in shifts:
            for i in range(M):
                x,y=(d,i),(d,(i+s)%M);add(x,y)
                if s!=cycle:extra.append((x,y))
        if deg%2:
            for i in range(m):
                x,y=(d,i),(d,i+m);assert y not in conf[x];add(x,y);extra.append((x,y))
        spare[d]=extra
    for d in range(7,30):
        x,y=next((x,y) for x,y in spare[d] if y in adj[x])
        z,w=next((z,w) for z,w in spare[d+1] if w in adj[z] and z not in conf[x] and w not in conf[y])
        rem(x,y);rem(z,w);add(x,z);add(y,w)
    assert all(len(adj[v])==v[0] for v in adj)
    assert all(not(adj[v]&conf[v]) for v in high)
    return [(v,w) for v in adj for w in adj[v] if v<w]

def local_test():
    rng=random.Random(6328)
    for k in range(200):
        same=k%2==0;end=(0,1) if same else (0,1,2,3);v=10
        sets=[set(rng.sample(range(11,18),rng.randint(1,4))) for _ in end]
        sets[0].add(v)
        sets[1 if same else 2].add(v)
        H=set(rng.sample(range(11,18),rng.randint(1,5)))
        hn=dict(zip(end,sets));hn[v]=H
        ln={v:(0,1 if same else 2)}
        mates={0:1,1:0,2:3,3:2}
        d={z:len(hn[z])+1 for z in end};d[v]=len(H)+2
        actual=local_repair(v,mates,ln,hn,d)
        flags=sorted((set.union(*sets)|H)-{v});expect=F(0)
        for bits in product((0,1),repeat=len(flags)):
            S={w for w,b in zip(flags,bits) if b};counts=[len(s&S) for s in sets];h=len(H&S)
            if h>=2:continue
            x,y,both,none=repair(d[0],d[1],*counts[:2])
            if not same:
                z=repair(d[2],d[3],*counts[2:])[0];both=x*z;none=(1-x)*(1-z)
            expect+=p**sum(bits)*t**(len(flags)-sum(bits))*(1-both if h==0 else none)
        assert actual==t*expect
    print('PASS 200 literal overlap DP cases')
if __name__=='__main__':
    local_test()
    for loops in (False,True):
        edges=fixture(128,loops)
        out=graph_certificate(edges)
        print('loops',loops,{k:float(v)/out['M'] if k!='M' else v for k,v in out.items()},flush=True)
        assert out['low_defects']==0 and out['signed_local_delta']<=0 and out['bound']<9*out['M']
