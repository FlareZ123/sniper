// Exact finite checks for the recursive layered complete mapping construction.
// C++20. No search heuristic and no floating point arithmetic.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using Map=std::array<int,8>;
using Four=std::array<int,4>;
struct Masks { std::array<uint64_t,8> f{},r{}; };
std::vector<Map> maps;
std::vector<Masks> tab;
constexpr Four omega{0,2,3,1};
constexpr int N=48;
int mul8(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a=((a<<1)^((a&4)?11:0))&7;}return c;}
Map linear(int a,int b,int c){Map v;for(int x=0;x<8;x++)v[x]=(x&1?a:0)^(x&2?b:0)^(x&4?c:0);return v;}
bool complete(const Map&v){int m=0,s=0;for(int x=0;x<8;x++){m|=1<<v[x];s|=1<<(x^v[x]);}return m==255&&s==255;}
int id(const Map&v){auto it=std::find(maps.begin(),maps.end(),v);assert(it!=maps.end());return int(it-maps.begin());}
int scalar(int a){Map v;for(int x=0;x<8;x++)v[x]=mul8(a,x);return id(v);}
int index(int a,int b,int c){return (a*N+b)*N+c;}
void setup(){
 std::vector<Map> bases;
 for(int a=1;a<8;a++)for(int b=1;b<8;b++)for(int c=1;c<8;c++){
  auto v=linear(a,b,c);int mask=0;for(int y:v)mask|=1<<y;if(mask==255)bases.push_back(v);
  if(complete(v))maps.push_back(v);
 }
 assert(bases.size()==168&&maps.size()==N);
 // Exhaust all 8! permutations: every complete mapping is affine.
 Map v;std::iota(v.begin(),v.end(),0);int num=0;
 do {if(complete(v)){num++;Map w;for(int x=0;x<8;x++)w[x]=v[x]^v[0];assert(w==linear(w[1],w[2],w[4]));id(w);}}while(std::next_permutation(v.begin(),v.end()));
 assert(num==384);
 // Explicit simultaneous-conjugation coverage by the two representatives.
 std::set<int> cover;for(int a:{scalar(2),scalar(3)})for(auto p:bases){Map inv,w;for(int x=0;x<8;x++)inv[p[x]]=x;for(int x=0;x<8;x++)w[x]=p[maps[a][inv[x]]];cover.insert(id(w));}
 assert(cover.size()==N);
 // For ordered layers A,B,C, all 64 inputs partition into error masks.
 tab.resize(N*N*N);
 for(int a=0;a<N;a++)for(int b=0;b<N;b++)for(int c=0;c<N;c++){
  auto&T=tab[index(a,b,c)];for(int x=0;x<8;x++)for(int y=0;y<8;y++){
   int e=maps[c][x^maps[a][x]^maps[b][y]]^x^y^maps[b][y];
   T.f[e]|=uint64_t(1)<<(8*x+y);T.r[e]|=uint64_t(1)<<(8*y+x);
  }
 }
 std::cout<<"PASS 384 affine complete mappings; 48 linear parts, two conjugacy classes cover all\n";
}
int cost(const Four&z,const Four&p){int v=0;
 for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){
  int w=omega[i^j],k=i^w,l=j^w;
  int d1=p[j]^maps[z[k]][p[i]^p[j]]^p[k],d2=p[i]^maps[z[l]][p[i]^p[j]]^p[l];
  uint64_t a=tab[index(z[i],z[j],z[k])].f[d1],b=tab[index(z[j],z[i],z[l])].r[d2];
  v+=192-2*(std::popcount(a)+std::popcount(b))+std::popcount(a&b);
 }
 return v;
}
int literal_cost(const Four&z,const Four&p){int v=0;
 for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int x=0;x<8;x++)for(int y=0;y<8;y++){
  int tx=maps[z[i]][x]^p[i],ty=maps[z[j]][y]^p[j],u=x^y,w=tx^ty;
  int k=i^omega[i^j],l=j^omega[i^j];
  int n=((maps[z[k]][x^w]^p[k])==(ty^u))+((maps[z[l]][y^w]^p[l])==(tx^u));
  v+=(n==0?3:n==1?1:0);
 }
 return v;
}
void census(){
 std::array<int,N> orb;for(int a=0;a<N;a++){Map b,c;for(int x=0;x<8;x++)b[x^maps[a][x]]=x;for(int x=0;x<8;x++)c[x^b[x]]=x;orb[a]=std::min({a,id(b),id(c)});}
 int m=10000;long long n=0;for(int a:{scalar(2),scalar(3)})for(int b=0;b<N;b++)for(int c=0;c<N;c++)for(int d=0;d<N;d++){
  Four z{a,b,c,d};int w=0;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)if(z[i]!=z[j])w+=orb[z[i]]==orb[z[j]]?3:2;
  int hom=cost(z,{0,0,0,0});assert(15*(1008-hom)<=336*w);
  for(int x=0;x<8;x++)for(int y=0;y<8;y++){
   int v=cost(z,{0,0,x,y});assert(v>=672);assert(15*(960-v)<=288*w);m=std::min(m,v);n++;
  }
 }
 assert(n==14155776&&m==672);
 std::cout<<"PASS "<<n<<" normalized affine quadruples; local minimum "<<m<<"; both potential inequalities\n";
 Four p{0,0,0,0};std::array<int,3> pal{scalar(2),scalar(4),scalar(6)};
 for(int a=0;a<3;a++)for(int b=0;b<3;b++)for(int c=0;c<3;c++)for(int d=0;d<3;d++){
  Four z{pal[a],pal[b],pal[c],pal[d]};int q=std::set<int>(z.begin(),z.end()).size();int v=cost(z,p);
  assert(v==literal_cost(z,p));assert(v==(q==1?1008:q==2?966:672));
 }
 std::cout<<"PASS all 81 literal scalar patterns; line costs 1008, 966, 672\n";
}
int om(int x){int r=0;for(int i=0;x;i+=2,x>>=2)r|=omega[x&3]<<i;return r;}
int color(int x,int k){for(int i=k-1;i>=0;i--){int a=x>>(2*i)&3;if(a==0)return 0;if(a==2)return 1;if(a==3)return 2;}return 0;}
void construction(){
 constexpr std::array<int,3> pal{2,4,6};
 for(int k=1;k<=4;k++){
  int L=1<<(2*k),K=8*L;std::vector<int>T(K);std::set<int>a,b;
  for(int x=0;x<K;x++){int u=x>>3,v=x&7;T[x]=(om(u)<<3)^mul8(pal[color(u,k)],v);a.insert(T[x]);b.insert(x^T[x]);}
  assert(int(a.size())==K&&int(b.size())==K);
  std::array<long long,3> h{};
  for(int x=0;x<K;x++)for(int y=x+1;y<K;y++){int u=x^y,v=T[x]^T[y];int n=(T[x^v]==(T[y]^u))+(T[y^v]==(T[x]^u));h[n]++;}
  assert(h[1]%3==0&&h[2]%6==0);long long n23=h[0]+h[1]/3;
  assert(15*n23==308LL*L*L+112);
  std::cout<<"PASS K="<<K<<" tags "<<h[0]<<","<<h[1]<<","<<h[2]<<" excess="<<n23/2<<"\n";
 }
}
int main(){setup();census();construction();}
