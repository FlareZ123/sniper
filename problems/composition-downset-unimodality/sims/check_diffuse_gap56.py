"""Exact scalar checks for diffuse quadratic mass and Fourier pruning."""
from itertools import product
from random import Random


def tails(a,c):
    a=sorted(a,reverse=True)
    h=[min(x,c) for x in a]
    A=sum(x*x for x in a); H=sum(x*x for x in h)
    for k in range(len(a)+1):
        assert sum(x*x for x in h[k:])*A>=sum(x*x for x in a[k:])*H
    return len(a)+1


def partition(a,K,threshold):
    # Each entry <= threshold, sum >= 2K*threshold.
    assert max(a,default=0)<=threshold and sum(a)>=2*K*threshold
    groups=[]; rest=list(a)
    for _ in range(K-1):
        s=0
        while s<threshold:s+=rest.pop()
        assert threshold<=s<=2*threshold
        groups.append(s)
    groups.append(sum(rest))
    assert min(groups)>=threshold and sum(groups)==sum(a)


def main():
    n=0
    for k in range(1,6):
        for a in product(range(1,7),repeat=k):
            for c in range(1,8):n+=tails(a,c)
    rng=Random(5656004)
    g=0
    for _ in range(1000):
        k=rng.randint(1,20); th=rng.randint(1,100)
        a=[rng.randint(1,th) for _ in range(4*k)]
        while sum(a)<2*k*th:a.append(rng.randint(1,th))
        rng.shuffle(a); partition(a,k,th);g+=1
    for _ in range(1000):
        a=[rng.randint(1,10000) for _ in range(rng.randint(1,100))]
        n+=tails(a,rng.randint(1,10000))
    print(f'{n} capped-tail fraction inequalities, {g} group partitions PASS')

if __name__=='__main__':main()
