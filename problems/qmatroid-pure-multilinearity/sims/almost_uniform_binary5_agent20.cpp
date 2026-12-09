// Exhaustive binary AU(2,5), width 5 obstruction. Compile: c++ -O3 -std=c++17.
// A 5-dimensional full-row-rank 3x5 subcode D normalizes to rows x,A(x),B(x).
// A is similar to multiplication by t in one of 8 degree-5 quotients.
// Enumerate B's columns, retaining exactly those for which x,A(x),B(x)
// are independent for every nonzero x. Conjugation by A preserves the test.
// For each such D, count 2-planes R with a rank>=2 coset of the projected
// D in M_3(F_2). An AU representation requires >=ceil(31/3)=11 such R.
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <cassert>
using namespace std;
using Lin=array<int,32>;
struct R2 { array<int,32> proj; };
vector<R2> rs;
void setup(){
 for(int a=1;a<32;a++)for(int b=a+1;b<32;b++){
  int c=a^b;if(c<b)continue; // a<b<c enumerates each binary 2-plane once
  R2 r{};array<int,5> bas{a,b,0,0,0};int s=2;
  array<bool,32> used{};used[0]=used[a]=used[b]=used[c]=true;
  for(int x=1;x<32&&s<5;x++)if(!used[x]){
   bas[s++]=x;auto old=used;for(int y=0;y<32;y++)if(old[y])used[y^x]=true;
  }
  assert(s==5);
  for(int y=0;y<32;y++){int z=0;for(int i=0;i<5;i++)if(y>>i&1)z^=bas[i];r.proj[z]=y>>2;}
  for(int x=0;x<32;x++)for(int y=0;y<32;y++)assert(r.proj[x^y]==(r.proj[x]^r.proj[y]));
  int zeros=0;for(int x=0;x<32;x++)zeros+=r.proj[x]==0;assert(zeros==4);
  rs.push_back(r);
 }
 assert(rs.size()==155);
}
struct Quot{
 array<int,9> p{};
 int reduce(int x) const {
  for(int i=8;i>=0;i--)if((x>>i&1)&&p[i])x^=p[i];
  int z=0,j=0;for(int i=0;i<9;i++)if(!p[i])z|=((x>>i)&1)<<j++;
  assert(j==4);return z;
 }
 void add(int x){for(int i=8;i>=0;i--)if(x>>i&1){if(!p[i]){p[i]=x;return;}x^=p[i];}}
};
int good_planes(const Lin&a,const Lin&b){
 int count=0;
 for(const auto&r:rs){
  const auto&p=r.proj;Quot q;
  for(int i=0;i<5;i++){int x=1<<i;q.add(p[x]|(p[a[x]]<<3)|(p[b[x]]<<6));}
  int rank=0;for(int x:q.p)rank+=(x!=0);assert(rank==5);
  uint16_t forbidden=1; // zero matrix; its coset is never good
  // All nonzero rank-one matrices are outer products u*v^T, 7*7 choices.
  for(int u=1;u<8;u++)for(int v=1;v<8;v++){
   int z=0;for(int j=0;j<3;j++)if(u>>j&1)z|=v<<(3*j);
   forbidden|=uint16_t(1u<<q.reduce(z));
  }
  count+=(forbidden!=65535);
 }
 return count;
}
static vector<uint64_t> seen(1<<19); // 2^25 bits; one per linear map B
static long long raw=0,orbits=0;static int best=0;static Lin a,b,ainv;
static array<long long,156> hist{};
uint32_t encode(const Lin&f){uint32_t z=0;for(int i=0;i<5;i++)z|=uint32_t(f[1<<i])<<(5*i);return z;}
void markOrbit(const Lin&f){
 Lin g=f;while(true){uint32_t z=encode(g);uint64_t bit=1ULL<<(z&63);auto &word=seen[z>>6];
  if(word&bit)break;word|=bit;Lin h{};for(int x=0;x<32;x++)h[x]=a[g[ainv[x]]];g=h;
 }
}
void dfsB(int i){
 if(i==5){
  raw++;uint32_t z=encode(b);if((seen[z>>6]>>(z&63))&1)return;
  markOrbit(b);orbits++;int c=good_planes(a,b);hist[c]++;best=max(best,c);return;
 }
 int x=1<<i;
 for(int v=1;v<32;v++){
  bool ok=true;for(int y=0;y<x;y++){int u=x|y,w=v^b[y];if(w==0||w==u||w==a[u]||w==(u^a[u])){ok=false;break;}}
  if(!ok)continue;for(int y=0;y<x;y++)b[x|y]=v^b[y];dfsB(i+1);
 }
}
int main(){
 setup();long long rawTotal=0,orbitTotal=0;int types=0;
 for(int p=33;p<=63;p+=2){
  if(__builtin_popcount((unsigned)p)%2==0)continue; // p(0)=p(1)=1
  types++;
  for(int x=0;x<32;x++)a[x]=((x<<1)^((x&16)?p:0))&31;
  for(int x=0;x<32;x++)ainv[a[x]]=x;
  for(int x=0;x<32;x++)assert(ainv[a[x]]==x && (x==0 || (a[x]!=0 && a[x]!=x)));
  fill(seen.begin(),seen.end(),0);hist.fill(0);raw=orbits=0;best=0;dfsB(0);
  long long marked=0;for(auto w:seen)marked+=__builtin_popcountll(w);assert(marked==raw);
  rawTotal+=raw;orbitTotal+=orbits;
  cout<<"POLY "<<p<<" RAW "<<raw<<" ORBITS "<<orbits<<" MAX "<<best<<" HIST";
  for(int j=0;j<=best;j++)cout<<" "<<j<<":"<<hist[j];cout<<endl;
  assert(best==8);assert(best<11);
 }
 assert(types==8);assert(rawTotal==1750272);assert(orbitTotal==63312);
 cout<<"PASS "<<types<<" companion types, "<<rawTotal<<" maps, "<<orbitTotal<<" orbits\n";
}
