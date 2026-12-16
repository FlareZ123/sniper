from math import comb

def c(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def profiles(t,n):
    return [(k,a,h) for k in range(t+1) for a in range(t+1)
            for h in range(t+1) if c(t,k)>=2**n
            and min(c(a,h)*c(t-a,k-h), c(a,h+1)*c(t-a,k-h-1))>=2**(n-1)]

def verify(n,patterns,neg,explicit=None):
    t=len(patterns)
    assert 0<=neg<2**t and all(0<=p<2**n for p in patterns)
    def s(m):
        return tuple(sum(p>>j&1 for i,p in enumerate(patterns) if m>>i&1)
                     for j in range(n))
    shift=s(neg)
    k=neg.bit_count()+1
    lookup={s(m):m for m in range(2**t) if m.bit_count()==k}
    for x in range(2**n):
        wanted=tuple(shift[j]+(x>>j&1) for j in range(n))
        m=lookup[wanted] if explicit is None else explicit[x]
        assert m.bit_count()==k and s(m)==wanted
        original=m^neg
        for j in range(n):
            pos=sum((1-2*(neg>>i&1))*(p>>j&1) for i,p in enumerate(patterns)
                    if original>>i&1)
            negrow=sum((1-2*(neg>>i&1))*(1-(p>>j&1)) for i,p in enumerate(patterns)
                       if original>>i&1)
            assert pos==x>>j&1 and negrow==1-(x>>j&1)
        assert sum(1-2*(neg>>i&1) for i in range(t) if original>>i&1)==1
    print(n,t,"PASS",shift,k)

assert profiles(7,5)==[]
assert profiles(8,6)==[(4,1,0),(4,7,3)]
verify(5,[31,14,9,17,27,8,24,29],69,
       [78,45,58,30,170,142,43,15,101,180,86,53,198,165,178,150,
        105,184,90,57,202,169,75,154,240,212,113,85,225,197,210,177])
verify(6,[4,47,16,13,37,61,40,48,60,53],408)
print("All exact checks passed.")
