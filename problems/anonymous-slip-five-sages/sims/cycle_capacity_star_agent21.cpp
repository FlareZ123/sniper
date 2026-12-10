// Exact cyclic-word capacity branch-and-bound, no floating-point pruning.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
constexpr int NS=243, NV=24, NT=21, NB=4;
struct B {
 array<uint64_t,NB> a{};
 B& operator|=(const B& b){for(int i=0;i<NB;i++)a[i]|=b.a[i];return *this;}
 B& operator&=(const B& b){for(int i=0;i<NB;i++)a[i]&=b.a[i];return *this;}
 friend B operator|(B a,const B&b){return a|=b;}
 friend B operator&(B a,const B&b){return a&=b;}
 friend B operator~(B a){for(auto &x:a.a)x=~x;return a;}
 friend bool operator==(const B&a,const B&b){return a.a==b.a;}
 friend bool operator!=(const B&a,const B&b){return !(a==b);}
 explicit operator bool() const{return a[0]|a[1]|a[2]|a[3];}
 bool hits(const B&b) const{return (a[0]&b.a[0])|(a[1]&b.a[1])|(a[2]&b.a[2])|(a[3]&b.a[3]);}
 int count()const{int s=0;for(auto x:a)s+=__builtin_popcountll(x);return s;}
 void set(int i){a[i/64]|=1ull<<(i%64);}
 int first()const{for(int j=0;j<NB;j++)if(a[j])return 64*j+__builtin_ctzll(a[j]);return -1;}
 int pop(){int i=first();assert(i>=0);a[i/64]&=a[i/64]-1;return i;}
};
using Word=array<int,5>;using Layer=array<B,3>;using Dom=array<B,NV>;
struct Token{int color,type,key;};
struct Edge{int v,i,u,j;};
struct State{Word w;array<int,5>t;int d;};
vector<State>S;vector<Token>T;vector<Edge>E;array<vector<pair<int,int>>,NV>adj;array<int,NV> parity;
array<array<B,NT>,5>BM;array<array<Layer,NT>,5>PR;Layer VM;B FULL;int initial;
int token(int c,int t,int k){return c*7+(t==0?0:1+(t-1)*3+k);}
int cost(Token a,Token b){if(a.color!=b.color)return 3;if((!a.type&&!b.type)||(a.type&&b.type&&a.type!=b.type&&a.key==b.key))return 0;return bool(a.type)+bool(b.type);}
void setup(){
 for(int c=0;c<3;c++){T.push_back({c,0,-1});for(int t=1;t<=2;t++)for(int k=0;k<3;k++)T.push_back({c,t,k});}
 assert(T.size()==NT);
 for(int n=0;n<NS;n++){State s;int q=n;for(int i=4;i>=0;i--){s.w[i]=q%3;q/=3;}s.d=2;
  for(int i=0;i<5;i++){int p=s.w[(i+2)%5],a=s.w[(i+1)%5],b=s.w[(i+4)%5],r=s.w[(i+3)%5];int t=0,k=-1;
   if(p==a&&b==r&&a!=b){t=1;k=3-a-b;}else if(a==b&&p!=a&&p!=r&&a!=r){t=2;k=a;}
   s.t[i]=token(s.w[i],t,k);if(t)--s.d;BM[i][s.t[i]].set(n);
  }
  assert(s.d>=0&&s.d<=2);VM[s.d].set(n);FULL.set(n);S.push_back(s);if(s.w==Word{0,0,0,1,1})initial=n;
 }
 assert(VM[0].count()==60&&VM[1].count()==60&&VM[2].count()==123);
 for(int i=0;i<5;i++)for(int t=0;t<NT;t++)for(int u=0;u<NT;u++){int c=cost(T[t],T[u]);if(c<3)PR[i][t][c]|=BM[i][u];}
 map<array<int,3>,vector<pair<int,int>>> inc;Word p{0,1,2,3,4};int v=0;
 do{if(p[0])continue;int par=0;for(int i=0;i<5;i++)for(int j=0;j<i;j++)par^=p[j]>p[i];parity[v]=par;for(int i=0;i<5;i++)inc[{p[i],p[(i+1)%5],p[(i+2)%5]}].push_back({v,i});v++;}while(next_permutation(p.begin(),p.end()));
 assert(v==NV&&inc.size()==60);
 for(auto &[tr,x]:inc){assert(x.size()==2);auto[v,i]=x[0];auto[u,j]=x[1];assert(parity[v]!=parity[u]);adj[v].push_back({u,i});adj[u].push_back({v,j});E.push_back({v,i,u,j});}
}
Layer layers(int i,int j,const B&d){Layer l;for(int t=0;t<NT;t++)if(d.hits(BM[j][t]))for(int k=0;k<3;k++)l[k]|=PR[i][t][k];l[2]&=~(l[0]|l[1]);l[1]&=~l[0];return l;}
int mincost(const Layer&l,const B&d){for(int k=0;k<3;k++)if(d.hits(l[k]))return k;return 3;}
struct Term{Layer l;int m;};
uint64_t nodes=0,bad=0,cap=0;int depthmax=0,budget;bool aborted=false;chrono::steady_clock::time_point start;
array<int,NV> witness;
bool dfs(Dom D,int dep){++nodes;depthmax=max(depthmax,dep);if(cap&&nodes>cap){aborted=true;return false;}
 if(nodes%1000000==0)cerr<<"nodes "<<nodes<<" depth "<<dep<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 while(true){array<array<Term,6>,NV> terms;array<int,NV>n{};int lb=0;
  for(int v=0;v<NV;v++){int m=mincost(VM,D[v]);if(m==3){++bad;return false;}lb+=m;terms[v][n[v]++]={VM,m};}
  if(lb>budget){++bad;return false;}
  for(auto[v,i,u,j]:E){Layer l=layers(i,j,D[u]);int m=mincost(l,D[v]);if(m==3){++bad;return false;}lb+=m;if(lb>budget){++bad;return false;}
   Layer r=layers(j,i,D[v]);assert(mincost(r,D[u])==m);terms[v][n[v]++]={l,m};terms[u][n[u]++]={r,m};}
  int slack=budget-lb;Dom N;bool change=false;array<array<B,15>,NV> levels{};array<int,NV> gap{};array<int,2> psum{};
  for(int v=0;v<NV;v++){assert(n[v]==6);array<B,15>a{},aa;a[0]=D[v];for(int it=0;it<6;it++){aa={};auto &[l,m]=terms[v][it];for(int k=m;k<3;k++){int q=k-m;if(q>slack)break;for(int s=0;s+q<=slack;s++)aa[s+q]|=a[s]&l[k];}a=aa;}
   int g=0;while(g<=slack&&!a[g])g++;if(g>slack){++bad;return false;}gap[v]=g;psum[parity[v]]+=g;levels[v]=a;}
  if(max(psum[0],psum[1])>slack){++bad;return false;}
  for(int v=0;v<NV;v++){B dom;int lim=slack-psum[parity[v]]+gap[v];for(int s=0;s<=lim;s++)dom|=levels[v][s];if(!dom){++bad;return false;}N[v]=dom;change|=dom!=D[v];}
  if(!change)break;D=N;
 }
 int v=-1,small=NS+1,fixed=-1;for(int k=0;k<NV;k++){int n=D[k].count();if(n<=1)continue;int f=0;for(auto[u,i]:adj[k])if(D[u].count()==1)f++;if(n<small||(n==small&&f>fixed)){v=k;small=n;fixed=f;}}
 if(v<0){int good=0;for(int k=0;k<NV;k++)witness[k]=D[k].first();for(auto[v,i,u,j]:E){auto a=T[S[witness[v]].t[i]],b=T[S[witness[u]].t[j]];assert(a.color==b.color);good+=bool(a.type&&b.type&&a.type!=b.type&&a.key==b.key);}assert(48-2*good<=budget);cout<<"WITNESS "<<good<<" ";for(auto[v,i,u,j]:E)cout<<S[witness[v]].w[i];cout<<endl;return true;}
 for(auto&m:VM){B q=D[v]&m;while(q){int x=q.pop();Dom N=D;N[v]=B{};N[v].set(x);if(dfs(N,dep+1))return true;if(aborted)return false;}}
 return false;
}
int main(int argc,char**argv){setup();budget=argc>1?atoi(argv[1]):2;assert(budget>=0&&budget<=14);if(argc>2)cap=strtoull(argv[2],nullptr,10);Dom D;D.fill(FULL);D[0]=B{};D[0].set(initial);start=chrono::steady_clock::now();bool ok=dfs(D,0);cout<<"budget "<<budget<<" nodes "<<nodes<<" bad "<<bad<<" depth "<<depthmax<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" result "<<(ok?"SAT":aborted?"UNKNOWN":"UNSAT")<<endl;}
