#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int N=19683, W=(N+63)/64, M=1594323;
int p[14]; int digits[N][9];
int add3(int a,int b){int o=0;for(int i=0;i<9;i++)o+=p[i]*((digits[a][i]+digits[b][i])%3);return o;}
int neg3(int a){int o=0;for(int i=0;i<9;i++)o+=p[i]*((3-digits[a][i])%3);return o;}
int deg(int a){return int(upper_bound(p,p+14,a)-p)-1;}
int prod(int a,int b){int c[13]={};for(int i=0;i<=deg(a);i++)for(int j=0;j<=deg(b);j++)c[i+j]+=digits[a][i]*digits[b][j];int o=0;for(int i=0;i<13;i++)o+=(c[i]%3)*p[i];return o;}
vector<array<uint64_t,W>> bad(N);
vector<int> mono(int d){vector<int>r;for(int i=0;i<=d;i++)for(int x=p[i];x<2*p[i];x++)r.push_back(x);return r;}
int low;
array<unsigned long long,5> visits{};
vector<int> witness;
unsigned long long solutions=0;
// Cache low-polynomial ternary sum. High pivots of b and span are disjoint.
uint16_t lowadd[243][243];
vector<int> choices[4];
inline int sumfast(int a,int b){return a/243*243+b/243*243+lowadd[a%243][b%243];}
bool dfs(vector<int>&bs,const vector<int>&span,const array<uint64_t,W>&forbidden){
 int depth=bs.size();if(depth==5){witness=bs;return true;}
 for(int x:choices[depth-1]){
  bool good=true;for(int s:span){int z=sumfast(x,s);if((forbidden[z/64]>>(z%64))&1){good=false;break;}}
  if(!good)continue;
  visits[depth]++;bs.push_back(x);
  if(depth==4){solutions++;for(int b:bs)cout<<b<<" ";cout<<"\n";bs.pop_back();continue;}
  vector<int> next=span;array<uint64_t,W> nf=forbidden;int nx=neg3(x);
  for(int s:span){int z=sumfast(x,s);next.push_back(z);next.push_back(sumfast(nx,s));for(int j=0;j<W;j++)nf[j]|=bad[z][j];}
  if(dfs(bs,next,nf))return true;
  bs.pop_back();
 }
 return false;
}
int main(){p[0]=1;for(int i=1;i<14;i++)p[i]=3*p[i-1];for(int i=0;i<N;i++){int t=i;for(int j=0;j<9;j++){digits[i][j]=t%3;t/=3;}}
 for(int a=0;a<243;a++)for(int b=0;b<243;b++)lowadd[a][b]=add3(a,b);
 auto A=mono(4),B=mono(8);vector<vector<int>>groups(M);
 for(int b:B)for(int a:A)groups[prod(a,b)].push_back(b);
 for(auto&g:groups)for(int u:g)for(int v:g)if(u!=v)bad[u][v/64]|=1ull<<(v%64);
 cerr<<"incidence ready "<<A.size()<<" "<<B.size()<<"\n";
 for(low=0;low<5;low++){
  for(int k=0;k<4;k++){choices[k].clear();for(int x=0;x<243;x++)if(digits[x][low]==0)choices[k].push_back(p[k+5]+x);}
  for(int a=p[low];a<2*p[low];a++){
   vector<int> bs={a},span={0,a,neg3(a)};visits[0]++;
   if(dfs(bs,span,bad[a])){cout<<"FOUND ";for(int b:witness)cout<<b<<" ";cout<<"\n";return 0;}
  }
  cerr<<"low="<<low<<" visits=";for(auto v:visits)cerr<<v<<" ";cerr<<"\n";
 }
 cerr<<"ALL solutions="<<solutions<<" visits=";for(auto v:visits)cerr<<v<<" ";cerr<<"\n";
}
