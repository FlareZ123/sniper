from random import Random
from itertools import permutations

def edges(w,kind):
    n=len(w)
    for i in range(n-1):
        x,y=w[i:i+2]
        if x<y:continue
        for j in range(i+2,n):
            if kind=='major' or w[j]>y:
                yield (i,i+1,j),1 if kind=='major' or kind=='combo' or w[j]>x else 2
        if kind=='combo':
            for j in range(i):
                if w[j]>x:yield (j,i,i+1),1

def test(w,D,kind):
    R=4*(D*D+2)
    es=list(edges(w,kind));deg=[0]*len(w);band=0
    for e,a in es:
        if e[-1]-e[0]<=R:
            band+=a
            for i in e:deg[i]+=a
    high=[i for i,d in enumerate(deg) if d>=D]
    cuts=[-1]+high+[len(w)]
    qsum=0
    for i,j in zip(cuts,cuts[1:]):
        for e,a in edges(w[i+1:j],kind):
            assert e[-1]-e[0]<=R,(w,D,kind,e)
            qsum+=a
    assert 3*(band-qsum)>=D*len(high)

if __name__=='__main__':
    rng=Random(55);checks=0
    for n in range(8):
        for w in permutations(range(n)):
            for kind in ('major','good','combo'):
                for D in (1,2,3):test(w,D,kind);checks+=1
    for n in (30,60,120):
        for a in range(40):
            w=list(range(n))
            if a%4==0:rng.shuffle(w)
            elif a%4==1:
                for _ in range(3):i,j=rng.sample(range(n),2);w[i],w[j]=w[j],w[i]
            elif a%4==2:
                w=w[::-1]
                for _ in range(3):i,j=rng.sample(range(n),2);w[i],w[j]=w[j],w[i]
            else:
                for i in range(0,n,5):w[i:i+5]=w[i:i+5][::-1]
            for D in (1,2,3,4):
                for kind in ('major','good','combo'):test(w,D,kind);checks+=1
    for R in range(2,100):
        w=[2,1]+list(range(3,R+5))+[0]
        es=[(i,i+1,j) for i in range(len(w)-1) if w[i]>w[i+1] for j in range(i+2,len(w)) if w[j]<w[i]]
        assert len(es)==1 and es[0][-1]-es[0][0]>R
    print('PASS',checks,'hyperedge split-charge checks and 98 long-edge obstructions')
