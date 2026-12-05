// Exact rank-17 exclusion for the explicit 30-vertex graph.
// No input data, random choices, hash tests, or search limits.
// Build: g++ -std=c++17 -O3 candidate30_verify_agent50.cpp -o verify30
// Run: ./verify30    (or disjoint source-seed ranges ./verify30 0 19; ./verify30 19 29)
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
constexpr int W=15; // 960 bits, at most 900 possible ordered pairs
struct Bits{
 array<U,W>w{};
 void set(int x){w[x/64]|=U(1)<<(x%64);}
 void clear(int x){w[x/64]&=~(U(1)<<(x%64));}
 bool empty()const{for(U x:w)if(x)return false;return true;}
 int pop(){for(int i=0;i<W;i++)if(w[i]){int k=__builtin_ctzll(w[i]);w[i]&=w[i]-1;return i*64+k;}return -1;}
 int size()const{int s=0;for(U x:w)s+=__builtin_popcountll(x);return s;}
 Bits operator&(const Bits&b)const{Bits r;for(int i=0;i<W;i++)r.w[i]=w[i]&b.w[i];return r;}
 void subtract(const Bits&b){for(int i=0;i<W;i++)w[i]&=~b.w[i];}
};
struct Clique{
 vector<Bits>adj;
 vector<int>path,witness;
 uint64_t nodes=0;
 Clique(vector<Bits>g):adj(move(g)){}
 bool dfs(Bits P,int need){
  ++nodes;
  if(need<=0){witness=path;return true;}
  if(P.size()<need)return false;
  // Greedy partition into independent color classes.
  int order[900],bound[900],n=0,c=0;
  Bits Uset=P;
  while(!Uset.empty()){
   ++c;Bits Q=Uset;
   for(int v=Q.pop();v>=0;v=Q.pop()){
    order[n]=v;bound[n++]=c;Uset.clear(v);Q.subtract(adj[v]);
   }
  }
  // The unprocessed prefix uses at most bound[i] colors.
  for(int i=n-1;i>=0;i--){
   if(bound[i]<need)return false;
   int v=order[i];path.push_back(v);
   if(dfs(P&adj[v],need-1))return true;
   path.pop_back();P.clear(v);
  }
  return false;
 }
};
int main(int argc,char**argv){
 vector<U>A={452667404,624634096,144051825,323986801,730825422,961953230,842845246,952148018,674051624,694406420,618324844,422244967,1066289440,161074603,865189440,502034136,834036507,902372927,498176380,782417243,803562599,1012763459,1060275881,1008727189,240646714,693653593,33461250,603765685,552065257,452679666};
 for(int u=0;u<30;u++){
  if((A[u]>>30)||(A[u]>>u&1))return 2;
  for(int v=u+1;v<30;v++){
   if((A[u]>>v&1)!=(A[v]>>u&1))return 2;
   if(__builtin_popcountll((A[u]^A[v])&~((U(1)<<u)|(U(1)<<v)))!=14)return 2;
  }
 }
 int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):29;
 if(start<0||start>end||end>29)return 2;
 uint64_t all=0;
 for(int a=start;a<end;a++){
  uint64_t na=0;
  for(int b=a+1;b<30;b++){
   vector<pair<int,int>>v;
   for(int x=0;x<30;x++)for(int y=0;y<30;y++)
    if(x!=a&&y!=b&&((A[a]>>x&1)==(A[b]>>y&1)))v.emplace_back(x,y);
   auto compatible=[&](auto p,auto q){
    auto[x,y]=p;auto[u,w]=q;
    return x!=u&&y!=w&&((A[x]>>u&1)==(A[y]>>w&1));
   };
   vector<int>d(v.size());
   for(int i=0;i<(int)v.size();i++)for(int j=i+1;j<(int)v.size();j++)
    if(compatible(v[i],v[j]))d[i]++,d[j]++;
   vector<int>ord(v.size());
   for(int i=0;i<(int)v.size();i++)ord[i]=i;
   sort(ord.begin(),ord.end(),[&](int i,int j){return d[i]!=d[j]?d[i]>d[j]:i<j;});
   vector<pair<int,int>>vv;
   for(int i:ord)vv.push_back(v[i]);
   v=move(vv);
   vector<Bits>g(v.size());
   for(int i=0;i<(int)v.size();i++)for(int j=i+1;j<(int)v.size();j++)
    if(compatible(v[i],v[j]))g[i].set(j),g[j].set(i);
   Bits P;for(int i=0;i<(int)v.size();i++)P.set(i);
   Clique C(move(g));
   if(C.dfs(P,16)){
    cerr<<"BAD seed "<<a<<":"<<b;
    for(int i:C.witness)cerr<<" "<<v[i].first<<":"<<v[i].second;
    cerr<<endl;return 1;
   }
   na+=C.nodes;
  }
  all+=na;cout<<"a="<<a<<" nodes="<<na<<" total="<<all<<endl;
 }
 cout<<"SAFE seeds="<<start<<":"<<end<<" nodes="<<all<<endl;
}
