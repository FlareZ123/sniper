from itertools import product, combinations_with_replacement
from collections import defaultdict

def ideals(n,d):
    pairs=[(u,v) for u in range(d) for v in range(d) if u or v]
    def walk(k,s,t,start,rows):
        if k==0:
            if s==t==0:
                u,v=map(tuple,zip(*rows))
                if u!=v and tuple(rows)<=tuple(sorted((b,a) for a,b in rows)):
                    yield u,v
            return
        if s+t<k: return
        for i in range(start,len(pairs)):
            a,b=pairs[i]
            if a<=s and b<=t:
                yield from walk(k-1,s-a,t-b,i,rows+[(a,b)])
    yield from walk(n,d,d,0,[])

def le(a,b): return all(x<=y for x,y in zip(a,b))
def insert_min(V,a):
    if not any(le(b,a) for b in V):
        V[:]=[b for b in V if not le(a,b)];V.append(a)
def check(n,d,u,v):
    H=[(s+t,tuple(s*x+t*y for x,y in zip(u,v))) for s,t in product(range(d),repeat=2)]
    R=max(h for h,a in H if not any(g<h and le(b,a) and all((x-y)%d==0 for x,y in zip(a,b)) for g,b in H))
    # Products with d or more copies of either mixed generator reduce by d pure powers.
    # The maximum length of a product dividing a is the maximum over the box.
    def capacity(a):
        return max(h+sum((x-y)//d for x,y in zip(a,b)) for h,b in H if le(b,a))
    opts=[]
    for i in range(n):
        D=defaultdict(list)
        for j,k in combinations_with_replacement([j for j in range(n) if j!=i],2):
            for h,b in H:
                w=tuple(x+int(l==j)+int(l==k)-int(l==i) for l,x in enumerate(b))
                insert_min(D[tuple(x%d for x in w)],w)
        opts.append(D)
    common=set(opts[0]).intersection(*(set(D) for D in opts[1:]))
    onsets=[]; any2=False
    for r in sorted(common):
        env=[tuple([-1]*n)]
        for D in opts:
            next=[]
            for a,b in product(env,D[r]): insert_min(next,tuple(map(max,zip(a,b))))
            env=next
        for a in env:
            assert all(x>=0 for x in a) and (sum(a)-1)%d==0
            k=(sum(a)-1)//d
            assert k>=1
            if capacity(a)>=k: continue
            any2=True
            # Independent verification that the envelope really is a socle.
            assert all(capacity(tuple(x+int(j==i) for j,x in enumerate(a)))>=k for i in range(n))
            # After adding 2(d-1) pure factors on an axis, every mixed box
            # count fits on that axis, and further additions increase capacity
            # by exactly one. Nonmembership there certifies the entire ray.
            p=2*(d-1)
            if any(capacity(tuple(x+d*p*int(j==i) for j,x in enumerate(a)))<k+p for i in range(n)):
                onsets.append((k,a))
    return R,any2,min(onsets,default=None)

def main():
    for d,n in [(3,5),(3,6),(4,5),(4,6),(5,5)]:
        total=ever=rays=0;worst=-100
        for u,v in ideals(n,d):
            total+=1;R,any2,ray=check(n,d,u,v)
            ever+=any2
            if ray is not None:
                rays+=1;worst=max(worst,ray[0]-R)
            assert not any2 or (ray is not None and ray[0]<=R), (d,n,u,v,R,ray)
        print(f'd={d} n={n}: ideals={total} defect2={ever} rays={rays} max(K-R)={worst if rays else None}',flush=True)
if __name__=='__main__':main()
