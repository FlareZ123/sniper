"""Exact arithmetic exclusions for all admissible m<=2000 in Q7.
The proof is in ../im-results/intermediate-bases-agent17.md."""
from math import comb
if __name__=="__main__":
    checked=analytic=0
    unresolved=[]
    for m in range(4,2001):
        c=P=1
        for r in range(1,(m-2)//2+1):
            c=c*(m-r+1)//r
            P+=c
            checked+=1
            if m>=4*r:
                analytic+=1
                continue
            C=c*(m-r)//m
            if (P&-P)>=C:
                unresolved.append((m,r,P&-P,C))
    assert checked==998001
    assert analytic==499500
    assert not unresolved,unresolved
    print("All",checked,"admissible pairs excluded; analytic",analytic,"2-adic",checked-analytic)
