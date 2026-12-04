#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <tuple>
#include <vector>
using namespace std;
using P=array<int,4>; using X=array<int,4>;
struct Vec {array<uint8_t,84> v{}; array<int,4> idx{};int sum=0;};
vector<P> perms; vector<X> H;
void init(){P p={0,1,2,3};do{perms.push_back(p);}while(next_permutation(p.begin(),p.end()));}
void high(P tau){H.clear();for(int a=0;a<4;a++)for(int b=0;b<4;b++)for(int c=0;c<4;c++)for(int d=0;d<4;d++)if(a!=b&&a!=c&&b!=d&&tau[c]!=d)H.push_back({a,b,c,d});assert(H.size()<=84);}
int cntR(X x,P p,P s,P r){auto [a,b,c,d]=x;int n=0;for(int i=0;i<4;i++)if(i!=b&&i!=p[d])for(int j=0;j<4;j++)if(j!=c&&j!=s[d]&&j!=r[i])n++;return n;}
int cntL(X x,P u,P v,P w,P z){auto [a,b,c,d]=x;int n=0;for(int t=0;t<4;t++)if(t!=d)n+=(4-__builtin_popcount((1<<a)|(1<<u[b])|(1<<w[t])))*(4-__builtin_popcount((1<<a)|(1<<v[c])|(1<<z[t])));return n;}
vector<Vec> rs(){vector<Vec> R;for(int p=0;p<24;p++)for(int s=0;s<24;s++)for(int r=0;r<24;r++){Vec e;e.idx={p,s,r,-1};for(size_t k=0;k<H.size();k++){int n=cntR(H[k],perms[p],perms[s],perms[r]);assert(n>=2);e.v[k]=n;e.sum+=n;}R.push_back(e);}return R;}
vector<Vec> ls(){vector<Vec> L;for(int u=0;u<24;u++)for(int v=0;v<24;v++)for(int w=0;w<24;w++)for(int z=0;z<24;z++){Vec e;e.idx={u,v,w,z};for(size_t k=0;k<H.size();k++){int n=cntL(H[k],perms[u],perms[v],perms[w],perms[z]);assert(n>=5);e.v[k]=n;e.sum+=n;}L.push_back(e);}return L;}
int main(){init();for(P tau:vector<P>{{0,1,2,3},{1,0,2,3},{1,0,3,2},{1,2,0,3},{1,2,3,0}}){
 high(tau);auto R=rs();auto L=ls();sort(L.begin(),L.end(),[](auto&a,auto&b){return a.sum<b.sum;});
 int loR=min_element(R.begin(),R.end(),[](auto&a,auto&b){return a.sum<b.sum;})->sum,loL=L.front().sum;
 int best=1512; long long passing=0,all=0;Vec rb,lb;long long multiplicity=0;
 for(auto& r:R){for(auto& l:L){if(5*r.sum+2*l.sum-10*int(H.size())>1512)break;passing++;
 int n=0;for(size_t k=0;k<H.size();k++)n+=int(r.v[k])*l.v[k];
 if(n<best){best=n;rb=r;lb=l;multiplicity=1;}else if(n==best){if(!multiplicity){rb=r;lb=l;}multiplicity++;}}}
 cout<<"tau ";for(int t:tau)cout<<t;cout<<" H="<<H.size()<<" min sums "<<loR<<" "<<loL<<" tested "<<passing<<" best "<<best<<" multiplicity "<<multiplicity<<" p,s,r=";for(int i=0;i<3;i++){for(int x:perms[rb.idx[i]])cout<<x;cout<<' ';}cout<<" u,v,w,z=";for(int i=0;i<4;i++){for(int x:perms[lb.idx[i]])cout<<x;cout<<' ';}cout<<'\n';assert(multiplicity>0);
 }}
