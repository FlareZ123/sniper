#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <unordered_set>
#include <vector>
#include <chrono>
#ifndef PRIME
#define PRIME 11
#endif
using namespace std;
constexpr int p=PRIME,A=(p-1)/2,T=p*A,W=(T+15)/16;
struct Key{array<uint64_t,W> w{}; bool operator==(const Key&b)const{return w==b.w;}bool operator<(const Key&b)const{return w<b.w;}};
struct Hash{size_t operator()(const Key&k)const{uint64_t h=0x9e3779b97f4a7c15ULL;for(auto x:k.w){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;x^=x>>31;h^=x+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);}return h;}};
int count(const Key&k,int i){return (k.w[i/16]>>(4*(i%16)))&15;}
void inc(Key&k,int i,int n=1){k.w[i/16]+=uint64_t(n)<<(4*(i%16));}
void dec(Key&k,int i){k.w[i/16]-=uint64_t(1)<<(4*(i%16));}
using Sparse=vector<pair<int,int>>;
Sparse sparse(const Key&k){Sparse v;for(int z=0;z<W;z++){uint64_t a=k.w[z];while(a){int j=__builtin_ctzll(a)/4;int c=(a>>(4*j))&15;v.emplace_back(16*z+j,c);a&=~(uint64_t(15)<<(4*j));}}return v;}
int transforms[T][4][T];
int inv[p];
void init(){for(int a=1;a<p;a++)for(int b=1;b<p;b++)if(a*b%p==1)inv[a]=b;
 for(int t=0;t<T;t++){int a=t/p+1,i=t%p;for(int u=0;u<4;u++){int c=u&1? p-inv[a]:inv[a], e=u&2?p-1:1, sh=(p-e*i%p)%p;for(int z=0;z<T;z++){int aa=z/p+1,ii=z%p;int na=c*aa%p,ni=(e*ii+sh)*inv[c]%p;if(na>A)na=p-na;transforms[t][u][z]=(na-1)*p+ni;}assert(transforms[t][u][t]==0);}}}
Key canonical(const Key&k){auto v=sparse(k);if(v.empty())return k;Key best;best.w.fill(~uint64_t(0));for(auto [t,c]:v){(void)c;for(int u=0;u<4;u++){Key z;auto *f=transforms[t][u];for(auto [i,b]:v)inc(z,f[i],b);if(z<best)best=z;}}return best;}
int widths[1<<p];
int maxwidth(const Sparse&v){array<uint16_t,p> rows{};rows[0]=1;for(auto [z,c]:v){int a=z/p+1,i=z%p,x=a*i%p,y=a;for(int b=0;b<c;b++){auto next=rows;for(int j=0;j<p;j++){int row=rows[j];next[(j+y)%p]|=((row<<x)|(row>>(p-x)))&((1<<p)-1);}rows=next;}}int w=0;for(auto r:rows)w=max(w,widths[r]);return w;}
int main(){static_assert(p<=13);init();for(int mask=1;mask<(1<<p);mask++){for(int d=0;d<p;d++){bool ok=false;for(int s=0;s<p;s++){int a=0;for(int j=0;j<=d;j++)a|=1<<((s+j)%p);if((a&mask)==mask)ok=true;}if(ok){widths[mask]=d;break;}}}
 const int expected[]={1,1,14,133,452,955,1992,3886,7087,12198,19987,31142,45544,59456,65213,59815,59240,59624,59799,58154,53881,45949,34425,23741,17033,13088,10214,7465,4926,2716,1001,0};
 unordered_set<Key,Hash> prev,next,candidates;prev.insert(Key{});printf("p=%d 0 %zu\n",p,prev.size());fflush(stdout);
 for(int n=1;n<=p*(p-1);n++){auto start=chrono::steady_clock::now();candidates.clear();next.clear();
  for(const Key&k:prev){array<int,p> lines{};for(auto [z,c]:sparse(k))lines[z%p]+=c;for(int z=0;z<T;z++)if(lines[z%p]<p-1){Key q=k;inc(q,z);candidates.insert(canonical(q));}}
  for(const Key&k:candidates){auto v=sparse(k);bool ok=true;for(auto [z,c]:v){(void)c;Key q=k;dec(q,z);if(!prev.count(canonical(q))){ok=false;break;}}if(!ok)continue;if(n<=p-1&&maxwidth(v)>=n)continue;next.insert(k);}
  if constexpr(p==11){assert(n<=31&&next.size()==size_t(expected[n]));}
  double seconds=chrono::duration<double>(chrono::steady_clock::now()-start).count();printf("p=%d %d %zu candidates=%zu seconds=%.3f\n",p,n,next.size(),candidates.size(),seconds);fflush(stdout);prev.swap(next);if(prev.empty())break;
 }
 if constexpr(p==11){assert(prev.empty());}
}
