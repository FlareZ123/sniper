"""Exact order-9 normalized Sidon bound and AA-graph witness.
No external libraries. Field GF(9)=F3[t]/(t^2+1), digit encoding a+3*b.
"""
from itertools import combinations

def diff(a,b,d=4):
    z=0;p=1
    for _ in range(d):
        z+=((a%3-b%3)%3)*p
        a//=3;b//=3;p*=3
    return z

def add(a,b,d=2):
    return diff(a,diff(0,b,d),d)

def mul(a,b):
    x,y=a%3,a//3;u,v=b%3,b//3
    return (x*u-y*v)%3+3*((x*v+y*u)%3)

# Difference direction classes in F3^4: unordered {h,-h}.
reps=sorted({min(a,diff(0,a)) for a in range(1,81)})
assert len(reps)==40
index={r:i for i,r in enumerate(reps)}
BIT=[[0 if a==b else 1<<index[min(diff(a,b),diff(b,a))] for b in range(81)] for a in range(81)]
BASE=(0,1,3,9,27)

def add_internal(p,points,used):
    for x in points:
        bit=BIT[p][x]
        if not bit or used&bit:
            return None
        used|=bit
    return used

def all_a(target):
    def go(points,used,start):
        if len(points)==target:
            yield points,used
            return
        for p in range(start,81):
            v=add_internal(p,points,used)
            if v is not None:
                yield from go(points+(p,),v,p+1)
    used=0
    for j,p in enumerate(BASE):
        used=add_internal(p,BASE[:j],used)
        assert used is not None
    yield from go(BASE,used,1)

def count_b(A,amask,target):
    cand=[]
    for p in range(81):
        m=add_internal(p,A,0)
        if m is not None:
            cand.append((p,m))
    # Cross-direction masks must be pairwise disjoint; independently keep
    # all same-branch direction classes in one shared mask.
    nodes=0
    def go(points,candidates,need,dm,cm):
        nonlocal nodes
        nodes+=1
        if need==0:
            return 1
        if len(candidates)<need or 40-cm.bit_count()<len(A)*need:
            return 0
        ans=0
        for i in range(len(candidates)-need+1):
            p,pm=candidates[i]
            nd=add_internal(p,points,dm)
            if nd is None:
                continue
            nm=cm|pm
            rest=[(z,zm) for z,zm in candidates[i+1:]
                  if not(zm&nm) and not(BIT[p][z]&nd)]
            ans+=go(points+(p,),rest,need-1,nd,nm)
        return ans
    count=go((),cand,target,amask,0)
    return count,nodes

def exact_bound():
    out=[]
    for a in range(6,10):
        b=12-a
        assert a*(a-1)+b*(b-1)<=80 and 2*a*b<=80
        na=nodes=solutions=0
        for A,amask in all_a(a):
            na+=1
            c,n=count_b(A,amask,b)
            nodes+=n;solutions+=c
        out.append((a,b,na,nodes,solutions))
    assert out==[(6,6,36,35646,0),(7,5,270,64654,0),(8,4,360,24290,0),(9,3,90,3150,0)],out
    print('Exact exhaustive normalized size-12 search:',out)

WITNESS=[(1,1,3),(0,1,0),(1,1,8),(0,2,4),(1,3,3),(1,7,7),(0,7,6),(0,2,8),(1,7,4),(0,8,2),(1,5,8)]

def check_witness(D,verbose=True):
    assert len(set(D))==len(D)
    diffs=set()
    for i,x,y in D:
        for j,u,v in D:
            if (i,x,y)==(j,u,v):continue
            delta=(i^j,diff(x,u,2),diff(y,v,2))
            assert delta not in diffs,delta
            diffs.add(delta)
    # Nonzero square class split c0=1, c1 first nonsquare.
    ns=min(set(range(1,9))-{mul(x,x) for x in range(1,9)})
    assert ns!=0
    H=0;point_H=[0]*len(D);counts={}
    for swap in range(2):
        for u in range(9):
            for v in range(1,9):
                fs=[[0]*9 for _ in range(2)];labels=[]
                for i,x,y in D:
                    j=i^swap
                    z=diff(diff(y,mul(u,x),2),mul(mul(1 if j==0 else ns,v),mul(mul(x,x),x)),2)
                    fs[j][z]+=1;labels.append((j,z))
                m=[max(f) for f in fs];h=sum(m);H=max(H,h)
                counts[(swap,h)]=counts.get((swap,h),0)+1
                for l,(j,z) in enumerate(labels):point_H[l]=max(point_H[l],fs[j][z]+m[1-j])
    if verbose:print('Witness size',len(D),'ordered differences',len(diffs),'nonsquare',ns,'maxh both orientations',H,'pointed caps',point_H,'histogram',sorted(counts.items()))
    return H,point_H

if __name__=='__main__':
    exact_bound()
    H,point_H=check_witness(WITNESS)
    assert H<=6 and min(point_H)<=5
