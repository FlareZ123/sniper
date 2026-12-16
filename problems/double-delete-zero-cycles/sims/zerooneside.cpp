#include <bits/stdc++.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;using U=uint64_t;using B=uint8_t;using I=boost::multiprecision::cpp_int;
struct E{B o,a,dt;};E tab[10][256];
void init(){for(int d=1;d<=9;d++)for(int s=0;s<256;s++){int a=d,o=0,dt=0;for(int t=0;t<8;t++){o|=(a>=5)<<t;a=(2*a+((s>>t)&1))%10;if(!a){dt=t+1;break;}}tab[d][s]={(B)o,(B)a,(B)dt};}}
bool tr(U s,int d,int T,U&u){u=0;for(int t=0;t<T;t+=8){auto e=tab[d][(s>>t)&255];u|=U(e.o)<<t;if(e.dt){if(t+e.dt<=T)return false;break;}d=e.a;}if(T<64)u&=(U(1)<<T)-1;return true;}
struct Edge{int v;B d;};
int main(int argc,char**argv){init();int maxT=argc>1?atoi(argv[1]):48;vector<U>states={0};for(int T=1;T<=maxT&&T<=64;T++){vector<U> a;for(U s:states){a.push_back(s);a.push_back(s|(U(1)<<(T-1)));}int N=a.size();unordered_map<U,int>ix;ix.reserve(N*2);for(int i=0;i<N;i++)ix.emplace(a[i],i);vector<vector<Edge>>adj(N),rev(N);size_t edges=0;for(int i=0;i<N;i++)for(int d=1;d<=9;d++){U u;if(!tr(a[i],d,T,u))continue;auto it=ix.find(u);if(it==ix.end())continue;int j=it->second;adj[i].push_back({j,(B)d});rev[j].push_back({i,(B)d});edges++;}
 vector<int> in(N),out(N);vector<B> live(N,1);queue<int> q;
for(int i=0;i<N;i++){in[i]=rev[i].size();out[i]=adj[i].size();if(!in[i])q.push(i);}
while(!q.empty()){int i=q.front();q.pop();if(!live[i])continue;live[i]=0;for(auto e:adj[i])if(live[e.v]&&--in[e.v]==0)q.push(e.v);for(auto e:rev[i])if(live[e.v])--out[e.v];}
states.clear();size_t bad=0;for(int i=0;i<N;i++)if(live[i]){states.push_back(a[i]);if(out[i]!=1)bad++;}cout<<"T="<<T<<" candidates="<<N<<" edges="<<edges<<" live="<<states.size()<<" branching="<<bad<<endl;
if(T!=maxT)continue;
// Sink pruning identifies the two-sided core.
vector<B> core=live;vector<int> o=out;
for(int i=0;i<N;i++)if(core[i]&&!o[i])q.push(i);
while(!q.empty()){int i=q.front();q.pop();if(!core[i])continue;core[i]=0;for(auto e:rev[i])if(core[e.v]&&--o[e.v]==0)q.push(e.v);}
int C=0;for(int i=0;i<N;i++)if(core[i]){++C;int ic=0,oc=0;for(auto e:rev[i])ic+=core[e.v];for(auto e:adj[i])oc+=core[e.v];assert(ic==1&&oc==1);}
vector<I> ways(N);vector<int> dep(N),deg(N);int done=0,md=0;I sum=0,mw=0;
for(int i=0;i<N;i++)if(live[i]){if(core[i]){ways[i]=1;sum++;for(auto e:adj[i])if(live[e.v]&&!core[e.v]){ways[e.v]++;dep[e.v]=1;}}
else{for(auto e:rev[i])if(live[e.v]&&!core[e.v])deg[i]++;if(!deg[i])q.push(i);}}
while(!q.empty()){int i=q.front();q.pop();++done;sum+=ways[i];mw=max(mw,ways[i]);md=max(md,dep[i]);for(auto e:adj[i])if(live[e.v]&&!core[e.v]){ways[e.v]+=ways[i];dep[e.v]=max(dep[e.v],dep[i]+1);if(!--deg[e.v])q.push(e.v);}}
assert(done+C==(int)states.size());cout<<"CORE "<<C<<" DAG "<<done<<" depth "<<md<<" paths "<<sum<<" max_ways "<<mw<<endl;
// Optionally emit (initial prefix, periodic suffix) for all paths; no duplicate carry history paths represent a fixed row.
if(argc>2){function<void(int,string,string)> visit=[&](int i,string pref,string period){cout<<pref<<"/"<<period<<"\n";for(auto e:adj[i])if(live[e.v]&&!core[e.v])visit(e.v,char('0'+e.d)+pref,period);};
for(int i=0;i<N;i++)if(core[i]){string period;int j=i;do{Edge p{-1,0};for(auto e:rev[j])if(core[e.v])p=e;assert(p.v>=0);period.push_back('0'+p.d);j=p.v;}while(j!=i);visit(i,"",period);}}
}
}
