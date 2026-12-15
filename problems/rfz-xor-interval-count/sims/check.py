"""Independent exact regression for RFZ's XOR interval formula and its symmetric extension."""
from itertools import accumulate

def equal_prefix(s,h):
    if not h: return 0
    b=1<<(h.bit_length()-1)
    u=s%(2*b)
    return (s-u)*h+(u*u if u<=b else b*b+(u-b)**2+2*(u-b)*(h-b))

def source_count(n,s,t):
    return s*s-equal_prefix(s,(1<<n)-t)

def three_prefix(a,b,c):
    z=(a^b^c).bit_length()-1
    ans=0
    for i in range(max(a,b,c).bit_length()-1,z,-1):
        p=1<<i
        bits=[bool(x&p) for x in (a,b,c)]
        if sum(bits)==2:
            x=(a,b,c)[bits.index(False)]
            ans+=p*(x%p)
        else: assert sum(bits)==0
    if z>=0:
        p=1<<z
        bits=[bool(x&p) for x in (a,b,c)]
        u,v,w=(x%p for x in (a,b,c))
        if sum(bits)==3: ans+=p*p+u*v+v*w+w*u
        else:
            assert sum(bits)==1
            r=[x%p for x,bit in zip((a,b,c),bits) if not bit]
            ans+=r[0]*r[1]
    return ans

# Incrementally enumerate literal ordered pairs in every upper interval.
def test_source():
    cases=0
    for n in range(1,10):
        N=1<<n
        hist=[0]*N
        for s in range(N+1):
            if s:
                x=N-s
                hist[0]+=1
                for y in range(x+1,N): hist[x^y]+=2
            upper=[0]+list(accumulate(reversed(hist)))
            for t,expected in enumerate(upper):
                assert source_count(n,s,t)==expected,(n,s,t,expected)
                cases+=1
    return cases

# Literal unequal-prefix pair histogram, all threshold triples in [0,64]^3.
def test_three():
    L=64
    cases=0
    for a in range(L+1):
        hist=[0]*L
        for b in range(L+1):
            if b:
                for x in range(a): hist[x^(b-1)]+=1
            for c,expected in enumerate([0]+list(accumulate(hist))):
                assert three_prefix(a,b,c)==expected,(a,b,c,expected)
                cases+=1
    return cases

if __name__=='__main__':
    print('source ordered-pair cases:',test_source())
    print('general triple-threshold cases:',test_three())
    print('PASS: all exact comparisons')
