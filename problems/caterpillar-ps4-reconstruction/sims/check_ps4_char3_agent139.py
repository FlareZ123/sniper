"""Six constant-size exact coefficient identities for all-length char-3 proof."""
from sympy.polys.domains import GF
from itertools import combinations
K=GF(3).frac_field('r')
r=K.gens[0];zero=K.zero;one=K.one
lam=[zero,one,r,-one-r]
E=r*r+r+1;F=r*(r+1)
beta=[[zero,one,-E/F]]+[[x,-one,one/x] for x in lam[1:]]
labels=[]
for a in [1,2,3]:labels += [('Z',a),('T',a)]
for a,c in combinations([1,2,3],2):
    labels += [('W',a,c),('B',a,c),('B',c,a),('A',a,c),('A',c,a)]
for b in [1,2,3]:labels.append(('Q',b))
N=len(labels)

def q(a,b,c):
    if a>c:a,c=c,a
    if b==0:return [zero]*N
    d=[zero]*N
    def setv(label,x=one):d[labels.index(label)]+=x
    if a==0:
        if c==0 or c==b:setv(('Z',b))
        else:
            setv(('Z',c))
            setv(('W',min(b,c),max(b,c)),one if b<c else -one)
    elif a==c:
        if a==b:setv(('T',a))
        else:setv(('A',a,b))
    elif b==a:setv(('B',a,c))
    elif b==c:setv(('B',c,a))
    else:setv(('Q',b))
    return d

def fv(a,b):
    d=[zero]*4
    d[a]=one/(lam[b]-lam[a]);d[b]=-d[a]
    return d

def rc(a,b,c):
    return [2*x-y-z for x,y,z in zip(q(a,b,c),q(a,a,c),q(a,c,c))]

edges=list(combinations(range(4),2))
rows=[[zero]*N for _ in range(18)]
def add(indices,left,right,R,sgn=one):
    for h,(i,j) in enumerate(edges):
        coeff=left[i]*right[j]*sgn
        if not coeff:continue
        rem=indices.copy()
        assert i in rem and j in rem
        rem.remove(i);rem.remove(j)
        fac=[one,zero,zero] if not rem else beta[rem[0]]
        assert len(rem)<=1
        for l in range(3):
            if fac[l]:
                row=rows[3*h+l]
                for t,x in enumerate(R):
                    if x:row[t]+=coeff*fac[l]*x

def unit(a):return [one if i==a else zero for i in range(4)]
for a in range(4):
    for b in range(4):
        for c in range(4):
            R=rc(a,b,c)
            if not any(R):continue
            if a!=b and b!=c:
                add([a,b,c],fv(a,b),fv(b,c),R)
            elif a==b and b!=c:
                add([a,c],unit(a),fv(a,c),R)
                for d in range(4):
                    if d!=a:add([a,c,d],fv(a,d),fv(a,c),R,-one)
            elif a!=b and b==c:
                add([a,c],fv(a,c),unit(c),R)
                for d in range(4):
                    if d!=c:add([a,c,d],fv(a,c),fv(c,d),R,-one)
            else:raise AssertionError

def lin(d):return [d.get(l,zero) for l in labels]
def mul(row,c):return [c*x for x in row]
z=lin({('Z',1):one});t=lin({('T',1):one})
C=lin({('W',1,2):one,('B',2,1):one})
D=lin({('W',1,3):one,('B',3,1):one})
c=-1-r
expected=[[(a+b+x+y)/2 for a,b,x,y in zip(z,t,C,D)],
          [-E/F*a+b+x/r+y/c for a,b,x,y in zip(z,t,C,D)],
          [(E/F)**2*a-b-x/r**2-y/c**2 for a,b,x,y in zip(z,t,C,D)]]
# Check zero differences rather than structural fraction equality.
for j,e in enumerate(expected):assert not any(a-b for a,b in zip(rows[j],e))
print('edge 01: three exact identities PASS',flush=True)

labs=[l for l in labels if l[0] not in ('Z','T','B')]
def subs(row):
    d=dict(zip(labels,row))
    return [d[l]+d[('B',*l[1:])]-d[('B',l[2],l[1])] if l[0]=='W' else d[l]
            for l in labs]
def eq(d):return [d.get(l,zero) for l in labs]
x=('A',1,2);y=('A',2,1);w=('W',1,2)
h={('W',1,3):one,('W',2,3):one,('Q',1):one,('Q',2):one,('Q',3):-one}
exp=[eq({x:one,y:r,**{l:(r+1)*v for l,v in h.items()}}),
     eq({x:-one,y:-one,**h}),
     eq({x:one,y:one/r,w:(1-r)/r,**{l:v/(r+1) for l,v in h.items()}})]
for j,e in enumerate(exp):
    assert not any(a-b for a,b in zip(mul(subs(rows[9+j]),E),e))
print('edge 12: three exact identities PASS',flush=True)

# Diagnostic independent exact path moment matrices at selected lengths.
# Reuse the transfer module with modulus 3.
import check_ps4_transfer_rank139 as tr
import numpy as np
from itertools import combinations_with_replacement
tr.P=3
for m in [12,13,16,17,20,21,30,31,40,41]:
    A,B=tr.matrices(m)
    C,piv=tr.rref(B)
    pairs=list(combinations_with_replacement(range(m//2),2))
    free=sorted(set(range(len(pairs)))-set(piv))
    N=np.zeros((len(free),len(pairs)),dtype=np.int64)
    N[:,free]=np.eye(len(free),dtype=np.int64)
    N[:,piv]=-C[:,free].T%3
    assert not np.any(B@N.T%3)
    assert not any(np.any(N[:,h]) for h,(i,j) in enumerate(pairs) if i==j)
    # Derive full D from each half-kernel matrix and check lag identities.
    k=m//2;L=m-1
    for vec in N:
        d=np.zeros((m,m),dtype=np.int64)
        for h,(i,j) in enumerate(pairs):d[i,j]=d[j,i]=vec[h]
        d[:k,-k:]=-d[:k,:k][:,::-1]
        d[-k:,:k]=-d[:k,:k][::-1,:]
        d[-k:,-k:]=d[:k,:k][::-1,::-1]
        lag=np.array([0]+[np.trace(d,offset=i) for i in range(1,m)])%3
        W=d[0,::-1]%3
        assert np.array_equal(lag,lag[::-1])
        assert not np.any((np.convolve([-1,1],lag)-np.convolve([1,1],W))%3)
    print('finite diagnostic',m,'nullity',len(free),'PASS',flush=True)
