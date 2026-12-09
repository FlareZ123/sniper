#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std; using ll=long long;
int p,N; vector<vector<int>> E; vector<int> c,mask; vector<array<unsigned short,4>> countc; ll nodes; int maxd;
void assign_color(int v,int d){c[v]=d;for(int u:E[v]){if(++countc[u][d]==1)mask[u]|=1<<d;}}
void unassign_color(int v,int d){c[v]=-1;for(int u:E[v]){if(--countc[u][d]==0)mask[u]&=~(1<<d);}}
bool dfs(int depth,int used){++nodes;maxd=max(maxd,depth);if(depth==N)return true;int v=-1,best=-1;for(int i=0;i<N;i++)if(c[i]<0){int sat=__builtin_popcount((unsigned)mask[i]);if(sat==4)return false;int score=sat*1000;for(int j:E[i])if(c[j]<0)score+=1+__builtin_popcount((unsigned)mask[j]);if(score>best){best=score;v=i;}}int possible=((1<<min(4,used+1))-1)&~mask[v];while(possible){int d=__builtin_ctz((unsigned)possible);possible&=possible-1;assign_color(v,d);if(dfs(depth+1,max(used,d+1)))return true;unassign_color(v,d);}return false;}
void check_graph(int prime,int b,ll expected){p=prime;N=p*p;set<pair<int,int>>S;int u=1,v=0;do{S.insert({u,v});S.insert({(p-u)%p,(p-v)%p});int nu=(p-v)%p,nv=(u-b*v)%p;if(nv<0)nv+=p;u=nu;v=nv;}while(u!=1||v!=0);
 E.assign(N,{});for(int i=0;i<p;i++)for(int j=0;j<p;j++)for(auto [x,y]:S)E[i*p+j].push_back((i+x)%p*p+(j+y)%p);c.assign(N,-1);mask.assign(N,0);countc.assign(N,{});nodes=0;maxd=0;
 assign_color(0,0);assign_color(E[0][0],1);assert(!dfs(2,2));assert(nodes==expected);cout<<"p="<<p<<" degree="<<S.size()<<" no four-coloring, nodes="<<nodes<<" depth="<<maxd<<"\n";}
void check_torus(){
 const int p=13,D=157,N=4826809,I=(N-1)/D;assert(I*D==N-1);
 vector<int> g={1,9,2,10,2,9};vector<array<int,13>> hist(I);vector<int> tr(6);tr[0]=6;
 for(int k=1;k<6;k++){int t=-k*g[6-k];for(int j=1;j<k;j++)t-=g[6-j]*tr[k-j];tr[k]=(t%p+p)%p;}
 array<int,6> v={1,0,0,0,0,0};vector<bool> seen(N);
 for(int i=0;i<N-1;i++){int code=0,t=0;for(int j=5;j>=0;j--){code=code*p+v[j];t+=v[j]*tr[j];}assert(code&&!seen[code]);seen[code]=true;hist[i%I][t%p]++;
  auto w=v;int last=v[5];for(int j=5;j>=0;j--)w[j]=((j?v[j-1]:0)-last*g[j]+p*p)%p;
  last=w[5];for(int j=0;j<6;j++)v[j]=((j?w[j-1]:0)-last*g[j]+2*v[j]+p*p)%p;
 }
 assert((v==array<int,6>{1,0,0,0,0,0}));
 vector<ll> cs={1000000,885457,568065,120537,-354604,-748510,-970941,-970941,-748510,-354604,120537,568065,885457};
 ll mx=-1;int who=-1;for(int i=0;i<I;i++){ll n=0,s=0;for(int j=0;j<p;j++){s+=hist[i][j];for(int k=0;k<p;k++)n+=ll(hist[i][j])*hist[i][k]*cs[(j-k+p)%p];}assert(s==D);if(n>mx)mx=n,who=i;}
 assert(mx==1843030380LL&&who==2324&&9*mx<1000000LL*D*D);
 cout<<"p=13 cosets="<<I<<" squared numerator="<<mx<<" denominator="<<1000000LL*D*D<<"\n";
}
int main(){check_graph(11,5,1369);check_graph(13,5,114176);check_graph(17,4,10708);check_graph(19,13,182270);check_torus();}
