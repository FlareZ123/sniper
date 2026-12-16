// Exact GF(2) parity-histogram sieve for the entire 32D mean-zero MAK lattice.
// g++ -O3 -march=native -fopenmp -std=c++17 parity_sieve67.cpp -o parity_sieve67
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <numeric>
#include <string>
#include <vector>
#include <omp.h>
using namespace std;
using u32=uint32_t;using u64=uint64_t;
constexpr int D=34,K=32;
const int piv[D]={0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30};
int typ(int a,int b,int c){int r=(a>b)+(a>c),s=(b>a)+(b>c);return 2*r+s-(s>r);}
int mak(const vector<int>&w){int n=w.size(),m=0;for(int i=0;i<n-1;i++)if(w[i]>w[i+1]){m++;for(int j=0;j<i;j++)m+=(w[j]<w[i+1]);for(int j=i+2;j<n;j++)m+=(w[j]<w[i]);}return m;}
array<int,D> features(const vector<int>&w){int n=w.size();array<int,50> f{};auto add=[&](int o,int i,int j,int k){f[o+typ(w[i],w[j],w[k])]++;};add(0,0,1,2);add(6,n-3,n-2,n-1);for(int i=1;i<n-3;i++)add(12,i,i+1,i+2);for(int i=1;i<n-1;i++)add(18,0,i,n-1);for(int i=2;i<n;i++){add(24,0,1,i);add(30,0,i-1,i);}for(int i=0;i<n-2;i++){add(36,i,n-2,n-1);add(42,i,i+1,n-1);}f[48+(w[0]>w[n-1])]=1;array<int,D> a{};for(int i=0;i<D;i++)a[i]=f[piv[i]];return a;}
array<u32,D> rowmap{}; array<array<int,32>,D> rowint{};
array<long long,D> sums(int n){vector<int>w(n);iota(w.begin(),w.end(),0);array<long long,D>S{};do{auto a=features(w);for(int i=0;i<D;i++)S[i]+=a[i];}while(next_permutation(w.begin(),w.end()));return S;}
void setup(){auto A=sums(4),B=sums(5);long long det=A[0]*B[8]-A[8]*B[0];assert(det);int j=0;for(int i=0;i<D;i++)if(i!=0&&i!=8){long long u=-A[i]*B[8]+A[8]*B[i],v=-A[0]*B[i]+A[i]*B[0];assert(u%det==0&&v%det==0);u/=det;v/=det;rowmap[0]|=u32(u&1)<<j;rowmap[8]|=u32(v&1)<<j;rowmap[i]=u32(1)<<j;rowint[0][j]=u;rowint[8][j]=v;rowint[i][j++]=1;}assert(j==32);}
u32 evalrow(const vector<int>&w){auto f=features(w);u32 a=0;for(int i=0;i<D;i++)if(f[i]&1)a^=rowmap[i];return a;}
// Exact raw moment polynomial coefficients in the sorted four-factor base-33 index.
constexpr int W=33*33*33*33;
constexpr int fac[5]={1,1,2,6,24};
void rec(vector<long long>&v,const vector<pair<int,int>>&a,int depth,int k,int start,int idx,long long prod,int last,int mult,int denom){if(depth==k){if(idx)v[idx]+=prod*fac[k]/(denom*fac[mult]);return;}for(int i=start;i<(int)a.size();i++){auto [j,t]=a[i];rec(v,a,depth+1,k,i,idx*33+j,prod*t,j,j==last?mult+1:1,j==last?denom:denom*fac[mult]);}}
int main(int argc,char**argv){setup();int last=argc>1?stoi(argv[1]):8;assert(last>=4&&last<=8);ofstream out("moment_polys67.bin",ios::binary);assert(out);for(int n=4;n<=last;n++){vector<int>w(n);iota(w.begin(),w.end(),0);vector<vector<long long>>v(3,vector<long long>(W));long long cnt=0;double st=omp_get_wtime();do{auto f=features(w);array<int,32> x{};for(int i=0;i<34;i++)if(f[i])for(int j=0;j<32;j++)x[j]+=f[i]*rowint[i][j];vector<pair<int,int>>a={{0,mak(w)}};for(int i=0;i<32;i++)if(x[i])a.emplace_back(i+1,x[i]);for(int k=2;k<=4;k++)rec(v[k-2],a,0,k,0,0,1,-1,0,1);++cnt;}while(next_permutation(w.begin(),w.end()));for(int k=2;k<=4;k++){long long g=0;int nz=0;for(auto a:v[k-2]){g=gcd(g,a);nz+=a!=0;}assert(g>0);int hdr[4]={n,k,nz,0};out.write((char*)hdr,sizeof(hdr));for(int i=1;i<W;i++)if(v[k-2][i]){out.write((char*)&i,sizeof(i));long long z=v[k-2][i]/g;out.write((char*)&z,sizeof(z));}cerr<<"n="<<n<<" k="<<k<<" gcd="<<g<<" nz="<<nz<<"\n";}cerr<<"n="<<n<<" words="<<cnt<<" sec="<<omp_get_wtime()-st<<"\n";}assert(out);}
