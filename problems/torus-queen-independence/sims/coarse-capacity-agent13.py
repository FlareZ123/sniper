#!/usr/bin/env python3
"""Exact coarse signed-capacity bounds over F_5 and F_7.
Requires numpy, C++17 compiler. All certificate checks are integer arithmetic.
Run from a directory containing coarse-capacity-mitm-agent13.cpp and coarse-capacity-cuts-agent13.json.
"""
import collections, itertools as I, json, math, pathlib, subprocess, tempfile
import numpy as np
ROOT=pathlib.Path(__file__).resolve().parent

def model(p):
    V=list(I.product(range(p),repeat=3));N=len(V);vid={v:i for i,v in enumerate(V)}
    D=[e for e in I.product((-1,0,1),repeat=3) if next((x for x in e if x),0)==1];L=[]
    for e in D:
        seen=set()
        for b in V:
            l=tuple(sorted(vid[tuple((x+t*y)%p for x,y in zip(b,e))] for t in range(p)))
            if l not in seen:L.append((e,l));seen.add(l)
        assert len(seen)==p*p
    transforms=[(perm,signs,s) for perm in I.permutations(range(3)) for signs in I.product((-1,1),repeat=3) for s in range(1,p)]
    def image(l,g):
        perm,signs,s=g
        return tuple(sorted(vid[tuple(s*signs[i]*V[j][perm[i]]%p for i in range(3))] for j in l))
    if p==5:
        spec=[((1,2,0),(0,0,1),2,24),((1,0,2),(0,1,-1),1,48),((0,0,0),(1,-1,-1),3,4),((0,0,0),(0,1,-1),6,6),((0,0,0),(0,0,1),6,3)]
        c,d=1,10
    else:
        assert p==7
        spec=[((1,2,0),(0,0,1),10,72),((1,0,3),(0,1,-1),8,72),((1,0,2),(0,1,-1),5,72),((0,1,3),(1,-1,-1),9,48),((0,0,0),(1,-1,-1),39,4),((0,0,0),(0,1,-1),54,6),((0,0,0),(0,0,1),54,3)]
        c,d=9,98
    w={};orbits=[];line_set={l for e,l in L}
    for b,e,weight,size in spec:
        l=tuple(sorted(vid[tuple((x+t*y)%p for x,y in zip(b,e))] for t in range(p)))
        orb=sorted({image(l,g) for g in transforms});assert len(orb)==size and set(orb)<=line_set
        for l in orb:assert l not in w;w[l]=weight
        orbits.append(orb)
    ls=list(w) if p==5 else sorted(w)
    weights=np.array([w[l] for l in ls],dtype=np.int64)
    B=np.zeros((len(ls)+2,N),dtype=np.int64)
    for i,l in enumerate(ls):B[i,list(l)]=1
    B[-2,0]=1;B[-1]=1
    assert np.array_equal(weights@B[:-2],6*(c*B[-1]+d*B[-2]))
    assert sum(weights)==6*(c*p**3+d)//p and 6*(c*p**3+d)%p==0
    return V,L,ls,weights,B,orbits,transforms,image

def syndrome(B,primes,rhs):
    K=[];mods=[]
    for q in primes:
        Z=B.copy()%q;m,n=Z.shape;W=np.eye(m,dtype=np.int64);r=0
        for j in range(n):
            k=next((k for k in range(r,m)if Z[k,j]),None)
            if k is None:continue
            Z[[k,r]]=Z[[r,k]];W[[k,r]]=W[[r,k]]
            z=pow(int(Z[r,j]),-1,q);Z[r]=Z[r]*z%q;W[r]=W[r]*z%q
            for k in range(r+1,m):
                z=Z[k,j];Z[k]=(Z[k]-z*Z[r])%q;W[k]=(W[k]-z*W[r])%q
            r+=1
        assert np.all(W[r:]@B%q==0)
        K.extend(W[r:]);mods.extend([q]*(m-r))
        print('left nullity',q,m-r,flush=True)
    K=np.array(K);mods=np.array(mods);target=K@rhs%mods
    return K[:,:-2]%mods[:,None],mods,target

def check5():
    V,L,ls,w,B,orb,transforms,image=model(5);N=len(V);assert len(ls)==85
    # Equality at deficit 8: the explicit identity modulo 3.
    directions=dict((l,e)for e,l in L);A=[l for l in orb[0]if directions[l][0]!=0];F=[l for l in orb[1]if directions[l][0]!=0]
    assert len(A)==8 and len(F)==32
    idx={l:i for i,l in enumerate(ls)};J=orb[3]+orb[4];assert len(J)==9
    cert=B[[idx[l]for l in A+F]].sum(axis=0)+2*B[[idx[l]for l in J]].sum(axis=0)+2*B[-2]+B[-1]
    assert np.all(cert%3==0) and (40+18+2+17)%3!=0
    # Deficit 9 and value 1 at origin imply weighted slack 6.
    rhs=np.r_[np.ones(len(ls),dtype=int),1,16];K,mods,target=syndrome(B,(2,3,5),rhs)
    assert len(mods)==19
    cols=[tuple(map(int,K[:,i]))for i in range(len(ls))];mod=tuple(map(int,mods));target=tuple(map(int,target));z=(0,)*len(mod)
    T=[collections.defaultdict(list)for _ in range(5)]
    def rec(start,c,v,inds):
        T[c][v].append(inds)
        for i in range(start,len(w)):
            cc=c+w[i]
            if cc<=4:rec(i,cc,tuple((x+y)%m for x,y,m in zip(v,cols[i],mod)),inds+(i,))
    rec(0,0,z,());assert [sum(map(len,d.values()))for d in T]==[1,48,1200,20756,278616]
    sol={(i,)for i,wi in enumerate(w)if wi==6 and cols[i]==target}
    for c in range(2,5):
        for v,ls1 in T[c].items():
            need=tuple((x-y)%m for x,y,m in zip(target,v,mod))
            for a in ls1:
                for b in T[6-c].get(need,[]):sol.add(tuple(sorted(a+b)))
    assert len(sol)==48
    # Four stabilizer orbits. Check every transformed representative is in the candidate set.
    C=np.zeros((len(L),N),dtype=np.int64)
    for i,(e,l)in enumerate(L):C[i,list(l)]=1
    C=np.vstack((C,np.eye(N,dtype=np.int64)))
    M=np.vstack((C,B));rem=set(sol);sizes=[]
    for row in json.loads((ROOT/'coarse-capacity-cuts-agent13.json').read_text()):
        v=tuple(row['rep']);assert v==min(rem)
        O={tuple(sorted(idx[image(ls[i],g)]for i in v))for g in transforms};assert O<=rem;rem-=O;sizes.append(len(O))
        b=np.r_[np.ones(len(C),dtype=np.int64),rhs.copy()]
        for i,c in collections.Counter(v).items():b[len(C)+i]-=c
        bounds={}
        for cert in row['proofs']:
            mult=np.zeros(len(M),dtype=np.int64)
            for i,c in cert['mult']:assert mult[i]==0;mult[i]=c
            assert np.all(mult[:len(C)]>=0)
            lhs=mult@M;value=int(mult@b);assert value==cert['rhs'] and cert['den']>0
            if cert['var']==-1:assert np.all(lhs==0) and value<0
            else:
                j,sgn,den=cert['var'],cert['sgn'],cert['den'];t=np.zeros(N,dtype=np.int64);t[j]=sgn*den;assert np.array_equal(lhs,t)
                bounds[sgn]=(j,value,den)
        if bounds:
            j,l,ld=bounds[-1];j2,u,ud=bounds[1];assert j==j2
            # -l/ld <= f(j) <= u/ud, no integer between.
            assert -((-(-l))//ld)>u//ud
        else:assert len(row['proofs'])==1 and row['proofs'][0]['var']==-1
    assert not rem and sizes==[16,16,8,8]
    print('p5: deficit 8 modular contradiction; deficit 9: 48 candidates, four exact separating certificates',flush=True)

def check7():
    V,L,ls,w,B,orb,transforms,image=model(7);assert len(ls)==277
    # Capacity 2, deficit 8: weighted slack 12 cannot be generated.
    assert not any(10*a+8*b+5*c+9*d==12 for a,b,c,d in I.product(range(3),repeat=4))
    # Capacity 1, deficit 10: weighted slack 36. No origin line can have nonzero slack.
    rhs=np.r_[np.ones(len(ls),dtype=int),1,39];K,mods,target=syndrome(B,(2,3,7),rhs);assert len(mods)==69
    # A linear projection to sixteen F_7 coordinates accelerates lookup only.
    # Exact verification of all original syndrome coordinates is done by C++.
    rng=np.random.default_rng(20261201);Q=rng.integers(0,7,(16,sum(mods==7)),dtype=np.int64);Z=Q@K[mods==7]%7;z=Q@target[mods==7]%7
    enc=lambda v:sum(int(a)<<(4*i)for i,a in enumerate(v))
    with tempfile.TemporaryDirectory()as d:
        path=pathlib.Path(d);exe=path/'mitm';inp=path/'input'
        subprocess.run(['g++','-std=c++17','-O3',str(ROOT/'coarse-capacity-mitm-agent13.cpp'),'-o',str(exe)],check=True)
        with inp.open('w')as f:
            print(len(w),len(mods),enc(z),file=f);print(*mods,file=f);print(*target,file=f)
            for i in range(len(w)):print(w[i],enc(Z[:,i]),*K[:,i],file=f)
        with inp.open()as f:res=subprocess.run([str(exe)],stdin=f,capture_output=True,text=True,check=True)
        print(res.stderr,flush=True);assert 'SOLUTIONS 0' in res.stderr and not res.stdout.strip()
    print('p7: capacity 2 deficit 8 and capacity 1 deficit 10 impossible',flush=True)

if __name__=='__main__':
    check5();check7();print('PASS: all coarse signed-capacity certificates')
