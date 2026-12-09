// Exact lower envelopes for complementary-clique recovery after a maximum-clique switch.
// Output: g[0..q], minimum demand for (rank s=1..q-1, matching d=1..w,
// cut cover arcs c=1..s(q-s)), then minimum total (arcs+matching) by rank.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using U=uint32_t;using I=int64_t;
constexpr int Q=7;
int pc(U x){return __builtin_popcount(x);}int ct(U x){return __builtin_ctz(x);}
int matching(const array<U,Q>&adj,U left,U right){array<int,Q> mate;mate.fill(-1);int out=0;
 for(U l=left;l;l&=l-1){int i=ct(l);U seen=0;auto aug=[&](auto&&self,int a)->bool{for(U z=adj[a]&right&~seen;z;z&=z-1){int j=ct(z);if(seen>>j&1)continue;seen|=1u<<j;if(mate[j]<0||self(self,mate[j])){mate[j]=a;return true;}}return false;};out+=aug(aug,i);}
 return out;}
struct Record{vector<int> demand,total;int samples=0;};
int main(int argc,char**argv){int q=argc>1?atoi(argv[1]):7,w=argc>2?atoi(argv[2]):2;assert(1<=q&&q<=Q&&0<=w&&w<=q);
 map<array<int,Q+1>,Record> out;array<I,Q+1> posets{},weighted{},kept{};
 vector<array<int,3>> fields;for(int s=1;s<q;s++)for(int d=1;d<=min({w,s,q-s});d++)for(int c=d;c<=s*(q-s);c++)fields.push_back({s,d,c});
 for(int n=0;n<=q;n++){
  vector<pair<int,int>> pairs;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)pairs.emplace_back(i,j);
  for(U code=0;code<(1u<<pairs.size());code++){
   array<U,Q> up{},cov{};for(int i=0;i<n;i++)up[i]=1u<<i;
   for(int i=0;i<(int)pairs.size();i++)if(code>>i&1)up[pairs[i].first]|=1u<<pairs[i].second;
   bool ok=true;for(int i=0;i<n&&ok;i++)for(int j=i+1;j<n;j++)if((up[i]>>j&1)&&(up[j]&~up[i])){ok=false;break;}
   if(!ok)continue;posets[n]++;
   for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(up[i]>>j&1){bool iscover=true;for(int k=i+1;k<j;k++)if((up[i]>>k&1)&&(up[k]>>j&1)){iscover=false;break;}if(iscover)cov[i]|=1u<<j;}
   struct Cut{U S;int d,c;};vector<Cut> cuts;U all=(1u<<n)-1;int maxd=0;
   for(U S=0;S<=all;S++){bool closed=true;for(U z=S;z;z&=z-1)if(up[ct(z)]&~S){closed=false;break;}if(!closed)continue;
    int c=0;for(U z=all^S;z;z&=z-1)c+=pc(cov[ct(z)]&S);int d=matching(cov,all^S,S);assert((c>0)==(d>0));maxd=max(maxd,d);cuts.push_back({S,d,c});}
   // Every weighting of this poset has the same block-cut matching maximum.
   int weights[Q]={};auto rec=[&](auto&&self,int i,int active)->void{
    if(i<n){for(int a=1;a<=q-active-(n-i-1);a++){weights[i]=a;self(self,i+1,active+a);}return;}
    weighted[n]++;if(maxd>w)return;kept[n]++;
    array<int,Q+1> g{};int hist[Q+1][Q+1][Q*Q+1]={};vector<int> totals(q+1);
    for(auto cut:cuts){int s=0;for(U z=cut.S;z;z&=z-1)s+=weights[ct(z)];g[s]++;hist[s][cut.d][cut.c]++;totals[s]+=cut.d+cut.c;assert(cut.d<=min(s,q-s)&&cut.c<=s*(q-s));}
    vector<int> demand;for(auto v:fields){auto [s,d,c]=v;int val=0;for(int a=d;a<=min(s,q-s);a++)for(int b=c;b<=s*(q-s);b++)val+=hist[s][a][b];demand.push_back(val);}
    auto it=out.find(g);if(it==out.end())out.emplace(g,Record{demand,totals,1});else{auto&z=it->second;z.samples++;for(int j=0;j<(int)demand.size();j++)z.demand[j]=min(z.demand[j],demand[j]);for(int j=0;j<=q;j++)z.total[j]=min(z.total[j],totals[j]);}
   };rec(rec,0,0);
  }
 }
 cerr<<"POSET";for(int i=0;i<=q;i++)cerr<<' '<<posets[i];cerr<<"\nWEIGHTED";for(int i=0;i<=q;i++)cerr<<' '<<weighted[i];cerr<<"\nKEPT";for(int i=0;i<=q;i++)cerr<<' '<<kept[i];cerr<<"\nSIGNATURES "<<out.size()<<" FIELDS "<<fields.size()<<'\n';
 for(auto const&[g,v]:out){for(int i=0;i<=q;i++)cout<<g[i]<<' ';cout<<v.samples;for(int a:v.demand)cout<<' '<<a;for(int a:v.total)cout<<' '<<a;cout<<'\n';}
}
