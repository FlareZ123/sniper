from math import comb
from itertools import combinations

def construction(d,t,a,b,c):
    n=d+3
    D=t*d-comb(a,2)-comb(b,2)-c
    assert 0<D<d*((d+2)//2)
    if t==d+1:
        assert a==t and b==c==0
        t=a=d
    elif t==d+2:
        assert a==t and b==c==0
    E=set()
    if b==0:
        E.update((0,i) for i in range(1,a+1)); v=a+1
    else:
        E.update((0,i) for i in range(2,2+a))
        E.update((1,i) for i in list(range(2,2+c))+list(range(2+a,2+a+b-c)))
        v=2+a+b-c
    for _ in range(t-a-b):
        E.add((v,v+1));v+=2
    assert v<=n and len(E)==t
    shadow=sum(any(e in E for e in combinations(q,2)) for q in combinations(range(n),3))
    assert shadow-t==D, (d,t,a,b,c,D,shadow-t)
    for i,j in combinations(range(n),2):
        if (i,j) not in E:
            assert any(k!=i and k!=j and tuple(sorted((i,k))) not in E and tuple(sorted((j,k))) not in E for k in range(n))

def check(d):
    n=d+3; q=0
    for t in range(1,d+3):
        for a in range(1,t+1):
            for b in range(min(a,t-a)+1):
                for c in range(b+1):
                    D=t*d-comb(a,2)-comb(b,2)-c
                    if 0<D<d*((d+2)//2):
                        q+=1
                        if d<=18: construction(d,t,a,b,c)
                        else:
                            if t>=d+1: assert a==t and b==c==0
                            else: assert 2*t-a+1<=n if b==0 else 2+2*t-a-b-c<=n
    return q

s=0
for d in range(1,81):
    s+=check(d)
print('all parameter tuples d=1..80:',s,flush=True)
