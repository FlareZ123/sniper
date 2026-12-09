from collections import Counter
from math import gcd,lcm
A=[(2,2),(4,3),(20,13),(32,5),(36,29),(16,9),(48,1),(28,17),(40,21)]
B=[(31,15),(45,4),(27,13),(29,10),(30,28),(41,22),(18,1),(33,31),(24,3),(12,9),(9,7),(6,6),(3,2)]
C=[(37,1),(22,21),(34,2),(43,15),(26,23),(35,10),(39,3),(44,20),(38,24),(23,5),(21,13),(17,16),(25,6),(15,14),(14,12),(13,9),(11,8),(10,7),(7,4)]
lanes=[A,B,C,[(1,1)]]
N=257
rows=[(4*d,r+4*(a-1)) for r,ls in enumerate(lanes,1) for d,a in ls]
assert len(rows)==len({d for d,a in rows})==42
for d,a in rows:assert 1<=a<=d and d%4==0 and 1+(N-a)//d>=2
assert Counter(x for d,a in rows for x in range(a,N+1,d))==Counter(range(1,N+1))
for i,(d,a) in enumerate(rows):
    for e,b in rows[:i]:
        g=gcd(d,e)
        if (b-a)%g:continue
        h=e//g;t=0 if h==1 else ((b-a)//g*pow(d//g,-1,h))%h
        assert (a+d*t-1)%lcm(d,e)+1>N
assert sum(1+(N-a)//d for d,a in rows)==N
remaining=set(range(1,N+1));comp=[];by={x:d for d,a in rows for x in range(a,N+1,d)}
while remaining:
    x=min(remaining);d=by[x];comp.append(d);remaining.difference_update(range(x,N+1,d))
print("PASS",N,len(rows),"compact",comp)
