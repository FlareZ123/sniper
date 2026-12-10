# Exact local trace bounds for maximal singleton-class strict cores at d=6.
from itertools import product, combinations, combinations_with_replacement

def preorders(a):
    # C_i is the active principal core of i; reflexive/transitive relation.
    for C in product(*[[s for s in range(1<<a) if s>>i&1] for i in range(a)]):
        if any(C[j]&~C[i] for i in range(a) for j in range(a) if C[i]>>j&1):continue
        if any(c.bit_count()>4 or (c.bit_count()==4 and any(C[j]!=c for j in range(a) if c>>j&1)) for c in C):continue
        yield C

def data(C,sizes):
    a=len(C);M={0,*C}
    ideals=[x for x in range(1<<a) if all(C[i]&~x==0 for i in range(a) if x>>i&1)]
    ps=[x for x in ideals if x.bit_count()+1 in sizes]
    delta=[sum(x&p!=p for x in M) for p in ps]
    masks=[sum(1<<x for x in ideals if x not in M and x&p==p) for p in ps]
    selected=[i for i,c in enumerate(C) if c.bit_count() in sizes and C.count(c)==1 and not any(c!=d and c&d==c for d in C)]
    return M,ps,delta,masks,selected

def union(masks):
    z=0
    for m in masks:z|=m
    return z

def threshold(C,sizes):
    M,ps,d,masks,sel=data(C,sizes)
    if not ps:return 0
    delta=min(d);absent=union(masks).bit_count()
    return 5-len(C)+len(sel)+(absent+delta-1)//delta

def small_active(C,q):
    M,ps,d,masks,sel=data(C,(3,))
    m=max(0,q-len(sel)-(5-len(C)))
    for j in range(1,min(q,len(ps))+1):
        for ix in combinations(range(len(ps)),j):
            v=sum(d[i] for i in ix)+max(0,m-j)*min(d[i] for i in ix)
            v-=union(masks[i] for i in ix).bit_count()
            assert v>=0,(C,q,ix,v)

def full_active(C,q):
    M,ps,d,masks,sel=data(C,(3,))
    inside=[C[i]^(1<<i) for i in sel];m=q-len(sel)
    if m<=0:return 0 # impossible or no outside children
    d={0:len(M),**dict(zip(ps,d))};mask={0:0,**dict(zip(ps,masks))}
    n=0
    for P in combinations_with_replacement([0,*ps],m):
        # 0 denotes an ineligible outside pair. If all labels coincide,
        # either all children share a pair or all outside are ineligible.
        if len(set(inside+list(P)))<=1:continue
        n+=1
        v=sum(d[p] for p in P)-union(mask[p] for p in P).bit_count()
        assert v>=0,(C,q,P,v)
    return n

if __name__=='__main__':
    counts=[];tables=[];checks={q:0 for q in range(3,7)}
    for a in range(6):
        n=0;mx=[0,0]
        for C in preorders(a):
            n+=1
            for i,sizes in enumerate(((3,),(2,3))):mx[i]=max(mx[i],threshold(C,sizes))
            for q in checks:
                if a<5:small_active(C,q)
                else:checks[q]+=full_active(C,q)
        counts.append(n);tables.append(tuple(mx))
        print('active',a,'preorders',n,'thresholds',mx,flush=True)
    assert counts==[1,1,4,29,211,2121]
    assert tables==[(0,0),(0,4),(4,4),(4,5),(4,8),(7,15)]
    assert checks=={3:23580,4:54145,5:107687,6:197057}
    print('noncommon full-active checks',checks)
    print('PASS maximal-core reductions')
