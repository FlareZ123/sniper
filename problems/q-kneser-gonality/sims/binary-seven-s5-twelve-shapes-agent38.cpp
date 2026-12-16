// Exact translation-shape census in W0=F2^5. C++17, stdout consumed by
// binary-seven-s5-twelve-agent38.py; no external libraries or input data.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using u32=uint32_t;
static inline u32 shift(u32 m,int t){
 if(t&1)m=((m&0x55555555u)<<1)|((m&0xaaaaaaaau)>>1);
 if(t&2)m=((m&0x33333333u)<<2)|((m&0xccccccccu)>>2);
 if(t&4)m=((m&0x0f0f0f0fu)<<4)|((m&0xf0f0f0f0u)>>4);
 if(t&8)m=((m&0x00ff00ffu)<<8)|((m&0xff00ff00u)>>8);
 if(t&16)m=(m<<16)|(m>>16);
 return m;
}
static inline int pop(u32 a){return __builtin_popcount(a);}
static inline int lsb(u32 a){return __builtin_ctz(a);}
static inline u32 canon(u32 m){
 assert(m);u32 n=~0u;
 // Canonical among translates containing 0.
 for(u32 r=m;r;r&=r-1)n=min(n,shift(m,lsb(r)));
 return n;
}
static inline int brank(vector<int> a){
 int b[5]={},n=0;
 for(int x:a)for(int j=4;j>=0;--j)if(x>>j&1){
  if(b[j])x^=b[j];else{b[j]=x;n++;break;}
 }
 return n;
}
struct Shape{u32 m,S,P;int sum,dim;u32 sig[32]={};};
Shape make(u32 m,bool heavy){
 Shape a{};a.m=m;int z=0;vector<int> V;
 for(u32 r=m;r;r&=r-1){int x=lsb(r);z^=x;V.push_back(x^lsb(m));}
 a.sum=z;a.dim=brank(V);
 for(int t=1;t<32;t++){
  u32 s=shift(m,t);
  if(s==m)a.P|=1u<<t;
  if(!(s&m)){a.S|=1u<<t;u32 q=m|s;a.sig[t]=canon(heavy?~q:q);}
 }
 return a;
}
int main(){
 vector<Shape> H,L; long long tried=0;
 // Every heavy set independent along 1 picks twelve different pairs
 // of the 16. Translate so 0 is present; enumerate every such set.
 for(unsigned pairs=1;pairs<65536;pairs++)if((pairs&1)&&__builtin_popcount(pairs)==12){
  int x[12],n=0;for(int i=0;i<16;i++)if(pairs>>i&1)x[n++]=2*i;
  for(int b=0;b<4096;b+=2){
   u32 m=0;for(int j=0;j<12;j++)m|=1u<<(x[j]+(b>>j&1));tried++;
   u32 S=0;for(int t=1;t<32;t++)if(!(m&shift(m,t)))S|=1u<<t;
   if(pop(S)<5||canon(m)!=m)continue;
   H.push_back(make(m,true));
  }
 }
 for(int i=1;i<32;i++)for(int j=i+1;j<32;j++)for(int k=j+1;k<32;k++){
  u32 m=1|(1u<<i)|(1u<<j)|(1u<<k);
  if(canon(m)==m)L.push_back(make(m,false));
 }
 assert(tried==2795520&&H.size()==26600&&L.size()==1240);
 cerr<<"tried "<<tried<<" heavy "<<H.size()<<" light "<<L.size()<<"\n";
 for(const auto*v:{&H,&L}){
  cout<<v->size()<<"\n";
  for(const auto&a:*v){
   cout<<a.m<<" "<<a.S<<" "<<a.P<<" "<<a.sum<<" "<<a.dim;
   for(int t=1;t<32;t++)cout<<" "<<a.sig[t];cout<<"\n";
  }
 }
}
