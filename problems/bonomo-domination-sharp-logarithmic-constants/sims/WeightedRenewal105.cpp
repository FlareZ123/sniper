// Exact outward-rounded degree elevation for logarithmic/linear renewal and
// early-coverage credit kernels. Usage: ./weighted [nb N Bnum Bden EMAX]
#include <algorithm>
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
constexpr i128 LIM=(i128(1)<<126)-1;
int nb=16,N=9,bn=13,bd=20,emax=7,Q,B,q;
u64 C[64][32];
vector<vector<i128>> pw;
vector<i128> fac;
vector<int> cuts;
i128 mul(i128 a,i128 b){assert(a>=0&&b>=0&&(!b||a<=LIM/b));return a*b;}
uint32_t scaled(i128 num,i128 den,bool upper){
 assert(num>=0&&den>0&&den<=LIM/10);
 i128 whole=num/den,rem=num%den;u64 z=0;
 for(int i=0;i<9;i++){rem*=10;z=z*10+u64(rem/den);rem%=den;}
 z+=u64(whole)*D;if(upper&&rem)z++;
 assert(z<=UINT32_MAX);return uint32_t(z);
}
vector<int> unrank(u64 r,int n){
 vector<int>x(n);int y=nb+n-2;
 for(int i=n;i>=1;--i){while(C[y][i]>r)--y;r-=C[y][i];x[i-1]=y-i+1;--y;}
 assert(!r);return x;
}
// P_n=P(sum U>1), J_n=E(sum U-1)_+; U_i uniform on [0,v_i/Q].
pair<uint32_t,uint32_t> kernels(const vector<int>&x,int plus){
 vector<int> v;int sum=0;for(int a:x){int z=bn*(a+plus);if(z){v.push_back(z);sum+=z;}}
 int n=v.size();if(sum<=Q)return {0,0};
 vector<int> co(Q+1);co[0]=1;int end=0;i128 prod=1;
 for(int z:v){prod=mul(prod,z);for(int k=min(Q,end+z);k>=z;--k)co[k]-=co[k-z];end=min(Q,end+z);}
 i128 f=0,g=0;for(int k=0;k<=end;k++){f+=i128(co[k])*pw[n][Q-k];g+=i128(co[k])*pw[n+1][Q-k];}
 i128 den=mul(fac[n],prod);assert(f>=0&&f<=den);
 auto P=scaled(den-f,den,plus!=0);
 // E(1-S)_+=g/((n+1)! Q prod v), E S=sum/(2Q).
 i128 denJ=mul(mul(fac[n+1],prod),Q);
 assert(g>=0&&g<=denJ);
 // Common numerator, factor 2 handles half-uniform means.
 i128 J=mul(mul(fac[n+1],prod),sum)-mul(2,denJ)+mul(2,g);
 assert(J>=0);
 return {P,scaled(J,mul(2,denJ),plus!=0)};
}
// Integrate (q/Q-s)^k s^(n-1) ds /(n! prod max(beta_i,a/Q))
// from l=max(0,1-sum lower) to q/Q; use upper endpoints in denominator.
uint32_t early(const vector<int>&x,int a,int k){
 int n=x.size(),sum=0; i128 den=fac[n];
 for(int j:x){sum+=bn*j;den=mul(den,max(bn*(j+1),a));}
 int l=max(0,Q-sum);if(l>=q)return 0;
 i128 m=1;for(int j=0;j<=k;j++)m=std::lcm((long long)m,(long long)(n+j));
 i128 num=0;for(int j=0;j<=k;j++){
  i128 z=mul(mul(m/(n+j),C[k][j]),mul(pw[k-j][q],pw[n+j][q]-pw[n+j][l]));
  num+=(j%2?-z:z);
 }
 assert(num>=0);
 return scaled(num,mul(mul(den,m),pw[k][Q]),false);
}
struct K{int n,kind,a,k;}; // kind 0,1 P; 2,3 J; 4 early; 5 mean upper
bool up(int k){return k==1||k==3||k==5;}
int main(int argc,char**argv){
 if(argc==6){nb=stoi(argv[1]);N=stoi(argv[2]);bn=stoi(argv[3]);bd=stoi(argv[4]);emax=stoi(argv[5]);}
 assert(nb>=2&&N>=3&&N<=11&&N%2&&2*bn>bd&&bn<bd&&emax<=N&&emax>=2);
 Q=bd*nb;B=bn*nb;q=Q-B;assert(Q<10000);
 cuts={B,(2*B+q)/3,(B+2*q)/3,q,max(1,q*2/3)};
 sort(cuts.begin(),cuts.end());cuts.erase(unique(cuts.begin(),cuts.end()),cuts.end());
 for(int i=0;i<64;i++){C[i][0]=1;for(int j=1;j<=min(i,31);j++)C[i][j]=(i?C[i-1][j]+C[i-1][j-1]:0);}
 pw.assign(N+3,vector<i128>(Q+1,1));fac.assign(N+3,1);
 for(int n=1;n<=N+2;n++){fac[n]=mul(fac[n-1],n);for(int j=0;j<=Q;j++)pw[n][j]=mul(pw[n-1][j],j);}
 assert(pw[N+1][Q]<=LIM/(i128(1)<<N));
 vector<K> ks={{1,5,0,0}};
 for(int n=2;n<=N;n++)for(int k=0;k<4;k++)ks.push_back({n,k,0,0});
 for(int a:cuts)for(int n=2;n<=emax;n++)for(int k=0;k<=2;k++)ks.push_back({n,4,a,k});
 vector<vector<uint32_t>> old(ks.size());
 for(int n=1;n<=N;n++){
  u64 count=C[nb+n-1][n];vector<vector<uint32_t>> nw(ks.size());
  for(size_t j=0;j<ks.size();j++)if(ks[j].n<=n)nw[j].resize(count);
  #pragma omp parallel for schedule(static)
  for(u64 rank=0;rank<count;rank++){
   auto x=unrank(rank,n);
   vector<u64> pref(n+1),suf(n+1),sub(n);
   for(int i=0;i<n;i++)pref[i+1]=pref[i]+C[x[i]+i][i+1];
   assert(pref[n]==rank);for(int i=n-1;i>=1;i--)suf[i]=suf[i+1]+C[x[i]+i-1][i];
   for(int i=0;i<n;i++)sub[i]=pref[i]+suf[i+1];
   pair<uint32_t,uint32_t> z[2];if(n>=2){z[0]=kernels(x,0);z[1]=kernels(x,1);}
   for(size_t j=0;j<ks.size();j++){
    auto k=ks[j];if(k.n>n)continue;
    if(k.n==n){
     if(k.kind==5)nw[j][rank]=scaled(bn*(x[0]+1),2*Q,true);
     else if(k.kind<4)nw[j][rank]=(k.kind<2?z[k.kind%2].first:z[k.kind%2].second);
     else nw[j][rank]=early(x,k.a,k.k);
    }else{
     u64 s=0;for(auto rr:sub)s+=old[j][rr];nw[j][rank]=(s+(up(k.kind)?n-1:0))/n;
    }
   }
  }
  old.swap(nw);cerr<<"degree "<<n<<" count "<<count<<" kernels "<<ks.size()<<"\n";
 }
 string fname="weighted-"+to_string(nb)+"-"+to_string(N)+"-"+to_string(bn)+"-"+to_string(bd)+"-"+to_string(emax)+".bin";
 ofstream out(fname,ios::binary);u64 count=C[nb+N-1][N],nk=ks.size();
 out.write((char*)&count,8);out.write((char*)&nk,8);
 for(auto z:ks){int32_t q[4]={z.n,z.kind,z.a,z.k};out.write((char*)q,16);}
 for(auto &arr:old)out.write((char*)arr.data(),count*4);
 assert(out);cerr<<"wrote "<<fname<<"\n";
}
