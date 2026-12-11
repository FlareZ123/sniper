"""Exact diagnostics for the one-axis extension (synthetic prefix profiles)."""
from collections import Counter
from fractions import Fraction as F
from random import Random
from math import ceil, comb
from periodic_forest100 import mass, low, expand, block


def step(c,w):
    d=expand(c); chosen=Counter()
    for j in sorted(d,reverse=True):
        n=min(d[j],w>>j); d[j]-=n;w-=n<<j
        if n:chosen[j]=n
    assert w==0
    return +d, chosen


def canonical(r,l):
    assert r%(1<<l)==0
    q=r>>l;H=(q+1).bit_length()-2
    c=Counter({l+j:1 for j in range(H+1)})
    x=q-((1<<(H+1))-1)
    for j in range(H+1):c[l+j]+=(x>>j)&1
    assert mass(c)==r
    return +c


def literal_profile(paths,N):
    """Complement of finitely many infinite paths, with explicit word ranks."""
    slopes=sorted({e for _,e in paths}); R=[];W=[[]]; prev={''}
    for k in range(N+1):
        cur={w[:k]:e for w,e in paths}
        S={e:0 for e in slopes}
        for w,e in cur.items():S[e]+=1<<w.count('1')
        R.append(S)
        if k:
            W.append([w.count('1') for u in prev for b in '01' if (w:=u+b) not in cur])
        prev=set(cur)
    return slopes,R,W


def multi(rng,M,N,include_top):
    # All paths start with a, so b is a pure head marker.
    paths=[]
    if include_top:paths.append(('1'*N,M))
    for i in range(rng.randrange(2,7)):
        h='10'+format(i,'03b')+'1'
        e=rng.randrange(0,M)
        v=list('1'*e+'0'*(M-e));rng.shuffle(v)
        paths.append((h+''.join(v)*N,e))
    if len({e for _,e in paths})<2:return None
    slopes,R,W=literal_profile(paths,N)
    c=Counter({0:1});A=[c];ids=0
    for k in range(1,N+1):
        c,_=step(c,sum(1<<j for j in W[k]));A.append(c)
        assert mass(c)==sum(R[k].values())
        assert set(c)==set(range(min(c),max(c)+1))
        assert min(c)>=min(A[-2])
        for r in range(1,k+2):
            E=low(A[-2],r)+2*low(A[-2],r-1)
            rr=mass(c)
            assert low(c,r)==min(rr, E-(E-rr)%(1<<r))
            ids+=1
    # Find periodic positive slope templates and an attachment.
    anchor=2*M+6;templates={}
    for e in slopes:
        if not e:continue
        for j in range(anchor+M,anchor+2*M):
            if (all(R[j][e]*(1<<i)<=R[i][e]*(1<<j)
                    for i in range(j-M,j+1)) and
                all(R[j][e]<=R[j+h][e] for h in range(M+1))):break
        else:raise AssertionError('no phase')
        D,S=block([R[j+h][e] for h in range(M+1)],e)
        templates[e]=j,D,S
    found=None
    for k in range(anchor+2*M,N+1):
        B=canonical(R[k][0],min(A[k])) if 0 in slopes else Counter()
        good=True
        for e,(j,D,S) in templates.items():
            t,h=divmod(k-j,M);off=e*t-D
            if off<0:good=False;break
            for i,v in S[h].items():B[off+i]+=int(v*(1<<D))
        if good:
            assert mass(B)==mass(A[k])
            if all(low(A[k],r)>=low(B,r) for r in range(1,k+2)):
                found=k;break
    assert found is not None, (M,slopes,N,min(A[-1]))
    assert min(A[found])==min(A[-1])
    return ids,found,min(A[-1])


def single(rng,M,e,j,T=40):
    # One free spine, eventually period M; source sibling at every level.
    N=j+T+T*M+100
    v=list('1'*e+'0'*(M-e));rng.shuffle(v)
    path='1'+''.join(v)*N
    rho=F(e,M)
    _,R,W=literal_profile([(path,e)],N)
    c=Counter({0:1})
    for k in range(1,j):c,_=step(c,sum(1<<a for a in W[k]))
    # First omitted word at j; keep a random subset of subsequent words.
    assert len(W[j])==1
    keep=[True]*(N+1);keep[j]=False
    for k in range(j+1,N+1):keep[k]=rng.random()<.8
    initial=c.copy();k=j+T
    for t in range(j,k+1):c,_=step(c,sum(1<<a for a in W[t]) if keep[t] else 0)
    assert mass(c)>=3**T*(1<<W[j][0])
    r=max(c,key=lambda a:c[a]<<a);m=c[r]
    # Exact first-level cutoff: for all later words rank >=r.
    H=0
    while min(W[k+H+1][0],*(W[k+H+h][0] for h in range(1,M+1)))<r:H+=1
    bridge=0
    for t in range(k+1,k+H+1):
        ww=sum(1<<a for a in W[t]) if keep[t] else 0
        bridge+=ww
        c,_=step(c,ww)
    used=bridge>>r
    roots=0
    for t in range(k+H+1,k+H+M+1):
        h=t-k;a=W[t][0]
        b=min(a-r,h-(e==M))
        assert b>=0
        roots+=1<<(a-r-b)
        # Construct a literal tail suffix and cycle with differing first letter.
        w='1'*b+'0'*(h-b)
        if e==M:w='0'+'1'*b+'0'*(h-b-1);v2='1'*M
        elif w[0]=='1':v2='0'+'1'*e+'0'*(M-e-1)
        else:v2='1'+'1'*(e-1)+'0'*(M-e)
        assert len(w)==h and len(v2)==M and w[0]!=v2[0]
        for z in range(8):
            assert (1<<(a-r-b))*(1<<(r+(v2*z+w).count('1')))==1<<(a+e*z)
            assert W[t+M*z][0]==a+e*z
    assert m>used+roots, (M,e,j,r,m,used,roots)
    return H,m-used-roots

if __name__=='__main__':
    rng=Random(10002);checks=0;atts=[];mins=[]
    for M in (2,3,4,5,6,8):
        for _ in range(12):
            x=multi(rng,M,160,bool(rng.randrange(2)))
            if x:
                q,k,l=x;checks+=q;atts.append(k);mins.append(l)
    trials=[]
    for M in (2,3,4,6,8):
        for e in range(1,M+1):
            for j in (20,51,100):trials.append(single(rng,M,e,j))
    print(f'PASS multi: {len(atts)} profiles, {checks} exact identities, attach {min(atts)}..{max(atts)}, frozen min {min(mins)}..{max(mins)}')
    print(f'PASS single: {len(trials)} first-omission bridges, max bridge {max(h for h,_ in trials)}, min unused root surplus {min(s for _,s in trials)}')
