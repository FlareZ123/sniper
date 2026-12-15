"""Exact simplex-cover certificate for the Q=15 all-isolate case.

For alpha>=0, sum alpha=1, choose beta>=0 with sum beta=149/150
such that p.beta>=T whenever p.alpha>T, T in {1,2}, and every
pair of entries of the nonnegative integral p has sum at least T.
All arithmetic is rational; the nine splits and ten witnesses are inert.
"""
from fractions import Fraction as F
from itertools import product

# A split is (p, T, positive subtree, nonpositive subtree).
# A leaf is a positive integer triple; normalize it to sum 149/150.
TREE=((3,0,2),2,
    ((2,3,0),2,(2696,1317,606),(1496,729,606)),
    ((3,0,3),2,
        ((2,3,0),2,(698,441,202),
            ((3,1,1),2,(755,429,306),
                ((3,2,0),2,(610,435,296),(298,245,202)))),
        ((3,1,1),2,(1057,723,306),
            ((2,3,0),2,(312,292,141),
                ((3,2,0),2,(312,282,151),(451,435,306))))))

S=F(149,150)

def norm(v):
    return tuple(F(x,sum(v)) for x in v)

def dot(a,b):
    return sum(x*y for x,y in zip(a,b))

def clip(poly,p,T):
    """Closed halfplane p.x>=T intersected with cyclic convex polygon."""
    out=[]
    for a,b in zip(poly,poly[1:]+poly[:1]):
        da,db=dot(p,a)-T,dot(p,b)-T
        if da>=0 and (not out or out[-1]!=a): out.append(a)
        if da*db<0:
            v=tuple((db*x-da*y)/(db-da) for x,y in zip(a,b))
            assert dot(p,v)==T and sum(v)==1 and min(v)>=0
            if not out or out[-1]!=v: out.append(v)
    if len(out)>1 and out[0]==out[-1]: out.pop()
    return out

def verify():
    splits=leaves=tests=0
    maxcoef=0
    minmargin=None
    def recurse(poly,node):
        nonlocal splits,leaves,tests,maxcoef,minmargin
        assert poly and all(sum(v)==1 and min(v)>=0 for v in poly)
        if len(node)==3:
            leaves+=1
            beta=tuple(S*x for x in norm(node))
            assert min(beta)>0 and sum(beta)==S
            for v in poly:
                for T in (1,2):
                    # If an entry exceeds this cap, lowering it to the cap
                    # leaves every pair sum >=T and preserves strict mass:
                    # cap>=T; if v_i>0 then cap*v_i>T.
                    bounds=[T if a==0 else max(T,int(T/a)+1) for a in v]
                    maxcoef=max(maxcoef,*bounds)
                    for p in product(*(range(b+1) for b in bounds)):
                        if sum(p)-max(p)<T or dot(p,v)<=T: continue
                        margin=dot(p,beta)-T
                        assert margin>=0,(poly,beta,p,T,v,margin)
                        minmargin=margin if minmargin is None else min(minmargin,margin)
                        tests+=1
            return
        p,T,yes,no=node
        assert len(p)==3 and T in (1,2)
        splits+=1
        pos=clip(poly,p,T)
        neg=clip(poly,tuple(-x for x in p),-T)
        assert pos and neg
        recurse(pos,yes)
        recurse(neg,no)
    recurse([norm((1,0,0)),norm((1,1,0)),norm((1,1,1))],TREE)
    assert splits==9 and leaves==10
    assert S<1-F(16,2501)
    print(f"PASS: {splits} splits, {leaves} witnesses, {tests} strict vertex-row tests, max cap {maxcoef}, minimum margin {minmargin}")

if __name__=='__main__': verify()
