from itertools import product,combinations
from fractions import Fraction

def words(p):
    assert p>=1
    return [(0,)+(0,)*p,(0,)+(1,)*p]+[(1,)+(1,)*i+(2,)+(0,)*(p-i-1) for i in range(p)]+[(2,)+(0,)*i+(2,)+(1,)*(p-i-1) for i in range(p)]

def holes(p):
    H=set()
    for x in product(range(3),repeat=p):
        I=any(a==0 and b==1 for a,b in combinations(x,2))
        D=any(a==1 and b==0 for a,b in combinations(x,2))
        if all(z==2 for z in x) or I and D: H.add((0,)+x)
        if I: H.add((1,)+x)
        if D: H.add((2,)+x)
    return H

def masks(p):
    assert p>=1
    if p==1:return [((0,),(2,))]
    prev=masks(p-1);M=[((0,),)+((2,),)*p]
    for m in prev:
        a=m[0];B=m[1:]
        if a==(0,):continue
        if a==(0,1):M.extend([((0,1),)+B+((0,2),),((1,),)+B+((1,),)])
        elif a==(1,):M.extend([((0,1),)+B+((0,),),((1,),)+B+((1,2),)])
        elif a==(0,2):M.extend([((0,2),)+B+((1,2),),((2,),)+B+((0,),)])
        elif a==(2,):M.extend([((0,2),)+B+((1,),),((2,),)+B+((0,2),)])
        else:raise ValueError(a)
    for i in range(p-1):
        M.extend([((1,),)+((1,2),)*i+((0,),)+((0,2),)*(p-2-i)+((1,),),((2,),)+((0,2),)*i+((1,),)+((1,2),)*(p-2-i)+((0,),)])
    return M

if __name__=='__main__':
    for p in range(1,10):
        T=words(p);M=masks(p);d=p+1
        cov={x:0 for x in product(range(3),repeat=d)}
        for w in T:
            for x in product(*[tuple(z for z in range(3) if z!=v) for v in w]):cov[x]+=1
        H={x for x,v in cov.items() if not v}
        assert set(cov.values())<={0,2} and H==holes(p)
        for m in M:
            for x in product(*m):assert x in H;H.remove(x)
        assert not H and len(M)==2**d-2*d+1 and len(T)==2*d
        Lnorm=sum(Fraction(sum(a!=b for a,b in zip(u,v)),3*2**sum(a!=b for a,b in zip(u,v))) for u,v in combinations(T,2))
        assert Lnorm==d*(1-Fraction(2,2**d))
        print('d',d,'S',len(T),'c',len(M),'E1',Fraction(len(T),2)-Lnorm)
