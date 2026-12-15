"""Exact arithmetic diagnostic of the rank-three head-gap exchange."""
from itertools import product
from random import Random

def expand(g):
    return [g[0], g[0]+g[1], g[1]+g[2], g[2]+g[3]]

def mass(v):
    return sum(x*(8>>i) for i,x in enumerate(v))

def repair(hist, stocks):
    e=len(hist)
    assert stocks[-1][0]==1 and stocks[-1][1]==0 and stocks[-1][2]>0
    j=max(k for k in range(e) if stocks[k][1]>0)
    modified=list(stocks[j])
    count=sum(map(sum,hist[:j]))
    for k in range(j+1,e+1):
        v=list(hist[k-1])
        if k==j+1:
            assert v[1]>=2
            v[0]+=1
            v[1]-=2
        else:
            assert v[1]==1
            v[1]=0
            v[2]+=2
        assert mass(v)==mass(hist[k-1])
        ex=expand(modified)
        assert all(0<=a<=b for a,b in zip(v,ex))
        modified=[b-a for a,b in zip(v,ex)]
        assert modified==[0,2,*stocks[k][2:]]
        count+=sum(v)
    assert count<=2*sum(map(sum,hist))
    assert modified[2]>0
    return count

def main():
    rng=Random(210310)
    tests=0
    # All choices of rank-one/two survivors through seven levels.
    def dfs(hist,stocks):
        nonlocal tests
        if len(hist)==7:
            if stocks[-1][1]==0 and stocks[-1][2]>0:
                repair(hist,stocks);tests+=1
            return
        ex=expand(stocks[-1])
        for a,b in product(range(ex[1]+1),range(ex[2]+1)):
            st=[1,a,b,0]
            v=[x-y for x,y in zip(ex,st)]
            dfs(hist+[v],stocks+[st])
    dfs([],[[1,0,0,0]])
    print("exhaustive depth-7 gaps",tests)
    # Long gap persistence and random inventory histories.
    for _ in range(3000):
        hist=[];stocks=[[1,0,0,0]]
        for k in range(rng.randint(3,60)):
            ex=expand(stocks[-1])
            a=rng.randrange(ex[1]+1); b=rng.randrange(ex[2]+1)
            st=[1,a,b,0]
            hist.append([x-y for x,y in zip(ex,st)]);stocks.append(st)
        if stocks[-1][1]==0 and stocks[-1][2]>0:
            repair(hist,stocks);tests+=1
    assert tests>0
    print("PASS gap cases",tests)
if __name__=="__main__":main()
