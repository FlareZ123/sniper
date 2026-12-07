"""Exact diagnostics for mixed primary orders at D=9,10."""
from random import Random
from check_mixed_cap5 import fac,divs,powers,rich_plan,rich_hist,grid,decode_trial
from check_exact_caps678_agent5 import base,split,schedule,squarefree_divisor,hist,literal_general,ceildiv,random_pop,decode


def plan(R,k,F):
    w=base(R,k)
    if k==7:
        if R%7==0:return squarefree_divisor(R,k)
        if len(F)==2 and F.get(3)==1 and F.get(2,0)>=2:
            b=F[2];q=2**(b-1)
            if b%3==0:return schedule(R,k,0,[(5*q,1)]),False
            if b%3==2:return schedule(R,k,0,[(3*q,1)]),False
        if len(F)==2 and F.get(2)==1 and F.get(3,0)>=2:
            b=F[3];q=3**(b-1)
            if b%6==0:return schedule(R,k,0,[(5*q,3)]),False
            if b%6==4:return split(w,q-1),False
        return w,False
    if k==8:
        b=F.get(2,0)
        if b>=3:return schedule(R,k,1,[(R-10,2),(R-4,4)]),False
        if b==2:return schedule(R,k,0,[(R-6,2)]),False
        if b==1 and len(F)==2 and F.get(3,0)>=2 and F[3]%2==0:
            q=3**(F[3]-1);return schedule(R,k,0,[(5*q,1)]),False
        return w,False
    raise AssertionError(k)


def extra(F,k):
    if k==7:return int(len(F)==2 and F.get(2)==1 and F.get(3,0)%6==4)
    return int(F.get(2,0)>=3)


def main():
    rng=Random(17051207);cases=literal=decoder=large=0
    for R in range(2,8000):
        F=fac(R)
        if len(F)<2:continue
        Ds=[d for d in divs(F) if d>1]
        for k in [7,8]:
            w,branch=plan(R,k,F)
            assert len(w)==ceildiv(R-1,k)+extra(F,k) and sum(w)==R-1
            assert all(0<=v<=k for v in w)
            m=hist(R,k,w,branch,Ds);cases+=1
            decode(F,m,random_pop(F,rng));decoder+=1
            if R<300:
                z=literal_general(R,k,w,branch)
                assert m=={d:sum(v%d==0 for v in z) for d in Ds};literal+=1
    for p,r,B in [(2,3,14),(3,2,10)]:
        for b in range(2,B+1):
            R=p**b*r;F={p:b,r:1};Ds=[d for d in divs(F) if d>1]
            for k in [7,8]:
                w,branch=plan(R,k,F);m=hist(R,k,w,branch,Ds)
                assert len(w)==ceildiv(R-1,k)+extra(F,k) and sum(w)==R-1
                decode(F,m,random_pop(F,rng));large+=1
    divisible=divisor_checks=0
    for k in range(4,150):
        K=fac(k);a=max(K.values())
        if a<2:continue
        C=k*a;threshold=4*a*k*C*C
        for p in [2,3,5,7]:
            x=1;F=K.copy()
            while x<=threshold:x*=p;F[p]=F.get(p,0)+1
            R=k*x;pl=rich_plan(R,k)
            assert pl[0]==x+1
            for d in divs(F):
                if d>1:
                    delta=rich_hist(R,k,d,pl)-grid(R,k,d)
                    assert abs(delta)<=a and (d<=C or delta==0)
                    divisor_checks+=1
            decode_trial(F,k,pl,rng);divisible+=1
    print('PASS',divisible,'large divisor-cap decoders;',divisor_checks,'localized divisor changes')
    print('PASS',cases,'small mixed cap/order pairs;',literal,'literal trees;',decoder,'decoders;',large,'large two-primary residue cases')

if __name__=='__main__':main()
