"""Small exact diagnostics; the manuscript proves the general theorem."""
from itertools import product
from math import gcd

class Field:
    def __init__(self,p,poly):
        self.p=p; self.m=len(poly); self.Q=p**self.m
        self.digits=[tuple((a//p**i)%p for i in range(self.m)) for a in range(self.Q)]
        def pack(v): return sum(x*p**i for i,x in enumerate(v))
        self.add=[[pack([(x+y)%p for x,y in zip(a,b)]) for b in self.digits] for a in self.digits]
        def mul(a,b):
            c=[0]*(2*self.m-1)
            for i,x in enumerate(a):
                for j,y in enumerate(b): c[i+j]=(c[i+j]+x*y)%p
            for i in range(len(c)-1,self.m-1,-1):
                for j,x in enumerate(poly): c[i-self.m+j]=(c[i-self.m+j]-c[i]*x)%p
            return pack(c[:self.m])
        self.mul=[[mul(a,b) for b in self.digits] for a in self.digits]
        self.inv=[0]+[self.mul[a].index(1) for a in range(1,self.Q)]
    def pow(self,a,n):
        b=1
        while n:
            if n&1:b=self.mul[a][b]
            a=self.mul[a][a];n//=2
        return b
    def sum(self,seq):
        s=0
        for x in seq:s=self.add[s][x]
        return s

def partition_check(F):
    q,m,Q=F.p,F.m,F.Q;theta=(Q-1)//(q-1)
    reps=[]; seen=set()
    for x in range(1,Q):
        if x not in seen:
            reps.append(x); seen.update(F.mul[c][x] for c in range(1,q))
    assert len(reps)==theta
    powers=[[F.pow(x,q**j) for j in range(m)] for x in reps]
    maps={}
    for coeff in product(range(Q),repeat=m):
        slopes=set()
        for x,ps in zip(reps,powers):
            f=F.sum(F.mul[a][b] for a,b in zip(coeff,ps)); z=F.mul[f][F.inv[x]]
            if z==0 or z in slopes:break
            slopes.add(z)
        else:maps.setdefault(frozenset(slopes),[]).append(coeff)
    universe=frozenset(range(1,Q));sets=sorted(maps,key=lambda s:tuple(sorted(s)))
    def covers(rem,start,chosen):
        if not rem:
            yield chosen;return
        for i in range(start,len(sets)):
            if sets[i]<=rem:yield from covers(rem-sets[i],i+1,chosen+[sets[i]])
    count=0;reps_checked=0
    for pack in covers(universe,0,[]):
        assert len(pack)==q-1;count+=1
        for S in pack:
            assert len({F.pow(z,theta) for z in S})==1
            for a in maps[S]:
                support=[j for j,c in enumerate(a) if c]
                assert len(support)==1 and gcd(support[0],m)==1
                reps_checked+=1
    assert count==1
    print(f'q={q},m={m}: {Q**m} maps, {len(maps)} nonzero scattered supports, {count} saturated partition, {reps_checked} representations PASS')

def positive():
    F=Field(3,[1,0]);Q=F.Q
    a=next(x for x in range(1,Q) if F.pow(x,4)==2)
    blocks=[[(0,x,F.mul[a][F.pow(x,3)]) for x in range(1,Q)],[(F.pow(x,3),0,x) for x in range(1,Q)],[(x,F.pow(x,3),0) for x in range(1,Q)]]
    # test all valid choices of three base-field independent vectors, even redundant projective reps
    def det(v):
        from itertools import permutations
        s=0
        for pi in permutations(range(3)):
            t=1
            for i,j in enumerate(pi):t=F.mul[t][v[i][j]]
            if sum(pi[i]>pi[j] for i in range(3) for j in range(i+1,3))%2:t=F.mul[2][t]
            s=F.add[s][t]
        return s
    count=0
    for i,j,k in product(range(3),repeat=3):
        if i>j or j>k or i==k:continue
        for v in product(blocks[i],blocks[j],blocks[k]):
            if i==j and any(tuple(F.mul[c][x] for x in v[0])==v[1] for c in (1,2)):continue
            if j==k and any(tuple(F.mul[c][x] for x in v[1])==v[2] for c in (1,2)):continue
            assert det(v)!=0;count+=1
    print(f'q=3,m=2 construction: a={F.digits[a]}, N(a)=2, {count} determinants PASS')

if __name__=='__main__':
    for p,poly in [(2,[1,1]),(2,[1,1,0]),(2,[1,1,0,0]),(3,[1,0]),(3,[1,2,0]),(5,[2,0])]:partition_check(Field(p,poly))
    positive()
