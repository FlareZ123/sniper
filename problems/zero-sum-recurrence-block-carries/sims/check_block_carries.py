from itertools import product
from collections import Counter

# a_0=2, a_1=3, a_2=2, a_{j+3}=2*a_{j+1}.
# P=X(X^2-2), simple expanding +/-sqrt(2), stable root zero.
def terms(n):
    a=[2,3,2]
    while len(a)<n:a.append(2*a[-2])
    return a[:n]

def direct(n,D,target):
    s=Counter({0:1})
    for a in terms(n):
        t=Counter()
        for x,m in s.items():
            for d in D:t[x+a*d]+=m
        s=t
    return s[target]

def automaton(n,D,target):
    # quotient C(q)=(q0,q2), coordinates t=q2/2,b=q0-t.
    # update (t,b)->(2t+d0+3*d1,d0). Initial high remainder is d*v.
    k,r=divmod(n,2)
    if n==0:return int(target==0)
    if not D:return 0
    B=max(map(abs,D)); T=max(4*B,abs(target)+B)
    states=Counter({(0,0):1}) if not r else Counter((d,d) for d in D)
    for _ in range(k):
        nxt=Counter()
        for (t,b),c in states.items():
            for d0,d1 in product(D,repeat=2):
                u=2*t+d0+3*d1; v=d0
                if abs(u)<=T and abs(v)<=B:nxt[u,v]+=c
        states=nxt
    return sum(c for (t,b),c in states.items() if t+b==target)

checks=0
for D in ((),(0,),(-1,0,1),(-2,1,3),(-3,-1,0,2),(1,3)):
    for n in range(13):
        for target in (-10,-1,0,1,10):
            a=direct(n,D,target); b=automaton(n,D,target)
            assert a==b,(n,D,target,a,b)
            checks+=1
print(f'PASS {checks} exact comparisons of original-coordinate count and bounded block carries')
