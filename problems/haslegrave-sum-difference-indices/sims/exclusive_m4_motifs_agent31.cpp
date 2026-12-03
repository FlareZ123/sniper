// Exact cross-difference embeddings of finite {0,1,4} strip motifs.
// ./motifs m4_planar_k5.txt 1 [first=0] [last=all] [cap=500000]
// Rows: catalogue id, 0=excluded / 1=not excluded / -1=unknown, block, nodes.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;using ll=int64_t;using ull=uint64_t;using P=array<ll,5>;
struct Graph{
 int n,h,m=0;vector<vector<int>> adj;vector<ull> mask;vector<pair<int,int>> del;bool connected=false;
 Graph(int h,const vector<pair<int,int>>& del):n(h*2),h(h),adj(n),mask(n),del(del){assert(n<=64);for(int d:{0,1,4})for(int i=0;i<h-d;i++)if(find(del.begin(),del.end(),make_pair(d,i))==del.end()){int j=h+i+d;adj[i].push_back(j);adj[j].push_back(i);mask[i]|=1ULL<<j;mask[j]|=1ULL<<i;m++;}ull seen=1;vector<int> q{0};for(size_t i=0;i<q.size();i++)for(int j:adj[q[i]])if(!(seen>>j&1)){seen|=1ULL<<j;q.push_back(j);}connected=q.size()==(size_t)n;}
 bool side(int v)const{return v>=h;}
};
int short_rank(const Graph&g,int K){
 using U=__uint128_t;vector<vector<int>> eid(g.n,vector<int>(g.n,-1));int m=0;for(int i=0;i<g.h;i++)for(int j:g.adj[i])eid[i][j]=eid[j][i]=m++;vector<U> piv(m);int rank=0;
 auto insert=[&](U a){for(int i=m-1;i>=0;i--)if(a>>i&1){if(!piv[i]){piv[i]=a;rank++;return;}a^=piv[i];}};
 auto go=[&](auto&&self,int r,int v,int len,ull seen,U a)->void{for(int u:g.adj[v]){if(u==r&&len>=3)insert(a^((U)1<<eid[v][u]));else if(u>r&&!(seen>>u&1)&&len<K-1)self(self,r,u,len+1,seen|1ULL<<u,a^((U)1<<eid[v][u]));}};
 for(int r=0;r<g.n;r++)go(go,r,r,0,1ULL<<r,0);return rank;
}
struct Search{
 const Graph&g;P pal;vector<ll> x;ull assigned=0;uint64_t nodes=0,cap;bool timeout=false;int count=0;
 static constexpr int SZ=512;array<ll,SZ> keys[2];array<int,SZ> vals[2];
 Search(const Graph&g,P pal,uint64_t cap):g(g),pal(pal),x(g.n),cap(cap){vals[0].fill(-1);vals[1].fill(-1);}
 static size_t hash(ll a){uint64_t u=(uint64_t)a;u^=u>>33;u*=0xff51afd7ed558ccdULL;u^=u>>33;return u&(SZ-1);}
 int get(bool s,ll a)const{auto h=hash(a);while(vals[s][h]!=-1){if(vals[s][h]>=0&&keys[s][h]==a)return vals[s][h];h=(h+1)&(SZ-1);}return -1;}
 int put(bool s,ll a,int i){auto h=hash(a);while(vals[s][h]!=-1)h=(h+1)&(SZ-1);keys[s][h]=a;vals[s][h]=i;return h;}
 bool allowed(int i,ll a){bool s=g.side(i);if(get(s,a)>=0)return false;ull neighbors=0;for(ll c:pal){int j=get(!s,s?a-c:a+c);if(j>=0){ull b=1ULL<<j;if(!(g.mask[i]&b))return false;neighbors|=b;}}return neighbors==(g.mask[i]&assigned);}
 bool dfs(){if(++nodes>cap){timeout=true;return false;}if(count==g.n)return true;
  int best=-1,nb=6,degree=-1;P poss{};ull rem=(g.n==64?~0ULL:((1ULL<<g.n)-1))&~assigned;
  while(rem){int i=__builtin_ctzll(rem);rem&=rem-1;ull ad=g.mask[i]&assigned;if(!ad)continue;int j=__builtin_ctzll(ad);int na=0;P a{};bool s=g.side(i);for(ll c:pal){ll z=s?x[j]+c:x[j]-c;if(allowed(i,z))a[na++]=z;}
   if(!na)return false;if(na<nb||(na==nb&&(int)g.adj[i].size()>degree)){best=i;nb=na;poss=a;degree=g.adj[i].size();if(nb==1)break;}}
  assert(best>=0);bool s=g.side(best);assigned|=1ULL<<best;count++;bool sat=false;
  for(int j=0;j<nb&&!sat&&!timeout;j++){x[best]=poss[j];int h=put(s,x[best],best);sat=dfs();vals[s][h]=-1;}
  count--;assigned^=1ULL<<best;return sat;
 }
 int run(){assert(g.connected);int root=0;for(int i=1;i<g.n;i++)if(g.adj[i].size()>g.adj[root].size())root=i;x[root]=0;put(g.side(root),0,root);assigned=1ULL<<root;count=1;bool sat=dfs();return sat?1:timeout?-1:0;}
};
vector<Graph> known(){return {Graph(9,{}),Graph(12,{{0,10},{4,5}}),Graph(18,{{0,12},{0,13},{1,2},{1,3}}),Graph(12,{{0,3},{0,7},{4,0},{4,1}}),Graph(15,{{1,6},{1,7}}),Graph(15,{{1,7},{1,8}}),Graph(18,{{0,6},{0,8},{1,10}}),Graph(27,{{0,6},{0,7},{0,18}}),Graph(22,{})};}
vector<P> readp(bool planar,const string&path){ifstream f(path);assert(f);vector<P> out;while(true){P p{};ll a,b;if(!(f>>a))break;if(planar){f>>b;assert(abs(a)<=50&&abs(b)<=50);p[0]=a+100000*b;}else p[0]=a;for(int i=1;i<5;i++){f>>a;if(planar){f>>b;assert(abs(a)<=50&&abs(b)<=50);p[i]=a+100000*b;}else p[i]=a;}assert(set<ll>(p.begin(),p.end()).size()==5);out.push_back(p);}return out;}
int main(int argc,char**argv){string file=argv[1];bool planar=atoi(argv[2]);int start=argc>3?atoi(argv[3]):0;int end=argc>4?atoi(argv[4]):9999999;ull cap=argc>5?stoull(argv[5]):500000;auto ps=readp(planar,file);auto gs=known();for(auto&g:gs)assert(g.connected&&short_rank(g,10)==g.m-g.n+1);
 int ns=0,nu=0,nt=0;ull nodes=0;for(int k=start;k<min(end,(int)ps.size());k++){int res=1,where=-1;ull nn=0;for(int t=0;t<(int)gs.size();t++){Search s(gs[t],ps[k],cap);int z=s.run();nn+=s.nodes;if(z==0){res=0;where=t;break;}if(z==-1)res=-1;}nodes+=nn;ns+=res==1;nu+=res==0;nt+=res==-1;cout<<k<<" "<<res<<" "<<where<<" "<<nn<<"\n";if((k-start+1)%100==0)cerr<<k<<" SAT="<<ns<<" UNSAT="<<nu<<" TIME="<<nt<<" nodes="<<nodes<<endl;}
 cerr<<"FINAL SAT="<<ns<<" UNSAT="<<nu<<" TIME="<<nt<<" nodes="<<nodes<<endl;
}
