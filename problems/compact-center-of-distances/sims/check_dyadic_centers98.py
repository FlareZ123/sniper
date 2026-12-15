"""Exact integer checks and complete normalized bitset search for dyadic centers.
No third-party packages or SAT solver. The asymptotic existence proof is analytic.
"""
from concurrent.futures import ProcessPoolExecutor
from time import perf_counter
import argparse

def powers(M):
    assert M >= 4 and M & (M-1) == 0
    return {1 << i for i in range(M.bit_length())}

def center(K):
    K=set(K);lo=min(K)
    return {t for t in (x-lo for x in K) if all(x-t in K or x+t in K for x in K)}

def explicit(M):
    P=powers(M)
    B={0}|{b for b in range(-M+1,M) if b%3==1 and abs(b) not in P}
    H={2*(b-min(B))+2*M for b in B}
    K=set(range(max(H)+2*M+1))-H
    assert center(K)==P|{0}
    m=M.bit_length()-1
    assert len(K)==(22*M-(28 if m%2==0 else 23))//3+m
    return K

def search(M,k,L,R):
    n=L+R+4*M-1; zero=L+2*M-1;lim=(1<<n)-1
    block=(1<<(2*M))-1; fixed=block|(block<<(n-2*M))
    dom=lim^fixed
    dom &= ~((1<<(zero-M+1))|(1<<(zero+M-1)))
    P=sorted(powers(M))
    bad=[i for i in range(1,n) if i not in P and i!=M-1]
    res=[sum(1<<(zero+i) for i in range(-M+1,M) if i%M==r)&dom for r in range(M)]
    memo=set();nodes=0
    def recurse(S):
        nonlocal nodes
        if S in memo:return None
        memo.add(S);nodes+=1
        K=S|fixed;A=dom&~S;rem=M+k-S.bit_count();best=None;bn=10**9
        def choose(B):
            nonlocal best,bn
            c=B.bit_count()
            if c<bn:best=B;bn=c
        missing=[x&A for x in res if not x&S]
        if len(missing)>rem:return None
        for x in missing:choose(x)
        for a in P:
            x=K&~(K<<a)&~(K>>a)
            while x:
                z=x&-x;x-=z;choose(A&((z<<a)|(z>>a)))
                if bn==0:return None
        # A final connected set must bridge any consecutive gap > M.
        z=K
        while z:
            v=z&-z;z-=v
            if z and (z&-z)>v<<M:choose(A&((v<<(M+1))-v*2))
        if bn==0:return None
        # If t is central now, every exact extension must add a NEW witness.
        for t in bad:
            missing_neighbors=~(K<<t)&~(K>>t)
            if not (K&missing_neighbors):choose(A&missing_neighbors)
            if bn==0:return None
        if best is None:return S
        if not rem:return None
        while best:
            z=best&-best;best-=z
            r=recurse(S|z)
            if r is not None:return r
        return None
    result=recurse(1<<zero)
    return L,R,nodes,None if result is None else [x-zero for x in range(n) if result>>x&1]

def task(t):return search(*t)

def run(M,k,jobs):
    assert 0<=k<2*M
    ts=[(M,k,L,R) for L in range(M,(k+2)*M) for R in range(L,(k+2)*M) if L+R<=(k+4)*M-2]
    ts.sort(key=lambda t:(t[2]+t[3],t[2]));n=nodes=0;start=perf_counter();found=[]
    print('M,k,cases',M,k,len(ts),flush=True)
    with ProcessPoolExecutor(jobs) as ex:
        for L,R,v,S in ex.map(task,ts):
            n+=1;nodes+=v
            if S is not None:
                K=set(range(-L-2*M+1,-L+1))|set(range(R,R+2*M))|set(S)
                assert len(K)<=5*M+k and center(K)==powers(M)|{0}
                found.append((L,R,S))
    print('END',M,k,n,nodes,'found',len(found),'sec',perf_counter()-start,flush=True)
    return n,nodes,found

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--jobs',type=int,default=4);p.add_argument('--small-only',action='store_true');a=p.parse_args()
    K4=set(range(8))|set(range(9,13))|set(range(15,23))
    K8=set(range(16))|set(range(19,28))|set(range(31,35))|set(range(36,52))
    assert len(K4)==20 and center(K4)==powers(4)|{0}
    assert len(K8)==45 and center(K8)==powers(8)|{0}
    for m in range(4,11):
        M=2**m;print('explicit',M,len(explicit(M)))
    n,v,found=run(8,4,a.jobs);assert (n,v,found)==(548,9145,[])
    if not a.small_only:
        n,v,found=run(16,4,a.jobs);assert (n,v,found)==(2184,626056,[])
    print('PASS dyadic exact finite cases and explicit constructions')
