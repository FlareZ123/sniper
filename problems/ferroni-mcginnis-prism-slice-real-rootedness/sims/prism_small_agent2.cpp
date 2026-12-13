// Independent literal bounded-composition / primitive Sturm certificate.
// g++ -O3 -std=c++17 prism_small.cpp -lgmpxx -lgmp -o small
// ./small 8 2 15
#include <gmpxx.h>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>
using Z=mpz_class;using V=std::vector<Z>;using U=uint64_t;
void req(bool b,const char*s){if(!b)throw std::runtime_error(s);}
Z choose(int n,int j){Z z;mpz_bin_uiui(z.get_mpz_t(),n,j);return z;}
void trim(V &v){while(!v.empty()&&v.back()==0)v.pop_back();}
void prim(V&v){trim(v);Z g=0;for(auto&x:v){mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),x.get_mpz_t());if(g==1)return;}if(g>1)for(auto&x:v)x/=g;}
// Signed pseudo-remainder: each iteration uses a positive multiplier.
V sturm_next(V a,const V&b){Z q=abs(b.back());int s=sgn(b.back());while(a.size()>=b.size()){int t=int(a.size()-b.size());Z p=s*a.back();for(auto&x:a)x*=q;for(int i=0;i<int(b.size());++i)a[i+t]-=p*b[i];trim(a);}for(auto&x:a)x=-x;prim(a);return a;}
int roots(V a){trim(a);if(a.size()==1)return 0;V b(a.size()-1);for(int i=1;i<int(a.size());++i)b[i-1]=i*a[i];prim(b);int prev0=0,prevm=0,v0=0,vm=0;auto visit=[&](const V&p){int x=sgn(p.front()),y=sgn(p.back())*((p.size()%2)?1:-1);if(x){if(prev0&&prev0!=x)++v0;prev0=x;}if(y){if(prevm&&prevm!=y)++vm;prevm=y;}};visit(a);visit(b);while(true){V c=sturm_next(a,b);if(c.empty())break;visit(c);a=std::move(b);b=std::move(c);}return vm-v0;}
int k,n;std::vector<int> cap;V bin;uint64_t pass,total;std::vector<std::vector<std::vector<U>>> F;
void run(int p,int lo,int sum){if(p==n){if(sum<=k)return;V h(n);for(int j=0;j<n;++j)for(int m=0;m<=j;++m){Z x=bin[j-m]*static_cast<unsigned long>(F[p][m][k*m]);if((j-m)%2)h[j]-=x;else h[j]+=x;}trim(h);req(!h.empty()&&h[0]==1,"constant");for(auto&x:h)req(x>=0,"coefficient");if(roots(h)!=int(h.size())-1){std::cerr<<"FAIL k="<<k<<" n="<<n<<" caps=";for(int x:cap)std::cerr<<x<<",";std::cerr<<std::endl;throw std::runtime_error("Sturm");}++pass;return;}
 for(int c=lo;c<=k;++c){cap[p]=c;for(int m=0;m<n;++m){const auto&f=F[p][m];auto&g=F[p+1][m];U t=0;int width=c*m+1;for(int z=0;z<=k*m;++z){if(z>=width){req(t>=f[z-width],"sliding invariant");t-=f[z-width];}req(UINT64_MAX-t>=f[z],"overflow");t+=f[z];g[z]=t;}}run(p+1,c,sum+c);}}
int main(int argc,char**argv){req(argc==4&&sizeof(unsigned long)>=8,"usage k first last");k=std::stoi(argv[1]);int first=std::stoi(argv[2]),last=std::stoi(argv[3]);req((k==7||k==8)&&first>=2&&last<2*k&&first<=last,"range");total=0;for(n=first;n<=last;++n){cap.assign(n,1);bin.resize(n);for(int i=0;i<n;++i)bin[i]=choose(n,i);F.assign(n+1,{});for(auto&x:F){x.resize(n);for(int m=0;m<n;++m)x[m].assign(k*m+1,0);}for(int m=0;m<n;++m)F[0][m][0]=1;pass=0;run(0,1,0);total+=pass;std::cout<<"k="<<k<<" n="<<n<<" profiles="<<pass<<" total="<<total<<std::endl;}}
