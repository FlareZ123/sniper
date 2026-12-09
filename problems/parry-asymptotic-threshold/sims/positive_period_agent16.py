"""Finite diagnostics of the positive-digit least-period theorem.
The manuscript's proof is independent of these tests.
"""
from itertools import product

def greedy(t):
    return all(t[k:] <= t[:len(t)-k] for k in range(1,len(t)))

def least_period(T):
    return next(l for l in range(1,len(T)+1) if T[l:]==T[:-l])

def reward_orbit(t):
    m=len(t); D=t[:-1]+(t[0]+t[-1],)
    q=(0,1); seen={}; rewards=[]
    while q not in seen:
        seen[q]=len(rewards)
        a,b=q; u,v=D[a],D[b]; rewards.append(min(u,v))
        if u==v: q=(a+1,b+1)
        elif u<v: q=(0,a+1)
        else: q=(0,b+1)
    return rewards,seen[q]

def check(t):
    d=len(t)-1; l=least_period(t[:-1]); A=t[:l]
    assert all(A>A[k:]+A[:k] for k in range(1,l))
    assert all(A[:k]!=A[-k:] for k in range(1,l))
    assert t[-1]<=A[d%l]
    c=A[1:]+A[:1]; observed,h=reward_orbit(t); period=len(observed)-h
    for i in range(h+period*l):
        a=observed[i] if i<h else observed[h+(i-h)%period]
        assert a==c[i%l],(t,c,observed,h)
    return l

def generate_prefix(t,N):
    m=len(t); images=[(0,)*t[i]+((i+1,) if i<m-1 else ()) for i in range(m)]
    u=(0,)
    while len(u)<N: u=tuple(a for x in u for a in images[x])
    return u[:N],images

def check_words(t,N=500000,depth=4):
    u,images=generate_prefix(t,N);u=bytes(u);l=least_period(t[:-1]);A=t[:l];c=A[1:]+A[:1]
    # Ensure the finite prefix includes all depth-n lifts of an adjacent seed pair.
    loc=u.find(bytes([1]+[0]*(t[0]+t[-1])+[1]))
    assert loc>=0
    extra=u[:loc+t[0]+t[-1]+depth*t[0]+10]
    bimgs=list(map(bytes,images))
    for _ in range(depth):extra=b''.join(bimgs[x] for x in extra)
    if len(extra)>len(u):u=extra
    N=len(u)
    seed=(0,)*(t[0]+t[-1]-1);w=seed;v=(0,)
    for j in range(depth+1):
        if len(w)>N//8:break
        starts=[]; k=u.find(bytes(w),1)
        while k>=0 and k+len(w)<N:
            starts.append(k); k=u.find(bytes(w),k+1)
        assert len(starts)>1,(t,j)
        assert len({u[i-1] for i in starts})>1 and len({u[i+len(w)] for i in starts})>1,(t,j)
        assert min(b-a for a,b in zip(starts,starts[1:]))==len(v),(t,j)
        w=tuple(a for x in w for a in images[x])+(0,)*c[j%l]
        v=tuple(a for x in v for a in images[x])

if __name__=='__main__':
    total=0; separated=0; nondividing=0
    for p,maxm in [(1,15),(2,13),(3,10),(4,8)]:
        for m in range(2,maxm+1):
            for tail in product(range(1,p+1),repeat=m-1):
                t=(p,)+tail
                if not greedy(t):continue
                l=check(t);total+=1;nondividing+=bool((m-1)%l)
                separated+=any(t[i]==p and t[i-1]<p for i in range(1,m-1))
    for t in [(2,1,2,1),(3,1,3,1,1),(3,3,1,3,3,1),(3,2,3,1,3,2,1),(4,3,4,2,1),(3,1,1,2,1,1,3,1),(2,2,1,2,1,1)]:
        assert greedy(t);check_words(t)
    print('PASS',total,'admissible tuples;',separated,'separated maximal blocks;',nondividing,'nondividing least periods; seven direct word chains')
