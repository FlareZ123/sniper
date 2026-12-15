"""Exact joint-gauge counterexample to sequential global optimality."""
from itertools import permutations
from root_order_agent23 import lr,total

def dp(s,t,x,u,v):
    return int(v==t and s<t<x and t<u)
def dq(a,b,x,s,t):
    return -int(a==s and s<t<b and x!=t)-int(a<s<t<b and t<x)
def joint(a,b,u,v,s,t):
    return lr(a,b,u,v,s,t)+dp(s,t,a,u,v)-dp(s,t,b,u,v)+dq(a,b,v,s,t)-dq(a,b,u,s,t)
def rank_types():
    for left in (False,True):
        for right in (False,True):
            for z in permutations(range(6-left-right)):
                s,t,*rest=z
                a=s if left else rest.pop(0)
                b,u=rest.pop(0),rest.pop(0)
                v=t if right else rest.pop(0)
                yield a,b,u,v,s,t
def improvement(w,L):
    s,t=w[0],w[-1]
    if len(w)<=L:return 0
    return sum(int(v==t and s<t<b and t<y)-int(a==s and s<t<b)-int(a<s<t<b and t<y)
               for i in range(len(w)-L) for a,b,y,v in [(w[i],w[i+1],w[i+L-1],w[i+L])])
def main():
    n=0
    for a,b,u,v,s,t in rank_types():
        z=joint(a,b,u,v,s,t)
        assert z>=0,(a,b,u,v,s,t,z)
        n+=1
    assert n==984
    checked=better=worse=0;bad=None
    for m in range(2,8):
        for w in permutations(range(m)):
            for L in range(3,m+2):
                x,y=total(w,L,lr),total(w,L,joint)
                assert y>=0 and x-y==improvement(w,L),(w,L,x,y)
                checked+=1;better+=y<x;worse+=y>x
                if y>x and bad is None:bad=(w,L,x,y)
    witness=(0,1,3,4,2)
    assert (total(witness,3,lr),total(witness,3,joint))==(1,0)
    assert bad is not None
    print('exact nonnegative local types',n,'word/span comparisons',checked,'improved',better,'worse',worse,'strict gain',witness,'strict loss',bad)
if __name__=='__main__':main()
