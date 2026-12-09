"""Exact larger-block extension of the sixteen-family Wormald induction.
Run from the block4-certificate directory. See ../../results/larger-small-block-theorem-agent36.md.
"""
from itertools import combinations, permutations
from pathlib import Path
import sys, hashlib

def blocks(n,k):
    E=list(combinations(range(n),2))
    bit=[[0]*n for _ in range(n)]
    for i,(u,v) in enumerate(E):bit[u][v]=bit[v][u]=1<<i
    cuts=[sum(bit[u][v] for u,v in E if ((s>>u)^(s>>v))&1) for s in range(2,1<<n,2)]
    def labeled(i,rem,mask):
        if i==n:
            if not any(rem):yield mask
            return
        available=[j for j in range(i+1,n) if rem[j]>0]
        for S in combinations(available,rem[i]):
            r=rem.copy();r[i]=0;M=mask
            for j in S:r[j]-=1;M|=bit[i][j]
            if i<n-1 and max(r)>n-i-2:continue
            yield from labeled(i+1,r,M)
    relabel=[]
    if k==0:
        relabel=[tuple(bit[p[u]][p[v]] for u,v in E) for p in permutations(range(n))]
    else:
        for a in permutations(range(1,k)):
            for b in permutations(range(k,n)):
                p=(0,)+a+b
                relabel.append(tuple(bit[p[u]][p[v]] for u,v in E))
    seen=set()
    for mask in labeled(0,[2]*k+[3]*(n-k),0):
        if mask in seen:continue
        chosen=tuple(i for i in range(len(E)) if (mask>>i)&1)
        for row in relabel:seen.add(sum(row[j] for j in chosen))
        if any((mask&i).bit_count()<2 for i in cuts):continue
        yield tuple(E[j] for j in chosen)

def path_sizes(n,E,mask,c):
    adj=[[] for _ in range(n)]
    for i,(u,v) in enumerate(E):
        if (mask>>i)&1==c:adj[u].append(v);adj[v].append(u)
    if any(len(x) not in (1,2) for x in adj):return None
    seen=set();sizes=[]
    for i in range(n):
        if i in seen:continue
        C={i};Q=[i]
        while Q:
            for v in adj[Q.pop()]:
                if v not in C:C.add(v);Q.append(v)
        if len(C)>5 or sum(len(adj[v]) for v in C)!=2*(len(C)-1):return None
        seen|=C;sizes.append(len(C))
    return sorted(sizes)

def git_blob(b):
    return hashlib.sha1(("blob "+str(len(b))+"\0").encode()+b).hexdigest()

def make_checker():
    p=Path(__file__).parent/'independent-check-agent36.cpp'
    b=p.read_bytes()
    assert git_blob(b)=='9ce0dc39b711a1df1a4c5ee21a91afd6d98213e4'
    s=b.decode()
    s=s.replace('array<int,14>','array<int,32>').replace('array<bool,14>','array<bool,32>').replace('array<Component,14>','array<Component,32>')
    s=s.replace('assert(n+k<=14&&k<=6)','assert(n+k<=32&&k<=8)').replace('&&(k||f==(n==5?0:1))','')
    s=s.replace('for(int i=0;i<16;++i){bool closed=false;for(auto a:F[i])for(auto b:F[residue[i]==1?1:0])','for(int i=0;i<16;++i)for(int j=0;j<16;++j)if(residue[i]!=residue[j]){bool closed=false;for(auto a:F[i])for(auto b:F[j])')
    s=s.replace('if(failed)return 1;all+=total;','all+=total;').replace('cout<<"ALL "<<all<<" PASS"<<endl;','cout<<"ALL "<<all<<" CHECKED"<<endl;')
    print(s,end='')

def main():
    if sys.argv[1:] == ['checker']:make_checker();return
    n,k=map(int,sys.argv[1:3])
    assert n>=3 and 0<=k<n and (n-k)%2==0
    if k==0:
        B=list(blocks(n,k))
        for j,E in enumerate(B):
            for mask in range(1<<len(E)):
                a=path_sizes(n,E,mask,0);b=path_sizes(n,E,mask,1)
                if a is not None and a==b:break
            else:raise AssertionError((j,E))
            print(j,E,mask,a)
        print("ROOT PASS",len(B));return
    data=(Path(__file__).parent/'profiles.txt').read_bytes()
    assert git_blob(data)=='ff4981be8198b22e07838bd58e66f75df5af87c4'
    rows=[line.split() for line in data.decode().splitlines()]
    print(len(rows))
    for r,*A in rows:
        print(r,len(A))
        for a in A: print(a.replace(',',' '))
    B=list(blocks(n,k)); print('types',n,k,len(B),file=sys.stderr)
    lo=int(sys.argv[3]) if len(sys.argv)>3 else 0; hi=int(sys.argv[4]) if len(sys.argv)>4 else len(B)
    assert 0<=lo<=hi<=len(B)
    print(hi-lo)
    for j in range(lo,hi):
        E=B[j];print(j,n,k-1,len(E),0);print(*(x for e in E for x in e));print(*range(1,k))
if __name__=='__main__':main()
