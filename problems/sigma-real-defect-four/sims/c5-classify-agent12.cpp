#include <array>
#include <vector>
#include <iostream>
#include <fstream>
#include <algorithm>
#include <unordered_map>
#include <map>
#include <limits>
#include <cassert>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using Z=boost::multiprecision::cpp_int; using I=__int128_t;
using Poly=array<long long,6>;using QKey=array<long long,5>;
struct Hash { size_t operator()(const QKey &a) const {size_t h=0;for(auto v:a)h=h*1000003+hash<long long>{}(v);return h;} };
struct Sample { array<I,6> p; I q; };
struct QData {vector<vector<Sample>> g; bool cancel=false; long long root=0;};
struct E { I q,base,u,v,w; };
Poly q={5,-5,1,0,0,0};
void addmul(Poly& a,const Poly& b,long long k){for(int i=0;i<6;i++)a[i]+=k*b[i];}
I val(const Poly&a,const array<I,6>&p){I z=0;for(int i=0;i<6;i++)z+=a[i]*p[i];return z;}
long long strict_threshold(I a,I b){assert(b!=0);if(b<0){a=-a;b=-b;}I z=a/b;if(a<0&&a%b) --z;assert(z>=-1000000000&&z<=1000000000);return (long long)z+1;}
I at_integer(const Poly&a,long long y){I v=0;for(int i=5;i>=0;i--)v=v*y+a[i];return v;}
bool realrooted(Poly f){
 // Hermite matrix of all five roots, including padding zeros; exact PSD.
 assert(f[5]==1);constexpr int d=5;
 array<Z,9> s{};s[0]=d;
 for(int k=1;k<2*d-1;k++){
  for(int j=1;j<=min(k-1,d);j++)s[k]-=f[d-j]*s[k-j];
  if(k<=d)s[k]-=k*f[d-k];
 }
 array<array<Z,d>,d> H{};for(int i=0;i<d;i++)for(int j=0;j<d;j++)H[i][j]=s[i+j];
 Z prev=1;
 for(int i=0;i<d;i++){
  Z pivot=H[i][i];if(pivot<0)return false;
  if(pivot==0){for(int j=i+1;j<d;j++)if(H[i][j]!=0)return false;continue;}
  for(int j=i+1;j<d;j++)for(int k=j;k<d;k++){
    Z num=H[j][k]*pivot-H[j][i]*H[i][k];assert(num%prev==0);H[j][k]=H[k][j]=num/prev;
  }prev=pivot;
 }return true;
}
int main(int argc,char**argv){
 assert(argc==3);ifstream f(argv[1]),s(argv[2]);int nq;f>>nq;unordered_map<QKey,QData,Hash> qmap;qmap.reserve(nq*2);
 for(int idx=0;idx<nq;idx++){
  QKey k;Poly Q{};for(int j=0;j<5;j++){f>>k[j];Q[j]=k[j];}int len;f>>len;Poly sf{};for(int j=0;j<len;j++)f>>sf[j];int ng;f>>ng;assert(ng==len);
  QData dat;dat.g.resize(ng);long long prevn=0,prevd=1;
  assert(len==4||len==5);assert(sf[len-1]==1&&Q[4]==1);
  if(len==5){assert(sf==Q);}else{
   dat.cancel=true;long long g0=Q[3]-sf[2];dat.root=-g0;
   assert(dat.root>=0);
   for(int a=0;a<5;a++)assert(Q[a]==g0*sf[a]+(a?sf[a-1]:0));
  }
  for(int j=0;j<ng;j++){
   int ns;f>>ns;assert(ns>0);for(int l=0;l<ns;l++){
    long long n,d;f>>n>>d;assert(n>0&&n<=100000&&d>0&&d<=1000&&n*prevd>prevn*d);prevn=n;prevd=d;
    array<I,6> p{};I v=1;for(int a=0;a<5;a++)v*=d;p[0]=v;for(int a=1;a<6;a++)p[a]=p[a-1]/d*n;
    I qe=val(Q,p),sfe=val(sf,p);assert(qe!=0&&sfe*((ng-1-j)%2?-1:1)>0);dat.g[j].push_back({p,qe});
   }
  }assert(qmap.emplace(k,move(dat)).second);
 }
 assert(f);int ns;s>>ns;
 long long groups=0,uniform=0,patterns=0,finite_patterns=0,finite_polys=0,bad=0,cancel_checks=0;long long max_uniform=0,max_individual=0,max_bad_d=0;map<long long,long long> hist,badhist;
 for(int idx=0;idx<ns;idx++){
  int core,p[3],delta[3];s>>core>>p[0]>>p[1]>>p[2];Poly A[3]{},P[3]{},W{};
  for(auto &a:A)for(int j=0;j<4;j++)s>>a[j];for(auto &a:P)for(int j=0;j<5;j++)s>>a[j];for(auto &x:W)s>>x;for(auto &x:delta)s>>x;assert(s);
  int e12=delta[0],e13=delta[1],e23=delta[2],h=max(0,e12+e13+e23-1);
  for(int d1=0;d1<=5;d1++)for(int d2=d1;d2<=16;d2++){
   Poly U=A[1],V=A[0];addmul(U,q,-d2);addmul(V,q,-d1);for(auto&x:U)x*=-e13;for(auto&x:V)x*=-e23;Poly T=U;addmul(T,V,1);addmul(T,q,-h);
   for(int t=0;t<=d1;t++){
    int amax=d1-t,bmax=d2-t,cmax=t;groups++;
    Poly Q=P[0];addmul(Q,A[1],-d1);addmul(Q,A[0],-d2);addmul(Q,q,d1*d2-e12*t);QKey key;copy_n(Q.begin(),5,key.begin());const auto& data=qmap.at(key);
    Poly B=W;addmul(B,P[2],-d1);addmul(B,P[1],-d2);addmul(B,A[2],d1*d2-e12*t);
    if(data.cancel){
     assert(at_integer(B,data.root)==0);
     if(amax)assert(at_integer(U,data.root)==0);
     if(bmax)assert(at_integer(V,data.root)==0);
     if(cmax)assert(at_integer(T,data.root)==0);
     cancel_checks++;
    }
    // Uniform bound over the overlap box, exact minimization over sample points in each interval.
    vector<vector<E>> ev;ev.reserve(data.g.size());long long M=0;
    for(auto&g:data.g){
     auto&eg=ev.emplace_back();eg.reserve(g.size());long long m=LLONG_MAX;
     for(auto&sm:g){
      I qe=sm.q,base=val(B,sm.p),u=val(U,sm.p),v=val(V,sm.p),w=val(T,sm.p);if(qe<0){qe=-qe;base=-base;u=-u;v=-v;w=-w;}
      I mx=base+max(I(0),u*amax)+max(I(0),v*bmax)+max(I(0),w*cmax);m=min(m,strict_threshold(mx,qe));eg.push_back({qe,base,u,v,w});
     }M=max(M,m);
    }max_uniform=max(max_uniform,M);hist[M]++;
    if(M<=d2){uniform++;continue;}
    for(int a=0;a<=amax;a++)for(int b=0;b<=bmax;b++)for(int c=0;c<=cmax;c++){
     patterns++;int lo=max(d2,a+b+c);if(M<=lo)continue;
     long long bound=0;
     for(auto&g:ev){long long m=LLONG_MAX;for(auto&e:g){I numerator=e.base+e.u*a+e.v*b+e.w*c;if(numerator<e.q*lo){m=lo;break;}m=min(m,strict_threshold(numerator,e.q));}bound=max(bound,m);}
     max_individual=max(max_individual,bound);if(bound<=lo)continue;finite_patterns++;
     Poly F=B;addmul(F,U,a);addmul(F,V,b);addmul(F,T,c);addmul(F,Q,-lo);
     for(long long d3=lo;d3<bound;d3++,addmul(F,Q,-1)){
      finite_polys++;
      if(!realrooted(F)){
       bad++;max_bad_d=max(max_bad_d,d3);badhist[d3]++;
       assert(core==37524&&d1==0&&d2==0&&d3==0&&t==0&&a==0&&b==0&&c==0);
       assert((F==Poly{-1,11,-38,36,-11,1}));
       cout<<"BAD "<<core<<' '<<p[0]<<' '<<p[1]<<' '<<p[2]<<' '<<d1<<' '<<d2<<' '<<d3<<' '<<t<<' '<<a+c<<' '<<b+c<<' '<<c;
       for(auto x:F)cout<<' '<<x;cout<<'\n';
      }
     }
    }
   }
  }
  if((idx+1)%1000==0)cerr<<"progress "<<idx+1<<" groups "<<groups<<" uniform "<<uniform<<" patterns "<<patterns<<" finite "<<finite_polys<<" bad "<<bad<<" max "<<max_uniform<<" individual "<<max_individual<<endl;
 }
 cerr<<"RESULT signatures "<<ns<<" groups "<<groups<<" uniform "<<uniform<<" patterns "<<patterns<<" finite patterns "<<finite_patterns<<" exact quintic tests "<<finite_polys<<" bad "<<bad<<" max uniform "<<max_uniform<<" max individual "<<max_individual<<" max bad degree "<<max_bad_d<<" cancellation checks "<<cancel_checks<<endl;
 assert(ns==20205&&groups==5798835&&bad==3&&max_bad_d==0);
 for(auto [k,v]:hist)cerr<<"BOUND "<<k<<' '<<v<<'\n';for(auto [k,v]:badhist)cerr<<"BADDEG "<<k<<' '<<v<<'\n';
}
