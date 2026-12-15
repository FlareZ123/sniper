"""Exact characteristic-three rank and weighted-degeneration certificates."""
from itertools import combinations, combinations_with_replacement
from math import comb, factorial
from random import Random
import top_fan119 as t

def rank_radical(fs):
    n=len(next(iter(fs)))
    M=[[sum(c*f[i]*f[j] for f,c in fs.items())%3 for j in range(n)] for i in range(n)]
    piv=[];k=0
    for j in range(n):
        i=next((i for i in range(k,n) if M[i][j]),None)
        if i is None:continue
        M[i],M[k]=M[k],M[i]
        a=M[k][j];M[k]=[(a*x)%3 for x in M[k]]
        for i in range(n):
            if i==k:continue
            a=M[i][j]
            if a:M[i]=[(x-a*y)%3 for x,y in zip(M[i],M[k])]
        piv.append(j);k+=1
    basis=[]
    for j in range(n):
        if j in piv:continue
        z=[0]*n;z[j]=1
        for i,p in enumerate(piv):z[p]=(-M[i][j])%3
        basis.append(z)
    return k,basis

def mod9_binary(fs,u,v):
    vals=[(t.dot(f,u)%9,t.dot(f,v)%9,c) for f,c in fs.items()]
    co=[comb(4,j)*sum(c*a**j*b**(4-j) for a,b,c in vals)%9 for j in range(5)]
    assert all(x%3==0 for x in co)
    return [x//3 for x in co]

def nonsquare_binary(co):
    """True iff nonzero binary quartic not scalar-square over Fbar_3."""
    f=t.trim(co[:]);d=len(f)-1
    if d<0:return False
    if d%2:return True
    a=f[-1];f=[x*a%3 for x in f]
    if d==0:return False
    if d==2:return (f[1]*f[1]-f[0])%3!=0 # 4=1
    assert d==4
    a=2*f[3]%3;b=2*(f[2]-a*a)%3
    return f[1]!=(2*a*b)%3 or f[0]!=b*b%3

def radical_poly_nonzero(fs,basis):
    # First cheap tests, then full exact coefficient test over all monomials.
    vals=[([t.dot(f,z)%9 for z in basis],c) for f,c in fs.items()]
    for i in range(len(basis)):
        if sum(c*v[i]**4 for v,c in vals)%9:return True
    for ix in combinations_with_replacement(range(len(basis)),4):
        mult=24
        for i in set(ix):mult//=factorial(ix.count(i))
        if mult*sum(c*v[ix[0]]*v[ix[1]]*v[ix[2]]*v[ix[3]] for v,c in vals)%9:return True
    return False

def weighted_certificate(fs):
    rank,rad=rank_radical(fs)
    if rank>=3:return 'rank3'
    if rank==2:
        if radical_poly_nonzero(fs,rad):return 'rank2lift'
    if rank==1:
        for u,v in combinations(rad,2):
            if nonsquare_binary(mod9_binary(fs,u,v)):return 'rank1lift'
        rng=Random(1095405)
        d=len(rad)
        for _ in range(8):
            aa=[rng.randrange(3) for _ in range(d)];bb=[rng.randrange(3) for _ in range(d)]
            u=[sum(c*v[i] for c,v in zip(aa,rad))%3 for i in range(len(rad[0]))]
            v=[sum(c*w[i] for c,w in zip(bb,rad))%3 for i in range(len(rad[0]))]
            if nonsquare_binary(mod9_binary(fs,u,v)):return 'rank1lift'
    return None

def indices(M):
    return [i for i,P in enumerate(t.fans(M)) if t.geom(P) is not None and not any(all(abs(t.det(p,q))==1 for q in P if q!=p) for p in P)]

def census(M,i,shards=1,shard=0,modular_only=False):
    from collections import Counter
    import time,json
    P=t.fans(M)[i];ge=t.geom(P);assert ge is not None
    st=Counter();bad=[];start=time.time();support_id=0
    for m in range(3,min(5,2*M)+1):
        for ss in combinations(range(2*M),m):
            if M not in ss or any(set(ss)<=set((a+j)%(2*M)for j in range(M))for a in range(2*M)):continue
            support_id+=1
            if (support_id-1)%shards!=shard:continue
            seen=set()
            for fs,on,wf,pf,tf in t.model(P,ss,ge):
                st['patterns']+=1
                key=tuple(sorted(fs.items()))
                if key in seen:st['duplicate']+=1;continue
                seen.add(key)
                cert=weighted_certificate(fs)
                if cert:st[cert]+=1;continue
                if modular_only:
                    r,_=rank_radical(fs);st['residualrank'+str(r)]+=1;continue
                cat,a,b=t.criterion(fs)
                if cat=='collapse':st['collapse']+=1;continue
                if cat=='pair':
                    rest={f:c for f,c in fs.items() if f not in (a,b)}
                    if rest and t.nonzero_moment(rest):st['pair']+=1;continue
                if t.certificate(fs):st['geometric']+=1;continue
                st['unresolved']+=1;bad.append(dict(P=P,ss=ss,fs=list(fs.items()),on=list(on),cat=cat))
    print('TOTAL',M,i,shards,shard,json.dumps(st,sort_keys=True),'seconds',round(time.time()-start,2),flush=True)
    if bad:
        print('UNRESOLVED',json.dumps(bad),flush=True)
        raise AssertionError('unresolved')
    return st

if __name__=='__main__':
    import argparse,json
    p=argparse.ArgumentParser();p.add_argument('M',type=int);p.add_argument('i',nargs='?',type=int);p.add_argument('--list',action='store_true');p.add_argument('--shards',type=int,default=1);p.add_argument('--shard',type=int,default=0);p.add_argument('--modular-only',action='store_true');a=p.parse_args()
    if a.list:print(json.dumps(indices(a.M)))
    else:
        assert a.i in indices(a.M);census(a.M,a.i,a.shards,a.shard,a.modular_only)
