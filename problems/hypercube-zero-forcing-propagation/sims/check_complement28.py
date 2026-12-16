"""Exact small complement census and the Q5 counterexample."""
from itertools import combinations

def history(d,s):
    B=set(s); V=set(range(1<<d)); h=[]
    while B!=V:
        targets=set()
        for u in B:
            w={u^(1<<i) for i in range(d)}-B
            if len(w)==1:targets|=w
        if not targets:break
        h.append(sorted(targets));B|=targets
    return h,V-B

for d in (1,2,3,4):
    V=set(range(1<<d));k=len(V)//2;count=0
    for s in combinations(range(len(V)),k):
        _,W=history(d,s)
        if W:continue
        count+=1
        assert not history(d,V-set(s))[1]
    print(d,count,'forcing seeds, all complements force')
V=set(range(32)); S={u for u in V if 0xf70ce225>>u&1}; C=V-S
assert len(S)==len(C)==16
assert history(5,S)==([[12,21,22],[16,20],[4,8,17],[1,6,10,23,27],[3,7,11]],set())
h,F=history(5,C)
assert h==[[28]] and F=={u for u in V if 0xe70ce225>>u&1} and F and not F&C
assert all(len({u^(1<<i) for i in range(5)}&F)!=1 for u in V-F)
print('PASS: Q5 complement failure with explicit disjoint fort')
