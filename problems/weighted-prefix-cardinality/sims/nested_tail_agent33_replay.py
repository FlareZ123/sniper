#!/usr/bin/env python3
"""Fast, exact-histogram replay and adversarial checks for Agent 4's theorem.

The original verifier enumerates labelled subsets. For fixed rank multiplicities,
all subsets with the same removed count vector have identical residual histogram,
feasibility and refinement outcomes. This script enumerates each such histogram
once, preserving every mathematically distinct outcome while avoiding factorial/
binomial duplication. The original verifier is still run separately for its
three-threshold and seeded-random suites.
"""
from functools import lru_cache
from itertools import product
import multi_threshold_reserve_agent4 as m

@lru_cache(maxsize=None)
def distinct_residuals(ranks):
    top=max(ranks, default=0)
    counts=tuple(ranks.count(r) for r in range(top+1))
    by_mass={}
    for removed in product(*(range(c+1) for c in counts)):
        amount=sum(x << r for r,x in enumerate(removed))
        residual=tuple(c-x for c,x in zip(counts,removed))
        by_mass.setdefault(amount,[]).append(residual)
    return by_mass

def all_feasible_residuals(ranks, amount, constraints):
    by_mass=distinct_residuals(tuple(ranks))
    return [hist for hist in by_mass.get(amount,())
            if all(sum(hist[a:]) >= quota for a,quota in constraints)]

m.all_feasible_residuals=all_feasible_residuals

def boundary_cases():
    cases={
      "negative cap":([0,1],0,((0,3),),None),
      "empty high stock":([0,0],1,((1,0),),{0}),
      "empty low stock feasible":([2,1],4,((1,0),),{0}),
      "empty low stock infeasible":([2,1],3,((1,0),),None),
      "zero mass":([0,1],0,((0,0),(1,0)),set()),
      "repeated ranks":([2,2,1,1],4,((1,1),(2,0)),{0}),
      "a0=0":([0,1,2],5,((0,1),(2,0)),{0,2}),
      "final low fill":([2,1,1,0,0],5,((2,0),),{0,3}),
      "duplicate thresholds":([2,2,1,0],4,((1,1),(1,2)),{0}),
      "threshold above max":([0,1],1,((3,0),),{0}),
      "empty stock":([],0,((0,0),),set()),
    }
    for name,(ranks,W,constraints,expected) in cases.items():
        got=m.nested_reserve_greedy(ranks,W,constraints)
        assert got==expected,(name,got,expected)
        assert m.check_case(ranks,W,constraints) is None,(name,m.check_case(ranks,W,constraints))
    return len(cases)

def top_d_adversarial():
    cases=mass_equal=remainder_equal=tail_equal=exact_2d=0
    for r in range(1,7):
      for d in range(1,5):
        for counts in product(range(4),repeat=r):
          stock=[]
          for rank,count in enumerate(counts):
            stock.extend([(rank,i) for i in range(count)])
          if len(stock)>10: continue
          stock.sort(reverse=True)
          if sum(1<<rank for rank,_ in stock)<d*(1<<r): continue
          T,rest=stock[:d],stock[d:]
          s=T[-1][0]
          massT=sum(1<<rank for rank,_ in T)
          target=d*(1<<r)-massT
          restmass=sum(1<<rank for rank,_ in rest)
          assert massT%(1<<s)==0 and massT<d*(1<<r)
          assert target%(1<<s)==0 and restmass>=target
          assert all(rank<=s for rank,_ in rest)
          U=None
          for mask in range(1<<len(rest)):
            candidate=[rest[j] for j in range(len(rest)) if (mask>>j)&1]
            if sum(1<<rank for rank,_ in candidate)==target:
              U=candidate; break
          assert U is not None
          E=T+U
          assert sum(1<<rank for rank,_ in E)==d*(1<<r)
          assert len(E)>=2*d
          for a in range(r+1):
            ct=sum(rank>=a for rank,_ in stock)
            ce=sum(rank>=a for rank,_ in E)
            assert ce>=min(d,ct)
            cap=max(0,ct-d)
            assert ct-ce<=cap
            if ct>=d and ce==d: tail_equal+=1
          cases+=1
          mass_equal += sum(1<<rank for rank,_ in stock)==d*(1<<r)
          remainder_equal += restmass==target
          exact_2d += len(E)==2*d
    return cases,mass_equal,remainder_equal,tail_equal,exact_2d

if __name__=="__main__":
    import time
    for name in ("exhaustive_two_thresholds","exhaustive_three_thresholds",
                 "random_three_thresholds","random_many_thresholds"):
        start=time.time()
        result=getattr(m,name)()
        assert result[0],(name,result)
        print(name,result[1],"PASS",round(time.time()-start,2),"s",flush=True)
    print("boundary cases",boundary_cases(),"PASS",flush=True)
    print("top-d adversarial",top_d_adversarial(),"PASS",flush=True)
