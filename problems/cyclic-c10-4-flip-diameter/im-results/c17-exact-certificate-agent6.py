"""C(17,4) diameter 128: rounded cochain, exact count equations, precedence cycles."""
from itertools import combinations
from math import comb
import json
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix, vstack, hstack
from collections import defaultdict
from sympy import QQ
from sympy.polys.matrices import DomainMatrix

N,K,D,L=17,78,1000000,127
A_TEXT="02b 02c 03a 03b 03c 049 04a 04b 058 059 05a 068 069 06a 139 13a 13b 148 149 14a 158 159 168 1cg 1dg 1eg 246 248 249 258 268 2cg 2dg 2eg 368 3bg 3cg 3dg 3eg 468 4af 4ag 4bf 4bg 4ce 4cf 4cg 4df 4dg 4eg 5af 5ag 5bf 5ce 5cf 68g 69g 6af 6ag 6bf 6ce 6cf 79b 79c 79d 79e 79f 79g 7ac 7ae 7af 7ag 7bf 7ce 7cf 9ce ace acf"
B_TEXT="025 026 035 07f 08e 08f 09e 09f 0ad 0ae 0af 0bd 0be 0bf 135 16e 16f 16g 17e 17f 17g 18d 18e 18f 19d 19e 1ac 1ad 1ae 1bd 25f 25g 26d 26e 26f 26g 27d 27e 28d 28e 29b 29c 29d 2ac 2ad 357 35d 35e 35f 35g 36d 36e 36f 37d 38b 38c 38d 39b 39c 39d 47b 47c 47d 48b 48c 48d 49b 57b 57c 57d 58a 58b 59b 68a 68b bdf bdg beg"
def decode(text):return {tuple(int(c,17) for c in t) for t in text.split()}
def sep(t):return min(t[1]-t[0],t[2]-t[1],N+t[0]-t[2])>=2
def inter(a,b):return a[0]<b[0]<a[1]<b[1]<a[2]<b[2] or b[0]<a[0]<b[1]<a[1]<b[2]<a[2]
a,b=decode(A_TEXT),decode(B_TEXT)
for T in (a,b):
    assert len(T)==K and all(sep(t) for t in T)
    assert not any(inter(x,y) for x,y in combinations(T,2))
assert not a&b
assert max(sum(v in t for t in a|b) for v in range(N))==28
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
# Signed one-based circuit indices, positive for the even-to-odd direction.
signed=list(map(int, """-13 -18 -33 64 72 -149 234 348 -368 -370 -403 410 -432 -450 -486 493 494 501 530 536 564 566 571 592 598 617 625 631 -643 -648 -650 679 815 882 953 1038 1042 1060 1061 1071 1088 -1145 1171 1181 -1227 -1229 1248 -1283 1298 -1335 -1353 -1358 -1360 1441 1476 1635 1906 2394 2406 2411 2556 2596 2597 2604 2616 2668 2752 2753 2760 2771 2772 2793 2820 -2851 -2872 2876 2903 -2933 -2935 -2974 -3024 -3051 -3054 -3056 -3069 -3074 -3076 3191 -3216 3613 3614 3620 3641 -3666 3781 3907 3908 -3913 3914 -3934 3935 -3940 -3959 -3960 -3970 -4000 -4011 -4050 -4061 -4091 -4117 -4125 -4135 -4137 -4175 -4185 -4187 -4215 -4217 -4265 -4320 -4371 -4374 -4399 4408 -4436 4456 -4490 4496 4504 4532 4534 4540 4572 4574 4593 4599 4601 4620 4625 -4647 -4652 -4654 4676 4792 4886 5042 5045 5063 5091 -5147 -5149 5175 5251 -5284 5301 -5335 -5357 -5362 -5364 5389 5391 5507 5534 5761 -5788 -5790 -5816 -5900 -5974 -6024 -6050 6167 -6926 -6935 -6981 -6983 -7037 -7163 -7265 -7320 7373 7376 7393 7438 7509 7603 7625 -7636 -7746 7759 7761 7762 7779 -7787 7807 -7861 -7864 7891 -7899 7968 -8017 -8022 -8032 -8074 -8079 -8081 8098 -8691 -8927 -8934 -8980 -9036 -9162 -9318 -9374 -9377 -9379 9405 9421 9423 9440 9441 9445 9456 9469 9483 -9507 -9518 -9521 -9523 -9526 -9528 -9529 -9532 9541 9543 9589 9672 9673 9677 -9779 -9843 -9856 -9859 -9861 -9863 -9864 -9865 -9866 -9867 -9868 9871 9873 9890 9891 9895 9905 9906 9912 9919 9933 -9957 -9968 -9971 -9973 -9976 -9979 -9982 10073 10199 10200 -10204 10206 -10213 10224 10227 -10231 -10251 -10262 -10265 -10273 -10276 -10409 -10415 -10420 -10424 -10427 -10465 -10471 -10477 -10490 -10502 -10513 -10550 -10615 -10640 -10643 10655 10656 10657 10658 10659 10663 10683 -10795 -10845 10965 -10976 -10979 -11005 -11237 11447 11449 11451 11452 -11467 -11517 -11537 11637 -11648 -11651 -11915 -11924 -11935 -11955 -11958 -11974 -11985 12015 -12026 -12029 12182 12186 12189 12238 12244 -12257 -12275 -12349 -12376""".split()))
assert len(signed)==341 and len(set(map(abs,signed)))==341
M=vstack([mat,-mat]).tocsr()
nt=np.ones(M.shape[0],dtype=np.int64)
for t in signed:
    nt[abs(t)-1+(len(circuits) if t<0 else 0)]=0
# Floating optimizer discovers weights only. Proof checks start after rounding.
sol=linprog(np.r_[np.zeros(len(q)),-1],A_ub=hstack([M,nt[:,None]]).tocsr(),
            b_ub=np.ones(M.shape[0]),A_eq=np.r_[q,0][None,:],b_eq=[L],
            bounds=[(-1,1)]*len(q)+[(0,1)],method="highs-ipm")
assert sol.success,sol.message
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
allowed=[(i+1)*(1 if d>0 else -1) for i,d in enumerate(deltas) if abs(d)>=D-B]
assert allowed==signed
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
assert len(piv)==325 and all(i<len(signed) for i in piv)
free=sorted(set(range(len(signed)))-set(piv))
assert len(free)==16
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
assert upper==[1]*16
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

count=0
max_done=0
# All 2^16 free assignments; only discard negative pivot counts.
# Integer matrix products here are bounded by 16, so int64 is exact.
for off in range(0,1<<16,1024):
    F=((np.arange(off,off+1024)[:,None]>>np.arange(16))&1).astype(np.int64)
    V=rhsr[None,:]-F@coeff.T
    keep=np.all(V>=0,axis=1)
    for f,p in zip(F[keep],V[keep]):
        x=np.zeros(len(signed),dtype=np.int64)
        x[free]=f
        x[list(piv)]=p
        assert np.all(C@x==rhs) and x.sum()==L
        E=[e for e,n in zip(arcs,x) for _ in range(int(n))]
        done=stalled(E)
        assert done<L
        max_done=max(max_done,done)
        count+=1
assert count==44 and max_done==55
assert 2*K-(6*K+N-1)//N==128
print(json.dumps({"diameter":128,"potential_difference":P,"denominator":D,"slack_budget":B,
                  "allowed":len(allowed),"rank":len(piv),"patterns":count,"max_acyclic_prefix":max_done,
                  "coefficients":list(map(int,v))}))
