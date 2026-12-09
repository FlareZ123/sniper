"""Exact compressed dual replay for mixed-length radius-nine construction.

Uses fractions, independent LCA counting in a subdivided regular-type tree.
The long weights are upper bounds lambda*w+2, accommodating order rounding.
Short weights are actual nonnegative integer leg loads, two types per v_s.
"""
from fractions import Fraction as F
from math import prod, ceil


def edge(path,name,count=1):
    return path+(("e_"+name,count),(name,1))


def ball_count(center,target,radius):
    common=0
    for a,b in zip(center,target):
        if a!=b: break
        common+=1
    result=0
    for d in range(common+1):
        if d==len(target): count=1
        elif d==len(center) or d==common:
            count=prod(m for _,m in target[d:])
        else: count=(target[d][1]-1)*prod(m for _,m in target[d+1:])
        if len(center)+len(target)-2*d<=radius: result+=count
    return result


def mass(points):
    return sum(prod(m for _,m in p)*w for p,w in points)


def verify(l,k,scale):
    N=4*(3*l-2)*k
    lam=N*scale
    A=F(1,2*l); B=F(1,2)-A
    ws=F(2,9); wd=F(3*l-2,18*l)
    C=30*(1+ceil(lam/N))
    a=edge((),"a",N); b=edge(a,"b")
    gs=edge(a,"gs",2); gd=edge(b,"gd",l)
    vs=edge(gs,"vs",3*N//4); vd=edge(gd,"vd",3*N//(3*l-2))
    q,r=divmod(int(lam*ws),3*N)
    shallow=[(edge(vs,"hs0",3*N-r),q)]
    if r: shallow.append((edge(vs,"hs1",r),q+1))
    hd=edge(vd,"hd",3*N)
    long=[(p,lam*ws+2) for p,_ in shallow]+[(hd,lam*wd+2)]
    short=shallow
    dual=[(a[:-1],lam*A*N+C*N),(b[:-1],lam*B*N+C*N),
          (gs,C*N),(vs[:-1],C),(vd[:-1],lam*wd+C)]
    dual += [(p[:-1],w) for p,w in shallow]
    H=mass([(p,1) for p,_ in long]); Ls=mass(short)
    assert H==N**3*(F(9,2)+F(9*l,3*l-2))
    assert mass([(p,ws) for p,_ in shallow]+[(hd,wd)])==F(3,2)*N**3
    assert F(1,3)*lam*N*N-F(3,2)*N*N < Ls <= F(1,3)*lam*N*N
    W=mass(dual)
    assert W<=lam*N*N+7*C*N*N
    centers=[(),a,b,gs,gd,vs,vd]+[p for p,_ in long]
    for h,_ in long:
        for i in range(1,5):
            h=edge(h,"leg"+str(i))
            centers.append(h)
    for center in centers:
        hit=sum(ball_count(center,p,6)*w for p,w in long)
        hit+=sum(ball_count(center,p,8)*w for p,w in short)
        cap=sum(ball_count(center,p,9)*w for p,w in dual)
        assert hit<=cap,(l,k,scale,center,hit,cap)
    return len(centers)


if __name__=='__main__':
    checks=0; cases=0
    for l in [2,3,4,7,10,30,100,1000]:
        for k in [1,2,7]:
            for scale in [F(1,10),F(1,3),F(1),F(5,2),F(10),F(99)]:
                checks+=verify(l,k,scale); cases+=1
    print(cases,'exact instances;',checks,'center-type constraints passed')
    C0=F(140625,276752)
    for Q in range(6,12):
        effective=F(9,20)/(1-F(1,3*Q))**3
        assert (effective>C0)==(Q<=8)
        print('Q',Q,'effective cubed ratio',effective,'coefficient',4*(1/(27*float(effective)))**.25)
