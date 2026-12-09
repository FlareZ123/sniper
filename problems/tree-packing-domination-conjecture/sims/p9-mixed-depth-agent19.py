"""Exact compressed tree replay for the mixed-depth radius-nine construction.

Each path consists of (child type, multiplicity) pairs in the subdivided tree.
The center is the representative with child index zero at each step. The
number of targets at each exact LCA depth is computed without expansion.
"""
from fractions import Fraction as F
from math import prod


def edge(path, name, count=1):
    return path + (("e_"+name,count),(name,1))


def ball_count(center, target, radius):
    common = 0
    for a,b in zip(center,target):
        if a != b:
            break
        common += 1
    result = 0
    for d in range(common+1):
        if d == len(target):
            count = 1
        elif d == len(center) or d == common:
            count = prod(mult for _,mult in target[d:])
        else:
            count = (target[d][1]-1)*prod(mult for _,mult in target[d+1:])
        if len(center)+len(target)-2*d <= radius:
            result += count
    return result


def verify(l,k):
    N=18*(7*l-8)*k
    A=F(11,14*l); B=F(1,2)-A
    ws=F(9,49); wd=F(3*(7*l-8),154*l)
    a=edge((),"a",N); b=edge(a,"b")
    gs=edge(a,"gs",2); gd=edge(b,"gd",l)
    vs=edge(gs,"vs",7*N//9); vd=edge(gd,"vd",11*N//(7*l-8))
    hs=edge(vs,"hs",7*N//2); hd=edge(vd,"hd",11*N//3)
    assert 7*N%9==7*N%2==11*N%(7*l-8)==11*N%3==0
    hubs=[(hs,ws),(hd,wd)]
    dual=[(a[:-1],A*N),(b[:-1],B*N),(vs[:-1],ws),(vd[:-1],wd)]
    H=sum(prod(c for _,c in path) for path,_ in hubs)
    S=sum(prod(c for _,c in path)*w for path,w in hubs)
    W=sum(prod(c for _,c in path)*w for path,w in dual)
    assert H==N**3*(F(49,9)+F(121*l,3*(7*l-8)))
    assert S==F(25,14)*N**3
    assert W==N**2
    centers=[(),a,b,gs,gd,vs,vd,hs,hd]
    for h in (hs,hd):
        for i in range(1,4):
            h=edge(h,"leg"+str(i))
            centers.append(h)
    for center in centers:
        hit=sum(ball_count(center,path,6)*w for path,w in hubs)
        mass=sum(ball_count(center,path,9)*w for path,w in dual)
        assert hit<=mass,(l,k,center,hit,mass)
        if center==a:
            assert hit==W
    return S**3/(H*W**3)


if __name__=='__main__':
    for l in [2,3,4,5,8,10,20,50,100,1000]:
        C=verify(l,1)
        for k in (2,7): assert verify(l,k)==C
        print(l,C,float(C))
    limit=F(25,14)**3/(F(49,9)+F(121,21))
    assert limit==F(140625,276752)
    print('30 exact compressed dual checks passed; limit',limit)
