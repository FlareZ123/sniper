#!/usr/bin/env python3
"""Complete short central-r32 certificate; compile and run independent C++ stages."""
from collections import defaultdict
from itertools import product
from math import comb, prod
from pathlib import Path
import subprocess, tempfile

N=comb(64,32)
K=(11,17,19,37,41,43,47,53,59,61)
A=tuple(7 if i==0 else 2 if i in (3,6,12) else 3 for i in range(21))
assert N==42*21*prod(K)
assert all(comb(64-j,32-j)%7==0 for j in range(13))
assert N%49==0 and N%343!=0

def signed(b):
    n=[0]*42
    for i in range(21):
        n[i+21*(i%2)]=A[i]-b[i]
        n[i+21*((i%2)^1)]=b[i]
    return n

def incidence(n):
    h=len(n);labels=[i for i in range(h) if n[i]]
    P=[[0]*h for _ in range(33)];P[0][0]=1
    for i in labels:
        for _ in range(n[i]):
            for k in range(32,0,-1):
                P[k]=[x+P[k-1][(y-i)%h] for y,x in enumerate(P[k])]
    assert sum(n)==64 and P[32]==[N//h]*h
    cols=[]
    for i in labels:
        Q=[1]+[0]*(h-1)
        for k in range(1,32):Q=[P[k][y]-Q[(y-i)%h] for y in range(h)]
        cols.append([Q[(y-i)%h] for y in range(h)])
    return labels,[list(r) for r in zip(*cols)]

def echelon(D,p,limit=None):
    M=[[x%p for x in row] for row in D]; piv=[]
    if limit is None:limit=len(M[0])
    for j in range(limit):
        k=len(piv);i=next((i for i in range(k,len(M)) if M[i][j]),None)
        if i is None:continue
        M[k],M[i]=M[i],M[k]
        c=pow(M[k][j],-1,p);M[k]=[c*x%p for x in M[k]]
        for i in range(k+1,len(M)):
            c=M[i][j]
            if c:M[i]=[(x-c*y)%p for x,y in zip(M[i],M[k])]
        piv.append(j)
    return M,piv

def lift_ok(n,labels,D,p):
    h=len(n);q=p*p
    rhs=[((N//h)*(y%p)-sum(d*n[i]*(i%p) for d,i in zip(row,labels)))%q
         for y,row in enumerate(D)]
    assert all(v%p==0 for v in rhs)
    M,piv=echelon([r+[v//p] for r,v in zip(D,rhs)],p,len(labels))
    return all(not row[-1] for row in M[len(piv):])

def row_span(D,v,p):
    M,piv=echelon(D,p);v=[x%p for x in v]
    for row,j in zip(M,piv):
        c=v[j];v=[(x-c*y)%p for x,y in zip(v,row)]
    return not any(v)

def switch_check(b):
    n=signed(b);labels,D=incidence(n)
    pairs=[(i,(i+14)%42) for i in range(2,42,6)]
    assert len({i for pair in pairs for i in pair})==14
    assert all(n[i]==3 for pair in pairs for i in pair)
    assert all(3*(i-j)%42==0 for i,j in pairs)
    a0,b0=pairs[0]
    for a,b in pairs[1:]:
        v=[0]*len(labels)
        for i,c in ((a,1),(b,-1),(a0,-1),(b0,1)):v[labels.index(i)]+=c
        assert all(row_span(D,v,p) for p in K)
    assert comb(7,3)==35>21 and 64-14*3>=32-7*3

def row_targets(b):return tuple(sum(b[i] for i in range(21) if i%3==u) for u in range(3))

def matrix(b):return tuple(tuple(b[(7*u+3*z)%21] for z in range(7)) for u in range(3))

def tomography(profiles):
    expanded=set()
    for b in profiles:
        M=matrix(b)
        for a in (1,2,4):
            inv=pow(a,-1,7)
            expanded.add(tuple(tuple(M[u][inv*z%7] for z in range(7)) for u in range(3)))
    groups=defaultdict(list)
    for M in expanded:groups[tuple(sum(M[u][z] for u in range(3)) for z in range(7))].append(M)
    checked=good=0
    for c,Ms in groups.items():
        for bs in product(Ms,repeat=4):
            checked+=1;valid=True
            for u,v in product(range(3),repeat=2):
                L=(u,v,(u+v)%3,(u-v)%3)
                for z in range(7):
                    T=sum(bs[i][L[i]][z] for i in range(4))-c[z]
                    cap=(5,0,0,1,0,1,1)[z] if u==v==0 else 1
                    if T<0 or T%3 or T>3*cap:valid=False;break
                if not valid:break
            good+=valid
    print('elementary tomography:',len(expanded),len(groups),checked,good)
    assert (len(expanded),len(groups),checked,good)==(35,30,315,0)


def main():
    src=Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory() as tmp:
        def compile(name):
            exe=str(Path(tmp)/name)
            subprocess.run(['g++','-O3','-std=c++17',str(src/(name+'.cpp')),'-o',exe],check=True)
            return exe
        for name in ('central32_c7_digits_agent59','c21_digit_moments_agent59'):
            subprocess.run([compile(name)],check=True)
        s=subprocess.run([compile('central32_signed_moments_agent59')],check=True,text=True,capture_output=True)
        print(s.stderr,end='')
        profiles=[tuple(map(int,l.split())) for l in s.stdout.splitlines()]
        assert len(profiles)==len(set(profiles))==161 and all(len(b)==21 for b in profiles)
        good=[]
        for b in profiles:
            n=signed(b);labels,D=incidence(n)
            if lift_ok(n,labels,D,7):good.append(b)
        assert len(good)==23
        print('C49 first incidence: 161 -> 23')
        tomography(good)
        targets=sorted(set(map(row_targets,good)))
        assert len(targets)==18
        x=subprocess.run([compile('central32_c9_digits_agent59')],input=''.join(' '.join(map(str,t))+'\n' for t in targets),text=True,capture_output=True,check=True)
        print(x.stdout,end='')
        allowed=[];seen=[]
        for line in x.stdout.splitlines():
            a=line.split()
            if a[0]=='SIGNED':
                t=tuple(map(int,a[1:4]));seen.append(t)
                if int(a[-1]):allowed.append(t)
        assert seen==targets and allowed==[(11,0,0)]
        last=[b for b in good if row_targets(b) in allowed]
        assert len(last)==2
        for b in last:switch_check(b)
        print('cyclic C9: 23 -> 2 -> 0; PASS exceptional branch in both types')

if __name__=='__main__':main()
