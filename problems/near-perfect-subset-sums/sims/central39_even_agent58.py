"""Independent exact central (78,39), C11 marginal certificate.
Only four centered odd moments are searched. High digits are enumerated
as weak compositions, with no linear-system solver or floating point.
"""
from itertools import product, combinations_with_replacement
from math import comb
from collections import Counter
P,M,R=11,78,39
N=comb(M,R); T=N//P
assert N%P==0 and T%P==1

def moments(a,b,c,d):
    return (1,0,0,a,0,b,6*a*a%11,c,a*b%11,d,(4+7*a*c+6*b*b)%11)

def low(u):
    m=moments(*u)
    return tuple((1-sum(m[k]*pow(x,10-k,11) for k in range(11)))%11 for x in range(11))

def reps():
    for u in product(range(11),repeat=4):
        if u!=min(tuple(x*pow(s,k,11)%11 for x,k in zip(u,(3,5,7,9))) for s in range(1,11)):
            continue
        a=low(u)
        assert sum(a)%11==1
        if sum(a)<=78:yield u,a

def poly(a,mod):
    f=[[0]*P for _ in range(R+1)];f[0][0]=1
    t=0
    for x,n in enumerate(a):
        for _ in range(n):
            t+=1
            for j in range(min(t,R),0,-1):
                for y,v in enumerate(f[j-1]):f[j][(y+x)%P]=(f[j][(y+x)%P]+v)%mod
    return f

def base(f,b,k,y):
    return sum(comb(b,j)*f[k-P*j][y] for j in range(min(k//P,b)+1))

def run():
    budgets=Counter(); trials=Counter(); survivors=[]
    for u,a in reps():
        b=(M-sum(a))//P; budgets[b]+=1
        f=poly(a,121)
        C=[base(f,b,R,y)%121 for y in range(P)]
        assert all((T-v)%P==0 for v in C)
        # Use the five positive nonzero representatives; exact complement
        # symmetry and the total count supply the other six congruences.
        rhs=tuple((T-C[y])//P%P for y in range(1,6))
        D=[tuple(sum((comb(P,j)//P)*base(f,b-1,R-j,(y-x*j)%P)
                     for j in range(1,P))%P for y in range(1,6))
           for x in range(P)] if b else [tuple([0]*5)]*P
        for idx in combinations_with_replacement(range(P),b):
            trials[b]+=1
            if any(sum(D[x][i] for x in idx)%P!=rhs[i] for i in range(5)):continue
            high=Counter(idx)
            n=tuple(a[x]+P*high[x] for x in range(P))
            assert all(v==T%121 for v in poly(n,121)[R])
            survivors.append((u,n))
    print('budgets',dict(sorted(budgets.items())))
    print('trials',dict(sorted(trials.items())),sum(trials.values()))
    print('mod121 survivors',survivors)
    final=[(u,a) for u,a in survivors if all(v==T for v in poly(a,N+1)[R])]
    print('exact survivors',final)
    assert budgets=={0:59,1:296,2:630,3:395,4:82,5:3,6:1}
    assert len(survivors)==2 and final==[((0,0,0,0),(8,7,7,7,7,7,7,7,7,7,7))]
if __name__=='__main__':run()
