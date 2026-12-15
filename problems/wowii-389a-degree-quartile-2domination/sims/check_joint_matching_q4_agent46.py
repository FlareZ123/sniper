"""Exact local-pattern certificate for q=4 degree-histogram deficit."""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from functools import lru_cache

SCALE=10**6
P,T,Z=F(2,5),F(3,5),F(1,5)
V={3:263557,4:173612,5:110159,6:66409,7:35510,8:16202,9:5226}
C=57776
TAIL=13

@lru_cache(None)
def bad(d,full):
    s=d-1-2*full
    assert s>=0
    return Z**(full+1)*T**s*(1+(2*full+1)*P/Z+s*P/T)

@lru_cache(None)
def H(d):
    return max(bad(d,j) for j in range((d-1)//2+1))

def patterns(i,j):
    for c in range(i):
        a,b=i-1-c,j-1-c
        for aa in range(a//2+1):
            for bb in range(b//2+1):
                for cc in range(c//2+1):
                    for ab in range(min(a-2*aa,b-2*bb)+1):
                        for ac in range(min(a-2*aa-ab,c-2*cc)+1):
                            for bc in range(min(b-2*bb-ab,c-2*cc-ac)+1):
                                k=aa+bb+cc+ab+ac+bc
                                s=a+b+c-2*k
                                ap,bp=2*aa+ab+ac,2*bb+ab+bc
                                a_s,b_s=a-ap,b-bp
                                assert min(s,a_s,b_s)>=0
                                yield (k,s,aa+ac+cc,bb+bc+cc,
                                       ap*bp-ab,ap*b_s+a_s*bp,a_s*b_s,c,ab)

def costs(i,j):
    for k,s,fi,fj,w_pp,w_ps,w_ss,c,ab in patterns(i,j):
        repair=Z**(k+1)*T**s*(2*k*P/Z+s*P/T+
                    w_pp*(P/Z)**2+w_ps*P**2/(Z*T)+w_ss*(P/T)**2)
        yield bad(i,fi)+bad(j,fj)-repair,c,ab,fi+fj

def main():
    np=nt=0
    min_slack=None
    low_slack=F(30600,SCALE)
    for i,j in combinations_with_replacement(range(3,TAIL+1),2):
        cap=F(V.get(i,0)+V.get(j,0)+C,SCALE)
        if j==TAIL:
            mx=H(i)+H(j)
        else:
            vals=list(costs(i,j))
            np+=len(vals)
            mx=max(v[0] for v in vals)
        slack=cap-mx
        assert slack>=0,(i,j,cap,mx,slack)
        if j<=4:
            assert slack>=low_slack,(i,j,slack)
        min_slack=slack if min_slack is None else min(min_slack,slack)
        nt+=1
    gap=4*C+sum(V.values())-800000
    assert (nt,np,min_slack,gap)==(66,41221,F(33,25000000),101779)
    assert V[5]>gap and 19*V[5]>20*gap
    print("PASS",nt,"degree-pair types;",np,"local patterns; min exact slack",min_slack)
    print("baseline normalized excess",F(gap,SCALE),"no-degree-five margin",F(V[5]-gap,SCALE))
    print("low-low matching-edge discount",low_slack)

if __name__=="__main__":
    main()
