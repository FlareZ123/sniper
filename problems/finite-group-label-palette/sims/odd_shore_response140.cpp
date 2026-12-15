#include <array>
#include <vector>
#include <iostream>
#include <cstdint>
#include <algorithm>
#include <numeric>
#include <tuple>
#include <cstdlib>
using namespace std;
using U64=uint64_t;
struct Edge{int u,v,s;bool gen;};
int parity(int x){return __builtin_popcount((unsigned)x)&1;}
int pc(int x){return __builtin_popcount((unsigned)x);}
int tf(int R){return R^1;}
uint16_t fliprow(uint16_t m){uint16_t k=0;for(int u=0;u<4;u++)for(int v=0;v<4;v++)if(m>>(4*u+v)&1)k|=1u<<(4*tf(u)+tf(v));return k;}
uint16_t accept[4][4];
struct Shape{
 int n,b,c;U64 gm,pm,sm;vector<Edge>e;int d[8]{};int B,C,S,gamma;bool odd_split;
 struct Comp{int ix[8],sz;}; Comp cm[256];
 vector<array<int,2>> bases[2]; // physical low and high masks, first boundary bit zero
 Shape(int n,int b,int c,U64 gm,U64 pm,U64 sm):n(n),b(b),c(c),gm(gm),pm(pm),sm(sm){
  d[0]++;d[b]++;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){U64 k=1ULL<<(i*n+j);if(gm&k){e.push_back({i,j,0,true});d[i]++;d[j]++;}if(pm&k){e.push_back({i,j,int(bool(sm&k)),false});d[i]++;d[j]++;}}
  B=0;C=pc(c);S=0;for(int i=0;i<n;i++){if(!(d[i]&1))abort();B+=d[i]/2;}for(auto x:e)S+=x.s;gamma=(c>>b)&1;
  for(int m=0;m<(1<<n);m++){int p[8];iota(p,p+n,0);auto root=[&](int a){while(p[a]!=a)a=p[a];return a;};for(auto x:e)if(x.gen&&(((m>>x.u)^(m>>x.v))&1)==0)p[root(x.u)]=root(x.v);cm[m].sz=0;int ix[8];fill(ix,ix+n,-1);for(int i=0;i<n;i++){int j=root(i);if(ix[j]<0)ix[j]=cm[m].sz++;cm[m].ix[i]=ix[j];}}
  int sz[8]{};for(int i=0;i<n;i++)sz[cm[0].ix[i]]++;odd_split=false;if(cm[0].sz>1)for(int i=0;i<cm[0].sz;i++)if(sz[i]&1)odd_split=true;
  for(int y=0;y<2;y++){bool seen[65536]{};for(int w=0;w<(1<<(int)e.size());w++){int r[8];for(int i=0;i<n;i++)r[i]=d[i]/2;r[b]+=y;for(int j=0;j<(int)e.size();j++){int z=(w>>j)&1;r[e[j].u]+=z;r[e[j].v]+=z^e[j].s;}int low=0,hi=0;for(int i=0;i<n;i++){low|=(r[i]&1)<<i;hi|=((r[i]>>1)&1)<<i;}int key=low|(hi<<n);if(!seen[key]){seen[key]=1;bases[y].push_back({low,hi});}}}
 }
 uint16_t response(int F,int N,int y)const{
  uint16_t out=0;int rigid=((1<<n)-1)^F;
  for(auto a:bases[y]){int l=a[0]^F, h=a[1]^N^c;const auto &co=cm[l];int ones=0,zeros=0;bool bad=false;for(int w=rigid;w;w&=w-1){int i=__builtin_ctz((unsigned)w);int bit=1<<co.ix[i];if(h>>i&1){if(zeros&bit){bad=true;break;}ones|=bit;}else{if(ones&bit){bad=true;break;}zeros|=bit;}}if(bad)continue;
   int i=1<<co.ix[0],j=1<<co.ix[b];int l0=l&1,l1=(l>>b)&1;
   for(int h0=0;h0<2;h0++){if(h0?(zeros&i):(ones&i))continue;for(int h1=0;h1<2;h1++){if(h1?(zeros&j):(ones&j))continue;if(i==j&&h0!=h1)continue;int R=l0+2*h0,T=l1+2*(h1^gamma);out|=accept[R][T];}}
   if(out==65535)return out;
  }return out;
 }
};
bool closure_good(const array<uint16_t,2>&row,int beta,int gam,bool repeated){
 uint16_t allowed=0;for(int u=0;u<4;u++)for(int v=0;v<4;v++){if(repeated&&u!=v)continue;if(beta==0&&gam==1&&u==v)continue;allowed|=1u<<(4*u+v);}return (row[beta]&allowed)==allowed; // second x obtained by global complement; allowed invariant
}
bool baseline_good(const array<uint16_t,2>&row,int beta,int gam,bool repeated){
 int y=beta^1;auto has=[&](int u,int v){return bool(row[y]>>(4*u+v)&1);};
 for(int l=0;l<2;l++){int k=l^gam;if(repeated){for(int h=0;h<2;h++)if(has(l+2*h,l+2*h))return true;continue;}
  bool all=true;for(int h=0;h<2;h++)for(int j=0;j<2;j++)all&=has(l+2*h,k+2*j);if(all)return true;
  if(l!=0)for(int h=0;h<2;h++)if(has(l+2*h,k)&&has(l+2*h,k+2))return true;
  if(y!=k)for(int j=0;j<2;j++)if(has(l,k+2*j)&&has(l+2,k+2*j))return true;
 }return false;
}
int main(){for(int r=0;r<4;r++)for(int t=0;t<4;t++)for(int u=0;u<4;u++)for(int v=0;v<4;v++)if(r!=u&&t!=v)accept[r][t]|=1u<<(4*u+v);
 int n,b,c;U64 g,p,s;long long counts[2][4]{};int shapes=0;while(cin>>n>>b>>c>>g>>p>>s){Shape sh(n,b,c,g,p,s);shapes++;int lim=1<<n;for(int F=0;F<lim;F++)for(int N=0;N<lim;N++)if(!(F&N)){
  // Flexible type's N bit affects the first charge but not actual residue choices. Both charge parities occur if F nonempty.
  int beta=(sh.B+sh.C+sh.S+pc(F))&1;int alpha0=(sh.C+sh.S+pc(N))&1;
  if(sh.odd_split){for(int rep=0;rep<=(b!=0&&sh.gamma==0);rep++)counts[rep][0]+=F?2:1;continue;}
  // All-order parity completion usually handles these without enumeration. Still compute exact rows for both signs.
  array<uint16_t,2>row{sh.response(F,N,0),sh.response(F,N,1)};
  for(int alpha=0;alpha<2;alpha++){if(!F&&alpha!=alpha0)continue;for(int rep=0;rep<=(b!=0&&sh.gamma==0);rep++){
   if(alpha==beta&&closure_good(row,beta,sh.gamma,rep)){counts[rep][1]++;continue;}
   if(baseline_good(row,beta,sh.gamma,rep)){counts[rep][2]++;continue;}
   counts[rep][3]++;cout<<"BAD n="<<n<<" b="<<b<<" c="<<c<<" g="<<g<<" p="<<p<<" s="<<s<<" F="<<F<<" N="<<N<<" alpha="<<alpha<<" beta="<<beta<<" rep="<<rep<<" rows="<<row[0]<<","<<row[1]<<endl;
  }}
 }if(shapes%50==0)cerr<<"shapes "<<shapes<<endl;}
 cout<<"SHAPES "<<shapes<<"\n";for(int rep=0;rep<2;rep++)cout<<"REP "<<rep<<" split_odd="<<counts[rep][0]<<" closure="<<counts[rep][1]<<" baseline="<<counts[rep][2]<<" bad="<<counts[rep][3]<<"\n";
 return counts[0][3]+counts[1][3]!=0;
}
