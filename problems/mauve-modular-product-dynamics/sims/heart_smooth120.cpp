#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
// Exact for E supported on prime divisors of D, with fixed valuations v_p(d)=v_p(E)
int main(int argc,char**argv){
 int M=argc>1?atoi(argv[1]):200,D=argc>2?atoi(argv[2]):30,E=argc>3?atoi(argv[3]):1;
 if(D<2||M<1||E<1)return 2;
 vector<int> ps;int rem=D;for(int p=2;p<=rem;++p)if(rem%p==0){ps.push_back(p);while(rem%p==0)rem/=p;}
 rem=E;for(int p:ps)while(rem%p==0)rem/=p;if(rem!=1)return 2;
 vector<int> units,uid(D,-1),inv(D,-1);for(int d=1;d<D;++d)if(gcd(d,D)==1){uid[d]=units.size();units.push_back(d);}
 for(int x:units)for(int y:units)if((int64_t(x)*y)%D==1){inv[x]=y;break;}
 uint64_t H=units.size(),S=uint64_t(M)*M*H;if(S>2000000000ULL)return 3;
 vector<int> h(2*M+1),m(2*M+1),f(2*M+1);
 for(int s=2;s<=2*M;++s){int t=s;for(int p:ps)while(t%p==0)t/=p;int Ppart=s/t,G=gcd(Ppart,E);m[s]=t;h[s]=Ppart/G;f[s]=E/G;if(h[s]<=1||D%h[s]!=0)h[s]=0;}
 vector<uint8_t> color(S,0);auto id=[&](int a,int b,int d){return (uint64_t(a-1)*M+(b-1))*H+uid[d];};
 auto decode=[&](uint64_t z,int &a,int &b,int&d){d=units[z%H];z/=H;b=z%M+1;z/=M;a=z+1;};
 auto step=[&](uint64_t z,int&gain)->uint64_t{
  int a,b,d;decode(z,a,b,d);int s=a+b,Hs=h[s];if(!Hs)return S;
  int j=uint64_t(d)*a%Hs*b%Hs*(f[s]%Hs)%Hs*(inv[m[s]%D]%Hs)%Hs;if(j==0)return S;
  int r=j*(s/Hs);gain=gcd(b,r);int aa=b/gain,bb=r/gain;
  if(aa>M||bb>M||gcd(gain,D)!=1)return S;
  return id(aa,bb,(uint64_t(d)*gain)%D);
 };
 uint64_t visited=0,cycles=0,maxlen=0;vector<uint64_t> path;
 for(int a=1;a<=M;++a)for(int b=1;b<=M;++b)if(gcd(a,b)==1)for(int d:units){
  uint64_t z=id(a,b,d);if(color[z])continue;path.clear();int g;
  while(z!=S&&color[z]==0){color[z]=1;path.push_back(z);++visited;z=step(z,g);}
  if(z!=S&&color[z]==1){++cycles;auto i=find(path.begin(),path.end(),z);maxlen=max(maxlen,uint64_t(path.end()-i));bool expand=false;for(auto j=i;j!=path.end();++j){step(*j,g);if(g>1)expand=true;}
   if(expand){cout<<"EXPANDING M="<<M<<" D="<<D<<" E="<<E<<" length="<<(path.end()-i)<<"\n";for(auto j=i;j!=path.end();++j){int aa,bb,dd;decode(*j,aa,bb,dd);step(*j,g);cout<<aa<<' '<<bb<<' '<<dd<<' '<<g<<'\n';}return 0;}
  }
  for(uint64_t j:path)color[j]=2;
 }
 cout<<"NO EXPANDING M="<<M<<" D="<<D<<" E="<<E<<" visited="<<visited<<" cycles="<<cycles<<" maxlen="<<maxlen<<"\n";
}
