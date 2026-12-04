"""Exact finite-field checks for separated opposite-matching defects.
The two-path reduction is independent of the tests.
"""
from itertools import product
from unanchored_cycle_agent47 import eye,tr,rank,sub
from rank_one_cycle_agent47 import all_mats,fan_dp

def rowcost(A,N,p):
    return rank(sub(N,A,p),p)+len(A[0])-rank(A+N,p)
def colcost(N,C,p):
    return rowcost(tr(N),tr(C),p)
def feasible(A,C,a,b,s,p):
    t=len(A)
    if max(t-rank(A,p),t-rank(C,p))>s:return False
    return any(rank(N,p)>=t-s and rowcost(A,N,p)<=a*s and colcost(N,C,p)<=b*s for N in all_mats(p,t,t))
def test():
    count=0
    for p,t in [(2,1),(2,2),(3,1)]:
        I=eye(t)
        for A,C in product(all_mats(p,t,t),repeat=2):
            for a,b in [(1,1),(1,2),(2,1),(2,2)]:
                k=a+b+1
                AA=[A]+[I]*(k-1);BB=[I]*k;BB[b]=C
                for s in range(t+1):
                    assert feasible(A,C,a,b,s,p)==fan_dp(AA,BB,p,t+s),(A,C,a,b,s,p)
                    count+=1
        print("exhaustive",p,t,count,flush=True)
    A=[[0,0,0],[0,0,1],[0,1,0]]
    C=[[0,0,0],[0,0,1],[0,1,1]]
    for p in (2,3):
        I=eye(3)
        assert not feasible(A,C,1,1,1,p)
        assert feasible(A,C,1,1,2,p)
        assert not fan_dp([A,I,I],[I,C,I],p,4)
        assert fan_dp([A,I,I],[I,C,I],p,5)
    print("PASS",count,"exhaustive budget decisions; strict gap verified over F2,F3")
if __name__=="__main__":test()
