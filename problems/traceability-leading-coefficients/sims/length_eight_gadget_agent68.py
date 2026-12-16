from itertools import combinations
from collections import Counter

def mul8(a,b):
    z=0
    for _ in range(3):
        if b&1:z^=a
        b>>=1;a<<=1
        if a&8:a^=0b1011
    return z

def word(a,b):return (a,)+tuple((mul8(a,x)>>1)^b for x in range(1,8))
D=[word(a,b) for a in range(8) for b in range(4)]
assert len(set(D))==32
pair_counts=Counter(sum(u==v for u,v in zip(x,y)) for x,y in combinations(D,2))
assert set(pair_counts)=={1,2}
P=[len({(x[i],x[j]) for x in D}) for i,j in combinations(range(8),2)]
assert sorted(P)==[16]*21+[32]*7 and sum(P)==560
count=0
for x in D:
    for y,z in combinations([u for u in D if u!=x],2):
        a=sum(u==v and u!=w for u,v,w in zip(x,y,z))
        b=sum(u==w and u!=v for u,v,w in zip(x,y,z))
        c=sum(v==w and u!=v for u,v,w in zip(x,y,z))
        e=sum(len({u,v,w})==3 for u,v,w in zip(x,y,z))
        assert not(c<=min(a,b) and e<=a+b-2*c)
        count+=1
print('PASS: 32 words;',dict(pair_counts),'pair scores; projection total',sum(P),';',count,'literal triple capacity checks')
