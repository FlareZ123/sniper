from itertools import product, combinations
from random import Random

def check(sizes):
    vs=list(product(*(range(s) for s in sizes)))
    N=len(vs); lookup={v:i for i,v in enumerate(vs)}
    adj=[sum(1<<lookup[v[:j]+(a,)+v[j+1:]] for j,s in enumerate(sizes) for a in range(s) if a!=v[j]) for v in vs]
    allm=(1<<N)-1; cap=N//min(sizes); good=[]
    def rank(z):
        left=z
        while left:
            b=left&-left
            while True:
                new=b
                for i,a in enumerate(adj):
                    if not b>>i&1 and (a&b).bit_count()>(0 if z>>i&1 else 1):
                        new|=1<<i
                if new==b: break
                b=new
            if b==allm: return False
            left&=~b
        return True
    for k in (cap,cap+1):
        count=0
        for c in combinations(range(N),k):
            z=sum(1<<i for i in c)
            if rank(z):
                count+=1
                if k==cap: good.append(z)
        assert count==0 if k>cap else count>0
        print(sizes,k,count)
    if min(sizes)==2:
        dims=[j for j,s in enumerate(sizes) if s==2]
        expected={sum(1<<i for i,v in enumerate(vs) if sum(v[j] for j in dims if mask>>j&1)%2==b) for mask in range(1,1<<len(sizes)) if all(not(mask>>j&1) or j in dims for j in range(len(sizes))) for b in (0,1)}
        assert set(good)==expected
    elif sizes.count(min(sizes))==1:
        j=sizes.index(min(sizes))
        expected={sum(1<<i for i,v in enumerate(vs) if v[j]==a) for a in range(sizes[j])}
        assert set(good)==expected

def punctured(n,S,Z):
    N=1<<n; low=((1<<N)-1)^S
    adj=[sum(1<<(i^(1<<j)) for j in range(n)) for i in range(N)]
    left=Z
    while left:
        b=left&-left
        while True:
            new=b; todo=low&~b
            while todo:
                bit=todo&-todo; todo^=bit; i=bit.bit_length()-1
                if (adj[i]&b).bit_count()>(0 if Z&bit else 1): new|=bit
            if new==b: break
            b=new
        if b==low: return True
        left&=~b
    return False

if __name__=="__main__":
    for s in [(2,),(3,),(2,2),(2,2,2),(2,2,2,2),(2,3),(3,4),(2,3,3),(3,3),(2,2,3)]:
        check(s)
    rng=Random(40); tests=0
    for n in range(3,9):
        N=1<<n
        for _ in range(400):
            h=rng.randrange(0,n-1); S=set(rng.sample(range(N),h))
            Z=rng.sample([x for x in range(N) if x not in S],rng.randrange(N//2+1,N-h+1))
            assert punctured(n,sum(1<<x for x in S),sum(1<<x for x in Z)),(n,S,Z)
            tests+=1
    print("punctured random checks:",tests)
