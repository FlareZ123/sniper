"""Candidate C(18,4) diameter 151: exact chain-count obstruction."""
from itertools import combinations
from math import comb
import json
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix, vstack, hstack, coo_matrix
from collections import defaultdict
from sympy import QQ
from sympy.polys.matrices import DomainMatrix

N,K,D,L=18,91,1000000,150
A_TEXT="02f 02g 035 03f 05f 06e 06f 07c 07d 07e 07f 08b 08c 08d 08e 09b 09c 09d 135 136 13f 15f 16c 16d 16e 16f 17c 17d 17e 18b 18c 19b 26c 26d 26e 26f 27b 27c 28b 28c 29b 2fh 35c 35d 35e 35f 35h 36c 36d 36e 36f 379 37a 37b 37c 38a 38b 39b 3fh 46c 479 47a 47b 47c 4fh 579 57a 57b 57c 5fh 6fh 7eg 7eh 7fh 8dg 8dh 8eg 8eh 9bh 9cg 9ch 9dg 9dh 9eg ace acg ach adg aeg beg ceg"
B_TEXT="03a 049 04a 058 059 068 0dg 0eg 13a 13h 148 149 14a 158 159 168 1ah 1bh 1ch 1dg 1dh 1eg 246 247 248 249 24a 257 258 268 2ah 2bg 2bh 2cf 2cg 2ch 2df 2dg 2dh 2eg 3ah 3bg 3bh 3cf 3cg 3df 49g 49h 4ae 4af 4ag 4ah 4bd 4be 4bf 4bg 4bh 4cf 4cg 4df 58g 58h 59e 59f 59g 59h 5ae 5af 5ag 5bd 5be 68f 68g 68h 69e 69f 69g 6ad 6ae 6bd 6be 79e 79f 7ad 7ae 7bd 8ac 8ad 8ae 8bd bdf"
def decode(text):return {tuple(int(c,18) for c in t) for t in text.split()}
def sep(t):return min(t[1]-t[0],t[2]-t[1],N+t[0]-t[2])>=2
def inter(a,b):return a[0]<b[0]<a[1]<b[1]<a[2]<b[2] or b[0]<a[0]<b[1]<a[1]<b[2]<a[2]
a,b=decode(A_TEXT),decode(B_TEXT)
for T in (a,b):
    assert len(T)==K and all(sep(t) for t in T)
    assert not any(inter(x,y) for x,y in combinations(T,2))
assert not a&b
assert max(sum(v in t for t in a|b) for v in range(N))==31
gauge=list(combinations(range(1,N),5))
idx={t:i for i,t in enumerate(gauge)}
rows,cols,data=[],[],[]
for r,c in enumerate(combinations(range(N),6)):
    for j in range(6):
        face=c[:j]+c[j+1:]
        if face in idx:
            rows.append(r);cols.append(idx[face]);data.append((-1)**j)
mat=csr_matrix((data,(rows,cols)),shape=(comb(N,6),len(gauge)),dtype=np.int64)
def chain(T):
    return np.array([all(not sep(t) or t in T for t in combinations(s,3)) for s in gauge],dtype=np.int64)
q=chain(b)-chain(a)
circuits=list(combinations(range(N),6))
M=vstack([mat,-mat]).tocsr()
# Discover a cochain with small allowed set, then verify exact integer weights.
initial=linprog(-q,A_ub=M,b_ub=np.ones(M.shape[0]),bounds=(-1,1),method="highs-ipm")
assert initial.success
tight=np.flatnonzero(M@initial.x>1-1e-7)
m,nt=M.shape[0],len(tight)
S=coo_matrix((np.ones(nt),(tight,np.arange(nt))),shape=(m,nt)).tocsr()
clip=linprog(np.r_[np.zeros(len(q)),-np.ones(nt)],
             A_ub=hstack([M,S]).tocsr(),b_ub=np.ones(m),
             A_eq=np.r_[q,np.zeros(nt)][None,:],b_eq=[L],
             bounds=[(-1,1)]*len(q)+[(0,0.0001)]*nt,method="highs-ipm")
assert clip.success
tight=np.flatnonzero(M@clip.x[:len(q)]>1-1e-7)
outside=np.ones(m)
outside[tight]=0
sol=linprog(np.r_[np.zeros(len(q)),-1],A_ub=hstack([M,outside[:,None]]).tocsr(),
            b_ub=np.ones(m),A_eq=np.r_[q,0][None,:],b_eq=[L],
            bounds=[(-1,1)]*len(q)+[(0,1)],method="highs-ipm")
assert sol.success
v=np.rint(sol.x[:-1]*(D-3)).astype(np.int64)
z=dict(zip(gauge,map(int,v),strict=True))
def weight(s):return z.get(s,0)
deltas=[sum((-1)**i*weight(s[:i]+s[i+1:]) for i in range(6)) for s in circuits]
assert max(map(abs,deltas))<=D
def potential(T):
    cells=[s for s in combinations(range(N),5) if all(not sep(t) or t in T for t in combinations(s,3))]
    assert len(cells)==comb(N-3,2)
    return sum(map(weight,cells))
P=potential(b)-potential(a)
B=L*D-P
assert 0<=B<D and P==int(q@v)
signed=[(i+1)*(1 if d>0 else -1) for i,d in enumerate(deltas) if abs(d)>=D-B]
assert len(signed)==1571
allowed=signed
# Every hypothetical L-step path has nonnegative integral circuit counts.
# Its net gauge 5-chain and total number of steps impose exact linear equations.
inds=[abs(t)-1 for t in signed]
signs=np.array([1 if t>0 else -1 for t in signed],dtype=np.int64)
C=mat[inds,:].T.toarray()*signs
C=np.vstack([C,np.ones((1,len(signed)),dtype=np.int64)])
rhs=np.r_[q,L].astype(np.int64)
keep=np.any(C!=0,axis=1)
assert np.all(rhs[~keep]==0)
aug=np.c_[C[keep,:],rhs[keep]]
dm=DomainMatrix.from_list_sympy(*aug.shape,aug.tolist()).convert_to(QQ)
rr,piv=dm.rref()
R=rr.to_Matrix()
assert len(piv)==1535 and all(i<len(signed) for i in piv)
free=sorted(set(range(len(signed)))-set(piv))
assert len(free)==36
assert all(x in (-1,0,1) for x in R)
coeff=np.array([[int(R[i,j]) for j in free] for i in range(len(piv))],dtype=np.int64)
rhsr=np.array([int(R[i,-1]) for i in range(len(piv))],dtype=np.int64)
# From x_p=rhs-coeff*f>=0, derive upper bounds on nonnegative f.
# Every count <= L initially by the length equation.
upper=[L]*len(free)
for _ in range(len(free)+1):
    old=upper.copy()
    for row,h in zip(coeff,rhsr):
        for j,c in enumerate(row):
            if c>0:
                u=(int(h)+sum(-int(t)*upper[k] for k,t in enumerate(row) if t<0))//int(c)
                upper[j]=min(upper[j],u)
    if old==upper:break
assert len(upper)==36 and sorted(upper)==[1]*33+[2]*3
arcs=[]
for t in signed:
    s=circuits[abs(t)-1]
    x,y=s[::2],s[1::2]
    arcs.append((x,y) if t>0 else (y,x))
# For each count pattern, build only necessary precedence edges.
def stalled(E):
    I,R=defaultdict(list),defaultdict(list)
    for k,(x,y) in enumerate(E):
        R[x].append(k);I[y].append(k)
    pred=[set() for _ in E]
    def add(i,j):
        if i!=j:pred[j].add(i) # same flip may remove one conflict and insert the other
    for t in set(I)|set(R):
        if len(I[t])==len(R[t])==1:
            if t in a:add(R[t][0],I[t][0])
            else:add(I[t][0],R[t][0])
    for t in a:
        if len(R[t])==1:
            for w in list(I):
                if inter(t,w):
                    for e in I[w]:add(R[t][0],e)
    for t in b:
        if len(I[t])==1:
            for w in list(R):
                if inter(t,w):
                    for e in R[w]:add(e,I[t][0])
    done=set()
    while True:
        ready={j for j,p in enumerate(pred) if p<=done}
        if ready<=done:return len(done)
        done|=ready

def patterns(A,h,upper):
    A=A.astype(np.int64);h=h.astype(np.int64)
    pos=np.maximum(A,0);neg=np.minimum(A,0)
    stack=[(np.zeros(len(upper),dtype=np.int64),np.array(upper,dtype=np.int64))]
    while stack:
        lo,hi=stack.pop()
        while True:
            # Minimum of each linear form over the current integer box.
            mn=pos@lo+neg@hi
            if np.any(mn>h):break
            rem=h-mn
            low=lo.copy();high=hi.copy()
            for j in np.flatnonzero(low<high):
                p=A[:,j]>0;n=A[:,j]<0
                if np.any(p):
                    hi[j]=min(hi[j],low[j]+int(np.min(rem[p]//A[p,j])))
                if np.any(n):
                    lo[j]=max(lo[j],high[j]-int(np.min(rem[n]//(-A[n,j]))))
            if np.any(lo>hi):break
            if np.array_equal(low,lo) and np.array_equal(high,hi):
                if np.all(lo==hi):
                    assert np.all(A@lo<=h)
                    yield lo
                else:
                    j=max(np.flatnonzero(lo<hi),key=lambda j:np.count_nonzero(A[:,j]))
                    for value in range(lo[j],hi[j]+1):
                        l=lo.copy();u=hi.copy();l[j]=u[j]=value;stack.append((l,u))
                break

ineq=np.unique(np.c_[coeff,rhsr],axis=0)
count=0;max_done=0
for f in patterns(ineq[:,:-1],ineq[:,-1],upper):
    p=rhsr-coeff@f
    assert np.all(p>=0)
    x=np.zeros(len(signed),dtype=np.int64);x[free]=f;x[list(piv)]=p
    assert np.all(C@x==rhs) and x.sum()==L
    E=[e for e,n in zip(arcs,x) for _ in range(int(n))]
    done=stalled(E)
    assert done<L
    max_done=max(max_done,done);count+=1
assert count==128 and max_done==69
assert 2*K-(6*K+N-1)//N==151
print(json.dumps({"diameter":151,"potential_difference":P,"denominator":D,"slack_budget":B,
                  "allowed":len(allowed),"rank":len(piv),"patterns":count,"max_acyclic_prefix":max_done,
                  "coefficients":list(map(int,v))}))
