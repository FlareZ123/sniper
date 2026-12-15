from itertools import combinations
from random import Random

def rank(rows):
    p={}
    for x in rows:
        while x:
            j=x.bit_length()-1
            if j in p: x^=p[j]
            else: p[j]=x;break
    return len(p)

def cols(t):
    return [(s<<(4*i),b) for i in range(t) for tri in ((3,13,14),(7,11,12)) for s in tri for b in (0,1)]

def kernel(cs):
    p={}; basis=[]
    for j,c in enumerate(cs):
        x=c;v=1<<j
        while x:
            i=x.bit_length()-1
            if i in p:
                a,b=p[i];x^=a;v^=b
            else:
                p[i]=(x,v);break
        if not x:basis.append(v)
    return basis

def gram_rank(basis,delta):
    return rank(sum(((a&b&delta).bit_count()%2)<<j for j,b in enumerate(basis)) for a in basis)

def full_rank(t,x,y,dx,dy):
    d=4*t;n=1<<d;labels=cols(t);m=len(labels)
    rows=[sum((((z&s).bit_count()&1)^b)<<j for j,(s,b) in enumerate(labels)) for z in range(n)]
    rows[x]^=1<<y
    block=[(row<<n)|(((dx>>i)&1)<<i) for i,row in enumerate(rows)]
    block += [sum(((row>>j)&1)<<i for i,row in enumerate(rows))|(((dy>>j)&1)<<(n+j)) for j in range(m)]
    return rank(block)

rng=Random(6204);supports=circuits=full=0
for t in (2,3):
    d=4*t;n=1<<d;r=d+1;labels=cols(t);m=len(labels)
    cs=[s|(b<<d) for s,b in labels]
    K=kernel(cs)
    assert len(K)==m-r
    for k in range(0,5):
        for J in combinations(range(m),k):
            mask=sum(1<<j for j in J);z=gram_rank(K,mask)
            assert (z==0)==(k==0) and (z==1)==(k==1)
            supports+=1
    for _ in range(500):
        mask=rng.randrange(1<<m);k=mask.bit_count();z=gram_rank(K,mask)
        assert (z==0)==(k==0) and (z==1)==(k==1)
        supports+=1
    for y in range(m):
        Kd=kernel([c|((j==y)<<(d+1)) for j,c in enumerate(cs)])
        assert len(Kd)==m-r-1
        assert all(not ((v>>y)&1) for v in Kd)
        for j,(s,b) in enumerate(labels):
            if j==y:continue
            ti=j//6; masks=list(dict.fromkeys(u for u,_ in labels[ti*6:ti*6+6]));a,c=[u for u in masks if u!=s]
            R1={labels.index((a,0)),labels.index((c,b))}
            R2={labels.index((a,1)),labels.index((c,b^1))}
            if y in R1 or y in R2:
                R1=R2 if y in R1 else R1
                other=next(u for k,(u,v) in enumerate(labels) if k//6!=ti)
                R2={labels.index((s,b^1)),labels.index((other,0)),labels.index((other,1))}
            assert not ({j,y}&(R1|R2)) and not R1&R2
            v1=sum(1<<u for u in R1|{j});v2=sum(1<<u for u in R2|{j})
            for v in (v1,v2):
                x=0
                for u,col in enumerate(cs):
                    if v>>u&1:x^=col
                assert x==0 and not (v>>y&1)
            assert v1&v2==1<<j
            circuits+=1
    if t==2:
        for _ in range(100):
            x=rng.randrange(n);y=rng.randrange(m);e=rng.randrange(4)
            X=rng.sample(range(n),e);dx=sum(1<<i for i in X)
            dy=sum(1<<i for i in rng.sample(range(m),rng.randrange(5)))
            if _%3==0:dx=0;dy=rng.choice([0,1<<y])
            if _%3==1:dx=1<<x;dy=(1<<y)^rng.choice([0,1<<rng.randrange(m)])
            if _%3==2 and _%2==0:dx=(1<<x)|(1<<((x+1)%n));dy=1<<y
            e=dx.bit_count()
            if not (dx>>x&1): ok=(e==0 and dy&~(1<<y)==0)
            elif e==1:ok=((dy^(1<<y)).bit_count()<=1)
            elif e==2:ok=(dy==1<<y)
            else:ok=False
            assert (full_rank(t,x,y,dx,dy)<=2*r+2)==ok,(x,y,dx,dy)
            full+=1
assert (supports,circuits,full)==(80663,1812,100)
print('PASS supports',supports,'two-cycle witnesses',circuits,'full-matrix tests',full)
