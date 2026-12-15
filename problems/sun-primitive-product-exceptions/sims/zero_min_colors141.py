"""Exact extension of Director fixed-third-sum DP to odd n=3 mod 4.
Python 3 standard library only. A complete repeated state SET, not merely its
size, proves eventual periodicity. See the accompanying manuscript.
"""
from itertools import combinations

def step(states, offsets, remaining=None):
    out=set()
    for state in states:
        d={j:(a,c) for j,a,c in state}
        a,c=d.pop(0,(0,-1))
        needed=2-a
        if not 0<=needed<=len(offsets):
            continue
        for js in combinations(offsets,needed):
            z=d.copy()
            label=c if c>=0 else max((cc for _,cc in d.values()),default=-1)+1
            good=True
            for j in js:
                jd,jc=z.get(j,(0,-1))
                if jd==2:
                    good=False
                    break
                if jc==label:
                    z[j]=(jd+1,label)
                    if remaining is None or len(z)!=remaining or any(dd!=2 or cc!=label for dd,cc in z.values()):
                        good=False
                        break
                else:
                    if jc>=0:
                        z={v:(dd,label if cc==jc else cc) for v,(dd,cc) in z.items()}
                    z[j]=(jd+1,label)
            if not good:
                continue
            if a and not any(cc==c for dd,cc in z.values()) and remaining!=0:
                continue
            ren={}
            new=[]
            for v,(dd,cc) in sorted(z.items()):
                ren.setdefault(cc,len(ren))
                new.append((v-1,dd,ren[cc]))
            out.add(tuple(new))
    return out

def left(b):
    ss={()}
    d=2*b-1
    for i in range(2*b-2):
        if i%2==0:
            offsets=[1,d]
        else:
            x=(i+1)//2
            j=2*(b-x)-1
            offsets=[1]+([j-i] if j>i else [])
        ss=step(ss,offsets)
    return ss

def block(ss,b):
    for offs in ([1,2*b-1],[1],[1,2*b-1],[1]):
        ss=step(ss,offs)
    return ss

def right(ss,b):
    L=2*b-1
    for i in range(L):
        offs=[1] if i<L-1 else []
        if i%2==0:
            j=2*(b-1)-i
            if j>i:
                offs.append(j-i)
        ss=step(ss,offs,L-i-1)
    return () in ss

def direct(n,b):
    p=[0]+[v for k in range(1,(n+1)//2) for v in (k,n-k)]
    inv={v:i for i,v in enumerate(p)}
    ss={()}
    for i,x in enumerate(p):
        offs=sorted({inv[(s-x)%n]-i for s in (0,1,b) if inv[(s-x)%n]>i})
        ss=step(ss,offs,n-i-1)
    return () in ss

def certify3(b):
    ss=left(b)
    for offs in ([1,2*b-1],[1]): ss=step(ss,offs)
    seen={}
    results=[]
    n=4*b-1
    small=[k for k in range(7,n,4) if b<k and not direct(k,b)]
    while frozenset(ss) not in seen:
        seen[frozenset(ss)]=len(results)
        results.append((n,len(ss),right(ss,b)))
        ss=block(ss,b)
        n+=4
    first=seen[frozenset(ss)]
    return first,len(results),max(t[1] for t in results),small,[n for n,_,h in results if not h],results[first:]

# b=7 corresponds to actual unit sums {1,2,8} by vertex translation.
# At n=15 the three unit sums {1,2,7} give a literal cycle.
first,end,maxsize,small,fail,period=certify3(7)
assert (first,end,maxsize,small,fail)==(14,17,87,[11,15,19],[27,35,43])
assert all(h for _,_,h in period)
cycle=[1,0,7,10,12,4,3,13,9,8,14,2,5,11,6]
assert sorted(cycle)==list(range(15))
assert {(x+y)%15 for x,y in zip(cycle,cycle[1:]+cycle[:1])}=={1,2,7}
print('ZERO SHIFT fixed-third-sum DP:',first,end,maxsize,small,fail)
