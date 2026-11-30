from array import array
from collections import Counter, defaultdict
from itertools import product

def run(q,m):
    if q==4:
        add=lambda a,b:a^b
        def mul(a,b):
            r=0
            while b:
                if b&1:r^=a
                b>>=1;a<<=1
                if a&4:a^=7
            return r
        neg=lambda a:a
    else:
        add=lambda a,b:(a+b)%q
        mul=lambda a,b:a*b%q
        neg=lambda a:(-a)%q
    mats=list(product(range(q),repeat=4)); idx={a:i for i,a in enumerate(mats)}
    def mm(x,y):
        a,b,c,d=x;e,f,g,h=y
        return idx[(add(mul(a,e),mul(b,g)),add(mul(a,f),mul(b,h)),add(mul(c,e),mul(d,g)),add(mul(c,f),mul(d,h)))]
    n=q**4; I=idx[(1,0,0,1)]
    tr=[add(a,d) for a,b,c,d in mats]
    det=[add(mul(a,d),neg(mul(b,c))) for a,b,c,d in mats]
    M=[array('H',(mm(x,y) for y in mats)) for x in mats]
    G=[]
    for j,g in enumerate(mats):
        if not det[j] or next((v for v in g if v),0)!=1:continue
        gi=next(k for k in range(n) if M[j][k]==I)
        G.append(array('H',(M[M[j][k]][gi] for k in range(n))))
    h=q*(q*q-1);assert len(G)==h
    seen=bytearray(n**m); full=Counter(); short=defaultdict(set); raw=Counter()
    for tup in product(range(n),repeat=m):
        key=0
        for x in tup:key=key*n+x
        if seen[key]:continue
        orbit=set()
        for g in G:
            j=0
            for x in tup:j=j*n+g[x]
            orbit.add(j)
        for j in orbit:seen[j]=1
        layer=[I]; vals=bytearray(); prefix=None
        for l in range(1,8):
            layer=[M[x][y] for x in layer for y in tup]
            vals.extend(tr[x] for x in layer)
            if l==3:prefix=bytes(vals)
        sig=bytes(vals); full[sig]+=1; raw[sig]+=len(orbit);short[prefix].add(sig)
    assert all(seen)
    Q=q**m;P=lambda k:(q**k-1)//(q-1)
    N=(q**(4*m)+(h-1)*q**(2*m))//h
    F=N-q**(2*m-1)*P(m)-(Q-1 if q%2==0 else 0)
    assert sum(full.values())==N and len(full)==F and sum(raw.values())==n**m
    expected=Counter(); expected[Q*(1+P(m)) if q%2==0 else 1+P(m)]+=1 if q%2==0 else Q
    expected[1+2*P(m-1)]+=Q*(Q-1)//2
    expected[1]+=(Q*Q-Q)//2+Q*Q*(Q-1)*(Q-q)//h
    assert Counter(full.values())==+expected
    if q%2==0:
        collisions=(Q-1)*(Q-q)//h * (q**(m-2) if m>=2 else 0)
        assert Counter(map(len,short.values()))==+Counter({1:F-q*q*collisions,q*q:collisions})
        for prefix,sigs in short.items():
            if len(sigs)>1:
                assert not any(prefix[:m]) and any(prefix[m:m+m*m])
                assert all(full[s]==1 for s in sigs)
    else:assert len(short)==F
    print(q,m,'orbits',N,'full profiles',F,'length3 profiles',len(short),'full fiber histogram',sorted(expected.items()),'length3/full multiplicities',sorted(Counter(map(len,short.values())).items()),flush=True)

if __name__=='__main__':
    for q,m in [(2,1),(2,2),(2,3),(3,1),(3,2),(4,1),(4,2),(5,1),(5,2)]:run(q,m)
