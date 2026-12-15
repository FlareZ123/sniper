#!/usr/bin/env python3
"""Independent exact checks of distinct inventory and joint profile laws."""
from fractions import Fraction
from spectral_tail33 import prime_types
from spectral_inventory33 import group_options, other_table
from spectral_profiles33 import profile_table, profile_masses
from spectral_excess33 import group_mass, worst_tails
from spectral_full49 import other_bound
from spectral_joint33 import correction as old_correction
from spectral_budget33 import correction

def independent_types(b,socle):
    groups=[]
    for e in range(3,(2*b if socle else b)+1):
        S,P=prime_types(e)
        for selfpair,count in ((True,S),(False,P)):
            if not count:continue
            unit=e//2 if socle and selfpair else e
            if unit<=b:groups.extend([(e,selfpair,unit)]*min(count,b//unit))
    return groups

def all_profile_laws(b,j,p):
    groups=independent_types(b,True)
    def walk(i,left,m):
        if i==len(groups):yield m;return
        e,s,u=groups[i]
        yield from walk(i+1,left,m)
        for k in range(1,min(p,left//u)+1):
            v=group_mass(e,s,k,j);den=sum(v);out={}
            for (M,E),w in m.items():
                for x,z in enumerate(v):
                    if z:
                        key=(max(M,x),E+x)
                        out[key]=out.get(key,0)+w*Fraction(z,den)
            yield from walk(i+1,left-u*k,out)
    yield from walk(0,b,{(0,0):Fraction(1)})

def check_profiles():
    checks=0;literal=0
    for b in range(11):
        for j in (1,2):
            for p in (1,2):
                T=1<<(2*b*j)
                laws=list(all_profile_laws(b,j,p));literal+=len(laws)
                H=b//2+1
                def encode(d):
                    a=[]
                    for h1 in range(1,H+1):
                        for h2 in range(1,h1+1):
                            a.append(sum(v for (M,E),v in d.items() if (M==1 and E>=h1) or (M==2 and E>=h2)))
                    return tuple(a)
                codes=set(encode(d) for d in laws)
                expected={a for a in codes if not any(a!=q and all(x<=y for x,y in zip(a,q)) for q in codes)}
                result=profile_table(b,j,p)[b]
                actual={encode({(M,E):Fraction(v,T) for M,E,v in profile_masses(x,T)}) for x in result}
                assert actual==expected,(b,j,p,len(actual),len(expected))
                t=worst_tails(b,j,p)
                assert all(x==max(sum(v for (M,E),v in d.items() if E>=i) for d in laws)*T for i,x in enumerate(t,1))
                checks+=1
    print('joint Pareto vs literal laws:',checks,literal,flush=True)

def check_inventory():
    checks=improved=0
    for n in range(13):
        for j,p in ((1,0),(2,0),(1,1),(1,2),(2,2)):
            groups=independent_types(n,False);exact={}
            def walk(i,b,E,v):
                if i==len(groups):
                    exact[b,E]=max(exact.get((b,E),0),v);return
                e,s,_=groups[i]
                walk(i+1,b,E,v)
                for c,x,z in group_options(e,s,n-b,j,p):
                    walk(i+1,b+c,E+x,v*z)
            walk(0,0,0,1)
            t=other_table(n,j,p)
            for b,row in enumerate(t):
                for E,y in enumerate(row):
                    x=max((v for (c,z),v in exact.items() if c==b and z<=E),default=0)
                    assert x==y,(n,j,p,b,E,x,y)
                    checks+=1
                if p==0:
                    assert row[0]<=other_bound(b,j)
                    improved+=row[0]<other_bound(b,j)
    print('literal inventory cells:',checks,'strict over repeat-relaxation:',improved,flush=True)

def check_corrections():
    checks=improved=0
    for n in range(1,13):
        for a in range(n+1):
            for k in range(n-a+1):
                for p in (1,2):
                    for j in range(1,min(3,n-1)+1):
                        x=old_correction(n,a,k,j,p);y=correction(n,a,k,j,p)
                        assert 0<=y<=x
                        checks+=1;improved+=y<x
    print('correction cells:',checks,'strict:',improved,flush=True)
    for cell in ((20,0,0,1,2),(30,0,0,1,2),(40,0,0,1,2),(45,0,0,1,2),(45,2,1,2,2)):
        x=old_correction(*cell);y=correction(*cell)
        print(cell,x,y,float(x/y),flush=True)

if __name__=='__main__':
    check_profiles();check_inventory();check_corrections()
