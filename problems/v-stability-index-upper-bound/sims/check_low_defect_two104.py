from defect2_profiles104 import ideals,check
from itertools import product,combinations_with_replacement

def aligned(n,d,u,v):
    G={tuple((s*x+t*y)%d for x,y in zip(u,v)) for s,t in product(range(d),repeat=2)}
    W=[[tuple((int(l==j)+int(l==k)-int(l==i))%d for l in range(n)) for j,k in combinations_with_replacement([j for j in range(n) if j!=i],2)] for i in range(n)]
    return any(all(any(tuple((x-y)%d for x,y in zip(w,z)) in G for z in Wi) for Wi in W) for w in W[0])

def low3():
    tested=set()
    aligned_count=e2_count=ray_count=0
    def go(d,u,v):
        nonlocal aligned_count,e2_count,ray_count
        rows=tuple(sorted(zip(u,v)));rev=tuple(sorted(zip(v,u)));rows=min(rows,rev)
        key=(d,rows)
        if key in tested:return
        tested.add(key)
        u,v=map(tuple,zip(*rows))
        if not aligned(3,d,u,v):return
        aligned_count+=1
        R,e2,ray=check(3,d,u,v)
        e2_count+=e2
        if ray is not None and ray[0]<=R:ray_count+=1
        assert not e2 or (ray is not None and ray[0]<=R),(d,u,v,R,ray)
    for d in range(2,6):
        for u,v in ideals(3,d):go(d,u,v)
    for p in (3,5,7):
        D=(p-1)//2
        for q in range(1,4):
            A=[(a,b,q-a-b) for a in range(q+1) for b in range(q-a+1)]
            for a,b in combinations_with_replacement(A,2):
                if a==b:continue
                u=tuple((D+1)*x+D*y for x,y in zip(a,b));v=tuple(D*x+(D+1)*y for x,y in zip(a,b))
                if max(u)==p*q or max(v)==p*q or any(x==y==0 for x,y in zip(u,v)):continue
                go(p*q,u,v)
    print('low3 checked',len(tested),aligned_count,e2_count,ray_count,flush=True)
    assert (len(tested),aligned_count,e2_count,ray_count)==(67,49,48,48)

def low4(last=7):
    for d in range(2,last+1):
        total=align=e2=ray_count=0;worst=-100
        for u,v in ideals(4,d):
            total+=1
            if not aligned(4,d,u,v):continue
            align+=1
            R,ok,ray=check(4,d,u,v)
            if ok:
                e2+=1
                assert ray is not None and ray[0]<=R,(d,u,v,R,ray)
                worst=max(worst,ray[0]-R)
                ray_count+=1
        print('low4',d,total,align,e2,ray_count,worst,flush=True)
if __name__=='__main__':
    import sys
    low3()
    low4(int(sys.argv[1]) if len(sys.argv)>1 else 7)
