#!/usr/bin/env python3
"""Exact joint center-time profiles at the earliest second center pick.

For N>=86 leaves, consider universal words with three center and four leaf
picks. This program constructs every feasible triple with C2 minimal and checks
the exact directed EFX defects. No solver or floating arithmetic is used.
"""
from math import isqrt


def earliest_second(N):
    t=(1+isqrt(8*N-23))//2
    while t*(t-1)//2 < N-3: t+=1
    while (t-1)*(t-2)//2 >= N-3: t-=1
    return t


def distribute(caps,total):
    assert 0<=total<=sum(caps)
    ans=[]
    for cap in caps:
        z=min(cap,total); ans.append(z); total-=z
    assert total==0
    return ans


def exact_defect(own,target,m):
    events=sorted([(t,-1) for t in own]+[(t,1) for t in target[:-1]]+[(target[-1],0)])
    h=[0]
    for _,a in events: h.append(h[-1]+a)
    j=h[:]
    for k in range(len(h)-2,-1,-1): j[k]=max(j[k],j[k+1])
    E=sum(a-b for a,b in zip(j[1:],h[1:]))
    return m*h[-1]+sum((t-1)*(j[k]-j[k+1]) for k,(t,_) in enumerate(events))-E


def make_tail(N,A,B,caps,negative_twos=0):
    """A pairs have nonnegative bounded displacements; B need -1 or -2.

The first negative_twos B leaves need -2. The remaining B leaves need -1.
For the mixed branch the A capacities have c0=0,c1>=3,c2>=2,... .
"""
    s,D,r=len(A),len(B),negative_twos
    base=[0]*s
    paired={}
    special=False
    if r==1:
        special=True; base[1]=2
    elif r==2:
        paired[(2,3)]=1; base[2]=base[3]=2
    elif r==3:
        special=True; base[1]=2
        paired[(2,3)]=1; base[2]=base[3]=2
    elif r==4:
        paired[(4,5)]=2; base[4]=base[5]=4
    else:
        assert r==0
    assert sum(base)==2*r and D>=r
    assert all(x<=c for x,c in zip(base,caps))
    extra=distribute([c-x for c,x in zip(caps,base)],D-r)
    disps=[x+y for x,y in zip(base,extra)]
    assert sum(disps)==D+r
    perm=[None]*N; owner=[None]*N; neg1=[]; neg2=[]
    cursor=0; done=set()

    def cycle(path,k):
        pp=[cursor+x for x in path]
        assert pp
        for i,j in zip(pp,pp[1:]+pp[:1]):
            assert perm[i] is None
            perm[i]=j
        owner[pp[-1]]=A[k]
        for i,j in zip(pp,pp[1:]):
            assert j-i in (1,2)
            (neg1 if j-i==1 else neg2).append(i)

    if special:
        assert disps[0]==0 and disps[1]>=2
        cycle([1],0)
        cycle([0]+list(range(2,disps[1]+1)),1)
        cursor+=disps[1]+1; done.update((0,1))
    for (aidx,bidx),q in paired.items():
        a,b=disps[aidx]-2*q,disps[bidx]-2*q
        cycle(list(range(a+1))+[a+2*z for z in range(1,q+1)],aidx)
        u=a+1+2*q
        cycle([a+1+2*z for z in range(q+1)]+list(range(u+1,u+b+1)),bidx)
        cursor+=a+b+2*q+2; done.update((aidx,bidx))
    for k in range(s):
        if k not in done:
            cycle(list(range(disps[k]+1)),k)
            cursor+=disps[k]+1
    assert cursor==N and sorted(perm)==list(range(N))
    assert len(neg2)==r and len(neg1)==D-r
    for leaf,i in zip(B[:r],neg2): owner[i]=leaf
    for leaf,i in zip(B[r:],neg1): owner[i]=leaf
    assert all(a is not None for a in owner)
    upper=[None]*N
    for a,j in zip(owner,perm): upper[N-1-j]=a
    return owner+upper


def construct(N,e,d):
    assert N>=86
    t=earliest_second(N); s=t-2; S=t*(t-1)//2+3-N
    assert e in range(5) and 0<=d<=S+2*e-4
    assert e<3 or d>=e
    A=list(range(1,s+1)); B=list(range(s+1,N+1)); D=len(B)
    w=A[:e]+[0]+A[e:]+[0]
    if d<=s:
        w+=B+B[::-1]+A[d:]+[0]+A[:d]
        second={}; counts={a:0 for a in A}
        for pos,a in enumerate(w,1):
            if a in counts:
                counts[a]+=1
                if counts[a]==2: second[a]=pos
        caps=[2*N+3-second[a]+2*(a<=e) for a in A]
        w+=make_tail(N,A,B,caps)
    else:
        r=d-s
        assert 1<=r<=4 and e in (3,4)
        exception_indices=[1]+list(range(s-e+1,s))
        assert len(exception_indices)==e and 0 not in exception_indices
        other=[k for k in range(s) if k not in exception_indices]
        leaf_at_k=[None]*s
        for k,a in zip(exception_indices+other,A): leaf_at_k[k]=a
        caps=[k+2*(k in exception_indices) for k in range(s)]
        w+=B+B[r:][::-1]+[0]+B[:r][::-1]+leaf_at_k[::-1]
        w+=make_tail(N,leaf_at_k,B,caps,negative_twos=r)
    assert len(w)==4*N+3
    return w


def profiles(N):
    t=earliest_second(N); S=t*(t-1)//2+3-N
    ans=[]
    for e in range(5):
        for d in range(S+2*e-3):
            if e>=3 and d<e: continue
            ans.append((e,d))
    expected=2 if S==0 else 5 if S==1 else 9 if S==2 else 5*S-2
    assert len(ans)==expected
    return ans


def check(N,e,d):
    w=construct(N,e,d); m=len(w)
    pos=[[] for _ in range(N+1)]
    for j,a in enumerate(w,1): pos[a].append(j)
    C=pos[0]; t=earliest_second(N); S=t*(t-1)//2+3-N
    assert C==[e+1,t,2*N+3-d]
    assert all(len(p)==4 for p in pos[1:])
    defects=[]
    for leaf in pos[1:]:
        a=exact_defect(C,leaf,m); b=exact_defect(leaf,C,m)
        assert a<=0 and b<=0,(N,e,d,C,leaf,a,b)
        defects.append(b)
    assert -sum(defects)==S+2*e-d-4
    return 2*N


def main():
    import sys
    Ns=set(range(86,107)) | {495,499,500,501,502,503,504,505,510,528,531,532,1000,2000}
    # Optional larger replay; default already exercises every construction branch.
    if '--extended' in sys.argv:
        Ns = set(range(86,107)) | set(range(495,551))
        for s in [32,33,40,41,50,51,70,71,100]:
            top=s*(s+3)//2+4
            for S in sorted(set([0,1,2,3,4,s-4,s-3,s-2,s-1,s])):
                Ns.add(top-S)
    count=arcs=extended=0
    for N in sorted(Ns):
        s=earliest_second(N)-2
        for e,d in profiles(N):
            arcs+=check(N,e,d); count+=1
            extended+=d>s
    print(f'PASS {len(Ns)} sizes, {count} center profiles, {extended} extended-deficit cases, {arcs} exact directed arc defects')


if __name__=='__main__': main()
