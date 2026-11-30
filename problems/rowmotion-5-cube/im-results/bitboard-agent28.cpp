// Independent rank-free rowmotion census on [n]^3, n<=5.
// g++ -O3 -march=native -std=c++17 -pthread bitboard.cpp -o bitboard
#include <algorithm>
#include <array>
#include <atomic>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iomanip>
#include <iostream>
#include <map>
#include <numeric>
#include <sstream>
#include <string>
#include <thread>
#include <vector>
using U=__uint128_t;
using W=uint64_t;
std::string hex(U a){std::ostringstream s;s<<std::hex<<std::setfill('0')<<std::setw(16)<<W(a>>64)<<std::setw(16)<<W(a);return s.str();}
template<unsigned N> struct Board {
 static constexpr unsigned M=N*N*N;
 static constexpr U FULL=(U(1)<<M)-1;
 static constexpr unsigned stride(unsigned axis){return axis==0?1:axis==1?N:N*N;}
 static constexpr U mask(unsigned axis,unsigned lower){U z=0;for(unsigned i=0;i<M;i++)if(i/stride(axis)%N>=lower)z|=U(1)<<i;return z;}
 static constexpr U x1=mask(0,1),y1=mask(1,1),z1=mask(2,1);
 static constexpr U x2=mask(0,2),y2=mask(1,2),z2=mask(2,2);
 static constexpr U x4=mask(0,4),y4=mask(1,4),z4=mask(2,4);
 static inline U row(U i){
  U c=FULL^i;
  U a=c&~(((c<<1)&x1)|((c<<N)&y1)|((c<<(N*N))&z1));
  if constexpr(N>=2){a|=(a&x1)>>1;a|=(a&y1)>>N;a|=(a&z1)>>(N*N);}
  if constexpr(N>=3){a|=(a&x2)>>2;a|=(a&y2)>>(2*N);a|=(a&z2)>>(2*N*N);}
  if constexpr(N>=5){a|=(a&x4)>>4;a|=(a&y4)>>(4*N);a|=(a&z4)>>(4*N*N);}
  return a;
 }
 static U direct(U a){U b=0;for(unsigned z=0;z<N;z++)for(unsigned y=0;y<N;y++)for(unsigned x=0;x<N;x++){
  unsigned j=x+N*y+N*N*z;if((a>>j)&1)continue;
  if(x&&!(a>>(j-1)&1))continue;if(y&&!(a>>(j-N)&1))continue;if(z&&!(a>>(j-N*N)&1))continue;
  for(unsigned k=0;k<=z;k++)for(unsigned l=0;l<=y;l++)for(unsigned m=0;m<=x;m++)b|=U(1)<<(m+N*l+N*N*k);
 }return b;}
 static bool ideal(U a){return !(a&x1&~(a<<1))&&!(a&y1&~(a<<N))&&!(a&z1&~(a<<(N*N)))&&(a&~FULL)==0;}
 static U sym(U a,const std::array<unsigned,3>& p,bool dual){U b=0;for(unsigned j=0;j<M;j++)if((a>>j)&1){unsigned v[]={j%N,j/N%N,j/(N*N)};if(dual)for(auto& x:v)x=N-1-x;unsigned k=v[p[0]]+N*v[p[1]]+N*N*v[p[2]];b|=U(1)<<k;}return dual?FULL^b:b;}
 static U leader(U a){U m=a,b=row(a);while(b!=a){m=std::min(m,b);b=row(b);}return m;}
};
struct Local {W seeds=0,steps=0;std::map<W,W> hist;std::map<W,std::vector<U>> maxima;};
template<unsigned N> void census(unsigned T){
 using B=Board<N>;auto t0=std::chrono::steady_clock::now();
 // Enumerate all 2D ideals using a monotone sequence of row lengths.
 std::vector<uint32_t> slices;auto gen=[&](auto&& self,unsigned y,unsigned prev,uint32_t m)->void{if(y==N){slices.push_back(m);return;}for(unsigned x=0;x<=prev;x++)self(self,y+1,x,m|(((uint32_t(1)<<x)-1)<<(N*y)));};gen(gen,0,N,0);
 std::sort(slices.begin(),slices.end());assert(std::adjacent_find(slices.begin(),slices.end())==slices.end());
 W bin=1;for(unsigned i=1;i<=N;i++)bin=bin*(N+i)/i;assert(slices.size()==bin);
 std::vector<std::vector<unsigned>> sub(slices.size());for(unsigned i=0;i<slices.size();i++)for(unsigned j=0;j<slices.size();j++)if((slices[i]&slices[j])==slices[j])sub[i].push_back(j);
 std::vector<std::pair<unsigned,unsigned>> tasks;for(unsigned i=0;i<slices.size();i++)for(auto j:sub[i])tasks.emplace_back(i,j);
 std::atomic<size_t> next{0};std::vector<Local> loc(T);std::vector<std::thread> threads;
 auto eval=[&](Local& l,U a){++l.seeds;assert(B::ideal(a));if constexpr(N<=4)assert(B::row(a)==B::direct(a));
  U b=B::row(a);W k=1;while(b>a){b=B::row(b);++k;}l.steps+=k;if(b==a){++l.hist[k];if(l.maxima.empty()||k>=l.maxima.rbegin()->first){if(!l.maxima.empty()&&k>l.maxima.rbegin()->first)l.maxima.clear();l.maxima[k].push_back(a);}}
 };
 if constexpr(N==1){eval(loc[0],0);eval(loc[0],1);}else{
  for(unsigned t=0;t<T;t++)threads.emplace_back([&,t]{Local& l=loc[t];auto dfs=[&](auto&& self,unsigned z,unsigned prev,U a)->void{if(z==N){eval(l,a);return;}for(auto j:sub[prev])self(self,z+1,j,a|(U(slices[j])<<(N*N*z)));};
   while(true){size_t k=next.fetch_add(1);if(k>=tasks.size())break;auto [i,j]=tasks[k];dfs(dfs,2,j,U(slices[i])|(U(slices[j])<<(N*N)));}
  });for(auto& th:threads)th.join();
 }
 W total=0,steps=0,orbits=0,weighted=0;std::map<W,W> h;for(auto& l:loc){total+=l.seeds;steps+=l.steps;for(auto [k,v]:l.hist)h[k]+=v;}
 for(auto [k,v]:h){orbits+=v;weighted+=k*v;}assert(total==weighted);
 // Known independent MacMahon product counts, also checked by Python.
 constexpr W expected[]={0,2,20,980,232848,267227532};assert(total==expected[N]);
 std::cout<<"n "<<N<<" slices "<<slices.size()<<" seeds "<<total<<" transitions "<<steps<<" orbits "<<orbits<<" weighted "<<weighted<<" max "<<h.rbegin()->first<<" max_count "<<h.rbegin()->second<<"\n";
 for(auto [k,v]:h)std::cout<<"hist "<<N<<" "<<k<<" "<<v<<"\n";
 std::vector<U> mx;W maxperiod=h.rbegin()->first;for(auto& l:loc)if(!l.maxima.empty()&&l.maxima.rbegin()->first==maxperiod){auto& v=l.maxima.rbegin()->second;mx.insert(mx.end(),v.begin(),v.end());}
 std::sort(mx.begin(),mx.end());assert(mx.size()==h.rbegin()->second);
 if constexpr(N==5){for(auto a:mx)std::cout<<"maxrep "<<hex(a)<<"\n";
  // S3 and order-reversing complement act on rowmotion cycles.
  std::vector<bool> used(mx.size());unsigned groups=0;for(size_t i=0;i<mx.size();i++)if(!used[i]){++groups;std::vector<U> cls;std::array<unsigned,3> p{0,1,2};do{for(bool dual:{false,true}){U a=B::sym(mx[i],p,dual);U b=B::leader(a);auto it=std::lower_bound(mx.begin(),mx.end(),b);assert(it!=mx.end()&&*it==b);used[it-mx.begin()]=true;cls.push_back(b);}}while(std::next_permutation(p.begin(),p.end()));std::sort(cls.begin(),cls.end());cls.erase(std::unique(cls.begin(),cls.end()),cls.end());std::cout<<"symmetry_class "<<groups<<" size "<<cls.size()<<" representative "<<hex(mx[i])<<"\n";}
 }
 std::cout<<"done "<<N<<" seconds "<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t0).count()<<std::endl;
}
int main(int argc,char**argv){unsigned n=argc>1?std::stoul(argv[1]):5,T=argc>2?std::stoul(argv[2]):4;assert(T>0);switch(n){case 1:census<1>(T);break;case 2:census<2>(T);break;case 3:census<3>(T);break;case 4:census<4>(T);break;case 5:census<5>(T);break;default:return 2;}}
