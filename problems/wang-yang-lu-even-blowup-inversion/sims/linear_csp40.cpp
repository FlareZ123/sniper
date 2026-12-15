// Exact linear-map CSP on 15 allowed direction sets, rank four.
// Status 20 only after exhaustive enumeration; timeout gives 0.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std; using W=uint64_t;
W perm(W x,int b){
 if(b&1)x=((x&0x5555555555555555ULL)<<1)|((x>>1)&0x5555555555555555ULL);
 if(b&2)x=((x&0x3333333333333333ULL)<<2)|((x>>2)&0x3333333333333333ULL);
 if(b&4)x=((x&0x0f0f0f0f0f0f0f0fULL)<<4)|((x>>4)&0x0f0f0f0f0f0f0f0fULL);
 if(b&8)x=((x&0x00ff00ff00ff00ffULL)<<8)|((x>>8)&0x00ff00ff00ff00ffULL);
 if(b&16)x=((x&0x0000ffff0000ffffULL)<<16)|((x>>16)&0x0000ffff0000ffffULL);
 if(b&32)x=(x<<32)|(x>>32);return x;
}
struct Csp{
 int n,N,K,id;vector<vector<unsigned char>> A;vector<vector<W>> shift;
 array<int,16> b{},witness{};vector<int> av,bv;
 long long pairs=0,inner=0;bool timeout=false;double limit;chrono::steady_clock::time_point start;
 Csp(int id,int n,vector<vector<unsigned char>>a,double lim):n(n),N(1<<n),K(max(1,N>>6)),id(id),A(move(a)),limit(lim){start=chrono::steady_clock::now();}
 bool alive(){if(chrono::duration<double>(chrono::steady_clock::now()-start).count()>limit){timeout=true;return false;}return true;}
 const W* sh(int l,int x){return &shift[l][x*K];}
 bool run(){
  array<int,16> sizes{};for(int l=1;l<16;l++){for(auto x:A[l])sizes[l]+=x;if(!sizes[l])return false;}
  long long score=1LL<<60;array<int,4> best{};
  // Change to any independent domain basis, selecting a small first pair.
  for(int i=1;i<16;i++)for(int j=1;j<16;j++)if(i!=j){
   int k0=i^j;long long p=1LL*sizes[i]*sizes[j]*sizes[k0];if(p>=score)continue;
   for(int k=1;k<16;k++)if(k!=i&&k!=j&&k!=k0)
    for(int m=1;m<16;m++)if(m!=i&&m!=j&&m!=k0&&m!=k&&m!=(i^k)&&m!=(j^k)&&m!=(i^j^k)){
     score=p;best={i,j,k,m};goto done;
    }
   done:;
  }
  for(int l=1;l<16;l++)b[l]=b[l&(l-1)]^best[countr_zero((unsigned)l)];
  auto old=A;for(int l=1;l<16;l++)A[l]=move(old[b[l]]);
  // For every x, bit j of shifted set is A[j xor x].
  shift.resize(16);
  for(int l=1;l<16;l++){
   vector<W> v(K);for(int i=0;i<N;i++)if(A[l][i])v[i>>6]|=1ULL<<(i&63);
   shift[l].resize((size_t)N*K);
   for(int x=0;x<N;x++)for(int j=0;j<K;j++)shift[l][x*K+j]=perm(v[j^(x>>6)],x&63);
  }
  for(int i=0;i<N;i++){if(A[1][i])av.push_back(i);if(A[2][i])bv.push_back(i);}
  vector<W> C(K),D(K),E(K);
  for(int a:av){if(!alive())return false;
   for(int bb:bv)if(A[3][a^bb]){
    pairs++;
    auto calc=[&](int l,vector<W>&v){
     const W *s0=sh(l,0),*s1=sh(l+1,a),*s2=sh(l+2,bb),*s3=sh(l+3,a^bb);
     int ct=0;for(int i=0;i<K;i++){v[i]=s0[i]&s1[i]&s2[i]&s3[i];ct+=popcount(v[i]);}return ct;
    };
    int cN=calc(4,C);if(!cN)continue;
    int dN=calc(8,D);if(!dN)continue;
    int eN=calc(12,E);if(!eN)continue;
    if(cN>dN)swap(C,D);
    for(int i=0;i<K;i++)for(W v=C[i];v;v&=v-1){
     int c=i*64+countr_zero(v);inner++;
     for(int j=0;j<K;j++){
      W hit=D[j]&perm(E[j^(c>>6)],c&63);
      if(hit){
       int d=j*64+countr_zero(hit);if(cN>dN)swap(c,d);
       array<int,4> x={a,bb,c,d};
       for(int l=1;l<16;l++)witness[b[l]]=witness[b[l&(l-1)]]^x[countr_zero((unsigned)l)];
       for(int l=1;l<16;l++)assert(A[l][witness[b[l]]]);
       return true;
      }
     }
    }
   }
  }
  return false;
 }
};
int main(int argc,char**argv){
 double lim=argc>1?atof(argv[1]):10;int id,n;
 while(cin>>id>>n){
  assert(n>=0&&n<=13);int N=1<<n;vector<vector<unsigned char>>a(16,vector<unsigned char>(N));
  for(int l=1;l<16;l++){int k;cin>>k;assert(k>=0&&k<=N);for(int j=0;j<k;j++){int x;cin>>x;assert(x>=0&&x<N);a[l][x]=1;}}
  Csp s(id,n,move(a),lim);bool f=s.run();
  cout<<id<<" "<<(f?10:s.timeout?0:20)<<" dim="<<n<<" pairs="<<s.pairs<<" inner="<<s.inner<<" witness=";
  if(f)for(int l=1;l<16;l<<=1)cout<<s.witness[l]<<",";cout<<"\n"<<flush;
 }
}
