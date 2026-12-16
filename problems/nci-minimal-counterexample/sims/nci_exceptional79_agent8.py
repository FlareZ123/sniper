#!/usr/bin/env python3
"""Exact centered-moment, cluster and critical-core certificates."""
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement, product
from math import comb, factorial
from pathlib import Path
from subprocess import run, check_output
from tempfile import TemporaryDirectory

P=[Q(2,15),Q(121,810),Q(41,405),Q(121,810),Q(11,81),
   Q(47,324),Q(41,405),Q(47,324),Q(2,81)]
def canon(k):
    return min("".join(sorted(k)),
               "".join(sorted(str(int(z)%3*3+int(z)//3) for z in k)))
def before(N,P,nn=2,pp=4):
    n=nn-len(N); p=pp-len(P)
    a=max(N,default=Q(0)); b=min(P,default=Q(1))
    if n<0 or p<0 or a>=b:
        return Q(0)
    return a**n*(1-a)**p+sum(Q(n*comb(p,j)*(-1)**j,n+j)*(b**(n+j)-a**(n+j))
                                  for j in range(p+1) if n)
def bad(N,P):
    return before(N,P)+before([1-x for x in N],[1-x for x in P])
for f in range(9):
    roles=["zpn"[f%3],"zpn"[f//3]]
    c=[Q(1,3),Q(2,3)]
    assert P[f]==bad([x for x,t in zip(c,roles) if t=="n"],
                     [x for x,t in zip(c,roles) if t=="p"])

with TemporaryDirectory() as d:
    d=Path(d); src=Path(__file__).parent
    for name in ["nci_centered_agent8","nci_k4_order_agent8"]:
        run(["g++","-O3","-std=c++17",str(src/(name+".cpp")),"-o",str(d/name)],check=True)
    lines=check_output([str(d/"nci_centered_agent8")],text=True).splitlines()
    assert check_output([str(d/"nci_k4_order_agent8")],text=True).strip()=="ok=1 tested=531441"

D=int(lines[0].split()[1]); assert D==3**18*factorial(18)
pa={};tr={};N={}
for line in lines[1:]:
    t,k,*v=line.split();q=tuple(None if a=="-" else Q(int(a),D) for a in v)
    if t=="P":pa[k]=q
    elif t=="T":tr[k]=q
    else:
        assert t=="N"
        N[k]=q[0]
assert set(pa)=={canon(k) for k in combinations_with_replacement("012345678",2)}
assert set(tr)=={canon(k) for k in combinations_with_replacement("012345678",3)}

def bound(k):
    p=[P[int(i)] for i in k];S=sum(p)
    pairs=list(combinations(range(len(k)),2))
    triples=list(combinations(range(len(k)),3))
    res=S-sum(p[i]*p[j] for i,j in pairs)+sum(p[i]*p[j]*p[m] for i,j,m in triples)
    for i,j in pairs:
        c=S-p[i]-p[j]-1
        assert c<0
        res+=c*pa[canon(k[i]+k[j])][0]
    for i,j,m in triples:
        t,sp=tr[canon(k[i]+k[j]+k[m])]
        res+=t
        if sp is not None:
            pay=sum((1-S+p[a]+p[b])*(N[canon(k[a]+k[b])]-pa[canon(k[a]+k[b])][0])
                    for a,b in combinations([i,j,m],2))
            assert pay>=0
            res+=max(Q(0),sp-t-pay)
    return res

ans=max((bound("".join(k)),"".join(k))
        for k in combinations_with_replacement("012345678",7))
assert ans==(Q(941207,1062882),"7777777") and ans[0]<1
c=[Q(9,25),Q(23,50),Q(27,50),Q(16,25)]
mx=max(bad([x for x,t in zip(c,r) if t=="n"],
           [x for x,t in zip(c,r) if t=="p"])
       for r in product("zpn",repeat=4) if r.count("n")<=2)
assert mx==Q(729,2500) and 3*mx<1
cases=[]
for v in range(24,32):
    for e in range(3,10):
        if max(e,3*e-(3*v-72)//2)<=31-v:
            cases.append((v,e))
assert cases==[(28,3)]
assert 21+35+2+11+4*3==81
assert min(v+42+17-min(3,(3*v+28)//2-48) for v in range(23,100))==81
assert 25+52+3>78 and 26+52+2>78
print("PASS: centered upper envelope",ans,"four-cluster maximum",mx,
      "K4 assignments",9**6,"critical cases",cases,"restricted lower order 79")
