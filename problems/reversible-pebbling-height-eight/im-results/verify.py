"""Independent elementary witness checker, including every budget >=13."""
from collections import Counter
import sys
n=8
parents=[]
rows=[]
for l in range(n):
    rows.append(list(range(len(parents),len(parents)+n-l)))
    for j in range(n-l):
        parents.append([] if l==0 else rows[l-1][j:j+2])
assert len(parents)==36
moves={
11:[3,2,10,1,9,16,0,8,15,21,15,4,11,8,17,0,22,16,9,5,12,4,18,1,23,17,10,7,6,2,14,7,13,6,19,5,24,18,4,11,3,20,25,19,5,12,4,6,7,20,13,5,14,6,7,26,27,28,29,30,26,31,27,32,28,29,33,34,35,33,26,34,27,30,0,26,28,31,1,27,8,0,29,32,2,28,3,29,9,1,10,2,3,15,16,21,0,15,1,8,0,1,3,4,11,3,17,22,1,16,2,9,1,5,12,4,18,23,3,17,6,10,2,13,19,24,4,18,7,11,3,14,20,25,19,12,4,20,13,5,14,6,7],
12:[7,6,14,5,13,20,4,12,19,25,20,3,11,18,14,24,19,13,2,10,7,17,6,23,18,12,11,1,9,16,10,5,0,8,4,15,9,22,8,27,3,21,2,26,1,0,28,30,26,21,29,31,27,22,32,28,29,33,34,35,33,28,34,29,32,22,29,27,31,21,28,26,30,0,26,1,21,2,27,8,22,9,15,3,8,0,4,10,16,5,9,1,2,11,12,18,23,2,17,6,10,2,13,19,24,7,18,11,3,14,20,25,19,12,4,20,13,5,14,6,7],
13:[7,6,14,5,13,20,4,12,19,25,20,3,11,18,24,19,14,13,2,10,17,6,23,18,11,1,9,5,16,10,4,0,8,3,15,9,22,8,27,2,21,1,26,0,30,26,28,7,21,29,31,27,22,32,28,29,33,34,35,33,28,34,29,32,22,29,27,31,21,28,26,30,0,26,1,21,2,27,8,22,9,15,3,8,0,4,10,16,5,9,1,11,18,23,6,17,7,10,2,13,19,24,14,18,11,3,20,25,19,12,4,20,13,5,14,6,7]
}
def verify(seq,cap):
    S=set();peak=0;snapshots=[set()]
    for v in seq:
        assert 0<=v<36
        assert set(parents[v])<=S, (v,S)
        S.symmetric_difference_update([v])
        assert len(S)<=cap
        peak=max(peak,len(S))
        snapshots.append(S.copy())
    assert S=={35}
    return peak,snapshots
for s,d in [(11,143),(12,121),(13,117)]:
    assert len(moves[s])==d
    peak,p=verify(moves[s],s)
    print("cap",s,"moves",d,"peak",peak)
q=moves[13]
m=q.index(35)
assert q.count(35)==1
p=verify(q,13)[1]
absent=sorted(set(range(35))-p[m+1])
assert len(absent)==23
assert Counter(Counter(q).values())=={1:1,2:12,4:23}
for s in range(13,37):
    skip=set()
    for v in absent[:s-13]:
        ids=[i for i,w in enumerate(q) if w==v]
        assert len(ids)==4 and ids[1]<m<ids[2]
        skip.update(ids[1:3])
    t=[v for i,v in enumerate(q) if i not in skip]
    assert len(t)==143-2*s
    assert verify(t,s)[0]<=s
print("PASS: exact lower-bound-attaining witnesses for every cap 13..36")
