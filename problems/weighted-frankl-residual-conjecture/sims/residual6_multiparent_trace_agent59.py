# Exact trace-sum reduction for depth-one strict singleton-child cores.
# Parent groups have sizes given by a partition of q. Free singleton count
# need not be bounded: each five-set uses at most five of them.

def partitions(n,lo=1):
    if n==0:
        yield ();return
    for k in range(lo,n+1):
        for p in partitions(n-k,k):yield (k,*p)

def states(P):
    def rec(i,left,prior):
        if i==len(P):
            yield ();return
        q=P[i]
        for u in range(2):
            for s in range(min(q,left-u)+1):
                if i and P[i]==P[i-1] and (u,s)<prior:continue
                for rest in rec(i+1,left-u-s,(u,s)):yield ((u,s),*rest)
    yield from rec(0,5,(0,0))

def lower(P,state):
    f=5-sum(u+s for u,s in state)
    b=f+sum(u for u,s in state)
    a=sum(s for u,s in state if u)
    g=1+b+a;L=2**f;L0=2**f;present=0;z=0
    for q,(u,s) in zip(P,state):
        m=q-s
        if u:
            L*=1+2**s
            if m:
                z+=m*(g-1-s);present+=1+s
            else:L0*=1+2**s
        else:z+=m*g
    # L-L0 is the number of allowed traces containing an eligible parent;
    # present subtracts the mandatory ones. Each absent trace has at most
    # one outside-child extension.
    return z-(L-L0-present)

EXPECTED={
    2:[(1,1)],
    3:[(1,1,1),(1,2)],
    4:[(1,1,1,1),(1,1,2),(1,3),(2,2)],
    5:[(1,1,1,1,1),(1,1,1,2),(1,1,3),(1,4),(2,3)],
    6:[(1,5)],7:[(1,6)],8:[(1,7)],9:[(1,8)],
}
if __name__=='__main__':
    total=0
    for q in range(2,21):
        fail=[];checks=0;patterns=0
        for P in partitions(q):
            if len(P)==1:continue # independently solved common-parent case
            patterns+=1;m=10**9
            for state in states(P):
                checks+=1;m=min(m,lower(P,state))
            if m<0:fail.append(P)
        assert fail==EXPECTED.get(q,[])
        total+=checks
        print(q,'partitions',patterns,'checks',checks,'unresolved',fail,flush=True)
    print('PASS depth-one trace reduction; exact local checks',total)
