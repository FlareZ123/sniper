from fractions import Fraction as Q
from math import isqrt
w = {4:3181,5:-1595,6:1594,7:-1119,8:1118,9:-406,10:405,11:-224,12:223,13:-96,14:95,16:-456,17:528,18:-529,19:587,20:-588,72:-436}
assert sum(w.values()) == 2282
assert all(n<=20 or x<=0 for n,x in w.items())
count=0
for c in range(4,21):
    for d in range(1,c):
        if c*c%d: continue
        a,b=c+d,c+c*c//d
        assert c<a<b and a*b==c*(a+b)
        D=sum(Q((-1)**n,n) for n in (c,a,b))
        assert Q(sum(w.get(n,0) for n in (c,a,b)),10000)<=D
        count+=1
print('finite edges',count,'weight sum',sum(w.values()))
B=10000
used=set(); products=set(); mins=[]; omitted=set()
for k in range(1,B+1):
    es=[6*k-2,6*k,6*k+2]; os=[e+1 for e in es]
    avail=[e for e in es if e not in used]
    assert len(avail)>=2 and not any(o in used for o in os)
    if len(avail)==2: omitted.add(os.pop())
    for e,o in zip(avail,os):
        assert abs(e-o)==1
        m=min(e,o); p=e*o
        assert p>6*k+3 and not ({e,o,p}&used)
        used.update((e,o,p));products.add(p);mins.append(m)
N=6*B+3
assert omitted==set(range(4,N+1))-used
assert all(o%6==3 for o in omitted)
H=sum(p<=N for p in products)
assert H==len(omitted)==sum(m*(m+1)<=N for m in mins)
print('blocks',B,'denominator cutoff',N,'triples',len(mins),'omitted',len(omitted),'far products within cutoff',H)
