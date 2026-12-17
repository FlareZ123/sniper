// A55 exact upper subset and mass obstruction for four minimum-suffix ties.
// Field construction adapted from A30 primitive_five30.cpp (e3a965873d4daa500f7febf766883980623d204a).
#include <gmpxx.h>
#include <array>
#include <vector>
#include <unordered_map>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstring>
#include <iostream>
#include <cmath>
#include <numeric>
#include <omp.h>
using Z=mpz_class;
using U=uint64_t;
using W=__uint128_t;
constexpr int p=41,D=110,L=121;
using F=std::array<uint8_t,D>;
int mod(int a,int n){a%=n;return a<0?a+n:a;}
F one(){F z{};z[0]=1;return z;}
F red(std::array<int,L> a){F z{};for(int i=0;i<D;i++)z[i]=mod(a[i]-a[110+i%11],p);return z;}
F mon(int r,int c=1){std::array<int,L>a{};a[mod(r,L)]=c;return red(a);}
F add(F a,const F& b,int s=1){for(int i=0;i<D;i++)a[i]=mod(a[i]+s*b[i],p);return a;}
F mul(const F& a,const F& b){
 uint8_t A[3*D]={},B[3*D]={},C[6*D]={};for(int i=0;i<D;i++){A[3*i]=a[i];B[3*i]=b[i];}
 Z x,y;mpz_import(x.get_mpz_t(),sizeof A,-1,1,0,0,A);mpz_import(y.get_mpz_t(),sizeof B,-1,1,0,0,B);x*=y;
 size_t n;mpz_export(C,&n,-1,1,0,0,x.get_mpz_t());assert(n<=sizeof C);
 std::array<int,L> t{};for(int i=0;i<2*D-1;i++){int v=C[3*i]+256*C[3*i+1]+65536*C[3*i+2];t[i%L]+=v;}
 return red(t);
}
F power(F a,Z e){assert(e>=0);F r=one();while(e>0){if(mpz_odd_p(e.get_mpz_t()))r=mul(r,a);e>>=1;if(e>0)a=mul(a,a);}return r;}
F sigma(const F& a,int e){std::array<int,L> t{};for(int i=0;i<D;i++)t[i*e%L]+=a[i];return red(t);}
U mulmod(U a,U b,U q){return (W)a*b%q;}
U powmod(U a,U b,U q){U r=1;while(b){if(b&1)r=mulmod(r,a,q);a=mulmod(a,a,q);b>>=1;}return r;}
bool prime(U q){if(q<2)return false;for(U d=2;d<=q/d;d++)if(q%d==0)return false;return true;}
struct Hash{size_t operator()(const F& a)const{U h=1469598103934665603ULL;for(auto v:a){h^=v;h*=1099511628211ULL;}return h;}};
struct Char{U q;std::array<U,20> logs;};
Char makechar(U q,const Z& order,const Z& suborder,const std::array<F,20>& base){
 assert(prime(q)&&order%q==0&&suborder%q!=0);Z e=order/q;assert(e%suborder==0);
 F g;bool got=false;for(int a=1;a<p&&!got;a++)for(int b=1;b<p&&!got;b++){
  g=power(add(mon(1,a),mon(0,b)),e);if(g!=one())got=true;
 }assert(got&&power(g,Z(q))==one());
 U m=1;while(m*m<q)++m;
 std::unordered_map<F,U,Hash> table;table.reserve(m*2);F cur=one();for(U k=0;k<m;k++){assert(table.emplace(cur,k).second);cur=mul(cur,g);}
 F step=power(g,Z(q-m%q));Char ans{q,{}};
 for(int j=0;j<20;j++){
  F v=power(base[j],e),w=v;bool found=false;for(U i=0;i<=m;i++){
   auto it=table.find(w);if(it!=table.end()){U z=(i*m+it->second)%q;assert(power(g,Z(z))==v);ans.logs[j]=z;found=true;break;}w=mul(w,step);
  }assert(found);
 }
 for(int j=0;j<10;j++)assert((ans.logs[j]+ans.logs[j+10])%q==0);
 std::cout<<"CHAR "<<q;for(auto x:ans.logs)std::cout<<' '<<x;std::cout<<'\n'<<std::flush;return ans;
}
U plus(U a,U b,U q){U c=a+b;return c>=q?c-q:c;}
struct Rec{U key;uint32_t code;};
// Masses in increasing bytes, zero-padded on the right.
int lo(uint32_t c){return c>>24;}
int hi(uint32_t c){while(c&&!(c&255))c>>=8;return c&255;}
int len(uint32_t c){int n=0;while(c){++n;c<<=8;}return n;}
U binom(U n,U k){U a=1;for(U j=1;j<=k;j++)a=a*(n+1-j)/j;return a;}
int main(int argc,char** argv){
 Z order;mpz_ui_pow_ui(order.get_mpz_t(),41,110);order-=1;Z suborder;mpz_ui_pow_ui(suborder.get_mpz_t(),41,10);suborder-=1;
 assert(powmod(41,110,121)==1);for(int d:{55,22,10})assert(powmod(41,d,121)!=1);
 assert(powmod(20,20,41)==1&&powmod(20,10,41)!=1&&powmod(20,4,41)!=1);
 F y=mon(1);assert(power(y,Z(121))==one()&&power(y,Z(11))!=one());
 std::array<F,20> base;for(int j=0;j<20;j++){
  F u=mon(1,powmod(20,j,41)),den=add(one(),u,-1),num=add(one(),u);
  base[j]=mul(num,power(den,order-1));assert(mul(base[j],den)==num);
 }
 std::vector<Char> chars;U Q=1;for(U q:{38570071ULL,5914591ULL,18701ULL}){chars.push_back(makechar(q,order,suborder,base));assert(W(Q)*q<((W)1<<62));Q*=q;}
 std::array<int,L> frob;frob.fill(-1);int x=1;for(int k=0;k<110;k++){assert(frob[x]==-1);frob[x]=k;x=x*41%121;}assert(x==1);
 std::array<U,181> keys{};std::vector<int> masses;
 for(int s=1;s<=180;s++)if(s%11){int t=1089-s,r=mod(t,121),j=mod(t,20);assert(frob[r]>=0);W crt=0;std::array<U,3> logs{};
  for(int k=0;k<3;k++){auto& c=chars[k];U log=mulmod(c.logs[j],powmod(41,frob[r],c.q),c.q);logs[k]=log;U z=Q/c.q;crt=(crt+W(log)*z*powmod(z%c.q,c.q-2,c.q))%Q;}
  keys[s]=(U)crt;for(int k=0;k<3;k++)assert(keys[s]%chars[k].q==logs[k]);
  F val=sigma(base[j],r),u=mon(r,powmod(20,j,41));assert(mul(val,add(one(),u,-1))==add(one(),u));masses.push_back(s);
 }
 assert(masses.size()==164);std::cout<<"MOD "<<Q<<" POS "<<masses.size()<<'\n'<<std::flush;
 if(argc>1){
  assert(std::string(argv[1])=="--mass");
  // Mass-capped search, A=181. Ignore all lower prefixes.
  const int capX=1510,Nm=masses.size();const U target=keys[60];
  struct Entry{U key;int sum,last,next;};
  struct Slot{U key;int head;};
  const U EMPTY=~U(0);
  std::vector<int> ps(Nm+1);for(int i=0;i<Nm;i++)ps[i+1]=ps[i]+masses[i];
  auto hash=[](U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);};
  for(int k=9;k<=12;k++){
   const int cap=capX-121*k,a=k/2,b=k-a;
   if(ps[k]>cap){std::cout<<"K "<<k<<" impossible min "<<ps[k]<<" cap "<<cap<<'\n'<<std::flush;continue;}
   std::vector<Entry> first;
   auto build=[&](auto&&self,int start,int need,int sum,U key)->void{
    if(need==0){assert(start>0&&start+b<=Nm&&sum+ps[start+b]-ps[start]<=cap);first.push_back({key,sum,start-1,-1});return;}
    for(int i=start;i+need+b<=Nm;i++){
     if(sum+ps[i+need+b]-ps[i]>cap)break;
     self(self,i+1,need-1,sum+masses[i],plus(key,keys[masses[i]],Q));
    }
   };
   build(build,0,a,0,0);
   size_t hsize=1;while(hsize<first.size()*2+1)hsize*=2;
   std::vector<Slot> ht(hsize,{EMPTY,-1});
   for(int i=0;i<(int)first.size();i++){
    U key=first[i].key;size_t p=hash(key)&(hsize-1);while(ht[p].key!=EMPTY&&ht[p].key!=key)p=(p+1)&(hsize-1);
    first[i].next=ht[p].head;ht[p]={key,i};
   }
   std::cout<<"FIRST "<<k<<' '<<cap<<' '<<first.size()<<' '<<hsize<<'\n'<<std::flush;
   U queries=0,hits=0;
   #pragma omp parallel for schedule(dynamic) reduction(+:queries,hits)
   for(int j=a;j<=Nm-b;j++){
    if(ps[a]+ps[j+b]-ps[j]>cap)continue;
    auto query=[&](auto&&self,int start,int need,int sum,U key)->void{
     if(need==0){++queries;U want=target>=key?target-key:Q-(key-target);size_t p=hash(want)&(hsize-1);while(ht[p].key!=EMPTY&&ht[p].key!=want)p=(p+1)&(hsize-1);
      if(ht[p].key==want)for(int z=ht[p].head;z>=0;z=first[z].next)if(first[z].last<j&&first[z].sum+sum<=cap)++hits;
      return;
     }
     for(int i=start;i+need<=Nm;i++){
      if(sum+ps[a]+ps[i+need]-ps[i]>cap)break;
      self(self,i+1,need-1,sum+masses[i],plus(key,keys[masses[i]],Q));
     }
    };
    query(query,j+1,b-1,masses[j],keys[masses[j]]);
   }
   std::cout<<"DONE "<<k<<' '<<queries<<' '<<hits<<'\n'<<std::flush;assert(hits==0);
  }
  std::cout<<"PASS A181: high upper support forces X>=1511\n";
  return 0;
 }
 std::vector<Rec> tab;U expected=0;for(int i=0;i<=4;i++)expected+=binom(masses.size(),i);tab.reserve(expected);tab.push_back({0,0});
 for(size_t i=0;i<masses.size();i++){int a=masses[i];U ka=keys[a];uint32_t ca=uint32_t(a)<<24;tab.push_back({ka,ca});
  for(size_t j=i+1;j<masses.size();j++){int b=masses[j];U kb=plus(ka,keys[b],Q);uint32_t cb=ca|(uint32_t(b)<<16);tab.push_back({kb,cb});
   for(size_t k=j+1;k<masses.size();k++){int c=masses[k];U kc=plus(kb,keys[c],Q);uint32_t cc=cb|(uint32_t(c)<<8);tab.push_back({kc,cc});
    for(size_t l=k+1;l<masses.size();l++){int d=masses[l];tab.push_back({plus(kc,keys[d],Q),cc|uint32_t(d)});}
   }
  }
 }
 assert(tab.size()==expected);std::sort(tab.begin(),tab.end(),[](const Rec&a,const Rec&b){return a.key<b.key;});
 std::cout<<"TABLE "<<tab.size()<<'\n'<<std::flush;
 std::array<U,60> matches{},bad{};
 // A canonical split consists of the first min(4,k) indices, then the rest.
 #pragma omp parallel for schedule(dynamic)
 for(int A=122;A<=181;A++){
  int a=A-121;U T=keys[a],nm=0,nb=0;
  auto accept=[&](uint32_t c,uint32_t d){
   if(d&&(len(c)!=4||hi(c)>=lo(d)))return;
   if(hi(c)>=A||hi(d)>=A)return;
   ++nm;uint32_t ex=a%11?(uint32_t(a)<<24):0;
   if(c!=ex||d){++nb;
    #pragma omp critical
    std::cout<<"UNEXPECTED "<<A<<' '<<c<<' '<<d<<'\n'<<std::flush;
   }
  };
  for(U S:{T,T+Q}){
   size_t i=0,j=tab.size();
   while(i<tab.size()&&j){U sum=tab[i].key+tab[j-1].key;
    if(sum<S){++i;continue;}if(sum>S){--j;continue;}
    size_t i2=i+1,j2=j-1;while(i2<tab.size()&&tab[i2].key==tab[i].key)++i2;while(j2&&tab[j2-1].key==tab[j-1].key)--j2;
    for(size_t u=i;u<i2;u++)for(size_t v=j2;v<j;v++)accept(tab[u].code,tab[v].code);
    i=i2;j=j2;
   }
  }
  matches[A-122]=nm;bad[A-122]=nb;
 }
 for(int A=122;A<=181;A++){std::cout<<"ROW "<<A<<' '<<matches[A-122]<<' '<<bad[A-122]<<'\n';assert(matches[A-122]==1&&bad[A-122]==0);}
 std::cout<<"PASS 60 masses, all upper subsets of size <=8, unique expected target solution\n";
}
