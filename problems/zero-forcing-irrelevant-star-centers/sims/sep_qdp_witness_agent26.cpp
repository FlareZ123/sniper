#define main identical_checker_main
#include "sep_growth_agent26.cpp"
#undef main
#include <unordered_map>
#include <map>
using Sig=array<U,8>;
struct Hash{size_t operator()(const Sig&s)const{size_t h=0;for(U x:s)h^=hash<U>{}(x)+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
struct PairHash{size_t operator()(const pair<U,U>&s)const{return hash<U>{}(s.first)^(hash<U>{}(s.second)+0x9e3779b97f4a7c15ULL+(s.first<<6)+(s.first>>2));}};
int addc[54][54];unordered_map<pair<U,U>,U,PairHash> cache;
U mul(U x,U y){if(x>y)swap(x,y);auto key=make_pair(x,y);auto it=cache.find(key);if(it!=cache.end())return it->second;U z=0;for(U a=x;a;a&=a-1)for(U b=y;b;b&=b-1)z|=U(1)<<addc[first(a)][first(b)];return cache.emplace(key,z).first->second;}
Sig mul(const Sig&a,const Sig&b){Sig s;for(int u=0;u<8;u++)s[u]=mul(a[u],b[u]);return s;}
void prep(){for(int a=0;a<54;a++)for(int b=0;b<54;b++){int v=(a>=27||b>=27)?27:0,p=1;for(int j=0;j<3;j++,p*=3)v+=p*min(2,(a/p)%3+(b/p)%3);addc[a][b]=v;}}
map<Sig,int> profiles(const Type&t){assert(t.k==3);G h(t.h);for(auto[u,v]:t.inside)h.edge(u,v);map<Sig,int> ans;U p[3];for(int b=0;b<3;b++)p[b]=(t.ports>>(b*t.h))&h.all;
 for(U S=0;S<=h.all;S++){Sig s{};U avail=h.all^S;for(U W=avail;;W=(W-1)&avail){int c=(W?27:0)+min(2,pc(p[0]&W))+3*min(2,pc(p[1]&W))+9*min(2,pc(p[2]&W));for(int u=0;u<8;u++){bool ok=true;for(int v=0;v<h.n;v++)if(!(W>>v&1)){int d=pc(h.a[v]&W);for(int b=0;b<3;b++)if(u>>b&1)d+=p[b]>>v&1;if(d==1){ok=false;break;}}if(ok)s[u]|=U(1)<<c;}if(!W)break;}
  auto it=ans.find(s);if(it==ans.end()||pc(S)<it->second)ans[s]=pc(S);
 }return ans;}
bool forces(const Sig&s,int seeds,const G&B){for(int u=0;u<8;u++)if(!(u&seeds)){for(U z=s[u];z;z&=z-1){int c=first(z);if(!u&&c<27)continue;bool good=true;int p=1;for(int b=0;b<3;b++,p*=3)if(!(u>>b&1)&&((c/p)%3+pc(B.a[b]&u)==1)){good=false;break;}if(good)return false;}}return true;}
void run(Type t,int shift,vector<int> expected){G B(3);for(auto[u,v]:t.fixed)B.edge(u,v);auto[c,d,z0]=local_stats(t);assert(z0==2);auto p=profiles(t);unordered_map<Sig,int,Hash> dp,next;Sig id;id.fill(1);dp[id]=0;cout<<"local profiles="<<p.size()<<"\n";cache.clear();for(int m=1;m<=int(expected.size());m++){next.clear();for(auto&[s,c]:dp)for(auto&[q,d]:p){auto v=mul(s,q);auto it=next.find(v);if(it==next.end()||c+d<it->second)next[v]=c+d;}dp.swap(next);int z=100;for(auto&[s,c]:dp)for(int b=0;b<8;b++)if(c+pc(b)<z&&forces(s,b,B))z=c+pc(b);assert(z-shift==expected[m-1]);cout<<"m="<<m<<" Z="<<z-shift<<" aggregate profiles="<<dp.size()<<" cache="<<cache.size()<<"\n";}}
int main(){prep();run(Type{3,6,0,172738,{{1,2}},{{0,1},{1,2},{0,3},{2,4},{0,5}}},0,{4,5,6,7,9,11,13,15}); // k=3
// k=2, use one isolated auxiliary boundary vertex for the fixed-width implementation; subtract its Z contribution.
run(Type{3,6,0,399,{{0,1}},{{0,1},{0,2},{2,3},{2,4},{3,5}}},1,{3,4,5,6,8,10,12,14});cout<<"PASS sharp k=2 cutoff four, k=3 lower bound four\n";}
