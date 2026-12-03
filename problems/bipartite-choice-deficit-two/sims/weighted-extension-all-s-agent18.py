from fractions import Fraction as Q
from itertools import combinations
from math import comb, factorial

def check(s,k,labels,expected):
    n=s+k-2; faces=[m for m in range(1<<n) if m.bit_count()==k-1]
    assert len(faces)==len(labels)
    c=dict(zip(faces,map(int,labels)))
    assert all(0<=v<s for v in c.values())
    M=sum(s-len({c[T^(1<<i)] for i in range(n) if T>>i&1})
          for T in range(1<<n) if T.bit_count()==k)
    Nm,Np=len(faces),comb(n,k)
    ratio=Q(Nm*s+M,s*(Nm+Np))
    assert (M,ratio)==expected and ratio < 1-Q(60,163)
    print("PASS",s,k,Nm,Np,M,ratio)
check(4,4,"12033300120233011203",(6,Q(43,70)))
check(5,5,"3021401424210032400043312034231120440211324302133400042300124241041203",(16,Q(61,105)))
check(7,7,"051462315635230246240653110243521603162645504231062430402110365415246550313104232465623125210345340406521055231634240016645131265004325556435230101626544034613560245231054132632420641655265303212105306413464510265134463013052210456430650213224560561014254346631403521065325403610225236421104104631563443025162116311464053063415320625201344104501062634026525326262514331402156601324365402143553403440615206260241355262133652501342510041340625450653432001426161253342561624100235356044526043120015243104256331565453142062602516024304355341104563423106651204133415262643555620236660102401443102526053514360350464113611261220354365136401401124632522016304523560125364136543452410161064425325056034652012250310364431562015464314603201212303562556146014236231450132542065316430445626101032534652523400562131546610042436132550125504043543012541346564232601313055642514563011504034260132405546261306125345011356042642032536213264150",(402,Q(1145,2002)))

# Exact Fano certificate: recursively cover first uncovered pair by a compatible triple.
V=range(7); E=list(combinations(V,2)); T=list(combinations(V,3))
ei={e:i for i,e in enumerate(E)}
pm=[sum(1<<ei[e] for e in combinations(t,2)) for t in T]
full=(1<<21)-1
def cover(B):
    c=0
    while B:
        b=B&-B; B-=b; c|=pm[b.bit_length()-1]
    return c
def fanos(used,B):
    if used==full:
        yield B;return
    p=((full^used)&-(full^used))
    for i,m in enumerate(pm):
        if m&p and not m&used:
            yield from fanos(used|m,B|(1<<i))
f=sorted(set(fanos(0,0)))
assert len(f)==30
pairs=[(a,b) for a,b in combinations(f,2) if not a&b]
assert len(pairs)==120
assert all(a&b or a&c or b&c for a,b,c in combinations(f,3))
linear6={a^(1<<i) for a in f for i in range(35) if a>>i&1}
assert len(linear6)==210
tested=0
for a,b in pairs:
    rem=((1<<35)-1)^(a|b)
    for C in linear6:
        if C & ~rem:continue
        left=rem^C
        ids=[i for i in range(35) if left>>i&1]
        for seq in combinations(ids,7):
            D=sum(1<<i for i in seq); cov=0
            for i in seq:cov|=pm[i]
            if cov.bit_count()!=19:continue
            tested+=1
            assert cover(left^D)!=full
assert tested==40320
print("PASS Fano certificate",len(f),len(pairs),len(linear6),tested)
assert Q(1453,2300)<1-Q(60,163)
assert Q(646646*11+803039,11*(646646+497420))<1-Q(60,163)
a=Q(13,20); A=Q(2069,2002); B=Q(6,13)
assert a*(A-B*a)==Q(3671,7700)
assert sum(a**j/Q(factorial(j)) for j in range(5))>Q(7700,4029)
assert Q(1,2)-A+2*B*a>0
# e^(13/20)<2: series through degree 4 plus geometric bound on tail
assert sum(a**j/Q(factorial(j)) for j in range(5))+a**5/Q(factorial(5))/(1-a/6)<2
print("PASS rational comparisons")
