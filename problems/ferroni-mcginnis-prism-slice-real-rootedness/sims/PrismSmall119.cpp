// Literal Ehrhart coefficients and exact Sturm chains for small slice dimensions.
// g++ -O3 -std=c++17 PrismSmall119.cpp -lgmpxx -lgmp -o prism-small
// ./prism-small 7 2 13
#include <gmpxx.h>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <vector>
using Z=mpz_class;
using Poly=std::vector<Z>;
void req(bool b,const char*s){if(!b)throw std::runtime_error(s);}
Z choose(int n,int j){if(j<0||j>n)return 0;Z v;mpz_bin_uiui(v.get_mpz_t(),n,j);return v;}
void trim(Poly&p){while(!p.empty()&&p.back()==0)p.pop_back();}
void primitive(Poly&p){trim(p);Z g=0;for(auto&a:p)mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),a.get_mpz_t());if(g>1)for(auto&a:p)a/=g;}
Poly negrem(Poly p,const Poly&q){
 req(!q.empty(),"zero divisor");Z b=q.back(),ab=abs(b);int sb=sgn(b);
 while(p.size()>=q.size()&&!p.empty()){
  int offset=int(p.size()-q.size());Z a=sb*p.back();
  for(auto&v:p)v*=ab;
  for(int j=0;j<int(q.size());++j)p[offset+j]-=a*q[j];
  primitive(p);
 }
 for(auto&v:p)v=-v;return p;
}
void accumulate_sign(int s,int&last,int&changes){if(!s)return;if(last&&s!=last)++changes;last=s;}
int roots_negative(Poly p){
 trim(p);req(!p.empty()&&p[0]==1,"constant");if(p.size()==1)return 0;
 Poly q(p.size()-1);for(int i=1;i<int(p.size());++i)q[i-1]=i*p[i];primitive(q);
 int vminus=0,vzero=0,lastminus=0,lastzero=0;
 auto visit=[&](const Poly&u){accumulate_sign(sgn(u.back())*(u.size()%2?1:-1),lastminus,vminus);accumulate_sign(sgn(u.front()),lastzero,vzero);};
 visit(p);visit(q);
 while(true){Poly r=negrem(p,q);if(r.empty())break;visit(r);p=std::move(q);q=std::move(r);}
 return vminus-vzero;
}
uint64_t ehrhart(const std::vector<int>&caps,int k,int m){
 int target=k*m;std::vector<uint64_t>a(target+1),b(target+1);a[0]=1;
 for(int c:caps){uint64_t run=0;int width=m*c+1;
  for(int z=0;z<=target;++z){
   if(z>=width){req(run>=a[z-width],"sliding invariant");run-=a[z-width];}
   req(run<=std::numeric_limits<uint64_t>::max()-a[z],"count overflow");run+=a[z];b[z]=run;
  }
  a.swap(b);
 }
 return a[target];
}
int k,n;uint64_t count=0,total=0;std::vector<int> caps;std::vector<Z> bin;
void test(int sum){
 if(sum<=k)return;
 ++count;Poly L(n);for(int m=0;m<n;++m)L[m]=Z((unsigned long)ehrhart(caps,k,m));
 Poly h(n);for(int j=0;j<n;++j)for(int i=0;i<=j;++i){if(i%2)h[j]-=bin[i]*L[j-i];else h[j]+=bin[i]*L[j-i];}
 trim(h);req(!h.empty()&&h.front()==1,"h* constant");for(auto&a:h)req(a>=0,"negative h* coefficient");
 int nr=roots_negative(h);
 if(nr!=int(h.size())-1){std::cerr<<"FAIL k="<<k<<" n="<<n<<" caps=";for(int c:caps)std::cerr<<c<<",";std::cerr<<" roots="<<nr<<" h*=";for(auto&a:h)std::cerr<<a<<",";std::cerr<<"\n";throw std::runtime_error("Sturm count");}
}
void profiles(int pos,int cmin,int sum){if(pos==n){test(sum);return;}for(int c=cmin;c<=k;++c){caps[pos]=c;profiles(pos+1,c,sum+c);}}
int main(int argc,char**argv){
 req(sizeof(unsigned long)>=8,"64-bit unsigned long required");req(argc==4,"usage: k first last");k=std::stoi(argv[1]);int first=std::stoi(argv[2]),last=std::stoi(argv[3]);req(k>=2&&first>=2&&first<=last&&last<2*k,"range");
 for(n=first;n<=last;++n){caps.resize(n);bin.resize(n);for(int j=0;j<n;++j)bin[j]=choose(n,j);count=0;profiles(0,1,0);total+=count;std::cout<<"k="<<k<<" n="<<n<<" PASS profiles="<<count<<" total="<<total<<std::endl;}
}
