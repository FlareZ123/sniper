// C++20, no external libraries. Build: g++ -O3 -std=c++20 c15-corank-four-certificate.cpp -o cert
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
constexpr int n=15,m=6,k=56,W=3;
struct Mask{
 array<uint64_t,W> w{};
 bool operator==(const Mask&)const=default;
 bool has(int i)const{return (w[i/64]>>(i%64))&1;}
 void set(int i){w[i/64]|=uint64_t(1)<<(i%64);}
 void flip(int i){w[i/64]^=uint64_t(1)<<(i%64);}
 int count()const{int r=0;for(auto a:w)r+=popcount(a);return r;}
 int singleton_intersection(const Mask& b)const{
  int x=-1;
  for(int j=0;j<W;j++){uint64_t h=w[j]&b.w[j];if(h){if(x>=0||(h&(h-1)))return -1;x=64*j+countr_zero(h);}}
  return x;
 }
};
struct MH{size_t operator()(const Mask& x)const{uint64_t h=0;for(uint64_t a:x.w){a^=a>>30;a*=0xbf58476d1ce4e5b9ULL;a^=a>>27;a*=0x94d049bb133111ebULL;a^=a>>31;h^=a+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);}return h;}};
using Prof=array<uint8_t,n>;
vector<uint32_t> faces;
vector<Mask> conflict,states;
vector<Prof> prof;
vector<uint32_t> offset,edges;
unordered_map<Mask,int,MH> ids;
void gen(int next,int rem,uint32_t mask){if(!rem){if((mask&1)&&(mask>>(n-1)&1))return;faces.push_back(mask);return;}for(int v=next;v<=n-rem;v++)gen(v+2,rem-1,mask|(1u<<v));}
bool cross(uint32_t a,uint32_t b){if(a&b)return false;uint32_t u=a|b;int first=-1,prev=-1;while(u){int v=countr_zero(u);u&=u-1;int c=(a>>v)&1;if(prev==c)return false;if(first<0)first=c;prev=c;}return first!=prev;}
vector<int> bfs(int source){vector<int>d(states.size(),-1),q;q.reserve(states.size());d[source]=0;q.push_back(source);for(size_t i=0;i<q.size();i++){int v=q[i];for(uint32_t j=offset[v];j<offset[v+1];j++){int w=edges[j];if(d[w]<0){d[w]=d[v]+1;q.push_back(w);}}}assert(q.size()==states.size());return d;}
void build(){gen(0,m,0);assert(faces.size()==140);conflict.resize(faces.size());for(int i=0;i<(int)faces.size();i++)for(int j=0;j<i;j++)if(cross(faces[i],faces[j])){conflict[i].set(j);conflict[j].set(i);}Mask root;for(int i=0;i<(int)faces.size();i++)if(faces[i]&1)root.set(i);assert(root.count()==k);states.reserve(500000);prof.reserve(500000);ids.reserve(600000);edges.reserve(5500000);offset.reserve(500001);ids[root]=0;states.push_back(root);
 for(size_t si=0;si<states.size();si++){
  Mask a=states[si];Prof p{};offset.push_back(edges.size());
  for(int i=0;i<(int)faces.size();i++)if(a.has(i)){uint32_t f=faces[i];while(f){int v=countr_zero(f);f&=f-1;p[v]++;}}
  else {int j=conflict[i].singleton_intersection(a);if(j>=0){Mask b=a;b.flip(i);b.flip(j);auto [it,inserted]=ids.emplace(b,states.size());if(inserted)states.push_back(b);edges.push_back(it->second);}}
  prof.push_back(p);
 }
 offset.push_back(edges.size());assert(states.size()==499900);assert(edges.size()==4667500);auto d=bfs(0);for(size_t i=0;i<states.size();i++)assert(d[i]==k-prof[i][0]);cout<<"graph "<<states.size()<<" edges "<<edges.size()/2<<"\n"<<flush;
}
int main(){build();
 const Mask a{{18376093794424582912ULL,211106366754828ULL,3992ULL}};
 const Mask b{{63613344736609311ULL,11528685081061166784ULL,33ULL}};
 assert(a.count()==k && b.count()==k);
 const int dist=bfs(ids.at(a))[ids.at(b)];
 const int bound=2*k-(2*m*k+n-1)/n;
 assert(dist==67 && bound==67);
 cout<<"exact diameter "<<dist<<"\n";
}
