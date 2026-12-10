from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import lcm
from collections import defaultdict

def profiles(B):
    ds=range(2,B+1)
    profs={}
    for k in ds:
        d=lcm(*(k*j-1 for j in ds))
        w=[d//(k*j-1) for j in ds]
        pro=defaultdict(list)
        for p in combinations_with_replacement(range(len(w)),k):
            v=sum(w[i] for i in p)
            K=F(k*d,(k-1)*v)-1
            if 2<=K<=B:pro[K].append(tuple(i+2 for i in p))
        profs[k]=pro
    Kset=set().union(*(set(x) for x in profs.values()))
    res=[]
    for K in sorted(Kset):
        p={k:profs[k][K][:] for k in ds if K in profs[k]}
        if 2 in p:p[2]=[x for x in p[2] if x[0]==x[1]]
        while True:
            p2={k:[x for x in pp if all(j in p and any(k in y for y in p[j]) for j in x)] for k,pp in p.items()}
            p2={k:pp for k,pp in p2.items() if pp}
            if p==p2:break
            p=p2
        if len(p)>1 and min(p)<K<max(p):res.append((K,p))
    return res

if __name__=="__main__":
    import sys
    B=int(sys.argv[1]) if len(sys.argv)>1 else 6
    ans=profiles(B)
    print("B",B,"potential mixed K values",len(ans))
    for K,p in ans: print("K=",K,"profiles",p)
    if B<=4: assert not ans
    if B in (5,6):
        assert ans==[(F(11,3),{3:[(3,3,5)],5:[(3,3,5,5,5)]})]
