#!/usr/bin/env python3
"""Sharp 54-vertex minimum for at-most-two-vertex clique attachments."""
from golden_clique_attach_agent20 import X,add,dot,relaxed
from golden_clique_attach_42_agent20 import reach
from pathlib import Path
from tempfile import TemporaryDirectory
from subprocess import run
from math import comb

RAYS={10:((112,-379,0,189),379,16328),11:((8,-167,0,85),167,6819),
12:((704,-108,-290,62),771,28472),13:((2896,624,-1164,-286),3855,142360),
14:((1642,1254,-630,-534),3855,142360),15:((1456,6754,-484,-2666),19275,711800),
16:((-3802,5258,1496,-1980),19275,711800)}
L2={4:(-375000,-2843750,0),5:(0,0,0),6:(-108108,-27027,0),
7:(-360341,-867804,0),8:(-176030,-2294632,0),9:(-1540323,-3314516,2330645)}
SUPPORT={12:(2,(0,1,0,0,0),(-14362,-23634,5500,9884)),
13:(30,(14,18,15,15,26),(32704,-104514,-13656,41156)),
14:(150,(124,26,34,71,130),(98812,-66108,-38406,24750)),
15:(1,(0,0,0,0,0),(596524,-102464,-228076,36046))}

def atoms(r):
    Y=[(1,0,0,0)]
    for i in range(r):Y.append(add(Y[-1],X(Y[-1])))
    U=list(map(X,Y)); V=list(map(X,U));out={(1,U[a]) for a in range(r)}
    for a in range(r):
        for b in range(a,r):
            for c in range(max(0,a+b-r),min(a,r-2)+1):
                out.add((2,add(add(U[a],U[b]),V[c])))
    return Y[r],out

def exclusion(r,exe):
    w,T,Y0=RAYS[r];Y,A=atoms(r);assert dot(w,Y)==Y0
    m=53-r;B=m*T-Y0;data=[];tight=[]
    for c,v in sorted(A):
        s=dot(w,v)+T*c;assert s>=0
        if s==0:tight.append(v+(c,))
        if 0<s<=B:data.append((s,v+(c,)))
    if B<0:print(r,'negative budget',B);return
    bits=1;mask=(1<<(B+1))-1
    for s in sorted({s for s,v in data}):bits=reach(bits,s,B,mask)
    if not (bits>>B)&1:print(r,'unreachable budget',B);return
    M,chi,g=SUPPORT[r];target=tuple(-i for i in Y)+(m,)
    assert all(dot(chi,v)%M==0 and dot(g,v[:4])>=0 for v in tight)
    t=dot(chi,target)%M;gt=dot(g,target[:4]);D={}
    for s,v in data:
        q=dot(chi,v)%M;cost=dot(g,v[:4]);D[s,q]=min(D.get((s,q),cost),cost)
    inp=f'{B} {M} {len(D)} {t}\n'+''.join(f'{s} {q} {cost}\n' for (s,q),cost in sorted(D.items()))
    ans=run([str(exe)],input=inp,text=True,capture_output=True,check=True).stdout.strip()
    assert ans=='unreachable' or int(ans)>gt,(r,ans,gt)
    print(r,'budget',B,'modulus',M,'columns',len(D),'target',gt,'minimum',ans)

def witness():
    r=13;profiles=[(1,2,3,0),(8,3,3,0),(4,3,3,1),(1,3,9,1),
                   (1,4,8,0),(1,6,9,5),(4,8,8,7)]
    n=r+1+2*sum(k for k,a,b,c in profiles);assert n==54
    P=[comb(r,j) for j in range(r+1)]
    def contribution(k,d,a):
        for j in range(a+1):P[j+d]+=k*comb(a,j)
    contribution(1,1,2)
    for k,a,b,c in profiles:
        assert 0<=c<=min(a,b,r-2) and a+b-c<=r and max(a,b)<r
        contribution(k,1,a);contribution(k,1,b);contribution(k,2,c)
    q=P[:]
    for j in range(len(q)-1,3,-1):
        v=q[j];q[j]=0;q[j-2]-=3*v;q[j-4]-=v
    assert not any(q) and P[0]==1 and P[1]==n
    print('WITNESS',n,'clique coefficients',P)

def main():
    for r,L in L2.items():relaxed(r,2,53-r,(10**6,)+L)
    relaxed(53,2,36,(10**6,-320455,-2293130,705746))
    with TemporaryDirectory() as d:
        exe=Path(d)/'dp'
        run(['g++','-std=c++17','-O3',str(Path(__file__).with_name('golden_clique_attach_pair_dp_agent20.cpp')),'-o',str(exe)],check=True)
        for r in RAYS:exclusion(r,exe)
    witness();print('PASS sharp 54')
if __name__=='__main__':main()
