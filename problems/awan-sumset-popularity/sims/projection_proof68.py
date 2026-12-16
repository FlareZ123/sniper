"""Constructive four-point common-exposure lemma; exact sampled witness tests."""
from common_exposure68 import *

def proof_witness(u,v,h,ds,normal):
    O=sorted(range(4),key=lambda j:(normal+(0,))[j])
    A=[d for d in ds if weight(d[2])<=h]
    singleton={}
    for a,b,d in A:
        for i in O[1:3]:
            if sum(x*d[i]>0 for x in d)==1:
                singleton.setdefault(i,[]).append((a,b,d))
    if len(singleton)==2:
        i,j=O[1],O[2]
        results=[]
        for a,b,k,l in [(i,j,O[0],O[3]),(j,i,O[3],O[0])]:
            x,y,d=min(singleton[b],key=lambda t:weight(t[2]))
            sig=-1 if d[a]>0 else 1
            r=tuple(sig*z for z in d);coeff=(sig*x,sig*y)
            assert r[b]>0 and all(r[s]<0 for s in range(4) if s!=b)
            X=[max(0,z) for z in r];X[l]+=h+1-weight(r)
            assert X[a]==0 and X[b]==r[b]
            results.append((a,b,coeff,tuple(X)))
        a,b,_,_=results[0];c,d,coeff,X=results[1]
        full=tuple(coeff[0]*x+coeff[1]*y for x,y in zip(u,v))
        Y=tuple(x-z for x,z in zip(X,full))
        results[1]=(a,b,(-coeff[0],-coeff[1]),Y)
        return results,'both-singletons'
    i,j=(O[0],O[1]) if O[2] not in singleton else (O[2],O[3])
    D=[]
    for a,b,d in A:
        sig=-1 if d[i]>0 else 1
        dd=tuple(sig*z for z in d)
        assert dd[j]>0
        D.append(((a*sig,b*sig),tuple(max(0,z) for z in dd)))
    D.sort(key=lambda t:t[1][j]);r,cr=D[0];other=[k for k in range(4) if k not in (i,j)]
    for k in other:
        l=next(t for t in other if t!=k)
        S=[(s,cs) for s,cs in D if cs[k]<cr[k]]
        if not S:continue
        s,cs=S[0]
        X=list(cr);X[l]+=h+1-sum(cr)
        Y=list(cs);Y[l]+=h+1-sum(cs)
        return [(i,j,r,tuple(X)),(i,j,s,tuple(Y))],'common-cut'
    raise AssertionError(('minimal corner contradiction',u,v,h,A,i,j,D))

def test(h,trials,seed):
    rng=random.Random(seed);stats=Counter()
    for _ in range(trials):
        u=tuple(rng.randint(-h,h) for _ in range(3));u+=(-sum(u),)
        v=tuple(rng.randint(-h,h) for _ in range(3));v+=(-sum(v),)
        if max(weight(u),weight(v))>h:continue
        normal=cross(u[:3],v[:3])
        if math.gcd(*normal)!=1 or len(set(normal+(0,)))!=4:continue
        ds=directions(u,v,h)
        if not generic(ds):continue
        W,mode=proof_witness(u,v,h,ds,normal)
        assert W[0][:2]==W[1][:2] and det(W[0][2],W[1][2])
        for i,j,c,X in W:
            r=tuple(c[0]*x+c[1]*y for x,y in zip(u,v))
            assert X[i]==0 and X[j]==r[j]>0 and sum(X)==h+1
            assert all(x>=max(z,0) for x,z in zip(X,r))
            Y=list(X);Y[j]-=1
            for a,b,d in ds:
                sign=-1 if d[i]>0 else 1
                assert not all(y>=max(0,sign*z) for y,z in zip(Y,d))
        stats[mode]+=1
    print(h,trials,seed,stats,sum(stats.values()),'PASS')
if __name__=='__main__':
    for h in (20,40,80):test(h,100000,222)
