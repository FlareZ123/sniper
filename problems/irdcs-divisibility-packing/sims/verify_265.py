from math import gcd,lcm
from collections import Counter
A=[(2,2),(4,1),(20,15),(36,31),(32,7),(16,11),(44,19),(48,3),(24,23)]
B=[(3,1),(6,3),(12,6),(34,2),(35,24),(18,14),(31,29),(9,8),(29,12),(27,11),(28,20),(33,23),(42,5)]
C=[(11,9),(17,17),(25,7),(21,14),(13,11),(7,5),(26,10),(38,1),(43,23),(23,6),(40,25),(14,13),(41,3),(39,4),(30,16),(10,8),(46,21),(37,22),(15,15),(47,2)]
def assert_cover(n,rows):
    ds=set();counter=Counter()
    for d,a in rows:
        assert d not in ds and 1<=a<=d
        ds.add(d);points=list(range(a,n+1,d));assert len(points)>=2
        counter.update(points)
    assert counter==Counter(range(1,n+1))
for rows in (A,B,C):assert_cover(67,rows)
lanes=[C,[(d,(a-2)%d+1) for d,a in A],B,[(1,1)]]
for i,rows in enumerate(lanes):assert_cover(67 if i==0 else 66,rows)
rows=[(4*d,r+4*(a-1)) for r,lane in enumerate(lanes,1) for d,a in lane]
assert_cover(265,rows)
for i,(d,a) in enumerate(rows):
    for e,b in rows[:i]:
        g=gcd(d,e)
        if (b-a)%g: continue
        h=e//g;t=0 if h==1 else ((b-a)//g*pow(d//g,-1,h))%h
        x=(a+d*t-1)%lcm(d,e)+1
        assert x>265
assert sum(1+(265-a)//d for d,a in rows)==265
assert all(d%4==0 for d,a in rows)
compact=[]; remaining=set(range(1,266)); by_residue={x:d for d,a in rows for x in range(a,266,d)}
while remaining:
    x=min(remaining);d=by_residue[x];compact.append(d);remaining.difference_update(range(x,266,d))
print('PASS: 265 points,',len(rows),'classes, min hits',min(1+(265-a)//d for d,a in rows))
print('compact:',','.join(map(str,compact)))
print('lanes:',lanes)
