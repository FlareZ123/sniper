#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>
using namespace std;
constexpr int N=15,F=(1<<N)-1;
using Block=array<int,3>; using Blocks=vector<Block>;
struct STS {
 int q[N][N]{};
 STS(const Blocks &b){assert(b.size()==35);for(int i=0;i<N;++i)for(int j=0;j<N;++j)q[i][j]=(i==j?i:-1);for(auto t:b)for(int i=0;i<3;++i){int u=t[i],v=t[(i+1)%3],w=t[(i+2)%3];assert(u>=0&&u<N&&v>=0&&v<N&&w>=0&&w<N&&q[u][v]==-1);q[u][v]=q[v][u]=w;}for(int i=0;i<N;++i)for(int j=0;j<N;++j)assert(q[i][j]>=0);}
 Blocks blocks()const{Blocks b;for(int i=0;i<N;++i)for(int j=i+1;j<N;++j)if(q[i][j]>j)b.push_back({i,j,q[i][j]});assert(b.size()==35);return b;}
};
struct Canon {
 const STS& s; string best;
 void rec(array<int,N> order,int len,int mask){
  for(int j=1;j<len;++j)for(int i=0;i<j;++i){int v=s.q[order[i]][order[j]];if(!(mask>>v&1)){order[len++]=v;mask|=1<<v;}}
  if(len==N){array<int,N> inv;for(int i=0;i<N;++i)inv[order[i]]=i;string code;code.reserve(105);for(int j=1;j<N;++j)for(int i=0;i<j;++i)code.push_back('a'+inv[s.q[order[i]][order[j]]]);if(best.empty()||code<best)best=code;return;}
  for(int v=0;v<N;++v)if(!(mask>>v&1)){order[len]=v;rec(order,len+1,mask|(1<<v));}
 }
 string get(){rec({},0,0);return best;}
};
Blocks fromcode(const string& code){Blocks b;int k=0;for(int j=1;j<N;++j)for(int i=0;i<j;++i){int v=code[k++]-'a';if(v>j)b.push_back({i,j,v});}sort(b.begin(),b.end());assert(b.size()==35);return b;}
vector<Blocks> switches(const Blocks& b){vector<Blocks> out;int bm[35];for(int i=0;i<35;++i)bm[i]=(1<<b[i][0])|(1<<b[i][1])|(1<<b[i][2]);for(int i=0;i<35;++i)for(int j=i+1;j<35;++j)for(int k=j+1;k<35;++k)for(int l=k+1;l<35;++l){int u=bm[i]|bm[j]|bm[k]|bm[l];if(__builtin_popcount((unsigned)u)!=6)continue;int deg[N]={};for(int p:{i,j,k,l})for(int v:b[p])++deg[v];bool good=true;for(int v=0;v<N;++v)if(deg[v]!=0&&deg[v]!=2)good=false;if(!good)continue;bool covered[N][N]{};set<Block> old;for(int p:{i,j,k,l}){old.insert(b[p]);auto t=b[p];for(int r=0;r<3;++r){int a=t[r],c=t[(r+1)%3];covered[a][c]=covered[c][a]=true;}}
 Blocks alt;for(int a=0;a<N;++a)for(int c=a+1;c<N;++c)if(covered[a][c])for(int d=c+1;d<N;++d)if(covered[a][d]&&covered[c][d]&&!old.count({a,c,d}))alt.push_back({a,c,d});assert(alt.size()==4);Blocks nb;for(int p=0;p<35;++p)if(!old.count(b[p]))nb.push_back(b[p]);nb.insert(nb.end(),alt.begin(),alt.end());sort(nb.begin(),nb.end());STS check(nb);out.push_back(nb);}
 return out;}
Blocks pg(){Blocks b;for(int i=1;i<=15;++i)for(int j=i+1;j<=15;++j)if((i^j)>j)b.push_back({i-1,j-1,(i^j)-1});return b;}
Blocks bose(){Blocks b;for(int x=0;x<5;++x)b.push_back({3*x,3*x+1,3*x+2});for(int x=0;x<5;++x)for(int y=x+1;y<5;++y)for(int i=0;i<3;++i){Block t={3*x+i,3*y+i,3*((3*(x+y))%5)+(i+1)%3};sort(t.begin(),t.end());b.push_back(t);}sort(b.begin(),b.end());return b;}
int main(){map<string,int> id;vector<string> codes;vector<set<int>> adj;auto add=[&](const Blocks& b){STS s(b);string code=Canon{s}.get();auto [it,fresh]=id.emplace(code,id.size());if(fresh){codes.push_back(code);adj.emplace_back();}return it->second;};add(pg());int bid=add(bose());cerr<<"Bose id "<<bid<<" Pasches "<<switches(bose()).size()<<'\n';for(size_t i=0;i<codes.size();++i){auto b=fromcode(codes[i]);auto s=switches(b);for(auto nb:s){int j=add(nb);if(j!=(int)i)adj[i].insert(j);}cerr<<"processed "<<i<<" classes "<<codes.size()<<" degree "<<adj[i].size()<<" Pasches "<<s.size()<<'\n';}for(size_t i=0;i<codes.size();++i){cout<<i<<' '<<codes[i]<<' ';for(auto j:adj[i]){assert(adj[j].count(i));cout<<j<<',';}cout<<'\n';}}
