#!/usr/bin/env python3
"""Exact order45, r16 exclusion by two-ray projected atom support."""
from itertools import combinations_with_replacement, product
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory
from golden_clique_attach_agent20 import exact_atoms, dot

W0,T0=(-72701277,86254674,28608984,-33073887),382684625
W1,T1=(-28,34,11,-13),152
G=[(5,0,-2,0),(0,3,0,-1),(0,8,0,-3),(0,5,0,-2),(3,0,-1,0),(8,0,-3,0),(0,1,0,0),(1,0,0,0),(1,0,1,0)]

def main():
    y,A=exact_atoms(16)
    def slack(v,c): return dot(W0,v)+T0*c
    def small(v,c): return dot(W1,v)+T1*c
    B,b=29*T0-dot(W0,y),29*T1-dot(W1,y)
    assert (B,b)==(549698125,383)
    D=sorted((slack(v,c),small(v,c),c,v) for c,v in A)
    assert all(s>=0 and z>=0 for s,z,c,v in D)
    D=[(s,z,c,v) for s,z,c,v in D if s<=B and z<=b]
    L=[0]+[min(s for s,z,j,v in D if j==c) for c in (1,2,3)]
    assert L==[0,135257375,150710125,0]
    profiles=[(a,p,(29-a-2*p)//3) for a in range(30) for p in range((29-a)//2+1)
              if (29-a-2*p)%3==0 and a*L[1]+p*L[2]<=B]
    assert profiles==[(0,1,9),(1,2,8),(2,0,9)]
    with TemporaryDirectory() as tmp:
        exe=Path(tmp)/'engine'
        run(['g++','-std=c++17','-O3','-march=native',str(Path(__file__).with_name('golden_clique_attach_45_agent20.cpp')),'-o',str(exe)],check=True)
        for a,p,d in profiles:
            C=[0,a,p,d]
            groups=[[] for _ in range(4)]
            for s,z,c,v in D:
                if C[c] and s+sum(L[j]*(C[j]-(j==c)) for j in (1,2,3))<=B: groups[c].append(v)
            P=set()
            for aa,pp in product(combinations_with_replacement(groups[1],a),combinations_with_replacement(groups[2],p)):
                v=tuple(-y[i]-sum(z[i] for z in aa+pp) for i in range(4))
                s,z=slack(v,3*d),small(v,3*d)
                if 0<=s<=B and 0<=z<=b:P.add((s,z,v))
            P=sorted(P);A3=groups[3]
            print('profile',a,p,d,'atom counts',list(map(len,groups[1:])),'residuals',len(P),flush=True)
            def support(P,A3,g):
                if not P or not A3:return [],[]
                R=min(dot(g,v) for v in A3)
                P=[q for q in P if dot(g,q[2])-d*R>=0]
                if not P:return [],[]
                K=max(dot(g,q[2])-d*R for q in P);b0=max(q[1] for q in P);B0=max(q[0] for q in P)
                columns=[];V=[]
                for v in A3:
                    s,z,h=slack(v,3),small(v,3),dot(g,v)-R
                    if s<=B0 and z<=b0 and h<=K:columns.append((z,h,s));V.append(v)
                if not columns:return [],[]
                data=f'{b0} {K} {d} {len(columns)} {len(P)} {B0}\n'+''.join(f'{z} {h} {s}\n' for z,h,s in columns)+''.join(f'{z} {dot(g,v)-d*R} {s}\n' for s,z,v in P)
                out=run([str(exe),'prune'],input=data,text=True,capture_output=True,check=True).stdout.splitlines()
                rows=[list(map(int,x.split())) for x in out];assert [row[0] for row in rows]==list(range(len(P)))
                result=[(P[j],[V[i] for i in ids]) for j,*ids in rows if ids]
                return result,[V[i] for i in sorted({i for j,*ids in rows for i in ids})]
            for g in G[:6]:
                if not P or not A3:break
                branches,A3=support(P,A3,g);P=[q for q,_ in branches]
                print('support',g,len(P),len(A3),flush=True)
            survivors=[]
            if P:
                for q,V in branches:
                    for g in G*2:
                        if not V:break
                        _,V=support([q],V,g)
                    if V:survivors.append((q,V))
            print('exact branches',len(survivors),flush=True)
            for (s,z,v),V in survivors:
                data=f'{len(V)} {d} {s} {z}\n'+ ' '.join(map(str,v))+'\n'+''.join(' '.join(map(str,(*u,slack(u,3),small(u,3))))+'\n' for u in V)
                ans=run([str(exe),'mitm'],input=data,text=True,capture_output=True,check=True).stdout.strip()
                assert ans.startswith('COUNTS ') and ans.split()[-1]=='0',ans
                print('branch',len(V),v,ans,flush=True)
    print('PASS n45 r16; n44 r15 excluded by padding')
if __name__=='__main__':main()
