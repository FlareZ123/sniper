// g++ -O3 -std=c++17 ternary-seven-fractional-agent46.cpp -o check && ./check 0 5
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <cassert>
using namespace std;
constexpr int N=2187,K=7; const int p3[K+1]={1,3,9,27,81,243,729,2187};
using V=uint16_t; using Mat=array<V,K>;
static uint8_t dig[N][K]; static V addt[N][N],negt[N];
static V prod[N][N],li[N][N],ri[N][N];
V add(V a,V b){return addt[a][b];} V neg(V a){return negt[a];} V scale(V a,int c){return c==0?0:c==1?a:neg(a);}
int mulfield(int a,int b){int c[13]={}; for(int i=0;i<K;i++)for(int j=0;j<K;j++)c[i+j]+=dig[a][i]*dig[b][j]; for(int i=12;i>=7;i--){int z=c[i]%3;c[i-7]+=z;c[i-5]+=2*z;} int r=0;for(int i=0;i<K;i++)r+=(c[i]%3)*p3[i];return r;}
int powfield(int a,int n){int b=1;for(;n;n>>=1,a=mulfield(a,a))if(n&1)b=mulfield(b,a);return b;}
V applymat(const Mat& m,int x){int a=0;for(int i=0;i<K;i++)a=add(a,scale(m[i],dig[x][i]));return a;}
vector<V> kernel(const Mat& m){Mat piv{},rel{}; vector<V> ans;for(int i=0;i<K;i++){int v=m[i],r=p3[i];for(int j=0;j<K;j++)if(dig[v][j]){if(piv[j]){int c=dig[v][j];v=add(v,scale(piv[j],3-c));r=add(r,scale(rel[j],3-c));}else {int c=dig[v][j];piv[j]=scale(v,c);rel[j]=scale(r,c);break;}}if(v==0)ans.push_back(r);}return ans;}
vector<V> span(vector<V> bs){vector<V> s{0};for(V v:bs){int z=s.size();for(int i=0;i<z;i++){s.push_back(add(s[i],v));s.push_back(add(s[i],neg(v)));}}return s;}
int main(int argc,char**argv){for(int a=0;a<N;a++){int x=a,z=0;for(int i=0;i<K;i++){dig[a][i]=x%3;x/=3;z+=((3-dig[a][i])%3)*p3[i];}negt[a]=z;}
for(int a=0;a<N;a++)for(int b=0;b<N;b++){int s=0;for(int i=0;i<K;i++)s+=((dig[a][i]+dig[b][i])%3)*p3[i];addt[a][b]=s;}
for(int x=1;x<N;x++)assert(powfield(x,N-1)==1);
vector<array<int,3>> cubics;for(int a=0;a<3;a++)for(int b=0;b<3;b++)for(int c=1;c<3;c++){bool irr=true;for(int x=0;x<3;x++)if((x*x*x+a*x*x+b*x+c)%3==0)irr=false;if(irr)cubics.push_back({a,b,c});}assert(cubics.size()==8);
// IDs: 0 field, 1..3 Albert, 4 and 5 Coulter-Matthews/Ding-Yuan.
int first=argc>1?atoi(argv[1]):4,last=argc>2?atoi(argv[2]):5;
for(int kind=first;kind<=last;kind++)for(int tp=0;tp<2;tp++){
 auto baseprod=[&](int x,int y){int h=kind==0?0:kind<=3?kind:2;int m=mulfield(x,powfield(y,p3[h])),n=mulfield(y,powfield(x,p3[h]));int z=add(m,n);if(kind>=4){int a=mulfield(powfield(x,3),powfield(y,3)),b=mulfield(x,y);z=add(z,b);z=add(z,kind==4?neg(a):a);}return z;};
 for(int x=0;x<N;x++){Mat m{};for(int j=0;j<K;j++)m[j]=baseprod(x,p3[j]);if(tp){Mat t{};for(int j=0;j<K;j++)for(int i=0;i<K;i++)t[j]+=dig[m[i]][j]*p3[i];m=t;}for(int y=0;y<N;y++)prod[x][y]=applymat(m,y);}
 for(int x=1;x<N;x++){bool seen[N]={};for(int y=0;y<N;y++){int z=prod[x][y];assert(!seen[z]);seen[z]=true;li[x][z]=y;}}
 for(int y=1;y<N;y++){bool seen[N]={};for(int x=0;x<N;x++){int z=prod[x][y];assert(!seen[z]);seen[z]=true;ri[y][z]=x;}}
 long long pairs=0,cubic=0;bool found=false;int maxc=0;long long hist[8]={};
 for(int i=0;i<K;i++)for(int j=i+1;j<K;j++){
  vector<int> xs{p3[i]},ys{p3[j]};for(int a=i+1;a<K;a++)if(a!=j){int sz=xs.size();for(int b=0;b<sz;b++){xs.push_back(xs[b]+p3[a]);xs.push_back(xs[b]+2*p3[a]);}}
  for(int a=j+1;a<K;a++){int sz=ys.size();for(int b=0;b<sz;b++){ys.push_back(ys[b]+p3[a]);ys.push_back(ys[b]+2*p3[a]);}}
  for(int x:xs)for(int y:ys){pairs++;Mat T{},T2{},T3{};for(int u=0;u<K;u++)T[u]=li[x][prod[y][p3[u]]];for(int u=0;u<K;u++){T2[u]=applymat(T,T[u]);T3[u]=applymat(T,T2[u]);}
  for(auto [a,b,c]:cubics){Mat m{};for(int u=0;u<K;u++)m[u]=add(add(T3[u],scale(T2[u],a)),add(scale(T[u],b),scale(p3[u],c)));auto D=kernel(m);if(D.empty())continue;assert(D.size()==3);cubic++;auto E=span({prod[x][D[0]],prod[x][D[1]],prod[x][D[2]]});bool e[N]={};for(int z:E)e[z]=true;vector<V> C;
   for(int z:E){int v=ri[D[0]][z];if(e[prod[v][D[1]]]&&e[prod[v][D[2]]])C.push_back(v);}assert(C.size()>=9);int d=0;for(int s=1;s<(int)C.size();s*=3)d++;assert(p3[d]==(int)C.size());hist[d]++;maxc=max(maxc,d);
   if(d>=3&&!found){found=true;cout<<"WITNESS kind="<<kind<<" transpose="<<tp<<" x="<<x<<" y="<<y<<" D=";for(int z:D)cout<<z<<",";cout<<" C=";for(int z:C)cout<<z<<",";cout<<" E=";for(int z:E)cout<<z<<",";cout<<"\n"<<flush;}
  }
  }
 }
 assert(pairs==99463);assert(!found&&maxc<=2);assert(cubic==(kind==4?30429:kind==5?30744:0));
 cout<<"kind="<<kind<<" transpose="<<tp<<" pairs="<<pairs<<" cubic="<<cubic<<" maxC="<<maxc<<" hist2="<<hist[2]<<" hist3="<<hist[3]<<" hist4="<<hist[4]<<"\n"<<flush;
 }
}
