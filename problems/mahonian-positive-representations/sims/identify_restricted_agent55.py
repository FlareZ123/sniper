"""Literal exact identification of the rank-27 (and rank-30) census survivors.
Usage: python identify_restricted_agent55.py WORK (expects result24.txt,...,result29.txt).
The 34-coordinate basis is A104/A7's, not a floating numerical fingerprint.
"""
import itertools as it
import math,sys
from pathlib import Path
import numpy as np
import sympy as sp
from mak_moments_agent14 import features,null
from mak_macro_bound_agent7 import build,PIV
from mak_macro_shells_agent14 import h0_matrix
from boundary_rotation32 import cond,mak,AS,SS
HERE=Path(__file__).resolve().parent
N,As,bs,G,b=build();_,pv,_=null(G)
ws=[w for n in (4,5) for w in it.permutations(range(n))]
W=np.array([features(w) for w in ws],dtype=np.int64);U=sp.Matrix(W[:,PIV]);r=list(U.T.rref()[1]);assert abs(U[r,:].det())==1
inv=np.array(U[r,:].inv(),dtype=np.int64)
X=np.zeros((50,15),dtype=np.int64);X[PIV]=np.array(N[:,list(pv)],dtype=np.int64);H=h0_matrix();F=W[:,:50]@np.column_stack([X,H]);A=inv@F[r,:];assert np.array_equal(W[:,PIV]@A,F)
Wr=np.array([features(w[::-1]) for w in ws]);R=-inv@Wr[r,:][:,PIV];assert np.array_equal(W[:,PIV]@R,-Wr[:,PIV]);assert np.array_equal(R@R,np.eye(34,dtype=np.int64))
def coeff(s):
    z=np.asarray(s,dtype=np.int64)-W[:,50];x=inv@z[r];assert np.array_equal(W[:,PIV]@x,z);return tuple(map(int,x))
def rows(name):return [l.split('|') for l in (HERE/name).read_text().splitlines() if l.strip() and not l.startswith('#')]
def patterns(w):
    out=np.zeros(884,dtype=np.int64);n=len(w);OFF=(0,0,4,20,116)
    for k in range(1,5):
        for ix in it.combinations(range(n),k):
            v=[w[i] for i in ix];j=sum(math.factorial(k-i-1)*sum(v[i]>v[t] for t in range(i+1,k)) for i in range(k))
            p=OFF[k]+j*2**(k+1);f=sum((ix[i+1]==ix[i]+1)*2**i for i in range(k-1))+(ix[0]==0)*2**(k-1)+(ix[-1]==n-1)*2**k
            s=f
            while True:
                out[p+s]+=1
                if not s:break
                s=(s-1)&f
    return out

def known_laws():
    P=np.array([patterns(w) for w in ws]);known={}
    for j,(q,z,_) in enumerate(rows('shell_positive14.txt'),1):known['shell'+str(j)]=tuple(map(int,A@list(map(int,z.split()))))
    for j,(x,_) in enumerate(rows('BoundaryOneSided32.txt')):known['one:'+str(j)]=tuple(map(int,x.split()))
    for a,b,_ in rows('BoundaryRotation32_small.txt'):
        i,c=zip(*(tuple(map(int,t.split(':'))) for t in b.split()));known['rot:'+a.strip()]=coeff(P[:,i]@c)
    for a,b in rows('ExtremeShellAgent7.txt'):
        k=b.strip();x=tuple(map(int,a.split()[1:]));assert k not in known or known[k]==x;known[k]=x
    known['MAK']=(0,)*34
    for bits in it.product(range(2),repeat=6):
        k='cond:'+''.join(map(str,bits));x=coeff([cond(w,*bits) for w in ws]);assert k not in known or known[k]==x;known[k]=x
    for j,(a,s) in enumerate(zip(AS,SS),1):
        raw=np.zeros(50,dtype=np.int64);raw[24:30]=a;raw[30:36]=np.array(s)-a
        for k,z in [('L',W[:,:50]@raw),('R',-Wr[:,:50]@raw)]:known[k+str(j)]=coeff(W[:,50]+z)
    known['endpointmixed']=coeff([mak(w)-sum(a>b for a,b in zip(w,w[1:]))+(len(w)-1)*(w[0]<w[-1]) for w in ws])
    assert len(set(known.values()))==158
    def first(w):
        a,d=w[0],w[-1];v=w[1:-1];A=sum(t<a for t in v);D=sum(t<d for t in v);x=1+sum(t<v[0] for t in v);h=int(v[0]>d)+sum(t<d<u for t,u in zip(v,v[1:]));e=int(a<d);I=int(v[0]<d);J=int(v[-1]<d)
        f=mak(v)+2*D+1-h-D*J-I+(A if A>=x else x-A-1)+e
        return f,f+(1-e)*(A-2*D)
    for j in range(2):
        x=coeff([first(w)[j] for w in ws]);known['new55:'+str(j)]=x;known['new55:'+str(j+2)]=tuple(map(int,R@x))
    assert len(set(known.values()))==162
    for h,_ in rows('EndpointGap55.txt'):
        j,q,a,b,c,rev,*x=map(int,h.split());known[('gap:' if j<12 else 'gapR:')+str(j%12)]=tuple(x)
    assert len(set(known.values()))==186
    return known

def solutions(fname):
    sol=[]
    for l in Path(fname).read_text().splitlines():
        if l.startswith('SOLUTION '):
            q,*s=map(int,l.split()[1:]);assert len(s)==34;x=tuple(map(int,A@np.array(s,dtype=np.int64)));sol.append((q,x))
    assert len(set(x for _,x in sol))==len(sol)
    return sol

def decode(s):return tuple(int(c,36)-9 for c in s)
def packet():
    out={i:{} for i in range(24,30)}
    for l in (HERE/'Rank27Agent55.txt').read_text().splitlines():
        if not l or l.startswith('#'):continue
        h,s=l.split('|');i,q,label=h.split(maxsplit=2);x=decode(s.strip());assert len(x)==34 and x not in out[int(i)];out[int(i)][x]=(int(q),label)
    return out

if __name__=='__main__':
    work=Path(sys.argv[1]);known=known_laws();pk=packet()
    for i,ct in zip(range(24,30),(0,6,2,41,1,0)):
        ss=solutions(work/f'result{i}.txt');assert len(ss)==len(pk[i])==ct
        assert dict((x,q) for q,x in ss)==dict((x,q) for x,(q,_) in pk[i].items())
        for x,(q,label) in pk[i].items():assert known[label]==x
        print(i,'rank27 total',ct+38,'all survivors exactly identified')
    print('PASS 50 nonbase survivors, 6 complete rank27 domains, 186 distinct known laws')
