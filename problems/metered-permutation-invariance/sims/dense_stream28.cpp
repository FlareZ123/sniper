// Exact relative-interval backward transfer for uniform metered parking.
// g++ -O3 -march=native -fopenmp -std=c++17 dense_stream28.cpp -o dense_stream28
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <string>
#include <limits>
#include <omp.h>
using U=uint32_t;using W=uint64_t;using D=__uint128_t;
static constexpr U CAP=(1u<<30)-1, START=1u<<29;
std::string str(D x){if(!x)return "0";std::string s;while(x){s.push_back('0'+x%10);x/=10;}std::reverse(s.begin(),s.end());return s;}
struct Stats{U mn=UINT32_MAX,mx=0;W loN=0,loD=0,hiN=0,hiD=0,ws=0;D dot=0;};
struct Pass {
 int n,t,shift,x;U full;const U* old;U* next;W pos,end;Stats st;
 void leaf(U avail,W rank,W w){
   // q=(x,tail); all successors are consecutive by final-site digit.
   const U* a=old+rank*(n-t+1); U c=avail|(1u<<x); int j=0,prev=-1; W sum=0;
   while(c){int h=__builtin_ctz(c);c&=c-1;if(h!=x){sum+=W(h-prev)*a[j];prev=h;}++j;}
   assert(j==n-t+1 && pos<end && sum>0);
   U p=old[pos],z=U(sum>>shift);assert(p>0&&z>0&&z<=CAP);
   next[pos++]=z;st.mn=std::min(st.mn,z);st.mx=std::max(st.mx,z);
   // n*CAP^2 < 2^64 for n<=15; exact ratio extrema.
   if(!st.loD || sum*st.loD<st.loN*p){st.loN=sum;st.loD=p;}
   if(!st.hiD || sum*st.hiD>st.hiN*p){st.hiN=sum;st.hiD=p;}
   st.dot+=D(w)*z;st.ws+=w;
 }
 void walk(int j,U avail,W rank,W w){
   if(j==t-1){leaf(avail,rank,w);return;}
   U bits=avail;
   while(bits){int y=__builtin_ctz(bits);U b=1u<<y;bits&=bits-1;U below=avail&(b-1);
     int digit=__builtin_popcount(below)+(x<y);
     int prev=below?31-__builtin_clz(below):-1;
     walk(j+1,avail^b,rank*(n-j)+digit,w*W(y-prev));
   }
 }
};
W fall(int n,int k){W z=1;for(int j=0;j<k;j++){assert(z<=UINT64_MAX/W(n-j));z*=n-j;}return z;}
int main(int argc,char**argv){assert(argc==4);int n=atoi(argv[1]),t=atoi(argv[2]),H=atoi(argv[3]);assert(2<=n&&n<=15&&1<=t&&t<n&&H>0);
 W N=fall(n,t),B=N/n;assert(N<=3000000000ULL);assert(D(n)*CAP*CAP<=UINT64_MAX);
 // Sum of classical prefix weights C_t=(n+1-t)(n+1)^(t-1).
 W C=n+1-t;for(int i=1;i<t;i++){assert(C<=UINT64_MAX/W(n+1));C*=n+1;}
 std::vector<U> f(N,START),g(N);U mx=START;long long e=-29;
 std::cout<<"# n t N C_t\n"<<n<<" "<<t<<" "<<N<<" "<<C<<"\n# k e min max loNum loDen hiNum hiDen dot\n"<<std::flush;
 std::cout<<0<<" "<<e<<" "<<START<<" "<<START<<" 0 1 0 1 "<<str(D(C)*START)<<"\n"<<std::flush;
 for(int k=1;k<=H;k++){
   int sh=0;while((W(n)*mx>>sh)>CAP)++sh;
   std::vector<Stats> out(n);
   #pragma omp parallel for schedule(static)
   for(int x=0;x<n;x++){
     Pass p{n,t,sh,x,(1u<<n)-1,f.data(),g.data(),W(x)*B,W(x+1)*B,{}};
     p.walk(0,p.full^(1u<<x),0,1);assert(p.pos==p.end);out[x]=p.st;
   }
   Stats z;
   for(const auto&a:out){z.mn=std::min(z.mn,a.mn);z.mx=std::max(z.mx,a.mx);z.dot+=a.dot;z.ws+=a.ws;
     if(!z.loD||a.loN*z.loD<z.loN*a.loD){z.loN=a.loN;z.loD=a.loD;}
     if(!z.hiD||a.hiN*z.hiD>z.hiN*a.hiD){z.hiN=a.hiN;z.hiD=a.hiD;}}
   assert(z.ws==C);e+=sh;mx=z.mx;
   std::cout<<k<<" "<<e<<" "<<z.mn<<" "<<z.mx<<" "<<z.loN<<" "<<z.loD<<" "<<z.hiN<<" "<<z.hiD<<" "<<str(z.dot)<<"\n"<<std::flush;
   f.swap(g);
 }
}
