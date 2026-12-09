// Literal binary finite-field check of arbitrary relative trace scalar fibres.
// Independent of principal minors and of the clone-rigidity proof.
// Build: g++ -O3 -std=c++17 trace_fibre_check.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using U=uint64_t;
struct F {
 int n,N,poly; int mul[64][64]{},div[64][64]{};
 F(int n_,int poly_):n(n_),N(1<<n),poly(poly_){
  for(int x=0;x<N;x++)for(int y=0;y<N;y++){
   int a=x,b=y,c=0;
   while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&N)a^=poly;}
   mul[x][y]=c;
  }
  for(int x=1;x<N;x++){
   int inv=0; for(int y=1;y<N;y++)if(mul[x][y]==1){assert(!inv);inv=y;}
   assert(inv);for(int y=0;y<N;y++)div[y][x]=mul[y][inv];
  }
 }
 int pow(int a,int e)const{int r=1;while(e){if(e&1)r=mul[r][a];a=mul[a][a];e>>=1;}return r;}
 int trace(int a,int d)const{int r=0;for(int j=0;j<n;j+=d)r^=pow(a,1<<j);return r;}
 U pack(const std::array<int,64>& a)const{U c=0;for(int i=0;i<n;i++)c|=U(a[1<<i])<<(n*i);return c;}
 std::array<int,64> unpack(U c)const{
  std::array<int,64>a{};for(int i=0;i<n;i++)a[1<<i]=(c>>(n*i))&(N-1);
  for(int x=1;x<N;x++){int u=x&-x;if(u!=x)a[x]=a[u]^a[x-u];}return a;
 }
 U supp(const std::array<int,64>&a)const{U m=0;for(int x=1;x<N;x++)m|=U(1)<<div[a[x]][x];return m;}
 int rank(const std::array<int,64>&a)const{U m=0;for(int x=0;x<N;x++)m|=U(1)<<a[x];return __builtin_ctzll(__builtin_popcountll(m));}
 U scalar(const std::array<int,64>&a,int s)const{std::array<int,64>b{};for(int x=0;x<N;x++)b[x]=mul[s][a[div[x][s]]];return pack(b);}
};
void test(int n,int d,int poly,int maxrank,bool exhaustive){
 F f(n,poly);int N=f.N,Q=1<<d;assert(n%d==0&&n>d);
 std::vector<int>L,basis,coords{0};
 for(int x=0;x<N;x++)if(f.pow(x,Q)==x)L.push_back(x);
 assert(int(L.size())==Q);
 for(int x:L)if(std::find(coords.begin(),coords.end(),x)==coords.end()){
  basis.push_back(x);int k=coords.size();for(int i=0;i<k;i++)coords.push_back(coords[i]^x);
 }
 assert(int(basis.size())==d);
 std::array<int,64>index{};for(int i=0;i<Q;i++)index[coords[i]]=i;
 // Lower graphs grouped by their *literal* support. Expected lifts include
 // every scalar multiple in K*, not merely the number predicted by a formula.
 std::map<U,std::set<U>> expected;
 std::map<U,std::set<U>> lower_orbits,upper_orbits;
 std::map<U,U> lower_to_upper;
 U lower_maps=0;
 for(U m=0;m<(U(1)<<(d*d));m++){
  std::vector<int>g(Q);for(int i=0;i<d;i++)g[1<<i]=coords[(m>>(d*i))&(Q-1)];
  for(int x=1;x<Q;x++){int u=x&-x;if(u!=x)g[x]=g[u]^g[x-u];}
  std::array<int,64>h{},gl{};for(int i=0;i<Q;i++)gl[coords[i]]=g[i];
  for(int x=0;x<N;x++)h[x]=gl[f.trace(x,d)];
  if(f.rank(h)>maxrank)continue;
  lower_maps++;
  U ls=0;for(int x=1;x<Q;x++)ls|=U(1)<<f.div[g[x]][coords[x]];
  U us=f.supp(h);
  if(lower_to_upper.count(ls))assert(lower_to_upper[ls]==us);else lower_to_upper[ls]=us;
  U canonLower=~U(0),canonUpper=~U(0);
  for(int a:L)if(a){U s=0;for(int i=0;i<d;i++)s|=U(index[f.mul[a][gl[f.div[basis[i]][a]]]])<<(d*i);canonLower=std::min(canonLower,s);}
  for(int a=1;a<N;a++){U s=f.scalar(h,a);expected[us].insert(s);canonUpper=std::min(canonUpper,s);}
  lower_orbits[ls].insert(canonLower);upper_orbits[us].insert(canonUpper);
 }
 assert(lower_to_upper.size()==expected.size());
 for(auto [ls,us]:lower_to_upper)assert(lower_orbits[ls].size()==upper_orbits[us].size());
 auto remaining=expected;U actual=0,hits=0,periodic=0;
 auto see=[&](U x){auto a=f.unpack(x);actual++;U us=f.supp(a),traces=0;
  for(int s=1;s<N;s++)if((us>>s)&1)traces|=U(1)<<f.trace(f.div[1][s],d);
  bool invariant=__builtin_popcountll(us&~U(1))==(N/Q)*__builtin_popcountll(traces);
  auto it=remaining.find(us);assert(invariant==(it!=remaining.end()));
  if(invariant){assert(us&1);periodic++;assert(it->second.erase(x)==1);hits++;}
 };
 if(exhaustive){for(U x=0;x<(U(1)<<(n*n));x++)see(x);}
 else{
  assert(maxrank==2);see(0);
  for(int a=1;a<N;a++)for(int u=1;u<N;u++){
   U code=0;for(int i=0;i<n;i++)if((u>>i)&1)code|=U(a)<<(n*i);see(code);
  }
  for(int a=1;a<N;a++)for(int b=a+1;b<N;b++)if((a^b)>b){
   for(int u=1;u<N;u++)for(int v=1;v<N;v++)if(u!=v){
    U code=0;for(int i=0;i<n;i++)code|=U((((u>>i)&1)?a:0)^(((v>>i)&1)?b:0))<<(n*i);see(code);
   }
  }
 }
 for(auto &kv:remaining)assert(kv.second.empty());
 U classes=0;for(auto &kv:upper_orbits)classes+=kv.second.size();
 std::cout<<"K=2^"<<n<<" L=2^"<<d<<" "<<(exhaustive?"all upper maps":"upper map rank <=2")<<"; lower maps="<<lower_maps<<" supports="<<expected.size()<<" scalar classes="<<classes<<" upper maps tested="<<actual<<" exact matching maps="<<hits<<" periodic maps="<<periodic<<" PASS\n";
}
int main(){test(2,1,7,2,true);test(3,1,11,3,true);test(4,2,19,4,true);test(6,2,67,2,false);test(6,3,67,2,false);}
