// Rank-free positive gap-rectangle quotient, Agent 121.
// g++ -O3 -std=c++17 gap_quotient121.cpp -o gap121
// ./gap121 7 1 1  (last degree, endpoint-weight flag, reversal quotient flag)
// Exact uint64 arithmetic with overflow guards. Last step counts without states.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstring>
#include <iostream>
#include <map>
#include <stdexcept>
#include <string>
#include <tuple>
#include <unordered_map>
#include <vector>
using U=uint64_t;
using Key=std::array<uint8_t,64>;
struct Hash { size_t operator()(const Key& x)const noexcept {U h=0x9e3779b97f4a7c15ULL;for(int z=0;z<64;z+=8){U y;memcpy(&y,&x[z],8);y^=y>>30;y*=0xbf58476d1ce4e5b9ULL;y^=y>>27;y*=0x94d049bb133111ebULL;y^=y>>31;h^=y+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);}return h;} };
using Map=std::unordered_map<Key,U,Hash>;
using Hist=std::map<std::tuple<int,int>,U>;
static void add(U& x,U y){if(UINT64_MAX-x<y)throw std::overflow_error("count overflow");x+=y;}
int L(const Key&s,int g){return s[1+2*g]&127;}
int R(const Key&s,int g){return s[2+2*g];}
int root(const Key&s,int g){return s[1+2*g]>>7;}
void put(Key&s,int g,int l,int r,int rt){assert(0<=l&&l<=g&&g<=r&&r<128);s[1+2*g]=l+128*rt;s[2+2*g]=r;}
U mask(const Key&s,int N,bool wt){U m=0;if(wt)for(int a=0;a<(N+7)/8;a++)m|=U(s[3+2*N+a])<<(8*a);return m;}
void setmask(Key&s,int N,U m,bool wt){if(wt)for(int a=0;a<(N+7)/8;a++)s[3+2*N+a]=uint8_t(m>>(8*a));}
Key reflect(const Key&s,int N,bool wt){Key t{};t[0]=s[0];for(int g=0;g<=N;g++)put(t,N-g,N-R(s,g),N-L(s,g),root(s,g));U m=mask(s,N,wt),r=0;for(int g=0;g<N;g++)if((m>>g)&1)r|=U(1)<<(N-1-g);setmask(t,N,r,wt);return t;}
Key next(const Key&s,int N,int i,int j,int k,bool wt,bool mirror){Key t{};t[0]=s[0]+root(s,j);int a=i+1,b=j+2,c=k+3;
 for(int g=0;g<=N+3;g++){
  if(a<=g&&g<c){put(t,g,a,c-1,0);continue;}
  int h=g-(a<=g)-(b<=g)-(c<=g),lo=L(s,h),hi=R(s,h);
  int l=lo+(i<lo)+(j<lo)+(k<lo),r=hi+(i<=hi)+(j<=hi)+(k<=hi);
  if(g<a)r=std::min(r,b-1);else l=std::max(l,b);
  put(t,g,l,r,root(s,h));
 }
 if(wt){U m=mask(s,N,wt),v=(U(1)<<(a-1))|(U(1)<<(c-1));for(int h=1;h<=N;h++)if((m>>(h-1)&1)&&!(i<h&&h<=k))v|=U(1)<<(h-1+(i<h)+(j<h)+(k<h));setmask(t,N+3,v,wt);}
 if(mirror){Key r=reflect(t,N+3,wt);if(r<t)return r;}return t;
}
void print_hist(const Hist&h,int n){U all=0;for(auto [k,v]:h)add(all,v);std::cout<<"N "<<n<<" total "<<all<<"\n";for(auto [k,v]:h)std::cout<<"H "<<n<<" "<<std::get<0>(k)<<" "<<std::get<1>(k)<<" "<<v<<"\n";std::cout<<std::flush;}
int main(int argc,char**argv){int maxn=argc>1?std::stoi(argv[1]):7;bool wt=argc>2?std::stoi(argv[2]):true;bool mirror=argc>3?std::stoi(argv[3]):true;if(maxn<1||maxn>10||(wt&&maxn>9))throw std::invalid_argument("packed state bound");
 Key init{};put(init,0,0,0,1);Map cur;cur[init]=1;
 for(int n=0;n<maxn;n++){int N=3*n;Hist h;for(auto& [s,v]:cur)add(h[{s[0],wt?2*n-__builtin_popcountll(mask(s,N,wt)):0}],v);std::cout<<"S "<<n<<" "<<cur.size()<<"\n";print_hist(h,n);
  if(n+1==maxn){Hist out;for(auto&[s,v]:cur){U m=mask(s,N,wt);int e=wt?2*n-__builtin_popcountll(m):0;int P[32]{};for(int z=0;z<N;z++)P[z+1]=P[z]+((m>>z)&1);for(int j=0;j<=N;j++){
   if(!wt){U num=U(j-L(s,j)+1)*(R(s,j)-j+1);if(v&&num>UINT64_MAX/v)throw std::overflow_error("mul");add(out[{s[0]+root(s,j),0}],v*num);}
   else{int a[32]{},b[32]{};for(int i=L(s,j);i<=j;i++)a[P[j]-P[i]]++;for(int k=j;k<=R(s,j);k++)b[P[k]-P[j]]++;for(int x=0;x<=P[j]-P[L(s,j)];x++)if(a[x])for(int y=0;y<=P[R(s,j)]-P[j];y++)if(b[y]){U num=U(a[x])*b[y];if(v&&num>UINT64_MAX/v)throw std::overflow_error("mul");add(out[{s[0]+root(s,j),e+x+y}],v*num);}}
  }}print_hist(out,n+1);break;}
  Map dst;dst.reserve(cur.size()*20+1);for(auto&[s,v]:cur)for(int j=0;j<=N;j++)for(int i=L(s,j);i<=j;i++)for(int k=j;k<=R(s,j);k++)add(dst[next(s,N,i,j,k,wt,mirror)],v);cur.swap(dst);
 }
}
