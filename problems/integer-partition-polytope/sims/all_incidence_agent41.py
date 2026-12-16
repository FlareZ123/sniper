#!/usr/bin/env python3
"""Integer-only supplementary checks of the all-index incidence theorem."""
from math import gcd
from weighted_incidence_family_agent41 import fiber


def matrix(p,c,Y,E,extra=None):
    m=len(c);D=[[0]*(m+1) for _ in range(m+1)]
    D[0]=[Y-1]+[-1]*m
    for i in range(m):
        D[i+1][0]=D[i+1][i+1]=-1
        D[i+1][(i+1)%m+1]=E[i]
    if extra:
        i,j,e=extra;D[i+1][j+1]=e
    return D,[p]+c


def pure(m,r):
    special={0} if r==1 else {0,3}
    c=[2 if i in special else 1 for i in range(m)]
    assert sum(c)%3==0
    Y=sum(c)//3+1
    E=[(3+c[i])//c[(i+1)%m] for i in range(m)]
    assert all(E[i]*c[(i+1)%m]==3+c[i] for i in range(m))
    P=1;R=0
    for e in E:P*=e;R=e*R+1
    assert (P-1)%3==R%3==0
    h=(P-1)//3;u=[R//3]
    for e in E[:-1]:u.append(e*u[-1]-h)
    assert E[-1]*u[-1]-h==u[0]
    w=[h]+u;D,C=matrix(3,c,Y,E)
    g=gcd(*w)
    assert g==(3 if (m%9==(5 if r==1 else 1)) else 1)
    if r==1:
        B=4**(m-2)
        assert h==(10*B-1)//3
        assert u==[(8*B+1)//9]+[(10*B-1)//9+4**j for j in range(m-1)]
    else:
        B=4**(m-5)
        assert h==(400*B-1)//3
        assert u==[(338*B+1)//9,h//3+10*B+1,h//3+40*B+4,(320*B+73)//9]+[h//3+41*4**j for j in range(m-4)]
    return w,D,C,g,E,Y


def verify(w,D,c,g):
    k=len(w)
    assert min(w)>0 and len(set(w))==k and gcd(*w)==g
    assert all(sum(a*b for a,b in zip(row,c))==0 for row in D)
    assert all(sum(w[i]*D[i][j] for i in range(k))==0 for j in range(k))
    alts={tuple(1+row[j] for row in D) for j in range(k)}
    assert len(alts)==k and all(min(y)>=0 for y in alts)
    assert sum(y.count(0) for y in alts)==3*k-3
    return alts


def fractional_residue_check(E,c,Y,g):
    # Normalize min nonhub t_i/c_i; use the resulting denominator/parity.
    m=len(E);d=2*g;tested=0
    for ell in range(1,d):
        parity=ell%2
        domains=[list(range(parity if a==1 else 0,d,2)) for a in c]
        for start in domains[0]:
            r=[start]
            for i,e in enumerate(E[:-1]):
                options=[v for v in domains[i+1] if (e*v-r[-1]-ell)%d==0]
                if not options:break
                assert len(options)==1;r+=options
            if len(r)!=m or (E[-1]*r[0]-r[-1]-ell)%d:continue
            if 0 not in r:continue
            tested+=1
            assert sum(r)>(Y-1)*ell+d, (m,ell,r,Y)
    return tested


def special19():
    p=10;m=19;B=11**17;h=(61*B-1)//10
    u=[0]+[(h+7*11**j)//10 for j in range(m-1)]
    u[0]=5*u[-1]-h
    D,c=matrix(p,[2]+[1]*(m-1),3,[12]+[11]*(m-2)+[5],(m-1,1,1))
    return [h]+u,D,c


def special7():
    w=[8999,3625,1876,2257,2286,2431,3156,2367]
    D=[[2]+[-1]*7]+[[0]*8 for _ in range(7)]
    for i,Z,P in [(1,[1,2],{3:3}),(2,[3],{4:6}),(3,[4],{5:5}),
                   (4,[5],{6:5}),(5,[6],{7:5}),(6,[7],{1:4,2:1}),(7,[],{2:4})]:
        D[i][0]=-1
        for z in Z:D[i][z]=-1
        for j,e in P.items():D[i][j]=e
    return w,D,[4,1,1,2,1,1,1,1]


if __name__=='__main__':
    w,D,c=special7();F=fiber(w);assert F==verify(w,D,c,1)|{(1,)*8}
    print('k=8 exact fiber',len(F),'total',sum(w))
    w,D,c=special19();verify(w,D,c,1)
    print('k=20 exceptional saturated matrix exact, total',sum(w))
    w=[33,29,25,12];F=fiber(w)
    assert F=={(1,1,1,1),(3,0,0,0),(0,3,0,1),(0,0,3,2)}
    print('k=3 exact fiber',len(F),'total',sum(w),'zero incidence',7)
    count=ng3=res=0
    for m in range(11,302,2):
        r=(-m)%3
        if r==0 or m==19:continue
        w,D,c,g,E,Y=pure(m,r);verify(w,D,c,g)
        res+=fractional_residue_check(E,c[1:],Y,g)
        count+=1;ng3+=(g==3)
    print('pure-cycle families:',count,'parameter checks;',ng3,'nonsaturated;',res,'exact fractional residue cases excluded')
