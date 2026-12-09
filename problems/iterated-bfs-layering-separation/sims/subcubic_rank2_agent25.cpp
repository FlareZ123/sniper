// Reproduce with: c++ -std=c++17 -O3 subcubic_rank2_agent25.cpp -o rank2 && ./rank2 8
// Exact enumeration with a fixed degree-three root and its labeled neighbors.
#include <array>
#include <cstdint>
#include <iostream>
#include <string>
using namespace std;
using Mask=uint32_t;
int n; Mask all; array<Mask,32> a{}; array<int,32> deg{};
uint64_t checked=0; bool found=false; int minHigh=100;
int pop(Mask m){return __builtin_popcount(m);}
int low(Mask m){return __builtin_ctz(m);}
Mask expand(Mask m){Mask x=0;while(m){int v=low(m);m&=m-1;x|=a[v];}return x;}
Mask component(Mask s,int v){Mask c=Mask(1)<<v;while(true){Mask t=c|(expand(c)&s);if(t==c)return c;c=t;}}
bool nonclique(Mask s){while(s){Mask c=component(s,low(s));if(pop(c)>=3){for(Mask m=c;m;m&=m-1){int v=low(m);if(pop(a[v]&c)<pop(c)-1)return true;}}s&=~c;}return false;}
bool rank2(){if(component(all,0)!=all)return false;for(int r=0;r<n;r++){if(!nonclique(all^(Mask(1)<<r)))return false;Mask front=Mask(1)<<r,seen=front;bool ok=false;while(front){front=expand(front)&all&~seen;seen|=front;if(nonclique(front)){ok=true;break;}}if(!ok)return false;}return true;}
void eval(){checked++;if(!rank2())return;int t=0;for(int i=0;i<n;i++)t+=deg[i]==3;if(t<minHigh){minHigh=t;found=true;cout<<"witness n="<<n<<" high="<<t<<" edges=";for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(a[i]&(Mask(1)<<j))cout<<i<<"-"<<j<<",";cout<<"\n";}}
void gen(int i);
void choose(int i,int j,int rem){if(j==n||rem==0){gen(i+1);return;}choose(i,j+1,rem);if(deg[j]<3){a[i]|=Mask(1)<<j;a[j]|=Mask(1)<<i;deg[i]++;deg[j]++;choose(i,j+1,rem-1);deg[i]--;deg[j]--;a[i]^=Mask(1)<<j;a[j]^=Mask(1)<<i;}}
void gen(int i){if(i==n){eval();return;}choose(i,i+1,3-deg[i]);}
int main(int argc,char**argv){int limit=argc>1?stoi(argv[1]):8;if(limit<4||limit>12)return 2;for(n=4;n<=limit;n++){all=(Mask(1)<<n)-1;a.fill(0);deg.fill(0);checked=0;found=false;minHigh=100;for(int j=1;j<=3;j++){a[0]|=Mask(1)<<j;a[j]|=1;deg[0]++;deg[j]++;}gen(1);cout<<"n="<<n<<" checked="<<checked<<" min_high="<<(found?minHigh:-1)<<endl;}}
