#include <bits/stdc++.h>
using namespace std;using U=uint64_t;using B=uint8_t;struct E{B o,a,dt;};E tab[10][256];
void init(){for(int d=1;d<=9;d++)for(int s=0;s<256;s++){int a=d,o=0,dt=0;for(int t=0;t<8;t++){o|=(a>=5)<<t;a=(2*a+((s>>t)&1))%10;if(!a){dt=t+1;break;}}tab[d][s]={(B)o,(B)a,(B)dt};}}
bool tr(U s,int d,int T,U&u){u=0;for(int t=0;t<T;t+=8){auto e=tab[d][(s>>t)&255];u|=U(e.o)<<t;if(e.dt){if(t+e.dt<=T)return false;break;}d=e.a;}if(T<64)u&=(U(1)<<T)-1;return true;}
struct Edge{int v;B d;};
int main(int argc,char**argv){init();int maxT=argc>1?atoi(argv[1]):64;vector<U>states={0};for(int T=1;T<=maxT&&T<=64;T++){vector<U> a;for(U s:states){a.push_back(s);a.push_back(s|(U(1)<<(T-1)));}int N=a.size();unordered_map<U,int>ix;ix.reserve(N*2);for(int i=0;i<N;i++)ix.emplace(a[i],i);vector<vector<Edge>>adj(N);vector<vector<int>>rev(N);size_t edges=0;for(int i=0;i<N;i++)for(int d=1;d<=9;d++){U u;if(!tr(a[i],d,T,u))continue;auto it=ix.find(u);if(it==ix.end())continue;int j=it->second;adj[i].push_back({j,(B)d});rev[j].push_back(i);edges++;}
 vector<int> in(N),out(N);vector<B> live(N,1);queue<int> q;
for(int i=0;i<N;i++){in[i]=rev[i].size();out[i]=adj[i].size();if(!in[i]||!out[i])q.push(i);}
while(!q.empty()){int i=q.front();q.pop();if(!live[i])continue;live[i]=0;for(auto e:adj[i])if(live[e.v]&&--in[e.v]==0)q.push(e.v);for(int u:rev[i])if(live[u]&&--out[u]==0)q.push(u);}
states.clear();size_t bad=0;for(int i=0;i<N;i++)if(live[i]){states.push_back(a[i]);if(out[i]!=1)bad++;}cout<<"T="<<T<<" candidates="<<N<<" edges="<<edges<<" live="<<states.size()<<" branching="<<bad<<endl;
if(!bad){vector<B>seen(N);set<string>words;for(int i=0;i<N;i++)if(live[i]&&!seen[i]){string w;int j=i;do{seen[j]=1;Edge next{-1,0};for(auto e:adj[j])if(live[e.v])next=e;assert(next.v>=0);w.push_back('0'+next.d);j=next.v;}while(j!=i);reverse(w.begin(),w.end());string mn=w;for(int j=1;j<(int)w.size();j++)mn=min(mn,w.substr(j)+w.substr(0,j));words.insert(mn);}cout<<"SIMPLE_CYCLES "<<words.size()<<endl;for(auto w:words)cout<<w<<endl;break;}

 }
}
