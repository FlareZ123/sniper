// Exact character sieve for five primitive factors in the degree-11 extension
// F_41(y)/F_41(y^11), y primitive order 121. C++17 + GMP.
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
bool prime(U q){if(q<2)return false;for(U d=2;d*d<=q;d++)if(q%d==0)return false;return true;}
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
struct Type{int r,j;U key;};
struct Pair{U key;uint16_t i,j;};
U plus(U a,U b,U q){return (W(a)+b)%q;}
U minus(U a,U b,U q){return a>=b?a-b:q-(b-a);}
int main(){
 Z order;mpz_ui_pow_ui(order.get_mpz_t(),41,110);order-=1;Z suborder;mpz_ui_pow_ui(suborder.get_mpz_t(),41,10);suborder-=1;
 // Check ord_121(41)=110 and beta=20 has order 20. This proves field and subfield degrees.
 assert(powmod(41,110,121)==1);for(int d:{55,22,10})assert(powmod(41,d,121)!=1);
 assert(powmod(20,20,41)==1&&powmod(20,10,41)!=1&&powmod(20,4,41)!=1);
 F y=mon(1);assert(power(y,Z(121))==one()&&power(y,Z(11))!=one());
 std::array<F,20> base;for(int j=0;j<20;j++){
  F u=mon(1,powmod(20,j,41)),den=add(one(),u,-1),num=add(one(),u);
  base[j]=mul(num,power(den,order-1));assert(mul(base[j],den)==num);
 }
 std::vector<Char> chars;U Q=1;for(U q:{38570071ULL,5914591ULL,18701ULL}){chars.push_back(makechar(q,order,suborder,base));assert(W(Q)*q<((W)1<<64));Q*=q;}
 std::array<int,L> frob;frob.fill(-1);int x=1;for(int k=0;k<110;k++){assert(frob[x]==-1);frob[x]=k;x=x*41%121;}assert(x==1);
 std::vector<Type> types;std::vector<F> vals;for(int r=1;r<=60;r++)if(r%11){assert(frob[r]>=0);for(int j=0;j<20;j++){
  W crt=0;std::array<U,3> logs{};for(int k=0;k<3;k++){
   auto& c=chars[k];U log=mulmod(c.logs[j],powmod(41,frob[r],c.q),c.q);logs[k]=log;U z=Q/c.q;crt=(crt+W(log)*z*powmod(z%c.q,c.q-2,c.q))%Q;
  }U key=(U)crt;for(int k=0;k<3;k++)assert(key%chars[k].q==logs[k]);types.push_back({r,j,key});
  F val=sigma(base[j],r),u=mon(r,powmod(20,j,41));assert(mul(val,add(one(),u,-1))==add(one(),u));vals.push_back(val);
 }}assert(types.size()==1100);
 std::vector<Pair> pairs;pairs.reserve(types.size()*(types.size()+1)/2);for(int i=0;i<(int)types.size();i++)for(int j=i;j<(int)types.size();j++)pairs.push_back({plus(types[i].key,types[j].key,Q),(uint16_t)i,(uint16_t)j});
 assert(pairs.size()==605550);std::sort(pairs.begin(),pairs.end(),[](auto a,auto b){return a.key<b.key;});
 // A candidate relation can be Galois-conjugated to have first y-exponent 1,
 // then inverted individually (only a sign in E) to use 1..60 as representatives.
 U queries=0,hits=0,exact=0;int shift=powmod(41,10,121);
 for(int f=0;f<20;f++){
  assert(types[f].r==1);U target=minus(0,types[f].key,Q);U fh=0,fe=0;
  for(const auto& a:pairs){U k=minus(target,a.key,Q);++queries;auto it=std::lower_bound(pairs.begin(),pairs.end(),k,[](const Pair& a,U b){return a.key<b;});
   for(;it!=pairs.end()&&it->key==k;++it){++hits;++fh;F v=mul(vals[f],mul(mul(vals[a.i],vals[a.j]),mul(vals[it->i],vals[it->j])));if(sigma(v,shift)==v){++exact;++fe;if(exact<=10){std::cout<<"HIT "<<f;for(int i:{(int)a.i,(int)a.j,(int)it->i,(int)it->j})std::cout<<' '<<types[i].r<<','<<types[i].j;std::cout<<'\n';}}}
  }std::cout<<"ROW "<<f<<' '<<fh<<' '<<fe<<'\n'<<std::flush;
 }
 std::cout<<"DONE "<<Q<<' '<<types.size()<<' '<<pairs.size()<<' '<<queries<<' '<<hits<<' '<<exact<<'\n';assert(queries==20ULL*605550&&exact==0);
}
