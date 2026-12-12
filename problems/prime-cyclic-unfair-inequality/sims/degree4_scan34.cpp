#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <sstream>
#include <string>
#include <vector>
using I=int64_t;using V=std::vector<I>;
I mul(I a,I b,I K){return (__int128)a*b%K;}
I mod(I a,I K){a%=K;return a<0?a+K:a;}
I inv(I a,I K){I r=K,s=a,t=0,u=1;while(s){I q=r/s,z=r-q*s;r=s;s=z;z=t-q*u;t=u;u=z;}assert(r==1);return mod(t,K);}
I isqrt(I K){I a=0,b=K;while(a<b){I m=a+(b-a+1)/2;if(m<=K/m)a=m;else b=m-1;}return a;}
I maxv(const V& v){return *std::max_element(v.begin(),v.end());}
bool good(const V& v){I g=0,lo=INT64_MAX,hi=0;for(I z:v)if(z){g=std::gcd(g,z);lo=std::min(lo,z);hi=std::max(hi,z);}return g==1&&hi>lo;}
struct Gate{int q,h;I K;V a,v;
 Gate(int q_,int h_,I K_,V a_):q(q_),h(h_),K(K_),a(a_),v(q,0){
  assert(q>=11&&K>=4&&K<1000000000&&a.size()==5&&a[h]==0&&a[4]==1&&std::gcd(a[0],K)==1);
  for(int j=0;j<5;j++)if(j!=h)assert(a[j]>0&&a[j]<K);
  v[q-h]=1;I ai=inv(a[0],K);
  for(int j=1;j<q;j++){
   I w=0;for(int l=1;l<5;l++)w=mod(w+mul(a[l],v[(j+q-l)%q],K),K);
   w=mod(-mul(ai,w,K),K);
   if(j>=q-4){assert(w==(j==q-h));}v[j]=w;
  }
  for(int j=0;j<q;j++){I w=0;for(int l=0;l<5;l++)w=mod(w+mul(a[l],v[(j+q-l)%q],K),K);assert(w==0);}
 }
 V scale(const V& v,I t)const{V w;for(I z:v)w.push_back(mul(z,t,K));return w;}
 I minimum(const V& v,I cap)const{
  I best=cap+1;
  for(I t=1;t<=cap&&t<best;t++)if(std::gcd(t,K)==1){
   I g=0,lo=K,hi=0;bool ok=true;
   for(I z:v){I w=mul(z,t,K);if(w>=best){ok=false;break;}if(w){hi=std::max(hi,w);lo=std::min(lo,w);g=std::gcd(g,w);}}
   if(ok&&g==1&&hi>lo)best=hi;
  }
  return best<=cap?best:0;
 }
 bool check(const V& x,const V& y)const{
  bool pos=false,zero=false;
  for(int j=0;j<q;j++){
   __int128 z=0;for(int l=0;l<5;l++)z+=(__int128)x[l]*y[(j+q-l)%q];
   if(z==K)pos=true;else if(z==0)zero=true;else return false;
  }return pos&&zero;
 }
};
int main(){std::string line;int lastq=0,lasth=0;I classes=0,small=0,pairs=0,witnesses=0;
 auto report=[&](){if(lastq)std::cout<<"q="<<lastq<<" missing="<<lasth<<" classes="<<classes<<" feasible_max_classes="<<small<<" exact_pairs="<<pairs<<" witnesses="<<witnesses<<"\n";};
 while(std::getline(std::cin,line)){
  if(line.empty()||line[0]=='#')continue;
  std::istringstream in(line);int q,h;I K;V a(5);assert(in>>q>>h>>K);for(I& z:a)assert(in>>z);
  if(q!=lastq||h!=lasth){report();lastq=q;lasth=h;classes=small=pairs=witnesses=0;}classes++;
  Gate g(q,h,K,a);I cap=isqrt(K),mx=g.minimum(g.a,cap),my=g.minimum(g.v,cap);
  if(!mx&&!my)continue;
  if(!mx)mx=g.minimum(g.a,K/my);
  if(!my&&mx)my=g.minimum(g.v,K/mx);
  if(!mx||!my||mx>K/my)continue;
  small++;
  for(I c=1;c<=K/my;c++)if(std::gcd(c,K)==1){V x=g.scale(g.a,c);I M=maxv(x);if(M>K/my||!good(x))continue;
   for(I t=1;t<=K/M;t++)if(std::gcd(t,K)==1){V y=g.scale(g.v,t);if(maxv(y)>K/M||!good(y))continue;pairs++;
    if(g.check(x,y)){witnesses++;std::cout<<"WITNESS "<<q<<" "<<h<<" "<<K<<" x";for(I z:x)std::cout<<" "<<z;std::cout<<" y";for(I z:y)std::cout<<" "<<z;std::cout<<"\n";}
   }
  }
 }
 report();}
