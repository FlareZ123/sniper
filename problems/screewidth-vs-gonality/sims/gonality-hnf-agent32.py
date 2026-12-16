#!/usr/bin/env python3
"""Independent exact chip-firing class census; requires SymPy and C++17.
Reduced Laplacian lattice -> checked column HNF -> exact mixed radix keys.
Runs ordinary boundary cases and a new nonuniform subdivision.
"""
from pathlib import Path
from tempfile import TemporaryDirectory
from subprocess import run
from math import comb
from sympy import zeros
from sympy.matrices.normalforms import hermite_normal_form

CPP=r'''
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
using I=int64_t; using U=uint64_t;
int n,d; vector<I> a,diagv; vector<vector<pair<int,I>>> above;
unordered_map<U,U> support; U visited=0;
void insert(U mask){
    vector<I> x=a;
    for(int j=n-2;j>=0;--j){
        I q=x[j]/diagv[j],r=x[j]%diagv[j];
        if(r<0){--q;r+=diagv[j];}
        x[j]=r;
        if(q) for(auto [i,c]:above[j]){
            __int128 z=(__int128)x[i]-(__int128)q*c;
            assert(z>=INT64_MIN && z<=INT64_MAX);
            x[i]=(I)z;
        }
    }
    U key=0;
    for(int j=n-2;j>=0;--j){
        assert(x[j]>=0 && x[j]<diagv[j]);
        assert(key<=(UINT64_MAX-(U)x[j])/(U)diagv[j]);
        key=key*(U)diagv[j]+(U)x[j];
    }
    support[key]|=mask; ++visited;
}
void rec(int i,int left,U mask){
    if(i==n-1){insert(mask|(left?1ULL<<i:0));return;}
    for(int c=0;c<=left;++c){a[i]=c;rec(i+1,left-c,mask|(c?1ULL<<i:0));}
}
int main(){
    cin>>n>>d; assert(n>=2 && n<64); a.resize(n-1);diagv.resize(n-1);above.resize(n-1);
    for(int i=0;i<n-1;++i)for(int j=0;j<n-1;++j){I h;cin>>h;if(i==j){assert(h>0);diagv[i]=h;}else if(i<j&&h)above[j].emplace_back(i,h);else if(i>j)assert(h==0);}
    rec(0,d,0);U winners=0;for(auto [key,mask]:support)if(mask==((1ULL<<n)-1))++winners;
    cout<<visited<<" "<<support.size()<<" "<<winners<<"\n";
}
'''

def graph(k,b,M,center_lengths,donor_length):
    n=k*(b+1)+b;edges=[]
    def path(u,v,L):
        nonlocal n
        for _ in range(L-1):
            edges.append((u,n));u=n;n+=1
        edges.append((u,v))
    for i in range(k):
        for h in range(i):path(i,h,donor_length)
        for j in range(b):
            y=k+i*b+j;z=k+k*b+j
            edges.extend([(i,y)]*M)
            path(y,z,center_lengths[j])
    A=zeros(n)
    for u,v in edges:
        A[u,u]+=1;A[v,v]+=1;A[u,v]-=1;A[v,u]-=1
    return A[:-1,:-1],n

def main():
    cases=[(3,1,6,(1,),1,4),(3,2,7,(1,1),1,5),
           (4,1,7,(1,),1,5),(4,2,8,(1,1),1,6),
           (4,2,9,(1,2),2,7)]
    with TemporaryDirectory() as td:
        p=Path(td);(p/'audit.cpp').write_text(CPP)
        run(['g++','-O3','-std=c++17',str(p/'audit.cpp'),'-o',str(p/'audit')],check=True)
        for k,b,M,ls,ld,g in cases:
            A,n=graph(k,b,M,ls,ld); H=hermite_normal_form(A)
            assert H.det()==A.det()>0 and H.det()<2**64
            assert all(x.q==1 for x in H.inv()*A)
            mat='\n'.join(' '.join(str(x) for x in H.row(i)) for i in range(n-1))
            for d in (g-1,g):
                out=run([str(p/'audit')],input=f'{n} {d}\n{mat}\n',text=True,capture_output=True,check=True)
                total,classes,winners=map(int,out.stdout.split())
                assert total==comb(n+d-1,d) and (winners>0)==(d==g)
                print(f'k={k} b={b} M={M} center={ls} donor={ld} n={n} d={d}: {total} divisors, {classes} classes, {winners} winning',flush=True)
    print('PASS: all 10 exact degree tests',flush=True)
if __name__=='__main__':main()
