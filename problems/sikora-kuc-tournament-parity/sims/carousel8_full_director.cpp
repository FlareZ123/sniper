#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
// Encode i<j by one bit: 1 iff i beats j. Edges listed by larger endpoint.
constexpr int edge(int i,int j){return j*(j-1)/2+i;}
constexpr int N=7;
struct Quad {array<int,4> v; array<int,6> e; array<array<int,8>,16> ext;};
struct Five {array<int,5> v; array<int,10> e;};
int main(){
 vector<Quad> qs;vector<Five> fs;
 for(int s=0;s<(1<<N);++s){
  int k=__builtin_popcount((unsigned)s);if(k!=4&&k!=5)continue;
  vector<int> v;for(int i=0;i<N;++i)if(s>>i&1)v.push_back(i);
  if(k==4){Quad q{};copy(v.begin(),v.end(),q.v.begin());int b=0;for(int j=1;j<k;++j)for(int i=0;i<j;++i)q.e[b++]=edge(v[i],v[j]);for(int p=0;p<16;++p){int j=0;for(int a=0;a<128;++a){int r=0;for(int t=0;t<4;++t)r|=((a>>v[t])&1)<<t;if(r==p)q.ext[p][j++]=a;}assert(j==8);}qs.push_back(q);}
  else{Five f{};copy(v.begin(),v.end(),f.v.begin());int b=0;for(int j=1;j<k;++j)for(int i=0;i<j;++i)f.e[b++]=edge(v[i],v[j]);fs.push_back(f);}
 }
 // Local lookup of the four-set pattern required for all five degrees to equal 2.
 array<int,64> qpat; qpat.fill(-1); array<int,1024> regular{};
 for(int a=0;a<64;++a){int d[4]={};for(int j=1;j<4;++j)for(int i=0;i<j;++i)++d[(a>>edge(i,j)&1)?i:j];int p=0;bool ok=true;for(int i=0;i<4;++i){if(d[i]<1||d[i]>2)ok=false;if(d[i]==1)p|=1<<i;}if(ok){assert(__builtin_popcount((unsigned)p)==2);qpat[a]=p;}}
 for(int a=0;a<1024;++a){int d[5]={};for(int j=1;j<5;++j)for(int i=0;i<j;++i)++d[(a>>edge(i,j)&1)?i:j];regular[a]=all_of(d,d+5,[](int x){return x==2;});}
 int maxc=-1;uint64_t total=0;vector<uint32_t> ties;
 for(uint32_t a=0;a<(1u<<21);++a){
  int old=0;for(const auto &f:fs){int p=0;for(int b=0;b<10;++b)p|=((a>>f.e[b])&1u)<<b;old+=regular[p];}
  array<uint8_t,128> ct{};
  for(const auto &q:qs){int p=0;for(int b=0;b<6;++b)p|=((a>>q.e[b])&1u)<<b;int ep=qpat[p];if(ep>=0)for(int b:q.ext[ep])++ct[b];}
  for(uint32_t b=0;b<128;++b){int c=old+ct[b];++total;if(c>maxc){maxc=c;ties.clear();}if(c==maxc)ties.push_back(a|(b<<21));}
 }
 // Independent exact isomorphism check: construct every labelling of C9 minus 8.
 vector<uint32_t> carousel;array<int,8> p;for(int i=0;i<8;++i)p[i]=i;
 do{uint32_t a=0;for(int j=1;j<8;++j)for(int i=0;i<j;++i){int diff=(p[j]-p[i]+9)%9;if(diff>=1&&diff<=4)a|=1u<<edge(i,j);}carousel.push_back(a);}while(next_permutation(p.begin(),p.end()));
 sort(carousel.begin(),carousel.end());carousel.erase(unique(carousel.begin(),carousel.end()),carousel.end());sort(ties.begin(),ties.end());
 cout<<"base_masks="<<(1u<<21)<<" total="<<total<<" max="<<maxc<<" ties="<<ties.size()<<" carousel_labels="<<carousel.size()<<" equal="<<(ties==carousel)<<"\n";
 assert(total==(1ull<<28)&&maxc==12&&ties==carousel);
}
