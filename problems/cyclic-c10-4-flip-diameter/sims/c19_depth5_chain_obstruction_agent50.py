"""Candidate C(19,4) lower 175: exact sparse chain-count obstruction.
SciPy 1.17.0 HiGHS-IPM discovers cochain; all proof assertions exact.
Run with Python 3.10+, NumPy, SciPy, SymPy, without -O.
"""
from itertools import combinations, product
from collections import defaultdict
from math import comb
from pathlib import Path
from runpy import run_path
import json, time
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix, vstack, hstack, coo_matrix
from sympy import QQ
from sympy.polys.matrices import DomainMatrix

N,K,L,D=19,105,171,1000000
# Data and elementary face predicates from the contraction witness.
ns=run_path(str(Path(__file__).parents[1] / "im-results" / "c19-contraction-agent6.py"))
decode,sep0,inter=ns["decode"],ns["sep"],ns["inter"]
data=run_path(str(Path(__file__).with_name("verify_c19_fanbalanced_agent50.py")))
a,b=set(data["left"]),set(data["right"])
remove={(2,10,15),(3,8,14),(3,9,16),(4,6,17),(7,9,11)}
add={(1,9,14),(2,8,15),(3,5,16),(4,9,15),(6,8,10)}
b=(b-remove)|add
def sep(t):return sep0(t,N)
for T in a,b:
    assert len(T)==K and all(sep(t) for t in T)
    assert not any(inter(x,y) for x,y in combinations(T,2))
assert not a&b
assert max(sum(v in t for t in a|b) for v in range(N))==34
gauge=list(combinations(range(1,N),5))
idx={t:i for i,t in enumerate(gauge)}
circuits=list(combinations(range(N),6))
rr,cc,dd=[],[],[]
for i,c in enumerate(circuits):
    for j in range(6):
        f=c[:j]+c[j+1:]
        if f in idx:
            rr.append(i);cc.append(idx[f]);dd.append((-1)**j)
M0=csr_matrix((dd,(rr,cc)),shape=(len(circuits),len(gauge)),dtype=np.int64)
M=vstack([M0,-M0]).tocsr()
def chain(T):
    return np.array([all(not sep(t) or t in T for t in combinations(s,3)) for s in gauge],dtype=np.int64)
q=chain(b)-chain(a)
# Floating LP is discovery only. Rounded cochain must pass exact tests below.
initial=linprog(-q,A_ub=M,b_ub=np.ones(M.shape[0]),bounds=(-1,1),method="highs-ipm")
assert initial.success
vi=np.rint(initial.x*(D-3)).astype(np.int64)
assert max(abs(M0@vi))<=D
tight=np.flatnonzero(M@vi>D-100)
nt,m=len(tight),M.shape[0]

S=coo_matrix((np.ones(nt),(tight,np.arange(nt))),shape=(m,nt)).tocsr()
clip=linprog(np.r_[np.zeros(len(q)),-np.ones(nt)],
             A_ub=hstack([M,S]).tocsr(),b_ub=np.ones(m),
             A_eq=np.r_[q,np.zeros(nt)][None,:],b_eq=[L],
             bounds=[(-1,1)]*len(q)+[(0,.0001)]*nt,method="highs-ipm")
assert clip.success
tight=np.flatnonzero(M@clip.x[:len(q)]>1-1e-7)

outside=np.ones(m);outside[tight]=0
sol=linprog(np.r_[np.zeros(len(q)),-1],A_ub=hstack([M,outside[:,None]]).tocsr(),
            b_ub=np.ones(m),A_eq=np.r_[q,0][None,:],b_eq=[L],
            bounds=[(-1,1)]*len(q)+[(0,1)],method="highs-ipm")
assert sol.success
v=np.rint(sol.x[:-1]*(D-3)).astype(np.int64)
delta=M0@v
assert max(abs(delta))<=D
P=int(q@v);B=L*D-P
assert 0<=B<D
assert 0<=B<D
signed=[(i+1)*(1 if d>0 else -1) for i,d in enumerate(delta) if abs(d)>=D-B]

inds=[abs(t)-1 for t in signed]
signs=np.array([1 if t>0 else -1 for t in signed],dtype=np.int64)
C=M0[inds,:].T.multiply(signs).tocsr()
C=vstack([C,csr_matrix(np.ones((1,len(signed)),dtype=np.int64))]).tocsr()
rhs=np.r_[q,L].astype(np.int64)
keep=np.diff(C.indptr)>0
assert np.all(rhs[~keep]==0)
C=C[keep,:];rhs=rhs[keep]
aug=hstack([C,rhs[:,None]]).tocoo()
# Sparse exact rational RREF: do not create a dense millions-entry matrix.
rows=defaultdict(dict)
for i,j,w in zip(aug.row,aug.col,aug.data):
    if w:rows[int(i)][int(j)]=QQ(int(w))
dm=DomainMatrix(dict(rows),aug.shape,QQ)

rr,piv=dm.rref()
assert all(i<len(signed) for i in piv)
free=sorted(set(range(len(signed)))-set(piv));R=rr.to_dok()
assert all(x in (-1,1) for x in R.values())
coeff=np.zeros((len(piv),len(free)),dtype=np.int64)
rhsr=np.zeros(len(piv),dtype=np.int64)
fd={w:i for i,w in enumerate(free)}
for (i,j),x in R.items():
    if j in fd:coeff[i,fd[j]]=int(x)
    elif j==len(signed):rhsr[i]=int(x)
upper=np.full(len(free),L,dtype=np.int64)
for _ in range(len(free)+1):
    old=upper.copy()
    for row,h in zip(coeff,rhsr):
        neg=np.minimum(row,0);bound=int(h-neg@upper)
        for j in np.flatnonzero(row>0):
            upper[j]=min(upper[j],bound//row[j])
    if np.array_equal(old,upper):break
assert np.all(upper==1)
arcs=[]
for t in signed:
    s=circuits[abs(t)-1];x,y=s[::2],s[1::2]
    arcs.append((x,y) if t>0 else (y,x))
def stalled(E):
    I,R=defaultdict(list),defaultdict(list)
    for k,(x,y) in enumerate(E):
        R[x].append(k);I[y].append(k)
    pred=[set() for _ in E]
    def add(i,j):
        if i!=j:pred[j].add(i)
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
count=0;max_done=0
for f in product(*(range(int(u)+1) for u in upper)):
    f=np.array(f,dtype=np.int64);p=rhsr-coeff@f
    if np.any(p<0):continue
    x=np.zeros(len(signed),dtype=np.int64);x[free]=f;x[list(piv)]=p
    assert np.all(C@x==rhs) and x.sum()==L
    E=[e for e,n in zip(arcs,x) for _ in range(int(n))]
    done=stalled(E);assert done<L
    count+=1;max_done=max(max_done,done)


print(json.dumps({"candidate":"depth-five C19 pair","target_path_length":L,"P":P,"D":D,"deficit":B,
                  "allowed_oriented_circuits":len(signed),"rank":len(piv),"free_variables":len(free),
                  "patterns":count,"max_acyclic_prefix":max_done,
                  "certifies_no_path_of_target_length":bool(count>0 and max_done<L)}))
