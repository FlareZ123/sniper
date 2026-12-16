// Exact scanner for rational_sparse_gate34.py output. C++17, no floating arithmetic.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <sstream>
#include <string>
#include <vector>
using I=int64_t; using V=std::vector<I>;
I mul(I a,I b,I K){return (__int128)a*b%K;}
I mod(I a,I K){a%=K;return a<0?a+K:a;}
I inv(I a,I K){I r=K,s=a,t=0,u=1;while(s){I q=r/s;I z=r-q*s;r=s;s=z;z=t-q*u;t=u;u=z;}assert(r==1);return mod(t,K);}
I isqrt(I K){I a=0,b=K;while(a<b){I m=a+(b-a+1)/2;if(m<=K/m)a=m;else b=m-1;}return a;}
I maximum(const V& v){return *std::max_element(v.begin(),v.end());}
I primitive(const V& v){I g=0;for(I x:v)g=std::gcd(g,x);return g;}
bool nonflat(const V& v){I z=0;for(I x:v)if(x){if(z&&z!=x)return true;z=x;}return false;}
struct Gate {int q; I K,a,b;V v;
 Gate(int q_,I K_,I a_,I b_):q(q_),K(K_),a(a_),b(b_),v(q,0){
  assert(q>=11&&K>=4&&std::gcd(a,K)==1&&std::gcd(b,K)==1);
  I ai=inv(a,K);v[q-2]=1;
  for(int j=1;j<q;j++){
   I w=mod(-mul(ai,mod(mul(b,v[j-1],K)+v[(j+q-3)%q],K),K),K);
   if(j>=q-3){assert(w==(j==q-2));}
   v[j]=w;
  }
  for(int j=0;j<q;j++)assert(mod(mul(a,v[j],K)+mul(b,v[(j+q-1)%q],K)+v[(j+q-3)%q],K)==0);
 }
 V x(I c)const{return {mul(a,c,K),mul(b,c,K),c};}
 V y(I t)const{V w;for(I z:v)w.push_back(mul(z,t,K));return w;}
 I minx(I cap)const{
  I best=cap+1;for(I c=1;c<=cap&&c<best;c++)if(std::gcd(c,K)==1){
   I aa=mul(a,c,K),bb=mul(b,c,K),m=std::max({aa,bb,c});
   if(m<best && (aa!=c||bb!=c) && std::gcd(std::gcd(aa,bb),c)==1)best=m;
  }return best<=cap?best:0;
 }
 I miny(I cap)const{
  I best=cap+1;for(I t=1;t<=cap&&t<best;t++)if(std::gcd(t,K)==1){
   I m=0,g=0,lo=K;bool ok=true;
   for(I z:v){I w=mul(z,t,K);if(w>=best){ok=false;break;}if(w){m=std::max(m,w);lo=std::min(lo,w);g=std::gcd(g,w);}}
   if(ok&&m>lo&&g==1)best=m;
  }return best<=cap?best:0;
 }
 bool check(const V& x,const V& y)const{
  bool pos=false,zero=false;for(int j=0;j<q;j++){
   __int128 z=(__int128)x[0]*y[j]+(__int128)x[1]*y[(j+q-1)%q]+(__int128)x[2]*y[(j+q-3)%q];
   if(z==K)pos=true;else if(z==0)zero=true;else return false;
  }return pos&&zero;
 }
};
int main(){std::string line;int last=0;I classes=0,small=0,pairs=0,witnesses=0;
 auto report=[&](){if(last)std::cout<<"q="<<last<<" classes="<<classes<<" feasible_max_classes="<<small<<" exact_pairs="<<pairs<<" witnesses="<<witnesses<<"\n";};
 while(std::getline(std::cin,line)){
  if(line.empty()||line[0]=='#')continue;
  std::istringstream in(line);int q;I K,a,b;assert(in>>q>>K>>a>>b);
  assert(K<1000000000); // checked range for int64 additions/Euclid
  if(q!=last){report();last=q;classes=small=pairs=witnesses=0;}classes++;
  Gate g(q,K,a,b);I cap=isqrt(K),mx=g.minx(cap),my=g.miny(cap);
  if(!mx&&!my)continue;
  if(!mx)mx=g.minx(K/my);
  if(!my&&mx)my=g.miny(K/mx);
  if(!mx||!my||mx>K/my)continue;
  small++;
  for(I c=1;c<=K/my;c++)if(std::gcd(c,K)==1){V x=g.x(c);I M=maximum(x);if(M>K/my||!nonflat(x)||primitive(x)!=1)continue;
   for(I t=1;t<=K/M;t++)if(std::gcd(t,K)==1){V y=g.y(t);if(maximum(y)>K/M||!nonflat(y)||primitive(y)!=1)continue;pairs++;
    if(g.check(x,y)){witnesses++;std::cout<<"WITNESS "<<q<<" "<<K<<" x";for(I z:x)std::cout<<" "<<z;std::cout<<" y";for(I z:y)std::cout<<" "<<z;std::cout<<"\n";}
   }
  }
 }
 report();}
