// Exact finite certificate for Parnas--Shraibman, arXiv:2507.05824v2, Sec. 1.1.
// g++ -std=c++17 -O3 rank5.cpp -o rank5 && ./rank5
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using U = uint32_t;
using Y = std::array<int,6>; // five numerators, then positive denominator
constexpr U all = (U(1)<<31)-1;
int size(U m) { return __builtin_popcount(m); }
bool bit(int row,int i) { return (row>>i)&1; }
int dot(int row,const Y& y) {
  int z=0; for(int i=0;i<5;++i) if(bit(row,i)) z+=y[i]; return z;
}
U allowed(const Y& y) {
  U m=0; for(int s=1;s<32;++s) { int z=dot(s,y); if(z==0||z==y[5]) m|=U(1)<<(s-1); }
  return m;
}
std::vector<U> hyperplanes() {
  std::vector<U> h;
  for(int i=0;i<5;++i) {U m=0;for(int s=1;s<32;++s)if(!bit(s,i))m|=U(1)<<(s-1);h.push_back(m);}
  for(int i=0;i<5;++i)for(int j=0;j<i;++j){U m=0;for(int s=1;s<32;++s)if(bit(s,i)==bit(s,j))m|=U(1)<<(s-1);h.push_back(m);}
  return h;
}
const auto H=hyperplanes();
bool good(U m) {
  if(size(m)<12)return false;
  for(U h:H)if((m&h)==m)return false;
  return true;
}
bool extra(const Y& y) {
  int g=y[5],nz=0;for(int i=0;i<5;++i){g=std::gcd(g,std::abs(y[i]));nz+=y[i]!=0;}
  return g==1 && nz>0 && !(nz==1&&*std::max_element(y.begin(),y.begin()+5)==y[5]);
}
// All necessary functionals are covered: by Cramer's rule, each numerator
// and denominator is a determinant of a binary 5x5 matrix, with abs <= 6.
// Divide by their gcd and choose a positive denominator.
using Catalog=std::map<U,std::vector<Y>>;
Catalog catalog(){
  Catalog c;
  for(int D=1;D<=6;++D)for(int a=-6;a<=6;++a)for(int b=-6;b<=6;++b)
  for(int e=-6;e<=6;++e)for(int f=-6;f<=6;++f)for(int g=-6;g<=6;++g){
    Y y{a,b,e,f,g,D};if(!extra(y))continue;U m=allowed(y);if(good(m))c[m].push_back(y);
  }
  for(auto& p:c)std::sort(p.second.begin(),p.second.end());
  return c;
}
// Alternative exact generation: use every independent five-row binary basis,
// and every nonzero binary assignment on it. Compute inverse by cofactors.
int minor4(const std::array<int,5>& rows,int rr,int cc){
  int a[4][4],r=0;
  for(int i=0;i<5;++i)if(i!=rr){int c=0;for(int j=0;j<5;++j)if(j!=cc)a[r][c++]=bit(rows[i],j);++r;}
  int s=0;std::array<int,4> p{0,1,2,3};
  do{int inv=0,v=1;for(int i=0;i<4;++i){v*=a[i][p[i]];for(int j=i+1;j<4;++j)inv+=p[i]>p[j];}s+=(inv&1)?-v:v;}
  while(std::next_permutation(p.begin(),p.end()));return s;
}
void independent_generation(const Catalog& c){
  uint64_t bases=0;int maxdet=0;std::set<Y> ys;
  for(int a=1;a<32;++a)for(int b=a+1;b<32;++b)for(int e=b+1;e<32;++e)
  for(int f=e+1;f<32;++f)for(int g=f+1;g<32;++g){
    std::array<int,5> rows{a,b,e,f,g};int adj[5][5],D=0;
    for(int j=0;j<5;++j){adj[j][0]=((j&1)?-1:1)*minor4(rows,0,j);D+=bit(a,j)*adj[j][0];}if(!D)continue;
    ++bases;maxdet=std::max(maxdet,std::abs(D));
    for(int i=1;i<5;++i)for(int j=0;j<5;++j)adj[j][i]=(((i+j)&1)?-1:1)*minor4(rows,i,j);
    for(int m=1;m<32;++m){Y y{};y[5]=D;for(int j=0;j<5;++j)for(int i=0;i<5;++i)if(bit(m,i))y[j]+=adj[j][i];
      int h=0;for(int z:y)h=std::gcd(h,std::abs(z));if(D<0)h=-h;for(int& z:y)z/=h;ys.insert(y);}
  }
  Catalog d;for(auto y:ys)if(extra(y)&&good(allowed(y)))d[allowed(y)].push_back(y);
  assert(d==c);std::cout<<"basis audit "<<bases<<" bases, max determinant "<<maxdet<<", "<<ys.size()<<" distinct nonzero functionals, exact catalog MATCH\n";
}
// Enumerate all increasing selections of distinct mask classes. Equal masks
// have identical acceptance conditions; selecting a class includes its full
// weight, the number of distinct rational functionals realizing that mask.
using Entry=std::pair<U,int>;
std::array<uint64_t,12> nodes{};
bool search(U m,int w,const std::vector<Entry>& tail){
  ++nodes.at(w);if(w>=7)return true;
  for(size_t i=0;i<tail.size();++i){auto [n,k]=tail[i];U t=m&n;if(!good(t))continue;
    std::vector<Entry> next;for(size_t j=i+1;j<tail.size();++j)if(good(t&tail[j].first))next.push_back(tail[j]);
    if(search(t,w+k,next))return true;
  }
  return false;
}
// Independent enumeration using all 12-subsets of accepted masks and the
// combinatorial number system. No rank computation, just hyperplane checks.
int C[32][13];std::vector<uint16_t> freq;
void add(U m,int k,int idx,int w){
  if(k==0){freq.at(idx)+=w;return;}
  while(size(m)>=k){int p=31-__builtin_clz(m);m^=U(1)<<p;add(m,k-1,idx+C[p][k],w);}
}
U decode(int i){U m=0;for(int k=12,p=30;k>0;--k){while(C[p][k]>i)--p;i-=C[p][k];m|=U(1)<<p;--p;}assert(i==0);return m;}
void independent_count(const Catalog& c){
  for(int p=0;p<32;++p){C[p][0]=1;for(int k=1;k<=12&&k<=p;++k)C[p][k]=C[p-1][k-1]+C[p-1][k];}
  freq.resize(C[31][12]);for(auto& [m,v]:c)add(m,12,0,v.size());
  uint64_t high=0;int best=0;std::map<int,uint64_t> hist;
  for(int i=0;i<(int)freq.size();++i){int w=freq[i];++hist[w];if(w>=7){++high;assert(!good(decode(i)));}if(w>best&&good(decode(i)))best=w;}
  assert(best==6);std::cout<<"12-subsets "<<freq.size()<<", max good extra count "<<best<<", high "<<high<<"\n";
  for(auto [k,v]:hist)std::cout<<k<<":"<<v<<" ";
  std::cout<<"\n";
}
void lower(){
  // 12 distinct nonzero rows, including all five coordinate vectors.
  const std::array<int,12> S{1,2,3,4,5,6,7,8,9,10,11,16};
  std::vector<Y> cols;for(int i=0;i<5;++i){Y y{};y[i]=y[5]=1;cols.push_back(y);}
  for(Y y:std::vector<Y>{{0,0,0,1,1,1},{0,0,1,0,1,1},{0,0,1,1,0,1},{0,1,0,0,1,1},{1,0,0,0,1,1},{0,0,1,1,1,1}})cols.push_back(y);
  std::set<U> columns;
  for(auto y:cols){U v=0;for(size_t i=0;i<S.size();++i){int z=dot(S[i],y);assert(z==0||z==1);v|=U(z)<<i;}assert(v!=0&&columns.insert(v).second);}
  assert(columns.size()==11); // delete any non-basis row to obtain 11x11.
  // For the 11x11 minor, the five coordinate rows remain, so nonzero columns
  // and all column distinctions remain; first five columns distinguish rows.
  std::cout<<"12x11 lower witness PASS\n";
}
int main(int argc,char**){
  auto c=catalog();std::vector<Entry> entries;size_t weight=0;
  for(auto& [m,v]:c){entries.push_back({m,v.size()});weight+=v.size();}
  assert(c.size()==1110&&weight==1155);
  std::sort(entries.begin(),entries.end(),[](auto a,auto b){return size(a.first)!=size(b.first)?size(a.first)>size(b.first):a.first<b.first;});
  bool witness=search(all,0,entries);assert(!witness);
  std::cout<<"mask classes "<<c.size()<<", functionals "<<weight<<", search nodes by weight:";
  for(auto n:nodes)std::cout<<" "<<n;
  std::cout<<"\n";
  lower();if(argc>1){independent_generation(c);independent_count(c);}std::cout<<"PASS no basic 12x12 real-rank-five matrix\n";
}
