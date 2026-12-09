#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>
using namespace std;using I=int64_t;using U=uint64_t;
struct Tail{uint32_t index;uint16_t mask;};
int main(int argc,char**argv){
 assert(argc>=6);
 int t=atoi(argv[1]),n=atoi(argv[2]),L=atoi(argv[3]),H=atoi(argv[4]);int sign=atoi(argv[5]);assert(t==6||t==7);
 assert(t<L&&L<=15&&n>=L&&n<=200&&H>0&&H<100&&(sign==1||sign==-1));
 int a=argc>6?atoi(argv[6]):6,b=argc>7?atoi(argv[7]):n-6;assert(a>0&&b>0&&a<=100000&&b<=100000);
 int B=L+1;U stride=1;for(int j=1;j<t;++j)stride*=B;U size=stride*B;assert(size<UINT32_MAX);
 unsigned full=(1u<<L)-1;vector<Tail> tails;
 for(U u=0;u<stride;++u){U v=u;unsigned mask=0;bool ok=true;for(int j=1;j<t;++j){int x=v%B;v/=B;if(x==L)continue;if(mask&(1u<<x)){ok=false;break;}mask|=1u<<x;}if(ok)tails.push_back({uint32_t(u),uint16_t(mask)});}
 cerr<<"t="<<t<<" n="<<n<<" L="<<L<<" tails="<<tails.size()<<" dense="<<size<<"\n";
 vector<I> f(size,0),g(size,0);const I scale=1LL<<32;
 assert((__int128)(a+b*t)*scale*4*n < numeric_limits<I>::max());
 // Oldest digit is least significant. Tail vacancies always number at least two.
 for(auto [u,mask]:tails){unsigned vac=full&~mask;int r=__builtin_ctz(vac);f[U(u)*B+L]=scale*sign*(a-b*r);for(unsigned v=vac;v;v&=v-1){int x=__builtin_ctz(v);int r=__builtin_ctz(vac&~(1u<<x));f[U(u)*B+x]=scale*sign*(a-b*r);}}
 for(int h=1;h<=H;++h){I mn=numeric_limits<I>::max();
  for(auto [u,mask]:tails){unsigned vac=full&~mask;int vs[16],count=0;I w[16];
   for(unsigned v=vac;v;v&=v-1){int x=__builtin_ctz(v);vs[count]=x;w[count++]=f[u+stride*x];}
   vs[count]=L;I wi=f[u+stride*L];int k=t-__builtin_popcount(mask);
   // Ordinary grouped transfer with invisible oldest.
   I sum=(n-L)*wi;for(int j=0;j<count;++j)sum+=(vs[j+1]-vs[j])*w[j];
   // Adversarial outside spillover: minimum over the two endpoints 0,K.
   I r=sum+min(n-L,k)*min<I>(0,w[count-1]-wi);
   I z=r/n-(r<0&&r%n!=0);g[U(u)*B+L]=z;mn=min(mn,z);
   for(int j=0;j<count;++j){
    I r=sum+(vs[j+1]-vs[j])*((j?w[j-1]:0)-w[j]);
    I wm=w[j==count-1?count-2:count-1];
    r+=min(n-L,k-1)*min<I>(0,wm-wi);
    I z=r/n-(r<0&&r%n!=0);g[U(u)*B+vs[j]]=z;mn=min(mn,z);
   }
  }
  f.swap(g);cout<<h<<' '<<mn<<' '<<f[size-1]<<'\n'<<flush;
  if(mn>0&&h>=t)break;
 }
}
