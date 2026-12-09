#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <sstream>
#include <vector>
using namespace std;using U=uint64_t;constexpr int K=8,N=1<<K;
struct F{U m;int e,t;array<int,K> adj;vector<int> cs[4];vector<pair<int,int>> twins;};
vector<F> graphs;
void init(const char*file){ifstream in(file);U m;int count=0;while(in>>m){++count;F f{};f.m=m;for(int j=1;j<K;j++)for(int i=0;i<j;i++)if(m>>(j*(j-1)/2+i)&1){f.adj[i]|=1<<j;f.adj[j]|=1<<i;}bool good[N]={true};bool ok=true;for(int s=1;s<N;s++){int a=s&(s-1),v=__builtin_ctz(s);good[s]=good[a]&&(f.adj[v]&a)==a;if(!good[s])continue;int j=__builtin_popcount(s);if(j>=4){ok=false;break;}f.cs[j].push_back(s);}if(!ok)continue;f.e=f.cs[2].size();f.t=f.cs[3].size();if((f.e!=20||f.t!=16)&&(f.e!=21||f.t!=18))continue;for(int i=0;i<K;i++)for(int j=i+1;j<K;j++)if((f.adj[i]&~(1<<j))==(f.adj[j]&~(1<<i)))f.twins.emplace_back(i,j);graphs.push_back(f);}assert(count==12346&&graphs.size()==3);}
using Vec=array<int,K>;
bool intervals(const F&f,const Vec&d,const vector<int>&slots,int k){vector<pair<int,int>> a;for(int s:f.cs[k]){int l=k,u=0;for(int t=s;t;t&=t-1){int v=__builtin_ctz(t);l=max(l,d[v]);u+=d[v];}a.emplace_back(u,l);}sort(a.begin(),a.end());vector<int> x=slots;for(auto [u,l]:a){auto it=lower_bound(x.begin(),x.end(),l);if(it==x.end()||*it>u)return false;x.erase(it);}return true;}
int main(int argc,char**argv){assert(argc==3);init(argv[1]);ifstream in(argv[2]);string l;int np=0;long long dec=0,pass=0;while(getline(in,l)){if(l.rfind("PROFILE ",0))continue;istringstream ss(l);string s,gap,ok;int r,e,t;ss>>s>>r>>e>>t>>gap>>ok;assert(gap=="gap=0");assert((e==20&&t==16)||(e==21&&t==18));vector<int>h[4];int a,x,y,z;while(ss>>s>>a>>x>>y>>z){assert(s==";");for(int i=0;i<x;i++)h[1].push_back(a);for(int i=0;i<y;i++)h[2].push_back(a);for(int i=0;i<z;i++)h[3].push_back(a);}assert(h[1].size()==K&&h[2].size()==e&&h[3].size()==t);for(int k=1;k<=3;k++)sort(h[k].begin(),h[k].end());Vec d;copy(h[1].begin(),h[1].end(),d.begin());++np;for(auto&f:graphs)if(f.e==e&&f.t==t){do{bool can=true;for(auto [i,j]:f.twins)if(d[i]>d[j]){can=false;break;}if(!can)continue;++dec;if(!intervals(f,d,h[2],2)||!intervals(f,d,h[3],3))continue;++pass;cout<<"SURV "<<np<<' '<<f.m;for(int x:d)cout<<' '<<x;cout<<'\n';}while(next_permutation(d.begin(),d.end()));}}cerr<<"TOTAL "<<np<<" decorated "<<dec<<" survive "<<pass<<endl;assert(np==187&&dec==20448&&!pass);}
