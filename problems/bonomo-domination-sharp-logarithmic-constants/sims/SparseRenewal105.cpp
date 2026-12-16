// Exact degree-elevated renewal kernels and early-coverage credit kernels.
// Usage: ./renewal-early105 [nb N Bnum Bden] (default 16 9 13 20).
// Build g++ -O3 -std=c++17 -fopenmp ...
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using u128=__uint128_t;
using i128=__int128_t;
using u64=uint64_t;
constexpr uint32_t D=1000000000U;
int nb=16,N=9,Bnum=13,Bden=20,Q,B,Qq;
u64 C[64][32];
vector<vector<i128>> powers;
vector<i128> fac;
vector<int> cuts;
const int EMAX=5;
// Exact scaled division without overflow, even if D*num would overflow.
uint32_t scaled(u128 num,u128 den,bool upper){
 assert(den>0&&num<=den);
 if(num==den)return D;
 // den*10 must fit for decimal long division.
 assert(den<=u128(-1)/10);
 u128 rem=num;uint32_t z=0;
 for(int i=0;i<9;i++){rem*=10;z=z*10+uint32_t(rem/den);rem%=den;}
 if(upper&&rem)z++;
 assert(z<=D);return z;
}
vector<int> unrank(u64 r,int n){
 vector<int>x(n);int y=nb+n-2;
 for(int i=n;i>=1;--i){while(C[y][i]>r)--y; r-=C[y][i];x[i-1]=y-i+1;--y;}
 assert(r==0);return x;
}
uint32_t tail(const vector<int>& x,int plus){
 vector<int> v;int sum=0;for(int a:x){int z=Bnum*(a+plus);if(z){v.push_back(z);sum+=z;}}
 int n=v.size();if(sum<=Q)return 0;
 vector<int> co(Q+1);co[0]=1;int end=0;
 i128 den=fac[n];for(int z:v){assert(den<((i128(1)<<126)-1)/z);den*=z;for(int k=min(Q,end+z);k>=z;--k)co[k]-=co[k-z];end=min(Q,end+z);}
 i128 fn=0;for(int k=0;k<=end;++k)fn+=i128(co[k])*powers[n][Q-k];
 assert(fn>=0&&fn<=den);return scaled(u128(den-fn),u128(den),plus!=0);
}
// Retain each jump beta with probability min(beta/a,1). Rate <= c/a.
// Kernel lower bound at a bin multiset: sum lower endpoints, product of
// max(upper endpoint,a); integrate p^{n-1} from max(0,1-sum lower) to q.
uint32_t early(const vector<int>&x,int a){
 int n=x.size(),sum=0; i128 den=i128(n)*fac[n];
 for(int k:x){sum+=Bnum*k;den*=max(Bnum*(k+1),a);}
 int l=max(0,Q-sum);if(l>=Qq)return 0;
 i128 num=powers[n][Qq]-powers[n][l];assert(num>=0&&num<=den);
 return scaled(u128(num),u128(den),false);
}
struct Kernel { int deg,kind,a; }; // kind 0,1=P lower,upper; 2=early lower
int main(int argc,char**argv){
 if(argc==5){nb=stoi(argv[1]);N=stoi(argv[2]);Bnum=stoi(argv[3]);Bden=stoi(argv[4]);}
 assert(nb>=2&&N>=3&&N<=15&&N%2==1&&Bnum*2>Bden&&Bnum<Bden);
 Q=Bden*nb;B=Bnum*nb;Qq=Q-B;
 // Cutoffs are integer multiples of 1/Q, spanning q/2 to B.
 cuts={B, (B+Qq)/2, Qq, max(1,(Qq*3)/4), max(1,Qq/2)};
 sort(cuts.begin(),cuts.end());cuts.erase(unique(cuts.begin(),cuts.end()),cuts.end());
 for(int i=0;i<64;i++){C[i][0]=1;for(int j=1;j<=min(i,31);j++)C[i][j]=(i?C[i-1][j]+C[i-1][j-1]:0);}
 powers.assign(N+1,vector<i128>(Q+1,1));fac.assign(N+1,1);
 for(int n=1;n<=N;n++){fac[n]=fac[n-1]*n;for(int q=0;q<=Q;q++){assert(!q||powers[n-1][q]<((i128(1)<<126)-1)/q);powers[n][q]=powers[n-1][q]*q;}}
 // Bound signed inclusion-exclusion sums before computation.
 assert(powers[N][Q]<((i128(1)<<126)-1)/(i128(1)<<N));
 assert(fac[N]<((i128(1)<<126)-1)/powers[N][B]);
 vector<Kernel> kernels;
 for(int n=2;n<=N;n++){kernels.push_back({n,0,0});kernels.push_back({n,1,0});}
 for(int a:cuts)for(int n=2;n<=min(N,EMAX);n++)kernels.push_back({n,2,a});
 vector<vector<uint32_t>> old(kernels.size());
 for(int n=2;n<=N;n++){
  u64 count=C[nb+n-1][n];vector<vector<uint32_t>> nw(kernels.size());
  for(size_t k=0;k<kernels.size();k++)if(kernels[k].deg<=n)nw[k].resize(count);
  #pragma omp parallel for schedule(static)
  for(u64 rank=0;rank<count;rank++){
   auto x=unrank(rank,n);
   vector<u64> pref(n+1),suf(n+1),sub(n);for(int i=0;i<n;i++)pref[i+1]=pref[i]+C[x[i]+i][i+1];
   assert(pref[n]==rank);for(int i=n-1;i>=1;i--)suf[i]=suf[i+1]+C[x[i]+i-1][i];
   for(int i=0;i<n;i++)sub[i]=pref[i]+suf[i+1];
   for(size_t k=0;k<kernels.size();k++){
    auto z=kernels[k];if(z.deg>n)continue;
    if(z.deg==n){nw[k][rank]=z.kind==2?early(x,z.a):tail(x,z.kind);}
    else{u64 s=0;for(auto rr:sub)s+=old[k][rr];nw[k][rank]=(s+(z.kind==1?n-1:0))/n;}
   }
  }
  old.swap(nw);cerr<<"degree "<<n<<" count "<<count<<" active kernels "<<kernels.size()<<"\n";
 }
 string fname="early-"+to_string(nb)+"-"+to_string(N)+"-"+to_string(Bnum)+"-"+to_string(Bden)+".bin";
 ofstream out(fname,ios::binary);u64 count=C[nb+N-1][N],nk=kernels.size();
 out.write((char*)&count,sizeof(count));out.write((char*)&nk,sizeof(nk));
 for(auto z:kernels){int32_t q[3]={z.deg,z.kind,z.a};out.write((char*)q,sizeof(q));}
 for(auto &arr:old)out.write((char*)arr.data(),count*4);
 assert(out);cerr<<"wrote "<<fname<<"\n";
}
