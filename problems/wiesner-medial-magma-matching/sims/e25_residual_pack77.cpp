#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <numeric>
#include <fstream>
#include <map>
#include <unordered_map>
#include <immintrin.h>
#include <cstring>
using namespace std;
using H=array<int,6>;using A=array<H,6>;using U=uint64_t;using Bits=vector<U>;
int ov(const H&a,const H&b){int z=0;for(int i=0;i<6;i++)z+=min(a[i],b[i]);return z;}
void comps(int k,int r,H&h,vector<H>&out){if(k==5){h[k]=r;out.push_back(h);return;}for(int x=0;x<=r;x++){h[k]=x;comps(k+1,r-x,h,out);}}
struct Domain{
 vector<H> hist;int W;map<H,Bits> cache;int sc;
 Domain(int sc):sc(sc){H h{};comps(0,19,h,hist);hist.erase(remove_if(hist.begin(),hist.end(),[&](const H&h){if(h[0]>sc)return true;for(int z=1;z<6;z++)if(min(6,h[0])+min(4,h[z])>9)return true;return false;}),hist.end());W=(hist.size()+63)/64;}
 const Bits& get(H h){auto it=cache.find(h);if(it!=cache.end())return it->second;Bits v(W);H full=h;full[0]+=6;for(int i=0;i<(int)hist.size();i++){int o=ov(hist[i],full);if(o<=9&&ov(hist[i],h)>0)v[i>>6]|=1ULL<<(i&63);}return cache.emplace(h,move(v)).first->second;}
 vector<int> domain(const A&a,bool star=false){Bits v=get(a[0]);for(int b=1;b<6;b++){const Bits& w=get(a[b]);for(int k=0;k<W;k++)v[k]&=w[k];}vector<int> out;int supports[6]={}, mx[6]={};for(int b=0;b<6;b++)for(int z=0;z<6;z++)if(a[b][z])supports[b]|=1<<z,mx[z]++;
 int need[64]={};for(int s=1;s<64;s++)for(int b=0;b<6;b++)if((supports[b]&s)==supports[b])need[s]++;
 for(int k=0;k<W;k++){U w=v[k];while(w){int i=64*k+__builtin_ctzll(w);w&=w-1;auto&h=hist[i];if(star&&!h[0])continue;bool ok=true;for(int z=0;z<6;z++)if(h[z]>13+mx[z]){ok=false;break;}if(!ok)continue;for(int s=1;s<64;s++)if(need[s]){int t=0;for(int z=0;z<6;z++)if(s>>z&1)t+=h[z];if(t<need[s]){ok=false;break;}}if(ok)out.push_back(i);}}
 return out;}
};
struct Hash {size_t operator()(const vector<int>&v)const{size_t h=1469598103934665603ULL;for(int x:v)h=(h^x)*1099511628211ULL;return h;}};
inline bool empty(const Bits&p){for(U v:p)if(v)return false;return true;}
inline void clear(Bits&p,int i){p[i>>6]&=~(1ULL<<(i&63));}
inline bool has(const Bits&p,int i){return (p[i>>6]>>(i&63))&1;}
inline void set(Bits&p,int i){p[i>>6]|=1ULL<<(i&63);}
int wtfun(int x,int k){return k==7?min(2,x)+min(3,x)+min(6,x):min(k,x);}
struct SGraph{
 const Domain&d; vector<int> ids;int n,L;vector<Bits> adj;vector<int> degree,ord,wt;uint64_t nodes=0,limit;bool limited=false;
 SGraph(const Domain&d,const vector<int>&v,const vector<Bits>&GA,uint64_t limit):d(d),ids(v),n(v.size()),L((n+63)/64),adj(n,Bits(L)),degree(n),ord(n),wt(n),limit(limit){
  vector<pair<int,U>> words;for(int j:ids){if(words.empty()||words.back().first!=(j>>6))words.push_back({j>>6,0});words.back().second|=1ULL<<(j&63);}
  for(int i=0;i<n;i++){int off=0;for(auto [w,m]:words){U v=_pext_u64(GA[ids[i]][w],m);int k=__builtin_popcountll(m);degree[i]+=__builtin_popcountll(v);adj[i][off>>6]|=v<<(off&63);if((off&63)+k>64)adj[i][(off>>6)+1]|=v>>(64-(off&63));off+=k;}}
  iota(ord.begin(),ord.end(),0);sort(ord.begin(),ord.end(),[&](int i,int j){if(degree[i]!=degree[j])return degree[i]>degree[j];return i<j;});
 }
 Bits initial()const{Bits p(L,~0ULL);if(n&63)p.back()=(1ULL<<(n&63))-1;return p;}
 array<int,7> rootbound(){array<int,7>b{};auto rem=initial();while(!empty(rem)){auto avail=rem;int m=0;for(int i:ord)if(has(avail,i)){m=max(m,d.hist[ids[i]][0]);clear(rem,i);clear(avail,i);for(int w=0;w<L;w++)avail[w]&=~adj[i][w];}for(int k=1;k<=7;k++)b[k-1]+=wtfun(m,k);}return b;}
 bool dfs(Bits p,int target){if(target<=0)return true;if(limit&&nodes>=limit){limited=true;return true;}nodes++;vector<int> vs,bd;auto rem=p;int base=0;while(!empty(rem)){auto av=rem;int m=0;for(int i:ord)if(has(av,i)){m=max(m,wt[i]);vs.push_back(i);bd.push_back(base+m);clear(rem,i);clear(av,i);for(int w=0;w<L;w++)av[w]&=~adj[i][w];}base+=m;}
  for(int t=(int)vs.size()-1;t>=0;t--){if(bd[t]<target)return false;int i=vs[t];if(!has(p,i))continue;if(wt[i]>=target)return true;Bits q(L);for(int w=0;w<L;w++)q[w]=p[w]&adj[i][w];if(!empty(q)&&dfs(move(q),target-wt[i]))return true;clear(p,i);}return false;
 }
 bool exists(int k,int target){for(int i=0;i<n;i++)wt[i]=wtfun(d.hist[ids[i]][0],k);return dfs(initial(),target);}
};
int main(int argc,char**argv){if(argc<3)return 1;int sc=atoi(argv[1]);Domain d(sc);int n=d.hist.size(),W=d.W;vector<Bits> GA(n);vector<int> star;for(int i=0;i<n;i++)if(d.hist[i][0]){star.push_back(i);GA[i].resize(W);}for(int i:star)for(int j:star){if(j>=i)break;int o=ov(d.hist[i],d.hist[j]);if(o>=1&&o<=9){ // includes the proven at-most-one star >=6 constraint
 if(d.hist[i][0]>=6&&d.hist[j][0]>=6)continue;
 set(GA[i],j);set(GA[j],i);}}
 cerr<<"PREP "<<n<<" stars "<<star.size()<<'\n';
 ifstream in(argv[2]);A a;long long t=0,ex=0,root=0,hit=0,yes=0,limit=0,nodes=0;unordered_map<vector<int>,array<int,7>,Hash>cache;const uint64_t lim=argc>3?strtoull(argv[3],nullptr,10):1000000;while(in>>a[0][0]){for(int j=1;j<36;j++)in>>a[j/6][j%6];auto v=d.domain(a,true);int dem[7]={};vector<int> q;for(auto&h:a)q.push_back(h[0]);sort(q.begin(),q.end(),greater<int>());for(int k=0;k<6;k++)dem[k]=q[k]+(k?dem[k-1]:0);dem[6]=dem[1]+dem[2]+dem[5];bool excluded=false;auto it=cache.find(v);if(it!=cache.end()){for(int k=0;k<7;k++)if(it->second[k]<dem[k]){excluded=true;break;}if(excluded)hit++;}
 if(!excluded){SGraph g(d,v,GA,lim);auto b=it==cache.end()?g.rootbound():it->second;for(int k=0;k<7;k++)if(b[k]<dem[k]){excluded=true;root++;break;}if(!excluded){vector<int>ks{0,1,2,3,4,5,6};sort(ks.begin(),ks.end(),[&](int a,int c){return double(b[a])/max(1,dem[a])<double(b[c])/max(1,dem[c]);});for(int k:ks){if(!g.exists(k+1,dem[k])){excluded=true;b[k]=dem[k]-1;break;}if(g.limited){limit++;break;}}}nodes+=g.nodes; if(cache.size()<100000)cache[v]=b;}
 t++;if(excluded)ex++;else{yes++;for(auto&h:a)for(int x:h)cout<<x<<' ';cout<<'\n';}if(t%1000==0)cerr<<"PROGRESS "<<t<<" ex "<<ex<<" remain "<<yes<<" root "<<root<<" hits "<<hit<<" nodes "<<nodes<<" limits "<<limit<<'\n';}
 cerr<<"TOTAL "<<t<<" ex "<<ex<<" remain "<<yes<<" root "<<root<<" hits "<<hit<<" nodes "<<nodes<<" limits "<<limit<<'\n';}
