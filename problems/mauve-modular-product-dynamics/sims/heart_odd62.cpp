#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using u64=uint64_t;
struct Pair { int a,b,h,m,alpha; };
int inv(int a,int m){int r=m,s=a,t=0,u=1;while(s){int q=r/s;int nr=r-q*s;r=s;s=nr;int nt=t-q*u;t=u;u=nt;} assert(r==1);return (t%m+m)%m;}
int main(int argc,char**argv){
 if(argc!=4){cerr<<"usage: heart_odd62 M D E\n";return 2;} const int M=atoi(argv[1]),D=atoi(argv[2]),E=atoi(argv[3]);if(M<1||D<2||E<1)return 2;
 vector<int> ps;int rem=D;for(int p=2;p<=rem;++p)if(rem%p==0){ps.push_back(p);while(rem%p==0)rem/=p;}
 rem=E;for(int p:ps)while(rem%p==0)rem/=p;if(rem!=1)return 2;
 vector<int> units,uid(D,-1);for(int d=1;d<D;d++)if(gcd(d,D)==1){uid[d]=units.size();units.push_back(d);}const u64 U=units.size();
 vector<int> pairid((M+1)*(M+1),-1);vector<Pair> pairs;
 for(int a=1;a<=M;a++)for(int b=1;b<=M;b++)if(gcd(a,b)==1){int s=a+b,m=s;for(int p:ps)while(m%p==0)m/=p;int sp=s/m,G=gcd(sp,E),h=sp/G;if(h<=1||D%h!=0)continue;int alpha=(u64(E/G)%h*a*b%h)*inv(m%h,h)%h;assert(gcd(alpha,h)==1);pairid[a*(M+1)+b]=pairs.size();pairs.push_back({a,b,h,m,alpha});}
 u64 S=pairs.size()*U;if(S>1000000000ULL){cerr<<"too many states "<<S<<"\n";return 2;}
 vector<uint8_t> color(S,0);vector<u64> path;u64 cycles=0,maxlen=0,processed=0;
 auto step=[&](u64 st)->pair<u64,int>{auto p=pairs[st/U];int delta=units[st%U];int j=u64(delta)*p.alpha%p.h;assert(j>0);int r=j*((p.a+p.b)/p.h);int g=gcd(p.b,r);if(gcd(g,D)!=1||r/g>M)return {S,0};int nid=pairid[(p.b/g)*(M+1)+r/g];if(nid<0)return {S,0};int dd=u64(delta)*g%D;assert(uid[dd]>=0);return {u64(nid)*U+uid[dd],g};};
 for(u64 st=0;st<S;++st){if(color[st])continue;path.clear();u64 x=st;while(x<S&&color[x]==0){color[x]=1;path.push_back(x);x=step(x).first;}if(x<S&&color[x]==1){auto it=find(path.begin(),path.end(),x);assert(it!=path.end());cycles++;u64 n=path.end()-it;maxlen=max(maxlen,n);bool gain=false;for(auto y=it;y!=path.end();++y)gain|=step(*y).second>1;if(gain){cout<<"EXPANDING M="<<M<<" D="<<D<<" E="<<E<<" n="<<n<<"\n";for(auto y=it;y!=path.end();++y){auto p=pairs[*y/U];cout<<p.a<<" "<<p.b<<" "<<units[*y%U]<<" "<<step(*y).second<<"\n";}return 0;}}for(auto y:path){color[y]=2;processed++;}}
 assert(processed==S);cout<<"NO_EXPANDING M="<<M<<" D="<<D<<" E="<<E<<" pairs="<<pairs.size()<<" states="<<S<<" cycles="<<cycles<<" maxlen="<<maxlen<<"\n";
}
