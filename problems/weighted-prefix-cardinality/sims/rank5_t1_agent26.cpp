// Literal Sardinas-Patterson checker. Word encoding: sentinel 1, then a=0,b=1.
// Outputs exact core capacities or a weighted pair-incompatibility coloring bound.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using W=int;
int len(W w){return 31-__builtin_clz((unsigned)w);}
int bc(W w){return __builtin_popcount((unsigned)w)-1;}
int ac(W w){return len(w)-bc(w);}
W word(int a,int c){W w=1;for(int i=0;i<a;++i)w<<=1;w=w*2+1;for(int i=0;i<c;++i)w<<=1;return w;}
W trim(W w){int l=len(w);while((w&1)&&l){w>>=1;--l;}while(l&&((w>>(l-1))&1)){w^=1<<l;--l;}return w;}
W cmp(W x,W y){int a=len(x),b=len(y);if(a>b){swap(a,b);swap(x,y);}int k=b-a;if((y>>k)!=x)return 0;return (1<<k)|(y&((1<<k)-1));}
struct SP {
 array<unsigned,4096> mark{};unsigned epoch=0;vector<W> q;
 bool push(W x){if(x==1)return false;if(x&&mark[x]!=epoch){assert(x>0&&x<4096);mark[x]=epoch;q.push_back(x);}return true;}
 bool add(const vector<W>& C,const vector<W>& R,W w,vector<W>* res=nullptr){++epoch;q.clear();for(W r:R)assert(push(r));
  for(W v:C)if(!push(cmp(v,w)))return false;
  for(W r:R)if(!push(cmp(r,w)))return false;
  for(size_t p=R.size();p<q.size();++p){W r=q[p];if(!push(cmp(r,w)))return false;for(W v:C)if(!push(cmp(r,v)))return false;}
  if(res)*res=q;return true;
 }
} sp;
vector<W> low,high,base;int bases=0;
void emit(const vector<W>& R){
 ++bases;map<W,int> groups;for(W w:high)if(sp.add(base,R,w))groups[trim(w)]|=1<<bc(w);
 for(W v:base)cout<<v<<' ';cout<<"0";for(auto [core,bmask]:groups)cout<<' '<<core<<':'<<bmask;cout<<'\n';
}
void dfs(int i,const vector<W>& R){emit(R);for(int k=i;k<(int)low.size();++k){vector<W> S;if(sp.add(base,R,low[k],&S)){base.push_back(low[k]);dfs(k+1,S);base.pop_back();}}}
void pool(int S){assert(S<=7);for(int n=3;n<=5+S;++n)for(W w=1<<n;w<1<<(n+1);++w)if(ac(w)>=1&&ac(w)<=5&&bc(w)>=2&&bc(w)<=S)high.push_back(w);}
int g(int r,int k){if(k<0)return 0;int x=1;for(int z=0;z<k;++z)x*=3;if(!r)return x;int sum=x,bin=1;for(int v=1;v<=k;++v){bin=bin*(v+r-1)/v;x/=3;sum+=bin*x;}return sum;}
int cost(int a,int j,int k){return a<j?g(j-a,k):(1<<(a-j))*g(0,k-a+j);}
int main(int argc,char** argv){
 if(argc==1){for(int a=1;a<=5;++a)for(int i=0;i<=a;++i)if(word(i,a-i)!=5)low.push_back(word(i,a-i));pool(7);base={3};vector<W> R;assert(sp.add(base,{},5,&R));base.push_back(5);dfs(0,R);cerr<<"bases="<<bases<<" candidates="<<high.size()<<"\n";return 0;}
 assert(argc>=5);int j=atoi(argv[1]),s=atoi(argv[2]);vector<W> C,R;
 for(int i=3;i<argc;++i){W w=atoi(argv[i]);vector<W>S;assert(sp.add(C,R,w,&S));C.push_back(w);R=S;}
 pool(s);vector<W> V;for(W w:high)if(cost(ac(w),j,s-bc(w))>0&&sp.add(C,R,w))V.push_back(w);
 int N=V.size();vector<vector<unsigned char>> edge(N,vector<unsigned char>(N));vector<int> scores(N),ids(N);iota(ids.begin(),ids.end(),0);
 for(int u=0;u<N;++u){scores[u]=cost(ac(V[u]),j,s-bc(V[u]));vector<W>S;assert(sp.add(C,R,V[u],&S));C.push_back(V[u]);for(int v=0;v<u;++v)if(trim(V[u])!=trim(V[v])&&sp.add(C,S,V[v]))edge[u][v]=edge[v][u]=1;C.pop_back();}
 // Every feasible extension is a clique. Partition into independent sets.
 sort(ids.begin(),ids.end(),[&](int a,int b){return scores[a]>scores[b];});vector<vector<int>> colors;vector<int> maxw;
 for(int v:ids){size_t i=0;for(;i<colors.size();++i){bool ok=true;for(int u:colors[i])if(edge[v][u]){ok=false;break;}if(ok)break;}if(i==colors.size()){colors.emplace_back();maxw.push_back(0);}colors[i].push_back(v);maxw[i]=max(maxw[i],scores[v]);}
 cout<<accumulate(maxw.begin(),maxw.end(),0)<<' '<<N<<' '<<colors.size()<<'\n';
}
