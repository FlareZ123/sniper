#!/usr/bin/env python3
"""Complete finite reduction for the 62-vertex (sum,dif)=(4,5) witness.
Run with Python 3 and a C++17 compiler; uses only the standard library.
"""
from itertools import product
from fractions import Fraction
from math import gcd,lcm
from pathlib import Path
import subprocess,tempfile

E=((0,0,0),(2,0,0),(0,2,0),(0,0,2))
A=(1,1,0)
def reflect(a,v):return tuple(x-y for x,y in zip(a,v))
def host(r):
    seen={A};front={A}
    for _ in range(r):
        front={reflect(a,v)for v in front for a in E}-seen;seen|=front
    V=sorted(seen);edges=sorted({tuple(sorted((v,reflect(a,v))))for v in V for a in E if reflect(a,v)in seen and reflect(a,v)!=v})
    return V,edges

def short_cycle_rank(V,edges,L=6):
    idx={v:i for i,v in enumerate(V)};adj=[[]for v in V]
    for k,(u,v)in enumerate(edges):
        a,b=idx[u],idx[v];adj[a].append((b,k));adj[b].append((a,k))
    piv={};cycles=set()
    def walk(root,path,mask):
        for v,k in adj[path[-1]]:
            if v==root and len(path)>=3:cycles.add(mask^(1<<k))
            elif len(path)<L and v>root and v not in path:walk(root,path+[v],mask^(1<<k))
    for u in range(len(V)):walk(u,[u],0)
    for v in cycles:
        while v:
            p=v.bit_length()-1
            if p not in piv:piv[p]=v;break
            v^=piv[p]
    return len(piv),len(cycles)

def vectors(d,L):
    if not d:yield ();return
    for a in range(-L,L+1):
        for b in vectors(d-1,L-abs(a)):yield (a,)+b

def primitive(a):
    g=gcd(*a)
    if not g:return tuple(a)
    a=tuple(x//g for x in a)
    return a if next(x for x in a if x)>0 else tuple(-x for x in a)

def normal(rows):
    R=[primitive(x)for x in rows if any(x)];p=0
    for j in range(4):
        k=next((k for k in range(p,len(R))if R[k][j]),None)
        if k is None:continue
        R[k],R[p]=R[p],R[k]
        for k in range(len(R)):
            if k!=p and R[k][j]:R[k]=primitive(tuple(R[p][j]*x-R[k][j]*y for x,y in zip(R[k],R[p])))
        p+=1
    return tuple(R[:p])

def quotient(R):
    piv=[next(i for i,x in enumerate(r)if x)for r in R];free=[i for i in range(4)if i not in piv];ans=[]
    for k in free:
        a=[Fraction(int(i==k))for i in range(4)]
        for i,r in zip(piv,R):a[i]=-sum(r[j]*a[j]for j in free)/r[i]
        L=lcm(*(x.denominator for x in a));v=[int(x*L)for x in a];g=gcd(*v);ans.append([x//g for x in v])
    return tuple(zip(*ans))

def signed_set(S):return tuple(sorted(min(v,tuple(-x for x in v))for v in S))

def types():
    Rset=set()
    for u in ((1,1,-1,0),(2,-1,0,0)):
        for w in vectors(4,5):
            if sum(w)%2==0:continue
            R=normal((u,w))
            if len(R)!=2:continue
            S=quotient(R)
            if any(not any(v)for v in S)or len(set(signed_set(S)))!=4:continue
            Rset.add(R)
    rank2={signed_set(quotient(R))for R in Rset};rank3=set();W=list(vectors(4,6))
    for R in Rset:
        S=quotient(R)
        for w in W:
            x,y=(sum(w[i]*S[i][j]for i in range(4))for j in range(2))
            if x==0 and y==0:continue
            a=tuple(abs(y*u-x*v)for u,v in S)
            if not all(a)or len(set(a))!=4:continue
            g=gcd(*a);rank3.add(tuple(sorted(v//g for v in a)))
    return (len(Rset),[tuple((x,y,0)for x,y in S)for S in sorted(rank2)], [tuple((x,0,0)for x in S)for S in sorted(rank3)])

def explicit_upper(V,edges):
    def f(t,k):
        assert t>=0
        k+=t//2
        if not t%2:return abs(4*k+1)
        return 4*k+4 if k>=0 else 0 if k==-1 else -4*k-2
    def phi(v):
        x,y,z=v;s=1 if x>0 else -1;i=(abs(x)-1)//2;n=i+(s<0);Y,Z=s*y,s*z
        mm=Y+Z+2*n;t=n-(mm+1)//2;k=Z//2;j=(abs(mm)-1)//2
        g=2*f(t,k)-1 if mm<0 else 2*f(t,k) if t>=0 else 2*(f(-t-1,-k)-1)
        return g+100*i+10000*j
    h={v:phi(v)for v in V};assert len(set(h.values()))==len(V)
    ds={abs(h[u]-h[v])for u,v in edges};assert ds<={1,2,6,100,10000}
    s={v:v[0]+100*v[1]+10000*v[2]for v in V};assert len(set(s.values()))==len(V)
    assert {s[u]+s[v]for u,v in edges}=={0,2,200,20000}
    assert sum(A in e for e in edges)==4
    return ds

def main():
    V,edges=host(4);assert (len(V),len(edges))==(62,90)
    H=[(1,1,0),(1,-1,0),(-1,1,0),(-1,-1,2),(-1,1,2),(1,-1,2),(1,1,-2)]
    assert set(H)<=set(V)
    assert all(tuple(sorted((H[a],H[b])))in edges for a,b in [(0,1),(1,2),(2,0),(0,3),(3,6),(1,4),(4,6),(2,5),(5,6)])
    rk,ncyc=short_cycle_rank(V,edges);assert rk==len(edges)-len(V)+1==29
    print('source',len(V),'vertices',len(edges),'edges;',ncyc,'short cycles, rank',rk,'; upper palette',sorted(explicit_upper(V,edges)),flush=True)
    nr,S2,S3=types();assert (nr,len(S2),len(S3))==(271,114,1311)
    S=S2+S3;print('relation spaces',nr,'rank-two targets',len(S2),'rank-three palettes',len(S3),flush=True)
    with tempfile.TemporaryDirectory()as d:
        exe=str(Path(d)/'check');src=Path(__file__).with_suffix('.cpp')
        subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',exe],check=True)
        ids=list(range(len(S)));total=0
        for rad in (3,4):
            st=[str(len(ids))]+[' '.join(map(str,[i]+[x for v in S[i]for x in v]))for i in ids]
            proc=subprocess.run([exe,str(rad)],input='\n'.join(st)+'\n',text=True,capture_output=True,check=True)
            out=[line.split()for line in proc.stdout.splitlines()]
            assert len(out)==len(ids)and [int(a[0])for a in out]==ids
            assert all(a[1]in ('YES','NO')for a in out)
            nodes=sum(int(a[2])for a in out);total+=nodes
            ids=[int(a[0])for a in out if a[1]=='YES']
            print('radius',rad,'tested',len(out),'survivors',len(ids),'DFS nodes',nodes,flush=True)
        assert not ids
    print('PASS: all four-distance representations excluded; total DFS nodes',total)
if __name__=='__main__':main()
