// Exact degree-elevated interval coefficients for q=3/8, B=5/8.
// Build: g++ -O3 -std=c++17 -fopenmp renewal-coeff-agent111.cpp -o renewal-coeff
// Run in a scratch directory: ./renewal-coeff
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;
using u128=__uint128_t;
using i128=__int128_t;
using u64=uint64_t;
constexpr uint32_t D=1000000000U;
constexpr int nb=12,N=11,Bnum=5,Bden=8,Q=Bden*nb;
u64 C[64][32];
vector<vector<i128>> powers;
vector<i128> fac;
vector<int> unrank(u64 r,int n){
 vector<int>x(n);int y=nb+n-2;
 for(int i=n;i>=1;--i){while(C[y][i]>r)--y; r-=C[y][i];x[i-1]=y-i+1;--y;}
 assert(r==0);return x;
}
pair<uint32_t,uint32_t> tail(const vector<int>& x,int plus){
 vector<int> v;int sum=0;for(int a:x){int z=Bnum*(a+plus);if(z){v.push_back(z);sum+=z;}}
 int n=v.size();if(sum<=Q)return {0,0};
 vector<int> co(Q+1);co[0]=1;int end=0;
 i128 den=fac[n];for(int z:v){den*=z;for(int k=min(Q,end+z);k>=z;--k)co[k]-=co[k-z];end=min(Q,end+z);}
 i128 fn=0;for(int k=0;k<=end;++k)fn+=i128(co[k])*powers[n][Q-k];
 assert(fn>=0&&fn<=den);i128 num=den-fn;
 // For these fixed inputs, |fn| is bounded by 2^11 * 96^11,
 // and den <= 11! * 60^11. Both are safely below signed 128-bit.
 // den * (D+1) < 2^128, also making the ceil division safe.
 assert(u128(den)<=u128(-1)/(D+1));
 u128 a=u128(num)*D,b=u128(den);u128 lo=a/b,hi=(a+b-1)/b;
 assert(hi<=D);return {uint32_t(lo),uint32_t(hi)};
}
int main(){
 uint16_t endian=1;assert(*reinterpret_cast<unsigned char*>(&endian)==1);
 for(int i=0;i<64;i++){C[i][0]=1;for(int j=1;j<=min(i,31);j++)C[i][j]=(i?C[i-1][j]+C[i-1][j-1]:0);}
 powers.assign(N+1,vector<i128>(Q+1,1));fac.assign(N+1,1);
 for(int n=1;n<=N;n++){fac[n]=fac[n-1]*n;for(int q=0;q<=Q;q++)powers[n][q]=powers[n-1][q]*q;}
 vector<vector<uint32_t>> low(N+1),high(N+1);
 for(int n=2;n<=N;n++){
  u64 count=C[nb+n-1][n];vector<vector<uint32_t>> nl(N+1),nh(N+1);
  for(int k=2;k<=n;k++){nl[k].resize(count);nh[k].resize(count);}
  #pragma omp parallel for schedule(static)
  for(u64 rank=0;rank<count;rank++){
   auto x=unrank(rank,n);
   vector<u64> pref(n+1),suf(n+1);for(int i=0;i<n;i++)pref[i+1]=pref[i]+C[x[i]+i][i+1];
   assert(pref[n]==rank);for(int i=n-1;i>=1;i--)suf[i]=suf[i+1]+C[x[i]+i-1][i];
   for(int k=2;k<n;k++){u64 sl=0,sh=0;for(int i=0;i<n;i++){u64 r=pref[i]+suf[i+1];sl+=low[k][r];sh+=high[k][r];}nl[k][rank]=sl/n;nh[k][rank]=(sh+n-1)/n;}
   auto lo=tail(x,0),hi=tail(x,1);nl[n][rank]=lo.first;nh[n][rank]=hi.second;
  }
  low.swap(nl);high.swap(nh);cerr<<"degree "<<n<<" count "<<count<<"\n";
 }
 ofstream out("coeff-12-11-5-8.bin",ios::binary);u64 count=low[N].size();assert(count==705432);
 out.write((char*)&count,sizeof(count));
 for(int k=2;k<=N;k++){out.write((char*)low[k].data(),count*4);out.write((char*)high[k].data(),count*4);}
 assert(out);cerr<<"wrote coeff-12-11-5-8.bin\n";
}
