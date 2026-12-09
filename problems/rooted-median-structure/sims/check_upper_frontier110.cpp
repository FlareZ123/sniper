// Agent 110: exact ancestor-mask layered exclusion (C++17).
// Reads exhaustive rank templates from stdin. No randomized or isomorphism pruning.
#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <string>
#include <stdexcept>
#include <vector>
using namespace std;
using U=uint64_t;
static bool optimal=false;
static inline U bit(int i){return U(1)<<i;}
static inline int first(U x){return __builtin_ctzll(x);}
static inline int last(U x){return 63-__builtin_clzll(x);}
static inline bool one(U x){return x && !(x&(x-1));}
struct Option{U pred,anc;};
struct Domain{int v;vector<Option> options;U all=0;};
struct Tmpl{
 int n,t,p,e,l,H,x,y,v;
 array<int,64> h{},m{};
 array<U,64> allowed{},mandatory{},reqanc{},forbidanc{},anc{},pred{};
 array<U,64> ranks{};
 array<array<int,64>,64> cross{};
 array<vector<int>,64> level;
 U xmask=0,ymask=0,allmask=0;
 uint64_t nodes=0;
 bool read(){
  if(!(cin>>n>>t>>p>>e>>l>>H>>x>>y>>v))return false;
  if(n<1||n>=64||H<1||H>=64)throw runtime_error("mask capacity");
  allmask=(bit(n)-1);
  for(int i=0;i<n;++i){cin>>h[i]>>m[i]>>allowed[i]>>mandatory[i]>>reqanc[i]>>forbidanc[i];if(h[i]<0||h[i]>H)throw runtime_error("rank");level[h[i]].push_back(i);ranks[h[i]]|=bit(i);if(m[i]&1)xmask|=bit(i);if(m[i]&2)ymask|=bit(i);}
  for(auto &r:cross)r.fill(-1);
  int count;cin>>count;for(int z=0;z<count;++z){int a,b,r;cin>>a>>b>>r;cross[a][b]=cross[b][a]=r;}
  if(!cin||level[0]!=vector<int>{0}||level[H]!=vector<int>{v})throw runtime_error("input template");
  anc[0]=1;return true;
 }
 inline bool pairOK(int i,int j,U a,U b)const{
  U c=a&b;if(!c)return false;
  int r=h[last(c)];if(cross[i][j]>=0&&cross[i][j]!=r)return false;
  int d=h[i]+h[j]-2*r;bool unique=one(c&ranks[r]);
  if(d<t&&!unique)return false;
  // Every vertex lies below V. The selected defect has globally minimum
  // excess, then maximum smaller endpoint excess. V is an upper for every pair.
  if(optimal&&d==t&&!unique){
   int excess=H-r-t, balance=min(h[i]-r,h[j]-r);
   if(excess<e||(excess==e&&balance>p))return false;
  }
  if((i==x&&j==y)||(i==y&&j==x))return d==t&&!unique;
  return true;
 }
 inline bool vertexOK(int i,U a)const{
  return (reqanc[i]&a)==reqanc[i]&&!(forbidanc[i]&a)&&(i!=x||a==xmask)&&(i!=y||a==ymask);
 }
 vector<Option> candidates(int i,int r,const array<U,64>& compat)const{
  vector<Option> res;U must=mandatory[i],may=allowed[i];if(must&~may)return res;
  U opt=may&~must;
  for(U o=opt;;o=(o-1)&opt){
   U s=must|o;
   if(s){
    bool ok=true;U a=bit(i);
    for(U q=s;q;q&=q-1){int j=first(q);if(s&~compat[j]){ok=false;break;}a|=anc[j];}
    if(ok&&vertexOK(i,a)){
     for(int j=0;j<level[r][0];++j)if(!pairOK(i,j,a,anc[j])){ok=false;break;}
     if(ok)res.push_back({s,a});
    }
   }
   if(o==0)break;
  }
  return res;
 }
 bool assign(int r,const vector<Domain>& ds,int k,U used,U ux,U uy,const vector<U>& rem,const vector<U>& rx,const vector<U>& ry){
  U cover=ranks[r-1],cx=cover&xmask&~bit(x),cy=cover&ymask&~bit(y);
  if((cover&~(used|rem[k]))||(cx&~(ux|rx[k]))||(cy&~(uy|ry[k])))return false;
  if(k==(int)ds.size()){
   if(used!=cover||(cx&~ux)||(cy&~uy))return false;
   if(r==H&&anc[v]!=allmask)return false;
   return layer(r+1);
  }
  int i=ds[k].v;
  for(auto o:ds[k].options){
   bool ok=true;for(int a=0;a<k;++a){int j=ds[a].v;if(!pairOK(i,j,o.anc,anc[j])){ok=false;break;}}
   if(!ok)continue;
   anc[i]=o.anc;pred[i]=o.pred;
   if(assign(r,ds,k+1,used|o.pred,ux|((m[i]&1)?o.pred:0),uy|((m[i]&2)?o.pred:0),rem,rx,ry))return true;
  }
  return false;
 }
 bool layer(int r){
  if(r>H)return true;
  ++nodes;
  if(level[r].empty()||level[r-1].empty())return false;
  array<U,64> compat{};
  for(int i:level[r-1])for(int j:level[r-1])if(i==j||r==1||one((anc[i]&anc[j])&ranks[r-2]))compat[i]|=bit(j);
  vector<Domain> ds;for(int i:level[r]){Domain d;d.v=i;d.options=candidates(i,r,compat);if(d.options.empty())return false;for(auto o:d.options)d.all|=o.pred;ds.push_back(move(d));}
  stable_sort(ds.begin(),ds.end(),[](auto const&a,auto const&b){return a.options.size()<b.options.size();});
  int k=ds.size();vector<U> rem(k+1),rx(k+1),ry(k+1);
  for(int j=k-1;j>=0;--j){rem[j]=rem[j+1]|ds[j].all;rx[j]=rx[j+1]|((m[ds[j].v]&1)?ds[j].all:0);ry[j]=ry[j+1]|((m[ds[j].v]&2)?ds[j].all:0);}
  return assign(r,ds,0,0,0,0,rem,rx,ry);
 }
};
int main(int argc,char**argv){optimal=(argc==2&&string(argv[1])=="--optimal");ios::sync_with_stdio(false);cin.tie(nullptr);uint64_t count=0,nodes=0;auto start=chrono::steady_clock::now();while(true){Tmpl a;if(!a.read())break;++count;bool sol=a.layer(1);nodes+=a.nodes;if(sol){cout<<"SURVIVING TEMPLATE "<<count<<" n="<<a.n<<" p="<<a.p<<" e="<<a.e<<" l="<<a.l<<"\n";for(int i=0;i<a.n;++i)cout<<i<<" rank="<<a.h[i]<<" pred="<<a.pred[i]<<"\n";return 1;}if(count%100==0)cerr<<"progress "<<count<<" nodes "<<nodes<<"\n";}
cout<<"PASS templates="<<count<<" partial_layers="<<nodes<<" completions=0 elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"s\n";}
