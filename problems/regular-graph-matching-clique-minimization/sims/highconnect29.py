from functools import lru_cache
from fractions import Fraction
from itertools import combinations

def poly_add(a,b):
    n=max(len(a),len(b)); return tuple((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(n))
def poly_mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return tuple(c)
def lobe(d,k):
    n=d+2
    forbidden={tuple(sorted((i,i+1))) for i in range(k+1)}|{(i,i+1) for i in range(k+2,n,2)}
    adj=[sum(1<<j for j in range(n) if j!=i and tuple(sorted((i,j))) not in forbidden) for i in range(n)]
    @lru_cache(None)
    def poly(mask):
        if not mask:return (1,)
        low=mask&-mask;i=low.bit_length()-1; rem=mask^low
        p=poly(rem);neigh=adj[i]&rem
        while neigh:
            bit=neigh&-neigh;neigh^=bit;p=poly_add(p,(0,)+poly(rem^bit))
        return p
    ans=(0,)
    for mask in range(1<<k):
        s=mask<<1
        p=poly(((1<<n)-1)^s)
        ans=poly_add(ans,(0,)*mask.bit_count()+poly_mul(p,p))
    return ans
p=lobe(11,3)
print(p)
assert p==(1,143,8723,298039,6302791,86120519,771169728,4499497472,16698068648,37633890632,47596171920,29344859472,6724714352,108367216)
q=Fraction(41,20); Z=sum(c*q**i for i,c in enumerate(p))
K=[Fraction(1),Fraction(1)]
for j in range(2,13):K.append(K[-1]+(j-1)*q*K[-2])
assert Z**6<K[12]**13 and K[11]*K[9]>K[10]**2
assert Z*20**13==17164586771355807772763241971376
assert K[12]*20**6==260694019182595
assert (K[11]*K[9]-K[10]**2)*20**10==306508798494047697475
print('exact finite graph polynomial and all signs pass')
