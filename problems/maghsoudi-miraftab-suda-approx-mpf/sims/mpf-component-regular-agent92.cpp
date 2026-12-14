#include <algorithm>
#include <utility>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
using namespace std;
using Mask=unsigned;
int pc(Mask x){return __builtin_popcount(x);}
int first(Mask x){assert(x);return __builtin_ctz(x);}
struct Test {
 int n; array<Mask,8> B{},C{}; vector<pair<int,int>> pairs;
 uint64_t all=0, hit=0, lower=0,upper=0,both=0,global=0,excess=0;
 Test(int n):n(n){for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)pairs.push_back({i,j});}
 Mask component(int u){Mask s=1u<<u,old;do{old=s;for(int i=0;i<n;++i)if(s>>i&1)s|=B[i];}while(s!=old);return s;}
 bool regular(Mask s){int d=pc(B[first(s)]);for(int i=0;i<n;++i)if((s>>i&1)&&pc(B[i])!=d)return false;return true;}
 int prod(int i,int j){return pc(B[i]&C[j]);}
 void check(){++all;int u=-1,v=-1,p=0,q=0;for(auto [i,j]:pairs){int a=prod(i,j),b=prod(j,i);if(a==b){if(a>1)return;continue;}if(u>=0||min(a,b)>1)return;u=a>b?i:j;v=a>b?j:i;p=max(a,b);q=min(a,b);}if(u<0)return;++hit;
  Mask U=component(u),V=component(v),R=B[u]&C[v];assert(pc(R)==p);bool ru=regular(U),rv=regular(V);int bu=pc(B[u]),bv=pc(B[v]);
  if(q){++excess;assert(p>=2);assert(!(ru&&rv));return;}
  if(ru||rv){assert(U!=V);assert(!(U&V));}
  array<int,8> x{},z{};for(int i=0;i<n;++i)if(U>>i&1)x[i]=pc(C[i]&V);else if(V>>i&1)z[i]=pc(C[i]&U);
  if(ru){++upper;int b=bu;assert(b==bv+1);for(int j=0;j<n;++j)if(V>>j&1){assert(pc(B[j])==b-(j==v));assert(z[j]==p);}assert(b%2==1);assert(pc(V)%2==1);
   for(int i=0;i<n;++i)if(U>>i&1){assert(x[i]==x[u]||x[i]==x[u]+1);if(R>>i&1)assert(x[i]==x[u]+1);for(int j=0;j<n;++j)if(B[i]>>j&1){bool special=(i==u&&(R>>j&1))||(j==u&&(R>>i&1));assert((x[i]!=x[j])==special);}}
  }
  if(rv){++lower;int r=bv;assert(x[u]==0);Mask positive=0;for(int i=0;i<n;++i)if(U>>i&1){assert(x[i]==0||x[i]==1);if(x[i])positive|=1u<<i;if(R>>i&1)assert(x[i]==1);for(int j=0;j<n;++j)if(B[i]>>j&1){bool special=(i==u&&(R>>j&1))||(j==u&&(R>>i&1));assert((x[i]!=x[j])==special);}}
   for(int i=0;i<n;++i)if(positive>>i&1){int fi=first(C[i]&V);assert(pc(B[i]&positive)==r);array<int,8> multiplicity{};for(int j=0;j<n;++j)if((B[i]&positive)>>j&1)++multiplicity[first(C[j]&V)];for(int j=0;j<n;++j)if(V>>j&1)assert(multiplicity[j]==int(B[fi]>>j&1));}
  }
  if(ru&&rv){++both;assert(p==1&&bu==1&&bv==0&&pc(U)==2&&pc(V)==1);int w=first(R);assert(B[u]==(1u<<w)&&B[w]==(1u<<u));C[w]^=1u<<v;C[v]^=1u<<w;for(int i=0;i<n;++i)for(int j=0;j<n;++j){if(i==u&&j==v)assert(prod(i,j)==0);else assert(prod(i,j)==prod(j,i)&&prod(i,j)<=1);}C[w]^=1u<<v;C[v]^=1u<<w;
   int edges=1;for(auto [i,j]:pairs)if(!((i==u&&j==v)||(i==v&&j==u)))edges+=prod(i,j);assert(edges%2==1);
   bool allreg=true;for(int i=0;i<n;++i)allreg&=regular(component(i));if(allreg){++global;for(auto [i,j]:pairs)if((C[i]>>j&1)&&pc(B[i])!=pc(B[j]))assert((i==w&&j==v)||(i==v&&j==w));for(int i=0;i<n;++i)if(pc(B[i])==1){int mate=first(B[i]);assert(prod(i,mate)==0);for(int j=0;j<n;++j)if(pc(B[j])==1)assert(prod(i,j)==prod(mate,first(B[j])));}}
  }
 }
 void enumerate(int k){if(k==(int)pairs.size()){check();return;}auto [i,j]=pairs[k];enumerate(k+1);B[i]^=1u<<j;B[j]^=1u<<i;enumerate(k+1);B[i]^=1u<<j;B[j]^=1u<<i;C[i]^=1u<<j;C[j]^=1u<<i;enumerate(k+1);C[i]^=1u<<j;C[j]^=1u<<i;}
};
int main(){for(int n=2;n<=6;++n){Test t(n);t.enumerate(0);printf("n=%d colorings=%llu hits=%llu excess=%llu upper=%llu lower=%llu both=%llu global=%llu PASS\n",n,(unsigned long long)t.all,(unsigned long long)t.hit,(unsigned long long)t.excess,(unsigned long long)t.upper,(unsigned long long)t.lower,(unsigned long long)t.both,(unsigned long long)t.global);}}
