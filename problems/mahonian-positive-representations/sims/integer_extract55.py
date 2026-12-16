from itertools import product,combinations
from random import Random
def rankweight(values,seed):
    p=sorted(range(len(values)),key=values.__getitem__)
    z=seed
    for i in p:z=(z*31+i+1)%9973
    return z%37-18
def window_sum(w,B,K,seed):
    n=len(w)
    if n<2*K:return 0
    U,V=w[:K],w[-K:]
    result=0
    for I in combinations(range(K,n-2*K+1),B):
        if any(b-a<K for a,b in zip(I,I[1:])):continue
        result+=rankweight(U+tuple(x for a in I for x in w[a:a+K])+V,seed)
    return result
def test(B,K,seed):
    rng=Random(seed)
    count=2*K+B*(K+1)
    syms=list(range(count));rng.shuffle(syms)
    U=tuple(syms[:K]);V=tuple(syms[-K:]);C=[]
    for j in range(B):C.append(tuple(syms[K+j*(K+1):K+(j+1)*(K+1)]))
    a=[]; bits=[]
    def add(seq,bit=-1):
        for x in seq:a.append(x*100000+len(a));bits.append(bit)
    add(U)
    for j,c in enumerate(C):
        add(c*2);add(c,j);add(c*2+c[:K-1])
    add(V)
    d=0;h=0
    for mask in range(1<<B):
        w=tuple(x for x,b in zip(a,bits) if b==-1 or mask>>b&1)
        sign=(-1)**(B-mask.bit_count())
        d+=sign*window_sum(w,B,K,seed)
        h+=sign*window_sum(w,B-1,K+1,seed+7)
    E=[[(c+c[:K-1])[i:i+K] for i in range(len(c))] for c in C]
    target=sum(rankweight(U+tuple(x for e in es for x in e)+V,seed) for es in product(*E))
    assert d==target,(B,K,d,target)
    assert h==0,(B,K,h)
    return target
if __name__=='__main__':
    tests=0
    for B,K in [(1,2),(1,3),(2,2),(2,3),(3,2),(3,3)]:
        for seed in range(2):
            target=test(B,K,55+seed);tests+=1
            print(B,K,seed,target)
    print('PASS',tests,'exact mixed-insertion cycle extractions and lower-degree cancellations')
