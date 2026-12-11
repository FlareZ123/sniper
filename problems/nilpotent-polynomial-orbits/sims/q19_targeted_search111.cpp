// Deterministic discovery of additional composite-safe discriminant witnesses.
// Build: g++ -O3 -std=c++17 q19_targeted_search111.cpp -o /tmp/q19target
// See the companion proof for inputs and replay commands.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using U=uint64_t;using W=__uint128_t;
U powm(U a,U e,U m){U r=1;while(e){if(e&1)r=(W)r*a%m;a=(W)a*a%m;e>>=1;}return r;}
int main(int argc,char**argv){
 if(argc!=8){cerr<<"usage: q19target residual prior-witnesses limit low high first-order last-order\n";return 2;}
 int S=140210,limit=stoi(argv[3]);U low=stoull(argv[4]),high=stoull(argv[5]);int start=stoi(argv[6]),end=stoi(argv[7]);
 if(limit<=0||low<=100000000||high>1000000000000ULL||high<low||start<1||end>2*S||start>end)return 2;
 vector<unsigned char> pos(S+1),neg(S+1);ifstream in(argv[1]);if(!in)return 2;int s,g;
 while(in>>s>>g){if(s<1||s>S||(g!=1&&g!=-1))abort();(g==1?pos:neg)[s]=1;}
 array<bool,73> sq{};for(int x=0;x<73;x++)sq[x*x%73]=1;
 ifstream old(argv[2]);if(!old)return 2;int d,fl;U p;
 auto mark=[&](int d,bool half){int a=0,b=0;for(int s=d;s<=S;s+=d)if(pos[s]){pos[s]=0;a++;}if(half&&d%2==0)for(int s=d/2;s<=S;s+=d)if(neg[s]){neg[s]=0;b++;}return pair(a,b);};
 while(old>>d>>p>>fl){
  if(d<1||d>2*S||p<=100000000||p>1000000000000ULL||p%2!=1||sq[p%73]||powm(3,d,p)!=1||fl!=(d%2==0&&powm(3,d/2,p)==p-1))abort();
  mark(d,fl);
 }
 vector<int> ps={3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,79,83,89,97};
 int hit=0,remp=0,remn=0;U tests=0;
 for(int d=max(3,start);d<=min(2*S,end);d++){
  bool wantp=false,wantn=false;for(int s=d;s<=S;s+=d)if(pos[s]){wantp=true;break;}if(d%2==0)for(int s=d/2;s<=S;s+=d)if(neg[s]){wantn=true;break;}
  if(!wantp&&!wantn)continue;
  U k0=max<U>(1,(low+d-2)/d),k1=min<U>((high-1)/d,k0+limit-1);if(d&1)k0+=(k0&1);
  for(U k=k0;k<=k1;k+=1+(d&1)){
   U p=k*d+1;if(sq[p%73])continue;bool small=false;for(int q:ps)if(p%q==0){small=true;break;}if(small)continue;
   ++tests;U z=powm(3,d/2,p);
   if(d%2==0){if(z!=p-1&&(!wantp||z!=1))continue;}
   else if((W)z*z*3%p!=1)continue;
   bool half=d%2==0&&z==p-1;
   if(!wantp&&!half)continue;
   auto [a,b]=mark(d,half);if(!a&&!b)continue;
   cout<<d<<' '<<p<<' '<<half<<'\n';cout.flush();hit++;remp+=a;remn+=b;wantp=false;if(half)wantn=false;if(!wantp&&!wantn)break;
  }
 }
 cerr<<"tested "<<tests<<" hits "<<hit<<" exclusions +"<<remp<<" -"<<remn<<'\n';
}
