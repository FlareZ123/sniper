"""Independent exact synchronous checker and closed-form spectrum for all spiders."""
from itertools import combinations, product
from random import Random

def graph(arms):
    n=1+sum(arms); rows=[0]*n; paths=[]; v=1
    for a in arms:
        p=list(range(v,v+a)); v+=a; paths.append(p)
        for x,y in zip([0]+p,p): rows[x]|=1<<y; rows[y]|=1<<x
    return rows,paths

def time(rows,seed):
    white=((1<<len(rows))-1)^seed; t=0
    while white:
        forces=0
        for row in rows:
            x=row&white
            if x and x&(x-1)==0: forces|=x
        if not forces:return None
        white^=forces; t+=1
    return t

def formula(arms):
    a=sorted((l-1)//2 for l in arms if l%2)
    b=sorted(l//2 for l in arms if l%2==0)
    B=max(b,default=0)
    if not a:
        # E-side contracted tree eccentricities, O-side radius.
        diameter=sum(b[-2:]); rad=(diameter+1)//2
        return 1,set(range(rad,diameter+1))
    r=len(a); A=a[0]; M=a[-1]; E=1+max(A+B,(A+M)//2)
    if r==1:return 0,{a[0]+1+B}
    spectrum=set()
    for i,x in enumerate(a):
        y=max(a[:i]+a[i+1:]); L=max(E,x+1+B,(x+1+y+1)//2)
        U=x+1+max(B,y)
        spectrum.update(range(L,U+1))
    return r-1,spectrum

def seed_formula(arms):
    rows,paths=graph(arms); odd=[p for p in paths if len(p)%2]; even=[p for p in paths if not len(p)%2]
    if not odd:
        for v in [0]+[v for p in even for v in p[1::2]]:yield 1<<v
    else:
        for h in range(len(odd)):
            for choice in product(*(p[::2] for i,p in enumerate(odd) if i!=h)):
                yield sum(1<<x for x in choice)

def exhaustive(arms):
    rows,_=graph(arms); n=len(rows)
    for k in range(n+1):
        result={}
        for B in combinations(range(n),k):
            mask=sum(1<<x for x in B); t=time(rows,mask)
            if t is not None:result[mask]=t
        if result:return k,result

def partitions(n,lo=1):
    if not n:yield ()
    for a in range(lo,n+1):
        for p in partitions(n-a,a):yield (a,)+p

def gap(S):return max(S)-min(S)+1-len(S)

def main():
    checked=seeds=0
    for n in range(1,15):
        for arms in partitions(n-1):
            rows,_=graph(arms); k,actual=exhaustive(arms); expected_k,S=formula(arms); expected=set(seed_formula(arms))
            assert k==expected_k and expected==set(actual) and set(actual.values())==S,(arms,actual,expected_k,S)
            if k and n-k>=2:assert gap(S)<=max(0,((n-k)//2-3)//2),(arms,S)
            checked+=1;seeds+=len(actual)
    for a,b in product(range(1,21),repeat=2):
        arms=(2*a+1,2*b,1);rows,paths=graph(arms); k,S=formula(arms)
        actual={i:time(rows,1<<i) for i in range(len(rows))};assert time(rows,0) is None
        assert set(i for i,t in actual.items() if t is not None)==set(paths[0][::2]+paths[2])
        assert set(t for t in actual.values() if t is not None)==S and k==1
        for i,v in enumerate(paths[0][::2]):assert actual[v]==max(b+1,(a+2)//2,a-i,i+1)
        assert actual[paths[2][0]]==a+b+1
    rng=Random(37);sample=0
    for _ in range(300):
        arms=tuple(rng.randint(1,12) for _ in range(rng.randint(1,7)))
        rows,_=graph(arms);k,S=formula(arms); obtained=set()
        for seed in seed_formula(arms):
            t=time(rows,seed);assert seed.bit_count()==k and t is not None and t in S
            obtained.add(t);sample+=1
        assert obtained==S,(arms,obtained,S)
    for R in range(1,40):
        for k in range(1,10):
            if R==1:arms=(1,)*(k+1)
            else:
                A=(R-1)//2; B=R-1-A
                arms=(1,)*k+(2*A+1,2*B)
            kk,S=formula(arms);assert kk==k and gap(S)==max(0,(R-3)//2),(R,k,S)
    print('PASS exhaustive spiders',checked,'minimum seeds',seeds,'original parameters',400,'larger minimum seeds',sample)
    print('11-vertex witness:',exhaustive((5,4,1)))
if __name__=='__main__':main()
