#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>
using namespace std;using I=int64_t;using U=uint64_t;
int t,L;U C[12][17];unsigned full;vector<uint32_t> pred;vector<uint16_t> vacant;int digits[12];
U rank_prepend(int x){
 U r=0;unsigned v=full;int l=L;
 if(x==L)r=U(l)*C[t-1][l-1];else{r=U(x)*C[t-1][l-1];v&=~(1u<<x);--l;}
 for(int j=0;j<t-1;++j){int d=digits[j],k=t-2-j;if(d==L){if(l)r+=U(l)*C[k][l-1];}else{assert(v&(1u<<d));r+=U(__builtin_popcount(v&((1u<<d)-1)))*C[k][l-1];v&=~(1u<<d);--l;}}
 return r;
}
void enum_tail(int j,unsigned v){if(j==t-1){vacant.push_back(v);for(unsigned z=v;z;z&=z-1){int x=__builtin_ctz(z);pred.push_back(rank_prepend(x));}pred.push_back(rank_prepend(L));return;}for(unsigned z=v;z;z&=z-1){int x=__builtin_ctz(z);digits[j]=x;enum_tail(j+1,v&~(1u<<x));}digits[j]=L;enum_tail(j+1,v);}
int main(int argc,char**argv){assert(argc>=8);t=atoi(argv[1]);int n=atoi(argv[2]);L=atoi(argv[3]);int H=atoi(argv[4]),sign=atoi(argv[5]),a=atoi(argv[6]),b=atoi(argv[7]);assert(t>=1&&t<=10&&t<L&&L<=15&&n>=L&&n<=500&&H>0&&H<150&&(sign==1||sign==-1));assert(a>0&&b>0&&a<=100000&&b<=100000);
 for(int l=0;l<=L;++l)C[0][l]=1;for(int k=1;k<=t;++k){C[k][0]=1;for(int l=1;l<=L;++l)C[k][l]=C[k-1][l]+U(l)*C[k-1][l-1];}U size=C[t][L];assert(size<UINT32_MAX);full=(1u<<L)-1;pred.reserve(size);vacant.reserve(C[t-1][L]);enum_tail(0,full);assert(pred.size()==size&&vacant.size()==C[t-1][L]);
 // The exact lexicographic rotation is a permutation. Guard its range.
 for(auto r:pred)assert(r<size);
 cerr<<"t="<<t<<" n="<<n<<" L="<<L<<" tails="<<vacant.size()<<" states="<<size<<"\n";
 vector<I> f(size,0),g(size,0);const I scale=1LL<<32;assert((__int128)(a+b*t)*scale*4*n < numeric_limits<I>::max());
 U z=0;for(unsigned v:vacant){for(unsigned w=v;w;w&=w-1){int x=__builtin_ctz(w);int r=__builtin_ctz(v&~(1u<<x));f[z++]=scale*sign*(a-b*r);}f[z++]=scale*sign*(a-b*__builtin_ctz(v));}assert(z==size);
 for(int h=1;h<=H;++h){I mn=numeric_limits<I>::max();U u=0;
  for(unsigned vac:vacant){int vs[16],count=0;I w[16];for(unsigned v=vac;v;v&=v-1){int x=__builtin_ctz(v);vs[count]=x;w[count]=f[u+count];++count;}vs[count]=L;I wi=f[u+count];int k=t-(L-count);
   I sum=(n-L)*wi;for(int j=0;j<count;++j)sum+=(vs[j+1]-vs[j])*w[j];I r=sum+min(n-L,k)*min<I>(0,w[count-1]-wi);I zz=r/n-(r<0&&r%n!=0);g[pred[u+count]]=zz;mn=min(mn,zz);
   for(int j=0;j<count;++j){I r=sum+(vs[j+1]-vs[j])*((j?w[j-1]:0)-w[j]);I wm=w[j==count-1?count-2:count-1];r+=min(n-L,k-1)*min<I>(0,wm-wi);I zz=r/n-(r<0&&r%n!=0);g[pred[u+j]]=zz;mn=min(mn,zz);}u+=count+1;
  }assert(u==size);f.swap(g);cout<<h<<' '<<mn<<' '<<f[size-1]<<'\n'<<flush;if(mn>0&&h>=t)break;
 }
}
