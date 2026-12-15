// Exact finite certificate for the dimension-eight affine-layer optimum.
// C++20, all arithmetic in F_2, F_4, F_8 or exact integer counts.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <utility>
#include <vector>
using Map=std::array<int,8>;
using Four=std::array<int,4>;
struct Masks{std::array<uint64_t,8> f{},r{};};
std::vector<Map> maps;std::vector<Masks> tab;
constexpr Four omega{0,2,3,1};constexpr int N=48;
int mul8(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a=((a<<1)^((a&4)?11:0))&7;}return c;}
Map linear(int a,int b,int c){Map v;for(int x=0;x<8;x++)v[x]=(x&1?a:0)^(x&2?b:0)^(x&4?c:0);return v;}
bool complete(const Map&v){int m=0,s=0;for(int x=0;x<8;x++){m|=1<<v[x];s|=1<<(x^v[x]);}return m==255&&s==255;}
int id(const Map&v){auto it=std::find(maps.begin(),maps.end(),v);assert(it!=maps.end());return int(it-maps.begin());}
int scalar(int a){Map v;for(int x=0;x<8;x++)v[x]=mul8(a,x);return id(v);}
int index(int a,int b,int c){return (a*N+b)*N+c;}
void setup(){
 for(int a=1;a<8;a++)for(int b=1;b<8;b++)for(int c=1;c<8;c++){auto v=linear(a,b,c);if(complete(v))maps.push_back(v);}
 assert(maps.size()==N);
 Map p;std::iota(p.begin(),p.end(),0);int num=0;
 do {if(complete(p)){num++;Map w;for(int x=0;x<8;x++)w[x]=p[x]^p[0];assert(w==linear(w[1],w[2],w[4]));id(w);}}while(std::next_permutation(p.begin(),p.end()));
 assert(num==384);
 std::set<int> cover;int bases=0;
 for(int a=1;a<8;a++)for(int b=1;b<8;b++)for(int c=1;c<8;c++){
  Map v=linear(a,b,c);int mask=0;for(int y:v)mask|=1<<y;if(mask!=255)continue;bases++;Map inv,w;
  for(int x=0;x<8;x++)inv[v[x]]=x;
  for(int z:{scalar(2),scalar(3)}){for(int x=0;x<8;x++)w[x]=v[maps[z][inv[x]]];cover.insert(id(w));}
 }
 assert(bases==168&&cover.size()==48);
 tab.resize(N*N*N);
 for(int a=0;a<N;a++)for(int b=0;b<N;b++)for(int c=0;c<N;c++){
  auto&T=tab[index(a,b,c)];for(int x=0;x<8;x++)for(int y=0;y<8;y++){
   int e=maps[c][x^maps[a][x]^maps[b][y]]^x^y^maps[b][y];
   T.f[e]|=uint64_t(1)<<(8*x+y);T.r[e]|=uint64_t(1)<<(8*y+x);
  }
 }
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
void line_census(){
 std::array<int,N> orb;for(int a=0;a<N;a++){Map b,c;for(int x=0;x<8;x++)b[x^maps[a][x]]=x;for(int x=0;x<8;x++)c[x^b[x]]=x;orb[a]=std::min({a,id(b),id(c)});}
 const std::map<std::pair<int,int>,int> expected{
 {{0,0},960},{{0,3},960},{{0,4},960},{{0,5},924},{{0,6},816},
 {{1,4},840},{{1,5},816},{{2,3},840},{{2,4},816},
 {{3,0},966},{{3,3},672},{{4,0},966},{{5,0},672}};
 std::map<std::pair<int,int>,int> mins;long long n=0;
 for(int a:{scalar(2),scalar(3)})for(int b=0;b<N;b++)for(int c=0;c<N;c++)for(int d=0;d<N;d++){
  Four z{a,b,c,d};int s=0,t=0;
  for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)if(orb[z[i]]!=orb[z[j]])t++;else if(z[i]!=z[j])s++;
  auto key=std::pair(s,t);int minimum=10000;
  for(int x=0;x<8;x++)for(int y=0;y<8;y++){
   Four p{0,0,x,y};int v=cost(z,p);minimum=std::min(minimum,v);n++;
   if(s==0&&t==0)assert(v==((x^y)==0?1008:960));
   if(key==std::pair(3,3)||key==std::pair(5,0)){
    assert(v==672||v>=816);
    if(v==672){
     int good=0;
     for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(i!=j){
      int k=i^omega[i^j],h=p[j]^maps[z[k]][p[i]^p[j]]^p[k];
      good+=(tab[index(z[i],z[j],z[k])].f[h]==~uint64_t(0));
     }
     assert(good==3);
    }
   }
  }
  if(!mins.count(key)||minimum<mins[key])mins[key]=minimum;
 }
 assert(n==14155776&&mins==expected);
 for(auto [st,v]:mins){
  auto [s,t]=st;
  if(st!=std::pair(0,0)&&st!=std::pair(3,3)&&st!=std::pair(5,0))
   assert(v>=816&&15*v+288*(3*s+2*t)-14400>=1296);
  assert(15*v+288*(3*s+2*t)-14400>=0);
  std::cout<<s<<","<<t<<": "<<v<<"\n";
 }
 std::cout<<"PASS "<<n<<" exact normalized affine line cases\n";
}
int om(int x){return (omega[x>>2]<<2)|omega[x&3];}
std::set<Four> plane_lines(){
 std::set<Four> ls;
 for(int x=0;x<16;x++)for(int y=x+1;y<16;y++){
  Four l{x,y,x^om(x^y),y^om(x^y)};std::sort(l.begin(),l.end());ls.insert(l);
 }
 assert(ls.size()==20);return ls;
}
using Row=std::array<int,16>;
int inv(int x){assert(x);for(int y=1;y<8;y++)if(mul8(x,y)==1)return y;assert(false);return 0;}
struct Basis{
 std::array<Row,16> b{};
 Row reduce(Row r)const{for(int i=0;i<16;i++)if(r[i]&&b[i][i]){int k=r[i];for(int j=i;j<16;j++)r[j]^=mul8(k,b[i][j]);}return r;}
 void add(Row r){r=reduce(r);for(int i=0;i<16;i++)if(r[i]){int k=inv(r[i]);for(int j=i;j<16;j++)r[j]=mul8(k,r[j]);b[i]=r;return;}}
 bool contains(Row r)const{return reduce(r)==Row{};}
};
void plane_census(){
 auto ls=plane_lines();std::map<int,int> sizes;
 for(int mask=0;mask<(1<<16);mask++){
  bool ok=true;int triples=0;
  for(auto l:ls){int n=0;for(int x:l)n+=mask>>x&1;if(n==2){ok=false;break;}triples+=n>=3;}
  if(ok){int s=std::popcount((unsigned)mask);sizes[s]++;if(s<=4)assert(triples<=1);}
 }
 const std::map<int,int> expected{{0,1},{1,16},{3,80},{4,20},{12,20},{13,80},{15,16},{16,1}};
 assert(sizes==expected);
 std::cout<<"PASS all 65536 orbit subsets; no-bisecant classification\n";
 int total=0,consistent=0;
 for(Four pal:{Four{2,4,6,0},Four{3,5,7,0}}){
  std::array<int,3> perm{pal[0],pal[1],pal[2]};
  do{
   for(int word=0;word<256;word++){
    std::array<int,16> z{};std::set<int> fourth;
    for(int u=0;u<4;u++){z[u]=perm[0];z[8+u]=perm[1];z[12+u]=perm[2];z[4+u]=pal[(word>>(2*u))&3];fourth.insert(z[4+u]);}
    if(!fourth.count(0)&&fourth.size()!=3)continue;
    total++;
    Basis b;bool ok=true;
    for(auto l:ls){
     if(l[0]>>2==l[3]>>2)continue;
     int aligned=0;
     for(int i:l)for(int j:l)if(i!=j){
      int k=i^om(i^j),a=z[i],d=z[j],c=z[k];if(!a||!d||!c)continue;
      if(mul8(c,1^a)==1&&mul8(c,d)==(1^d)){
       aligned++;Row r{};r[i]=c;r[j]=1^c;r[k]=1;b.add(r);
      }
     }
     if(!aligned){ok=false;break;}
     assert(aligned==3);
    }
    if(!ok)continue;
    consistent++;
    for(int t:{0,2,3}){Row r{};for(int u=0;u<4;u++)r[4*t+u]=1;assert(b.contains(r));}
   }
  }while(std::next_permutation(perm.begin(),perm.end()));
 }
 assert(total==2532&&consistent==1482);
 std::cout<<"PASS "<<total<<" scalar/wildcard fiber patterns, "<<consistent<<" aligned, all mono XORs forced zero\n";
}
int main(){setup();line_census();plane_census();std::cout<<"PASS dimension-eight affine-layer certificate\n";}
