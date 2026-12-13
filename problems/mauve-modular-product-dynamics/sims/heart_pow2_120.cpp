#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
// State (a,b,d mod D), odd a,b,d, with D=2^k; all odd parts of pair sums
// will divide the initial scale by CRT when a finite cycle is found.
int main(int argc,char**argv){
 int M=argc>1?atoi(argv[1]):300,D=argc>2?atoi(argv[2]):8;
 if(D<2||(D&(D-1))||M<1) return 2;
 int W=(M+1)/2, H=D/2; uint64_t S=uint64_t(W)*W*H;
 if(S>2000000000ULL) return 3;
 vector<uint8_t> color(S,0); vector<int> inv(D,0);
 for(int x=1;x<D;x+=2)for(int y=1;y<D;y+=2)if((x*y)%D==1){inv[x]=y;break;}
 auto id=[&](int a,int b,int d){return (uint64_t((a-1)/2)*W+(b-1)/2)*H+(d-1)/2;};
 auto decode=[&](uint64_t z,int &a,int &b,int&d){d=2*(z%H)+1;z/=H;b=2*(z%W)+1;z/=W;a=2*z+1;};
 auto step=[&](uint64_t z,int&gain)->uint64_t{
  int a,b,d;decode(z,a,b,d);int s=a+b,h=s&-s;if(h>D)return S;
  int m=s/h,j=(uint64_t(d)*a*b*inv[m%D])&(h-1);if(j==0)return S;
  int r=j*m;gain=gcd(b,r);int aa=b/gain,bb=r/gain;
  if(aa>M||bb>M)return S;
  return id(aa,bb,(uint64_t(d)*gain)&(D-1));
 };
 uint64_t visited=0,cycles=0,maxlen=0;vector<uint64_t> path;
 for(int a=1;a<=M;a+=2)for(int b=1;b<=M;b+=2)if(gcd(a,b)==1)for(int d=1;d<D;d+=2){
  uint64_t z=id(a,b,d);if(color[z])continue;path.clear();int g;
  while(z!=S&&color[z]==0){color[z]=1;path.push_back(z);++visited;z=step(z,g);}
  if(z!=S&&color[z]==1){++cycles;auto i=find(path.begin(),path.end(),z);maxlen=max(maxlen,uint64_t(path.end()-i));bool expand=false;for(auto j=i;j!=path.end();++j){step(*j,g);if(g>1)expand=true;}
   if(expand){cout<<"EXPANDING M="<<M<<" D="<<D<<" length="<<(path.end()-i)<<"\n";for(auto j=i;j!=path.end();++j){int aa,bb,dd;decode(*j,aa,bb,dd);step(*j,g);cout<<aa<<' '<<bb<<' '<<dd<<' '<<g<<'\n';}return 0;}
  }
  for(uint64_t j:path)color[j]=2;
 }
 cout<<"NO EXPANDING M="<<M<<" D="<<D<<" visited="<<visited<<" cycles="<<cycles<<" maxlen="<<maxlen<<"\n";
}
