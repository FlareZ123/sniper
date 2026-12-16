// Literal odd-characteristic check, K=F_81 over F_9 with base F_3.
// Every lower F_3-linear map and every upper map of image rank <=2 is enumerated.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using U=uint64_t;
using Mask=std::array<U,2>;
const int N=81,Q=9,n=4,d=2;
int add[N][N],mul[N][N],divi[N][N],digits[N][n];
int powi(int a,int k){int r=1;while(k){if(k&1)r=mul[r][a];a=mul[a][a];k>>=1;}return r;}
void setup(){
 for(int x=0;x<N;x++){int y=x;for(int i=0;i<n;i++){digits[x][i]=y%3;y/=3;}}
 for(int a=0;a<N;a++)for(int b=0;b<N;b++){
  int t=0,k=1;for(int i=0;i<n;i++){t+=k*((digits[a][i]+digits[b][i])%3);k*=3;}add[a][b]=t;
  int c[7]={};for(int i=0;i<n;i++)for(int j=0;j<n;j++)c[i+j]+=digits[a][i]*digits[b][j];
  // X^4+X+2=0, i.e. X^4=2X+1 in characteristic 3.
  for(int i=6;i>=4;i--){int v=c[i]%3;c[i-4]+=v;c[i-3]+=2*v;}
  t=0;k=1;for(int i=0;i<n;i++){t+=k*(c[i]%3);k*=3;}mul[a][b]=t;
 }
 for(int a=1;a<N;a++){int inv=0;for(int b=1;b<N;b++)if(mul[a][b]==1){assert(!inv);inv=b;}assert(inv);for(int b=0;b<N;b++)divi[b][a]=mul[b][inv];}
}
using Values=std::array<int,N>;
Values from_basis(const std::array<int,4>&B){Values a{};for(int x=0;x<N;x++){int s=0;for(int j=0;j<n;j++)s=add[s][mul[digits[x][j]][B[j]]];a[x]=s;}return a;}
U pack(const std::array<int,4>& B){U t=0,k=1;for(int j=0;j<n;j++){t+=k*B[j];k*=N;}return t;}
U pack(const Values&a){return pack(std::array<int,4>{a[1],a[3],a[9],a[27]});}
Mask supp(const Values&a){Mask M{};for(int x=1;x<N;x++){int t=divi[a[x]][x];M[t/64]|=U(1)<<(t%64);}return M;}
int rank(const Values&a){Mask M{};for(int x:a)M[x/64]|=U(1)<<(x%64);int z=__builtin_popcountll(M[0])+__builtin_popcountll(M[1]);int r=0;while(z>1){assert(z%3==0);z/=3;r++;}return r;}
U scalar(const Values&a,int c){std::array<int,4>B{};int x=1;for(int j=0;j<n;j++){B[j]=mul[c][a[divi[x][c]]];x*=3;}return pack(B);}
std::vector<int> span(int a,int b=0){std::set<int>S;for(int i=0;i<3;i++)for(int j=0;j<3;j++)S.insert(add[mul[i][a]][mul[j][b]]);return {S.begin(),S.end()};}
int main(){setup();std::vector<int>L;for(int x=0;x<N;x++)if(powi(x,9)==x)L.push_back(x);assert(L.size()==9);
 int z=*std::find_if(L.begin(),L.end(),[](int a){return a>=3;});std::array<int,9>coord{};for(int j=0;j<3;j++)for(int i=0;i<3;i++)coord[i+3*j]=add[i][mul[j][z]];
 std::array<int,N>ind{};for(int i=0;i<9;i++)ind[coord[i]]=i;
 std::map<Mask,std::set<U>> expected,low_classes,up_classes;
 std::map<Mask,Mask> lower_to_upper;
 for(int a:L)for(int b:L){Values g{},h{};for(int i=0;i<9;i++)g[coord[i]]=add[mul[i%3][a]][mul[i/3][b]];for(int x=0;x<N;x++)h[x]=g[add[x][powi(x,9)]];
  Mask ls{};for(int x:L)if(x){int y=divi[g[x]][x];ls[y/64]|=U(1)<<(y%64);}Mask us=supp(h);
  if(lower_to_upper.count(ls))assert(lower_to_upper[ls]==us);else lower_to_upper[ls]=us;
  U lc=~U(0),uc=~U(0);for(int c:L)if(c)lc=std::min(lc,U(ind[mul[c][g[divi[1][c]]]]+9*ind[mul[c][g[divi[z][c]]]]));
  for(int c=1;c<N;c++){U v=scalar(h,c);expected[us].insert(v);uc=std::min(uc,v);}low_classes[ls].insert(lc);up_classes[us].insert(uc);
 }
 assert(expected.size()==lower_to_upper.size());for(auto &kv:lower_to_upper)assert(low_classes[kv.first].size()==up_classes[kv.second].size());
 U tested=0,matched=0,periodic=0;auto see=[&](const std::array<int,4>& B){tested++;Values a=from_basis(B);Mask s=supp(a),traces{};int cnt=0;
  for(int i=1;i<N;i++)if((s[i/64]>>(i%64))&1){int v=divi[1][i],t=add[v][powi(v,9)];traces[t/64]|=U(1)<<(t%64);cnt++;}
  bool invariant=cnt==9*(__builtin_popcountll(traces[0])+__builtin_popcountll(traces[1]));auto it=expected.find(s);assert(invariant==(it!=expected.end()));
  if(invariant){assert(s[0]&1);periodic++;assert(it->second.erase(pack(B))==1);matched++;}
 };
 see({0,0,0,0});
 for(int a=1;a<N;a++)if(a<mul[2][a])for(int u=1;u<N;u++){std::array<int,4>B{};for(int i=0;i<4;i++)B[i]=mul[a][digits[u][i]];see(B);}
 int planes=0;for(int a=1;a<N;a++)for(int b=a+1;b<N;b++){
  auto S=span(a,b);if(S.size()!=9||S[1]!=a)continue;int v=*std::find_if(S.begin(),S.end(),[&](int x){return x&&x!=a&&x!=mul[2][a];});if(v!=b)continue;planes++;
  for(int u=1;u<N;u++)for(int w=1;w<N;w++)if(w!=u&&w!=mul[2][u]){std::array<int,4>B{};for(int i=0;i<4;i++)B[i]=add[mul[a][digits[u][i]]][mul[b][digits[w][i]]];see(B);}
 }
 assert(planes==130);assert(tested==1+40*80+130*80*78);for(auto&kv:expected)assert(kv.second.empty());
 U classes=0;for(auto&kv:up_classes)classes+=kv.second.size();std::cout<<"K=3^4 L=3^2 upper map rank <=2; lower maps=81 supports="<<expected.size()<<" scalar classes="<<classes<<" upper maps tested="<<tested<<" exact matching maps="<<matched<<" periodic maps="<<periodic<<" PASS\n";
}
