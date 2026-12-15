// Exact bounded replacement of a cubic-grid covering chain, all I2 vertices.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using U=uint64_t; using V=array<int,3>; using R=array<int,4>;
V operator-(V a,V b){for(int i=0;i<3;i++)a[i]-=b[i];return a;}
V operator+(V a,V b){for(int i=0;i<3;i++)a[i]+=b[i];return a;}
V operator*(V a,int k){for(int&i:a)i*=k;return a;}
V cross(V a,V b){return {a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]};}
int dot(V a,V b){return a[0]*b[0]+a[1]*b[1]+a[2]*b[2];}
int g(V a){return gcd(gcd(abs(a[0]),abs(a[1])),abs(a[2]));}
int pc(U x){return __builtin_popcountll(x);}
vector<V> grid; vector<R> pts; map<R,int> ids;
int N; vector<U> mat; U& M(int a,int b){return mat[(size_t)a*N+b];}
vector<vector<int>> adj;
void prep(){
 for(int x=0;x<4;x++)for(int y=0;y<4;y++)for(int z=0;z<4;z++)grid.push_back({x,y,z});
 set<pair<V,V>> lines;
 for(int i=0;i<64;i++)for(int j=i+1;j<64;j++){
  V a=grid[i],d=grid[j]-a;int h=g(d);for(int&v:d)v/=h;
  while(true){V b=a-d;if(*min_element(b.begin(),b.end())<0||*max_element(b.begin(),b.end())>3)break;a=b;}
  lines.insert({a,d});
 }
 vector<pair<V,V>> ls(lines.begin(),lines.end());set<R> inter;long long np=0;
 for(int i=0;i<(int)ls.size();i++)for(int j=i+1;j<(int)ls.size();j++){
  auto [a,d]=ls[i];auto [b,e]=ls[j];V c=cross(d,e);
  if(c==V{0,0,0}||dot(b-a,c))continue;
  int k=0;while(!c[k])k++;int n=cross(b-a,e)[k],q=c[k];
  if(q<0)n=-n,q=-q;V v=a*q+d*n;int h=gcd(g(v),q);
  inter.insert({v[0]/h,v[1]/h,v[2]/h,q/h});np++;
 }
 for(R r:inter){ids[r]=pts.size();pts.push_back(r);}N=pts.size();
 assert(ls.size()==1492 && N==13307 && np==124590);
 mat.assign((size_t)N*N,0);
 for(int p=0;p<64;p++){
  V v=grid[p];int ip=ids.at({v[0],v[1],v[2],1});
  map<V,pair<vector<int>,vector<int>>> rays;U bit=U(1)<<p;
  for(int i=0;i<N;i++){
   M(ip,i)|=bit;M(i,ip)|=bit;if(i==ip)continue;
   R r=pts[i];V d={r[0]-v[0]*r[3],r[1]-v[1]*r[3],r[2]-v[2]*r[3]};
   int h=g(d);for(int&x:d)x/=h;bool neg=false;
   for(int x:d)if(x){neg=x<0;break;}if(neg)d=d*(-1);
   auto &ab=rays[d];(neg?ab.first:ab.second).push_back(i);
  }
  for(auto &[dir,ab]:rays)for(int i:ab.first)for(int j:ab.second){M(i,j)|=bit;M(j,i)|=bit;}
 }
 adj.resize(N);array<long long,5> cnt{};
 for(int i=0;i<N;i++)for(int j=0;j<N;j++){int k=pc(M(i,j));assert(k<=4);cnt[k]++;if(k)adj[i].push_back(j);}
 assert((cnt==array<long long,5>{174232113,2679616,145592,11984,6944}));
 cerr<<"line/intersection/segment census PASS\n";
 // Independent direct segment-membership spot check: exact signed cross/dot test.
 for(int i=0;i<N;i+=137)for(int j=0;j<N;j+=113){
  U mask=0;R a=pts[i],b=pts[j];
  for(int p=0;p<64;p++){V v=grid[p],x={a[0]-v[0]*a[3],a[1]-v[1]*a[3],a[2]-v[2]*a[3]},
    y={b[0]-v[0]*b[3],b[1]-v[1]*b[3],b[2]-v[2]*b[3]};
   if(cross(x,y)==V{0,0,0}&&dot(x,y)<=0)mask|=U(1)<<p;
  }assert(mask==M(i,j));
 }
}
using P=vector<int>;
P path(const vector<V>&v){P r;for(V a:v)r.push_back(ids.at({a[0],a[1],a[2],1}));return r;}
U covered(const P&v){U m=0;for(int i=1;i<(int)v.size();i++)m|=M(v[i-1],v[i]);return m;}
struct Layer{vector<vector<U>> at;vector<U> universal;};
void reduce(vector<U>&v,const vector<U>&glob={}){
 sort(v.begin(),v.end(),[](U a,U b){int x=pc(a),y=pc(b);return x!=y?x>y:a<b;});
 v.erase(unique(v.begin(),v.end()),v.end());size_t out=0;
 for(U u:v){bool dom=false;for(U g:glob)if((u&~g)==0){dom=true;break;}
  if(!dom)for(size_t i=0;i<out;i++)if((u&~v[i])==0){dom=true;break;}
  if(!dom)v[out++]=u;}v.resize(out);
}
using Ed=pair<int,U>;vector<vector<Ed>> subgraph;
void sub(U target){subgraph.assign(N,{});for(int i=0;i<N;i++)for(int j:adj[i]){U m=M(i,j)&target;if(m)subgraph[i].push_back({j,m});}}
Layer advance(Layer&L,int req){
 Layer R;R.at.resize(N);
 for(int i=0;i<N;i++){auto run=[&](U m){
   if(pc(m)>=req)R.universal.push_back(m);
   for(auto [j,w]:subgraph[i]){U u=m|w;if(pc(u)>=req)R.at[j].push_back(u);}
  };for(U m:L.at[i])run(m);for(U m:L.universal)run(m);}
 reduce(R.universal);for(auto&v:R.at)reduce(v,R.universal);return R;
}
Layer build(int a,int k,int req){
 Layer L;L.at.resize(N);if(a<0)L.universal={0};else L.at[a]={0};
 for(int i=0;i<k;i++)L=advance(L,max(0,req-4*(k-i-1)));
 return L;
}
bool possible(const P&v,int st,int en,int k){
 int n=v.size();U out=0;for(int j=1;j<n;j++)if(j<=st||j>en)out|=M(v[j-1],v[j]);
 U target=~out;int a=st==0?-1:v[st],b=en==n-1?-1:v[en],t=pc(target);
 if(t>4*k)return false;
 int l=k/2,r=k-l;sub(target);Layer L=build(a,l,max(0,t-4*r)),R=build(b,r,max(0,t-4*l));
 for(int i=0;i<N;i++){
  auto join=[&](const vector<U>&x,const vector<U>&y){for(U p:x)for(U q:y)if((p|q)==target)return true;return false;};
  if(join(L.at[i],R.at[i])||join(L.at[i],R.universal)||join(L.universal,R.at[i])||join(L.universal,R.universal))return true;
 }return false;
}
int main(int argc,char**argv){
 prep();
 P seed=path({{3,3,1},{1,3,1},{-2,0,1},{4,0,1},{3,0,3},{3,3,3},{0,0,0},{3,0,0},{0,3,3},{0,0,3},{3,3,0},{-1,3,0},{2,3,3},{2,-1,3},{-1,2,0},{4,2,0},{1,-1,3},{1,4,3},{4,1,0},{-1,1,0},{3,3,2},{3,-2,2},{0,7,2},{0,0,2}});
 P near=path({{4,3,1},{1,3,1},{-2,0,1},{3,0,1},{3,0,3},{3,3,3},{0,0,0},{3,0,0},{0,3,3},{0,0,3},{3,3,0},{-1,3,0},{2,3,3},{2,-1,3},{-1,2,0},{4,2,0},{1,-1,3},{1,4,3},{4,1,0},{-1,1,0},{3,3,2},{0,-3,2},{0,5,2}});
 assert(seed.size()==24 && covered(seed)==~U(0));
 assert(near.size()==23 && ~covered(near)==((U(1)<<54)|(U(1)<<58)));
 // Positive controls for the same DP (keep a block of the full witness).
 assert(possible(seed,0,2,2));assert(possible(seed,6,9,3));assert(possible(seed,21,23,2));
 int maxk=argc>1?atoi(argv[1]):6;
 for(int mode=0;mode<=1;mode++){
  P v=mode?seed:near;int total=0;
  for(int k=1;k<=maxk;k++){int len=k+mode;
   for(int i=0;i+len<(int)v.size();i++){
    if(possible(v,i,i+len,k)){cerr<<"FOUND mode="<<mode<<" start="<<i<<" len="<<len<<" replacement="<<k<<"\n";return 1;}
    total++;
   }cerr<<"mode="<<mode<<" k="<<k<<" all blocks excluded\n";
  }cerr<<"mode="<<mode<<" exact exclusions="<<total<<"\n";
 }
}
