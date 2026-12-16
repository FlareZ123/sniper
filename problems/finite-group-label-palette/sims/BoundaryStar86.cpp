// Exact all-order boundary-star response. C++17; keep assertions enabled.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <tuple>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std; using U=uint64_t; constexpr U FULL=~U(0);
int add4(int x,int y){int z=0;for(int i=0;i<4;i++)z|=((((x>>(2*i))&3)+((y>>(2*i))&3))&3)<<(2*i);return z;}
int neg4(int x){int z=0;for(int i=0;i<4;i++)z|=((-((x>>(2*i))&3))&3)<<(2*i);return z;}
int parity(int x){return __builtin_popcount(x&85)%2;}
int rep(int x){return min(x,x^170);}
int ix[256],ad[64][64]; U table[64][8][256]; vector<int> raw;
int idx(int x){return ix[rep(x)];}
U trans(U m,int g){U z=0;for(int i=0;i<8;i++){z|=table[g][i][m&255];m>>=8;}return z;}
U sum(U m,U n){assert((m&1)&&(n&1));if(__builtin_popcountll(m)<__builtin_popcountll(n))swap(m,n);U z=m;while(n){int g=__builtin_ctzll(n);n&=n-1;if(g)z|=trans(m,g);if(z==FULL)break;}return z;}
const int I[6]={2,4,8,6,10,12};
const vector<pair<int,int>> ne={{1,2},{1,3},{2,3}};
// In mode 0, flag means a cheapest cut crosses a known reserve pair.
// A new flag always adds positive cut credit, so satisfied states are absorbing.
// In mode 1, every nonsingleton 3-cut is excluded. A flag can be added
// by a private exterior group with zero cut credit; retain unflagged d=3.
int mode;
int cutstate(int d,bool f){return mode?(d>=4?0:(f?3+d:d)):(d>=3+f?0:(f?2+d:d));}
int extendcut(int st,int k,bool f){if(!st)return 0;bool old=st>=(mode?4:3);int d=old?st-(mode?3:2):st;return cutstate(d+k,old||f);}
struct G{int p,ac,ks,fl,ext,center;bool operator<(const G&o)const{return tie(p,ac,ks,fl,ext,center)<tie(o.p,o.ac,o.ks,o.fl,o.ext,o.center);}};
struct T{array<int,4> n;int P;U m;G g;};
vector<U> patterns,ms;vector<vector<G>> gs;vector<vector<int>> edges;vector<int> order;vector<T> ts;
U maskfor(array<int,4>n,int P){int anchor=0;if(P){int i=0;while(!n[i])i++;anchor=1<<(2*i);}U m=0;for(int a=0;a<=min(n[0],3);a++)for(int b=0;b<=min(n[1],3);b++)for(int c=0;c<=min(n[2],3);c++)for(int d=0;d<=min(n[3],3);d++)if((a+b+c+d)%2==P)m|=U(1)<<idx(add4(a+4*b+16*c+64*d,neg4(anchor)));return m;}
U B;
void init_arithmetic(){fill(ix,ix+256,-1);for(int x=0;x<256;x++)if(!parity(x)&&rep(x)==x){ix[x]=raw.size();raw.push_back(x);}assert(raw.size()==64);for(int a=0;a<64;a++)for(int b=0;b<64;b++)ad[a][b]=idx(add4(raw[a],raw[b]));for(int g=0;g<64;g++)for(int i=0;i<8;i++)for(int m=0;m<256;m++)for(int j=0;j<8;j++)if(m>>j&1)table[g][i][m]|=U(1)<<ad[g][8*i+j];
 B=0;for(int s=0;s<8;s++){int x=__builtin_popcount((unsigned)s);for(int j=0;j<3;j++)if(s>>j&1)x|=1<<(2*(j+1));B|=U(1)<<idx(x);}}
void init(){patterns.clear();ms.clear();gs.clear();edges.clear();order.clear();ts.clear();map<U,set<G>> types;
 for(int a=0;a<=5;a++)for(int b=0;b<=5;b++)for(int c=0;c<=5;c++)for(int d=0;d<=5;d++){
  array<int,4>n={a,b,c,d};int total=a+b+c+d;
  if(total<2||(total==3&&(mode?(n!=array<int,4>{0,1,1,1}):a>0)))continue;
  bool ext=total>=3;G g{};g.ext=ext;g.center=a&&(ext||total>a);
  for(int j=0;j<4;j++)g.p|=(n[j]%2)<<j;
  if(ext)for(int j=1;j<4;j++)g.ac|=min(3,n[j])<<(2*(j-1));
  for(int j=0;j<6;j++){int t=0;for(int i=0;i<4;i++)if(I[j]>>i&1)t+=n[i];int k=min(t,total-t);g.ks|=min(3,k)<<(2*j);
   bool f=ext?(mode?(t>0&&total-t<=t):(a>0&&total-t<=t)):k>0;
   if(f&&(k||(mode&&ext)))g.fl|=1<<j;
  }
  for(int P=0;P<2;P++){U m=maskfor(n,P);types[m].insert(g);if(m==1)assert(total==2&&P==1&&*max_element(n.begin(),n.end())==2);else ts.push_back({n,P,m,g});}
 }
 for(auto &[m,v]:types){patterns.push_back(m);gs.emplace_back(v.begin(),v.end());}
 ms={B};unordered_map<U,int>seen{{B,0}};for(int i=0;i<(int)ms.size();i++){U m=ms[i];edges.emplace_back();for(U a:patterns){U z=sum(m,a);if(z==FULL){edges.back().push_back(-1);continue;}auto it=seen.find(z);if(it==seen.end()){int j=ms.size();seen[z]=j;ms.push_back(z);edges.back().push_back(j);}else edges.back().push_back(it->second);}}
 order.resize(ms.size());iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[](int a,int b){return __builtin_popcountll(ms[a])<__builtin_popcountll(ms[b]);});int n=0;for(auto&v:gs)n+=v.size();cout<<"mode "<<mode<<" masks "<<ms.size()<<" types "<<patterns.size()<<" groups "<<n<<"\n";
 assert(ms.size()==(mode?5469:9174)&&patterns.size()==(mode?370:382)&&n==(mode?1268:1229));
}
// meta bits: parity 0..3; potential active counts 4..9; cut states 10..27;
// exterior 28; nonprivate center reserve 29
uint32_t extend(uint32_t x,const G&g){uint32_t y=(x&15)^g.p;for(int i=0;i<3;i++)y|=min(3,(int)((x>>(4+2*i))&3)+((g.ac>>(2*i))&3))<<(4+2*i);for(int i=0;i<6;i++)y|=extendcut((x>>(10+3*i))&7,(g.ks>>(2*i))&3,(g.fl>>i)&1)<<(10+3*i);y|=(x&((1u<<28)|(1u<<29)))|(g.ext<<28)|(g.center<<29);return y;}
bool terminal(uint32_t x){if((x&15)||!(x>>28&1))return false;for(int j=0;j<6;j++){int q=(x>>(10+3*j))&7;if(q!=0&&(!mode||q!=3))return false;}int a=(x>>4)&3,b=(x>>6)&3,c=(x>>8)&3;return min({a,b,c})>=2&&max({a,b,c})==3;}
pair<U,uint32_t> initial(int E){U m=B;uint32_t x=0;int ac[4]={};for(int j=0;j<3;j++)if(E>>j&1){auto[a,b]=ne[j];array<int,4>n{};n[a]=n[b]=1;m=sum(m,maskfor(n,0));ac[a]++;ac[b]++;x^=(1u<<a)|(1u<<b);}for(int i=1;i<4;i++)x|=ac[i]<<(4+2*(i-1));for(int j=0;j<6;j++){int d=__builtin_popcount((unsigned)I[j]);for(int k=0;k<3;k++)if(E>>k&1)d+=((I[j]>>ne[k].first)^(I[j]>>ne[k].second))&1;x|=cutstate(d,mode&&j>=3)<<(10+3*j);}return {m,x};}
map<int,set<U>> residual;
void run(int E,int expAd,int expMasks){auto[m,x]=initial(E);assert(m!=FULL);int mid=find(ms.begin(),ms.end(),m)-ms.begin();assert(mid<(int)ms.size());vector<unordered_set<uint32_t>> dp(ms.size());dp[mid].insert(x);long long reached=0,ad=0,adcenter=0;set<U> bad;
 for(int i:order){if(dp[i].empty())continue;vector<pair<int,G>> es;for(int k=0;k<(int)patterns.size();k++){int j=edges[i][k];if(j<0)continue;for(G g:gs[k])es.push_back({j,g});}
  vector<uint32_t> q(dp[i].begin(),dp[i].end());for(size_t h=0;h<q.size();h++){uint32_t z=q[h];for(auto&[j,g]:es)if(j==i){uint32_t y=extend(z,g);if(dp[i].insert(y).second)q.push_back(y);}}
  for(uint32_t z:dp[i]){reached++;if(terminal(z)){ad++;adcenter+=(z>>29)&1;bad.insert(ms[i]);}for(auto&[j,g]:es)if(j!=i)dp[j].insert(extend(z,g));}dp[i].clear();
 }
 cout<<"E "<<E<<" reached "<<reached<<" terminal "<<ad<<" center "<<adcenter<<" masks "<<bad.size()<<"\n";assert(ad==expAd&&adcenter==0&&bad.size()==expMasks);residual[E]=bad;
}
int shape_count=0;
void shapes(int E,U target){assert(mode==1);for(int g=1;g<64;g++)assert(trans(target,g)!=target);auto[m,x]=initial(E);vector<int> path;int N=0;auto dfs=[&](auto&&self,U m,uint32_t x,int from)->void{if(m==target&&terminal(x)){N++;shape_count++;vector<array<int,4>> n;for(int i:path){auto t=ts[i];assert(t.P==1);n.push_back(t.n);}if(E==0){assert(n.size()==2&&n[0]==n[1]&&n[0][0]==0&&n[0][1]+n[0][2]+n[0][3]==4&&*max_element(n[0].begin()+1,n[0].end())==2&&*min_element(n[0].begin()+1,n[0].end())==1);}else{assert((E==3&&n==vector<array<int,4>>({{0,2,1,1}})));}cout<<"shape E "<<E<<" ";for(auto v:n){for(int k:v)cout<<k;cout<<"; ";}cout<<"\n";}
 for(int j=from;j<(int)ts.size();j++){auto&t=ts[j];if(t.g.center)continue;U z=sum(m,t.m);if(z==m||(z&~target))continue;path.push_back(j);self(self,z,extend(x,t.g),j);path.pop_back();}};dfs(dfs,m,x,0);assert(N==1);}
int main(){init_arithmetic();mode=0;init();run(0,45,41);run(1,14,14);run(3,3,3);run(7,0,0);mode=1;init();run(0,3,3);run(1,0,0);run(3,1,1);run(7,0,0);for(auto&[E,masks]:residual)for(U m:masks)shapes(E,m);assert(shape_count==4);cout<<"PASS all-order boundary-star restriction and exact no-nonsingleton-cut shapes\n";}
