#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
using I=long long;
constexpr int N=60,H=N/2;constexpr I T=3000000, UNIT=2*T*T/N;
using Vec=std::array<I,H+1>;
struct Bounds{Vec l,g;};
I nodes=0, leaves=0, node_limit=100000, slack=0;int maxdepth=0;
Vec pairs(const Vec&f){Vec p{};for(int i=1;i<=H;i++)for(int j=0;j<i;j++)p[i]+=(f[j+1]-f[j])*f[i-j];return p;}
Vec required(const Vec&l){Vec p=pairs(l), r{};I extra=0;for(int i=1;i<=H;i++){if(i>=2)extra=std::max(extra,p[i-2]-(i-1)*UNIT);r[i]=i*UNIT+extra-slack;}return r;}
bool bad(const Vec&p,const Vec&r){for(int i=1;i<=H;i++)if(p[i]<r[i])return true;return false;}
void monotone(Bounds &b){for(int i=H-1;i>=1;i--)b.g[i]=std::min(b.g[i],b.g[i+1]);for(int i=2;i<=H;i++)b.l[i]=std::max(b.l[i],b.l[i-1]);}
bool empty(const Bounds&b){for(int i=1;i<=H;i++)if(b.l[i]>b.g[i])return true;return false;}
Vec cap(Vec g,int j,I v){for(int i=j;i>=1&&g[i]>v;i--)g[i]=v;return g;}
Vec floorat(Vec l,int j,I v){for(int i=j;i<=H&&l[i]<v;i++)l[i]=v;return l;}
bool band_bad(const Bounds& b){
 // all ordered pairs in the band (t/N,i/N] must have p+q in [t-1,i-1].
 for(int i=1;i<=H;i++)for(int t=1;t<i;t++){
  I bound=0, next=0;
  for(int p=i-1;p>=0;p--){
   I w=b.g[i-p]-b.l[std::max(0,t-p-1)];
   I dw=w-next;bound+=dw*(dw>=0?b.g[p+1]:b.l[p+1]);next=w;
  }
  if(bound<(i-t)*UNIT-slack)return true;
 }
 return false;
}
bool propagate(Bounds&b){for(int round=0;round<12;round++){
 monotone(b);if(empty(b))return false;
 Vec p=pairs(b.g),r=required(b.l);if(bad(p,r)||band_bad(b))return false;
 I change=0;
 for(int j=1;j<=H;j++){
  I lo=b.l[j], hi=b.g[j];if(lo>=hi)continue;
  for(int s=0;s<11&&hi-lo>1;s++){
   I m=(lo+hi)/2;if(bad(pairs(cap(b.g,j,m)),r))lo=m;else hi=m;
  }
  change+=lo-b.l[j]; b.l[j]=lo;
 }
 monotone(b);if(empty(b))return false;
 if(bad(p,required(b.l)))return false;
 for(int j=1;j<=H;j++){
  I lo=b.l[j],hi=b.g[j];if(lo>=hi)continue;
  for(int s=0;s<11&&hi-lo>1;s++){
   I m=(lo+hi+1)/2;if(bad(p,required(floorat(b.l,j,m))))hi=m;else lo=m;
  }
  change+=b.g[j]-hi;b.g[j]=hi;
 }
 monotone(b);if(empty(b))return false;
 if(bad(pairs(b.g),required(b.l)))return false;
 if(change<10)break;
 }
 return true;
}
bool prove(Bounds b,int depth){++nodes;maxdepth=std::max(maxdepth,depth);if(nodes%100==0)std::cerr<<nodes<<" nodes, "<<leaves<<" leaves, depth "<<depth<<"\n";
 if(!propagate(b)){++leaves;return true;}
 if(depth>=70||nodes>node_limit)return false;
 int j=1;for(int i=2;i<=H;i++)if((b.g[i]-b.l[i])*(H+1-i)>(b.g[j]-b.l[j])*(H+1-j))j=i;
 if(b.g[j]-b.l[j]<=1)return false;
 I mid=(b.g[j]+b.l[j])/2;
 Bounds a=b;a.g=cap(a.g,j,mid);if(!prove(a,depth+1))return false;
 b.l=floorat(b.l,j,mid);return prove(b,depth+1);
}
I isqrt(I v){I lo=0,hi=T+1;while(hi-lo>1){I m=(lo+hi)/2;if(m*m<=v)lo=m;else hi=m;}return lo;}
int main(int argc,char**argv){I m=argc>1?std::stoll(argv[1]):593;if(argc>2)node_limit=std::stoll(argv[2]);if(argc>3)slack=std::stoll(argv[3])*(T*T/1000000);if(m<1||m>1000||node_limit<1||node_limit>10000000||slack<0||slack>T*T)return 2;Bounds b{};for(int i=1;i<=H;i++){b.g[i]=(T*m*N+1000*(N-i)-1)/(1000*(N-i));b.l[i]=isqrt(std::max<I>(0,i*UNIT-slack));}bool ok=prove(b,0);std::cout<<"M="<<m<<"/1000 "<<(ok?"IMPOSSIBLE":"UNKNOWN")<<" slack="<<slack/(T*T/1000000)<<"ppm nodes="<<nodes<<" leaves="<<leaves<<" depth="<<maxdepth<<"\n";if(ok&&nodes!=2*leaves-1)return 2;return !ok;}
