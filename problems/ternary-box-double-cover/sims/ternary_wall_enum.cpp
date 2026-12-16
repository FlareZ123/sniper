// Exact enumeration of nonempty distinct all-pair exact-two skeletons.
// First word 0; second word over {0,2} normalized under coordinate permutation.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <limits>
using namespace std;
constexpr int W=35, MAXN=2187;
using Mask=array<uint64_t,W>;
int d,N,P,Q;
vector<array<int,7>> digits;
vector<Mask> box,slice;
vector<vector<int>> inc;
int dist_weight[MAXN][MAXN];
bool selected[MAXN];vector<int> T;
uint64_t nodes=0,sol=0;
array<uint64_t,MAXN+1> hist{};
array<int,MAXN+1> min_ex3{};
int best=numeric_limits<int>::max(),maxS=0;
inline bool intersects(const Mask&a,const Mask&b){for(int w=0;w<Q;w++)if(a[w]&b[w])return true;return false;}
inline int first(const Mask&a){for(int w=0;w<Q;w++)if(a[w])return 64*w+__builtin_ctzll(a[w]);return -1;}
inline void setbit(Mask&a,int k){a[k/64]|=1ull<<(k%64);}
int choose(int n,int k){int r=1;for(int i=1;i<=k;i++)r=r*(n-i+1)/i;return r;}
void record(int L3){
 ++sol;int S=T.size();++hist[S];maxS=max(S,maxS);
 assert(L3%3==0);
 int N6=0;Mask tm{};for(int t:T)setbit(tm,t);
 for(auto&m:slice){int k=0;for(int w=0;w<Q;w++)k+=__builtin_popcountll(m[w]&tm[w]);if(k==6)++N6;}
 int ex3=3*S*(P/2)-L3+6*N6;
 min_ex3[S]=min(min_ex3[S],ex3);best=min(best,ex3);
 if(ex3<=0){cerr<<"NONPOSITIVE "<<S<<" "<<ex3<<"\n";for(int t:T)cerr<<t<<" ";cerr<<"\n";exit(2);}
}
void dfs(const Mask &one,const Mask &two,int L3){
 ++nodes;
 int x=first(one);if(x<0){record(L3);return;}
 for(int t:inc[x]){
  if(selected[t]||intersects(box[t],two))continue;
  Mask o{},v{};for(int w=0;w<Q;w++){o[w]=one[w]^box[t][w];v[w]=two[w]|(one[w]&box[t][w]);}
  int dl=0;for(int s:T)dl+=dist_weight[s][t];
  T.push_back(t);selected[t]=true;dfs(o,v,L3+dl);selected[t]=false;T.pop_back();
 }
}
int main(int argc,char**argv){
 d=argc>1?atoi(argv[1]):6;assert(d>=3&&d<=7);P=1<<d;N=1;for(int i=0;i<d;i++)N*=3;Q=(N+63)/64;
 digits.resize(N);box.resize(N);inc.resize(N);
 for(int t=0;t<N;t++){int y=t;for(int i=d-1;i>=0;i--){digits[t][i]=y%3;y/=3;}}
 for(int t=0;t<N;t++)for(int x=0;x<N;x++){int h=0;for(int i=0;i<d;i++)h+=digits[t][i]!=digits[x][i];if(h==d){setbit(box[t],x);inc[x].push_back(t);}dist_weight[t][x]=h*(P>>h);}
 for(int a=0;a<d;a++)for(int b=a+1;b<d;b++)for(int c=b+1;c<d;c++){
  vector<int>K;for(int i=0;i<d;i++)if(i!=a&&i!=b&&i!=c)K.push_back(i);
  int n=1;for(int i:K){(void)i;n*=3;}
  for(int z=0;z<n;z++){
   vector<int> y;int u=z;for(int i:K){(void)i;y.push_back(u%3);u/=3;}
   Mask m{};for(int t=0;t<N;t++){bool ok=true;for(int k=0;k<(int)K.size();k++)if(digits[t][K[k]]==y[k])ok=false;if(ok)setbit(m,t);}slice.push_back(m);
  }
 }
 uint64_t all=0;array<uint64_t,MAXN+1> allHist{};min_ex3.fill(numeric_limits<int>::max());
 for(int h=1;h<=d;h++){
  int t=0;for(int i=0;i<d;i++)t=t*3+(i<h?2:0);
  Mask o{},v{};for(int w=0;w<Q;w++){o[w]=box[0][w]^box[t][w];v[w]=box[0][w]&box[t][w];}
  T={0,t};selected[0]=selected[t]=true;sol=0;hist.fill(0);auto n0=nodes;
  dfs(o,v,dist_weight[0][t]);selected[t]=false;
  uint64_t mult=choose(d,h);all+=mult*sol;for(int s=0;s<=maxS;s++)allHist[s]+=mult*hist[s];
  cout<<"h="<<h<<" representative solutions="<<sol<<" nodes="<<nodes-n0<<" multiplicity="<<mult<<endl;
 }
 cout<<"dimension="<<d<<" skeletons containing 0="<<all<<" maxS="<<maxS<<" min_ex3="<<best<<" denominator="<<3*P<<" nodes="<<nodes<<endl;
 for(int s=0;s<=maxS;s++)if(allHist[s])cout<<"S="<<s<<" count="<<allHist[s]<<" min_ex3="<<min_ex3[s]<<endl;
}
