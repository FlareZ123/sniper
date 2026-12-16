#!/usr/bin/env python3
"""Exclusion of signed capacity one, deficit ten on F_5^3.
C++17, NumPy, SciPy (only to discover rational dual certificates).
Every accepted leaf is checked by exact Python integer arithmetic.
Run: python capacity-one-ten-agent13.py [--certificates output.json]
For solver-free leaf replay, run with --replay output.json (still enumerates profiles).
"""
import argparse, itertools as I, numpy as np, pathlib, subprocess, collections
import tempfile, json, math
from fractions import Fraction

ROOT=pathlib.Path(__file__).resolve().parent
p=5
V=list(I.product(range(p),repeat=3));N=len(V);vid={v:i for i,v in enumerate(V)}
D=[e for e in I.product((-1,0,1),repeat=3) if next((x for x in e if x),0)==1]
transforms=[(perm,signs,s) for perm in I.permutations(range(3)) for signs in I.product((-1,1),repeat=3) for s in range(1,p)]
def line(b,e):return tuple(sorted(vid[tuple((x+t*y)%p for x,y in zip(b,e))] for t in range(p)))
def image(l,g):
    perm,signs,s=g
    return tuple(sorted(vid[tuple(s*signs[i]*V[j][perm[i]]%p for i in range(3))] for j in l))
L=sorted({line(b,e) for b in V for e in D});assert len(L)==325
spec=[((1,2,0),(0,0,1),2,24),((1,0,2),(0,1,-1),1,48),((0,0,0),(1,-1,-1),3,4),((0,0,0),(0,1,-1),6,6),((0,0,0),(0,0,1),6,3)]
w={}
for b,e,weight,size in spec:
    orb=sorted({image(line(b,e),g) for g in transforms});assert len(orb)==size and set(orb)<=set(L)
    for l in orb:assert l not in w;w[l]=weight
ls=list(w);weights=np.array(list(w.values()),dtype=np.int64);B=np.zeros((len(ls)+2,N),dtype=np.int64)
for i,l in enumerate(ls):B[i,list(l)]=1
B[-2,0]=1;B[-1]=1
assert np.array_equal(weights@B[:-2],6*(B[-1]+10*B[-2]))
assert sum(weights)==162
rhs=np.r_[np.ones(len(ls),dtype=int),1,15]
K=[];mods=[]
for q in (2,3,5):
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
    K.extend(W[r:]);mods.extend([q]*(m-r)); print('nullity',q,m-r)
K=np.array(K);mods=np.array(mods);target=K@rhs%mods;K=K[:,:-2]%mods[:,None]
assert list(mods)==[2]*4+[3]*3+[5]*12
# Every weight-multiset of total 12 has a subset of total 6.
for counts in I.product(range(13),range(7),range(5),range(3)):
    if sum(c*v for c,v in zip(counts,(1,2,3,6)))!=12:continue
    assert any(sum(c*v for c,v in zip(part,(1,2,3,6)))==6 for part in I.product(*(range(c+1) for c in counts)))
def enc(v):
    return sum(int(a)<<i for i,a in enumerate(v[:4])) | sum(int(a)<<(4+3*i) for i,a in enumerate(v[4:7])) | sum(int(a)<<(13+4*i) for i,a in enumerate(v[7:]))

def representatives():
    with tempfile.TemporaryDirectory() as td:
        exe=pathlib.Path(td)/'mitm'
        subprocess.run(['g++','-std=c++17','-O3',str(ROOT/'capacity-one-ten-agent13.cpp'),'-o',str(exe)],check=True)
        data=str(len(ls))+' '+str(enc(target))+'\n'+''.join(str(weights[i])+' '+str(enc(K[:,i]))+'\n' for i in range(len(ls)))
        run=subprocess.run([str(exe)],input=data,text=True,capture_output=True,check=True)
        print(run.stderr,flush=True)
        assert 'PARTIALS 29393507' in run.stderr and 'PAIRS 1218428 SOLUTIONS 10694' in run.stderr
        sol=set(tuple(map(int,s.split())) for s in run.stdout.splitlines());assert len(sol)==10694
    idx={l:i for i,l in enumerate(ls)}; G=[tuple(idx[image(l,g)] for l in ls) for g in transforms]
    for s in sol:
        assert all(0<=i<len(ls) for i in s)
        assert sum(weights[i] for i in s)==12 and np.array_equal(K[:,list(s)].sum(axis=1)%mods,target)
    rem=set(sol); reps=[]
    while rem:
        v=min(rem); O={tuple(sorted(g[i] for i in v))for g in G};assert O<=rem;rem-=O;reps.append((v,len(O)))
    assert len(reps)==188
    print('orbits',len(reps),flush=True)
    return reps

C=np.zeros((len(L)+N,N),dtype=np.int64)
for i,l in enumerate(L):C[i,list(l)]=1
C[len(L):]=np.eye(N,dtype=np.int64)
M=np.vstack((C,B));ONE=np.ones(len(C),dtype=np.int64)
Aphase=np.c_[C,-ONE];Ephase=np.c_[B,np.zeros(len(B),dtype=np.int64)];obj=np.r_[np.zeros(N),1]

def rhs_for(v):
    y=rhs.copy()
    for i in v:y[i]-=1
    return y,np.r_[ONE,y]

def cert(mult,b,targetvec):
    for cap in [1000,100000,10000000]:
        q=[Fraction(float(x)).limit_denominator(cap) for x in mult]; den=math.lcm(*(x.denominator for x in q)); t=[int(x*den) for x in q]
        if all(x>=0 for x in t[:len(C)]) and list(np.array(t,dtype=object)@M)==list(np.array(targetvec,dtype=object)*den):
            val=sum(x*int(y) for x,y in zip(t,b)); return {'mult':[(i,x)for i,x in enumerate(t)if x],'den':den,'rhs':val}
    raise AssertionError('Could not reconstruct an exact dual certificate')

def discover(reps):
    from scipy.optimize import linprog
    records=[]
    for j,(v,sz) in enumerate(reps):
        y,b=rhs_for(v); record={'rep':v,'size':sz}
        res=linprog(obj,A_ub=Aphase,b_ub=ONE,A_eq=Ephase,b_eq=y,bounds=[(None,None)]*N+[(0,None)],method='highs')
        assert res.success
        if res.fun>1e-8:
            c=cert(-np.r_[res.ineqlin.marginals,res.eqlin.marginals],b,np.zeros(N,dtype=int));assert c['rhs']<0
            record['proofs']=[dict(c,var=-1)]
        else:
            x=res.x[:N]
            for k in sorted(range(N),key=lambda k:-abs(x[k]-round(x[k]))):
                if abs(x[k]-round(x[k]))<1e-7:break
                e=np.eye(1,N,k,dtype=int)[0]
                rr=[linprog(s*e,A_ub=C,b_ub=ONE,A_eq=B,b_eq=y,bounds=(None,None),method='highs') for s in (1,-1)]
                if not all(t.success for t in rr):continue
                lo,hi=rr[0].fun,-rr[1].fun
                if math.ceil(lo-1e-8)>math.floor(hi+1e-8):
                    cc=[cert(-np.r_[t.ineqlin.marginals,t.eqlin.marginals],b,-s*e)for s,t in zip((1,-1),rr)]
                    assert (-cc[0]['rhs']+cc[0]['den']-1)//cc[0]['den']>cc[1]['rhs']//cc[1]['den']
                    record['proofs']=[dict(c,var=k,sgn=-s) for c,s in zip(cc,(1,-1))];break
            assert 'proofs' in record,('unresolved',j,v)
        records.append(record)
        if j%20==0:print('processed',j,flush=True)
    return records

def verify(reps,records):
    assert len(records)==len(reps)
    types=collections.Counter()
    for (v,sz),row in zip(reps,records):
        assert tuple(row['rep'])==v and row['size']==sz
        _,b=rhs_for(v); bounds={}
        for c in row['proofs']:
            t=[0]*len(M)
            for i,z in c['mult']:
                assert isinstance(i,int) and isinstance(z,int) and 0<=i<len(t) and t[i]==0 and z!=0
                t[i]=z
            assert all(x>=0 for x in t[:len(C)])
            value=sum(x*int(y) for x,y in zip(t,b)); assert value==c['rhs']
            den=c['den'];assert isinstance(den,int) and den>0
            lhs=list(np.array(t,dtype=object)@M)
            if c['var']==-1:
                assert len(row['proofs'])==1 and lhs==[0]*N and value<0
                types['Farkas']+=1
            else:
                k,s=c['var'],c['sgn'];assert 0<=k<N and s in (-1,1) and s not in bounds
                e=[0]*N;e[k]=s*den;assert lhs==e
                bounds[s]=(k,value,den)
        if bounds:
            assert len(row['proofs'])==2 and set(bounds)=={-1,1}
            k,l,ld=bounds[-1];k2,u,ud=bounds[1];assert k==k2
            assert (-l+ld-1)//ld>u//ud
            types['fractional interval']+=1
    assert sum(types.values())==188
    print(dict(types),'PASS: every profile has an exact contradiction',flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--certificates',type=pathlib.Path)
    ap.add_argument('--replay',type=pathlib.Path)
    args=ap.parse_args()
    reps=representatives()
    records=json.loads(args.replay.read_text()) if args.replay else discover(reps)
    verify(reps,records)
    if args.certificates:args.certificates.write_text(json.dumps(records,separators=(',',':'))+'\n')
