from itertools import permutations
from random import Random

def direct(A,u,K):
    bad=set();h=K-2
    def dfs(v,seen,d):
        if d!=h:bad.add(v)
        for t in A[v]:
            if t not in seen:dfs(t,seen|{t},d+1)
    dfs(u,{u},0)
    return set(range(len(A)))-bad

def reach(A,b,deleted):
    seen={b};stack=[b]
    while stack:
        v=stack.pop()
        for t in A[v]:
            if t not in seen and t not in deleted:seen.add(t);stack.append(t)
    return seen

def profile(A,u,K):
    h=K-2;bad=set()
    if h==0:return set(range(len(A)))-(reach(A,u,set())-{u})
    def prefix(v,seen,d):
        bad.add(v)
        if d<h-1:
            for t in A[v]:
                if t not in seen:prefix(t,seen|{t},d+1)
        else:
            labels=[set() for _ in A];todo=[]
            def push(t,b):
                if b not in labels[t] and len(labels[t])<2:
                    labels[t].add(b);todo.append((t,b))
            for b in A[v]:
                if b not in seen:push(b,b)
            while todo:
                t,b=todo.pop()
                for z in A[t]:
                    if z not in seen:push(z,b)
            bad.update(t for t,L in enumerate(labels) if any(b!=t for b in L))
    prefix(u,{u},0)
    return set(range(len(A)))-bad

def run():
    tests=0;graphs=0
    for n in range(1,5):
        E=list(permutations(range(n),2))
        for mask in range(1<<len(E)):
            A=[[] for _ in range(n)]
            for i,(u,v) in enumerate(E):
                if mask>>i&1:A[u].append(v)
            for u in range(n):
                for K in range(2,7):
                    assert direct(A,u,K)==profile(A,u,K),(A,u,K)
                    tests+=1
            graphs+=1
    rng=Random(11)
    for _ in range(150):
        n=rng.randrange(5,9);p=rng.random();A=[[v for v in range(n) if v!=u and rng.random()<p] for u in range(n)]
        for u in range(n):
            for K in range(2,7):
                assert direct(A,u,K)==profile(A,u,K),(A,u,K)
                tests+=1
        graphs+=1
    print(f'PASS {graphs} graphs, {tests} exact admissible-predecessor profiles')
if __name__=='__main__':run()
