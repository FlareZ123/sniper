#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <string>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using u64=uint64_t;using u128=__uint128_t;using Z=boost::multiprecision::cpp_int;
constexpr u64 Q=1000000, LIMIT=(u64(1)<<27), INITIAL=(u64(1)<<24);
string show(u128 x){if(!x)return "0";string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
struct Edge{uint32_t dst;uint8_t wt;};
struct Transfer{
 int n,t,h;uint32_t N,idx=0;vector<uint32_t> dst;vector<uint8_t> wt;vector<uint32_t> w;int a[16];
 Transfer(int n_,int t_):n(n_),t(t_),h(n-t){u64 z=1;for(int i=0;i<t;i++)z*=n-i;assert(z<UINT32_MAX);N=z;dst.resize((size_t)N*h);wt.resize((size_t)N*h);w.resize(N);gen(0,0,1);assert(idx==N);Z c=1;for(int i=1;i<t;i++)c*=n+1;c*=n-t+1;Z sw=0;for(auto v:w)sw+=v;assert(sw==c);}
 uint32_t rank_shift(int x){uint32_t id=0;unsigned used=0;for(int j=1;j<=t;j++){int z=j==t?x:a[j];unsigned low=(1u<<z)-1;int d=z-__builtin_popcount(used&low);id=id*(n-j+1)+d;used|=1u<<z;}assert(id<N);return id;}
 void gen(int k,unsigned mask,u64 weight){
  if(k==t){assert(weight<=UINT32_MAX);w[idx]=weight;int prev=-1,j=0;for(int x=0;x<n;x++)if(!(mask&(1u<<x))){dst[(size_t)idx*h+j]=rank_shift(x);wt[(size_t)idx*h+j++]=x-prev;prev=x;}assert(j==h);idx++;return;}
  int prev=-1;for(int x=0;x<n;x++)if(!(mask&(1u<<x))){a[k]=x;gen(k+1,mask|(1u<<x),weight*(x-prev));prev=x;}
 }
};
int main(int argc,char**argv){
 assert(argc==5);int n=stoi(argv[1]),t=stoi(argv[2]),K=stoi(argv[3]),stride=stoi(argv[4]);assert(0<t&&t<n&&n<=16&&K>=1&&stride>=1);
 Transfer T(n,t);cerr<<"states "<<n<<" "<<t<<" "<<T.N<<endl;
 vector<uint32_t> lo(T.N,INITIAL),hi(T.N,INITIAL);vector<uint32_t> a(T.N),b(T.N);int exp=-24;
 auto report=[&](int k,u64 L,u64 U){u128 l=0,h=0;for(uint32_t i=0;i<T.N;i++){l+=(u128)lo[i]*T.w[i];h+=(u128)hi[i]*T.w[i];}cout<<k<<" "<<exp<<" "<<show(l)<<" "<<show(h)<<" "<<L<<" "<<U<<"\n";};
 report(0,0,Q*n);
 for(int k=1;k<=K;k++){
  u64 mx=0;
  for(uint32_t i=0;i<T.N;i++){u64 al=0,bh=0;for(int j=0;j<T.h;j++){size_t z=(size_t)i*T.h+j;al+=T.wt[z]*(u64)lo[T.dst[z]];bh+=T.wt[z]*(u64)hi[T.dst[z]];}a[i]=al;b[i]=bh;assert(al<=UINT32_MAX&&bh<=UINT32_MAX);mx=max(mx,bh);}
  int sh=0;while(mx>LIMIT){mx=(mx+1)>>1;sh++;}u64 d=1ULL<<sh;
  u64 L=0,U=Q*n;
  if(k%stride==0||k==K){L=UINT64_MAX;U=0;for(uint32_t i=0;i<T.N;i++){assert(lo[i]);u64 av=a[i]/d,bv=(b[i]+d-1)/d;u64 l=(u128)Q*av*d/hi[i];u64 u=((u128)Q*bv*d+lo[i]-1)/lo[i];L=min(L,l);U=max(U,u);a[i]=av;b[i]=bv;}}
  else for(uint32_t i=0;i<T.N;i++){a[i]/=d;b[i]=(b[i]+d-1)/d;}
  exp+=sh;lo.swap(a);hi.swap(b);report(k,L,U);
  if(k%10==0)cerr<<n<<" "<<t<<" k="<<k<<" ratio="<<L<<".."<<U<<endl;
 }
}
