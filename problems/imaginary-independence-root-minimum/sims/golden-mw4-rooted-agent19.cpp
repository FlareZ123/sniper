#include <algorithm>
#include <boost/multiprecision/cpp_int.hpp>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std; using I=boost::multiprecision::int256_t; using L=long long; using U=uint64_t;
struct R{L a,b,c,d;bool operator==(R const&o)const{return a==o.a&&b==o.b&&c==o.c&&d==o.d;}};
R operator+(R x,R y){return{x.a+y.a,x.b+y.b,x.c+y.c,x.d+y.d};}
R operator-(R x,R y){return{x.a-y.a,x.b-y.b,x.c-y.c,x.d-y.d};}
R operator*(R x,R y){
 L t0=x.a*y.a,t1=x.a*y.b+x.b*y.a,t2=x.a*y.c+x.b*y.b+x.c*y.a,t3=x.a*y.d+x.b*y.c+x.c*y.b+x.d*y.a,t4=x.b*y.d+x.c*y.c+x.d*y.b,t5=x.c*y.d+x.d*y.c,t6=x.d*y.d;
 return{t0-t4+3*t6,t1-t5,t2-3*t4+8*t6,t3-3*t5};
}
const R ONE{1,0,0,0}, ZERO{0,0,0,0};
U mix(U a){a^=a>>30;a*=0xbf58476d1ce4e5b9ULL;a^=a>>27;a*=0x94d049bb133111ebULL;return a^(a>>31);}
struct Hash {size_t operator()(R const& r)const{return mix((U)r.a+0x9e3779b97f4a7c15ULL)^mix((U)r.b+0x243f6a8885a308d3ULL)^mix((U)r.c+0x13198a2e03707344ULL)^mix((U)r.d+0xa4093822299f31d0ULL);}};
int cutoff=18,budget=26;
struct SR{int32_t a,b,c,d;operator R()const{return{a,b,c,d};}};
vector<SR> lib; vector<uint8_t> orders; vector<uint32_t> slots;size_t start[32],stop[32];
struct Slice{SR const *b,*e;SR const*begin()const{return b;}SR const*end()const{return e;}};
Slice layer(int n){return{lib.data()+start[n],lib.data()+stop[n]};}
size_t hsmall(R r){return mix((U)(uint32_t)r.a|((U)(uint32_t)r.b<<32))^mix(((U)(uint32_t)r.c|((U)(uint32_t)r.d<<32))+0x9e3779b97f4a7c15ULL);}
size_t slot_for(R r){size_t i=hsmall(r)&(slots.size()-1);while(slots[i]&&!(R(lib[slots[i]-1])==r))i=(i+1)&(slots.size()-1);return i;}
int orderof(R r){for(auto x:{r.a,r.b,r.c,r.d})if(x<INT32_MIN||x>INT32_MAX)return 255;auto q=slots[slot_for(r)];return q?orders[q-1]:255;}
L bound[32][4];
void bounds(){
 I bin[32][32]{};R pw[32];pw[0]=ONE;for(int k=1;k<32;k++)pw[k]=pw[k-1]*R{0,1,0,0};
 for(int n=0;n<32;n++){bin[n][0]=bin[n][n]=1;for(int j=1;j<n;j++)bin[n][j]=bin[n-1][j-1]+bin[n-1][j];for(int k=0;k<=n;k++){bound[n][0]+=(L)(bin[n][k]*llabs(pw[k].a));bound[n][1]+=(L)(bin[n][k]*llabs(pw[k].b));bound[n][2]+=(L)(bin[n][k]*llabs(pw[k].c));bound[n][3]+=(L)(bin[n][k]*llabs(pw[k].d));}}
}
bool bounded(R r,int n){return llabs(r.a)<=bound[n][0]&&llabs(r.b)<=bound[n][1]&&llabs(r.c)<=bound[n][2]&&llabs(r.d)<=bound[n][3];}
void ins(R r,int n){assert(bounded(r,n));auto i=slot_for(r);if(slots[i])return;assert(lib.size()+1<slots.size()*0.8&&lib.size()<lib.capacity());for(auto x:{r.a,r.b,r.c,r.d})assert(x>=INT32_MIN&&x<=INT32_MAX);lib.push_back({(int32_t)r.a,(int32_t)r.b,(int32_t)r.c,(int32_t)r.d});orders.push_back(n);slots[i]=lib.size();}
void library(){
 size_t cap=cutoff==19?170000000:cutoff==18?50000000:15000000;
 lib.reserve(cap);orders.reserve(cap);slots.assign(size_t(1)<<(cutoff==19?28:cutoff==18?26:24),0);
 start[1]=0;ins(R{1,1,0,0},1);stop[1]=lib.size();
 for(int n=2;n<=cutoff;n++){
  start[n]=lib.size();
  for(int i=1;i<=n/2;i++)for(R a:layer(i))for(R b:layer(n-i)){ins(a+b-ONE,n);ins(a*b,n);}
  for(int i=1;i<=n-3;i++)for(int j=1;j<=n-i-2;j++)for(int k=1;k<=n-i-j-1;k++){
   int l=n-i-j-k;if(i>l||(i==l&&j>k))continue;
   for(R a:layer(i))for(R b:layer(j)){R ab=b*(a-ONE);for(R c:layer(k))for(R e:layer(l))ins(ab+c*(b+e-ONE),n);}
  }
  stop[n]=lib.size();cerr<<"library "<<n<<" "<<stop[n]-start[n]<<" total "<<lib.size()<<endl;
  if(orderof(ZERO)!=255){cerr<<"ZERO LIBRARY at "<<orderof(ZERO)<<endl;exit(2);}
 }
}
constexpr uint32_t MOD=60000049,X=2846321;
uint32_t addm(uint32_t a,uint32_t b){uint32_t s=a+b;return s>=MOD?s-MOD:s;}
uint32_t subm(uint32_t a,uint32_t b){return a>=b?a-b:a+MOD-b;}
uint32_t mulm(uint32_t a,uint32_t b){return U(a)*b%MOD;}
uint32_t eval(R r){L a=(r.a%MOD+MOD)%MOD,b=(r.b%MOD+MOD)%MOD,c=(r.c%MOD+MOD)%MOD,d=(r.d%MOD+MOD)%MOD;return addm(a,mulm(X,addm(b,mulm(X,addm(c,mulm(X,d))))));}
vector<uint32_t> inv;vector<uint8_t> fieldmin;
struct MR{R r;uint32_t m;};vector<MR> smalllayers[15];
void fieldinit(){
 for(uint32_t j=2;U(j)*j<=MOD;j++)assert(MOD%j);assert(addm(addm(mulm(mulm(X,X),mulm(X,X)),mulm(3,mulm(X,X))),1)==0);
 inv.resize(MOD);inv[1]=1;for(uint32_t j=2;j<MOD;j++)inv[j]=MOD-mulm(MOD/j,inv[MOD%j]);
 fieldmin.assign(MOD,255);for(int n=1;n<=cutoff;n++)for(R r:layer(n)){auto v=eval(r);if(fieldmin[v]>n)fieldmin[v]=n;if(n<=14)smalllayers[n].push_back({r,v});}
 cerr<<"field ready"<<endl;
}
struct P{I a,b;};
P operator+(P x,P y){return{x.a+y.a,x.b+y.b};}
P operator-(P x,P y){return{x.a-y.a,x.b-y.b};}
P operator*(P x,P y){return{x.a*y.a+x.b*y.b,x.a*y.b+x.b*y.a+x.b*y.b};}
P neg(P x){return{-x.a,-x.b};}
struct Z{P re,im;};
Z toZ(R x){return{{(I)x.a-x.c,-(I)x.c},{-(I)x.d,(I)x.b-2*(I)x.d}};}
Z operator*(Z x,Z y){return{x.re*y.re-x.im*y.im,x.re*y.im+x.im*y.re};}
U calls=0,divs=0,checks=0,giant=0,ptests=0;U hits=0;
bool divide(R num,R den,R& out){
 ++divs;assert(!(den==ZERO));Z z=toZ(den);P abs=z.re*z.re+z.im*z.im;
 I norm=abs.a*abs.a+abs.a*abs.b-abs.b*abs.b;assert(norm>0);
 P conj{abs.a+abs.b,-abs.b}; Z inv{z.re*conj,neg(z.im)*conj};
 Z t=toZ(num)*inv;
 if(t.re.a%norm||t.re.b%norm||t.im.a%norm||t.im.b%norm)return false;
 t.re.a/=norm;t.re.b/=norm;t.im.a/=norm;t.im.b/=norm;
 I v[4]={t.re.a-t.re.b,t.im.b-2*t.im.a,-t.re.b,-t.im.a};
 for(auto x:v)if(x<-(I(1)<<60)||x>(I(1)<<60))return false;
 out={(L)v[0],(L)v[1],(L)v[2],(L)v[3]};return true;
}
struct Key{R r;int mask;bool operator==(Key const&o)const{return r==o.r&&mask==o.mask;}};
struct KH{size_t operator()(Key const&x)const{return Hash{}(x.r)^mix(x.mask);}};
unordered_map<Key,uint8_t,KH> rejected;
bool member(R t,int n,int mask=7);
void print(R r){cerr<<"("<<r.a<<","<<r.b<<","<<r.c<<","<<r.d<<")";}
bool small(R t,int n){++checks;if(!bounded(t,n))return false;return orderof(t)<=n;}
bool test_other(R t,int n,int op){
 if(n<=cutoff)return small(t,n);
 ++giant;return member(t,n,7^op);
}
bool unionjoin(R t,int n,int op){
 // In the reduced decomposition, a giant child is unique, and cannot have
 // the same operation at its root. If no child is giant, a small split exists.
 auto tm=eval(t);
 for(int i=1;i<=n/2;i++)for(auto av:smalllayers[i]){
  R a=av.r,b;int rem=n-i;
  if(op==1)b=t+ONE-a;
  else{
   if(a==ZERO){if(t==ZERO)return true;continue;}
   if(rem<=cutoff&&av.m&&fieldmin[mulm(tm,inv[av.m])]>rem)continue;
   if(!divide(t,a,b))continue;
  }
  if(small(b,min(cutoff,rem))){cerr<<"FOUND binary "<<op<<" budget "<<n<<" small "<<i<<" ";print(a);cerr<<" ";print(b);cerr<<endl;return true;}
  if(rem>cutoff){++giant;if(member(b,rem,7^op)){cerr<<"FOUND giant binary "<<op<<" budget "<<n<<" small "<<i<<" ";print(a);cerr<<" ";print(b);cerr<<endl;return true;}}
 }
 return false;
}
bool p4(R t,int n){
 auto tm=eval(t);
 for(int j=1;j<=n-3;j++)for(int k=1;k<=n-j-2;k++)for(int l=1;l<=n-j-k-1;l++){
  int rem=n-j-k-l;if(rem<max({j,k,l}))continue;
  bool big=rem>cutoff;
  for(auto av:smalllayers[j])for(auto bv:smalllayers[k])for(auto cv:smalllayers[l]){
   uint32_t am=av.m,bm=bv.m,cm=cv.m;
   // Endpoint omitted: (A,B,C,E)=(u,a,b,c)
   uint32_t denm=am,numm=subm(addm(tm,am),mulm(bm,subm(addm(am,cm),1)));
   ++ptests;
   if(big||!denm||fieldmin[mulm(numm,inv[denm])]<=rem){
    R a=av.r,b=bv.r,c=cv.r,den=a,num=t+a-b*(a+c-ONE),u;
    if(den==ZERO?num==ZERO:divide(num,den,u)){
     if(den==ZERO)u=R{1,1,0,0};
     if(small(u,min(cutoff,rem))||(big&&member(u,rem,7))){cerr<<"FOUND P4 endpoint budget "<<n<<" sizes "<<j<<","<<k<<","<<l<<" ";print(u);cerr<<" ";print(a);cerr<<" ";print(b);cerr<<" ";print(c);cerr<<endl;return true;}
    }
   }
   // Interior omitted: (A,B,C,E)=(a,u,b,c)
   denm=subm(addm(am,bm),1);numm=subm(tm,mulm(bm,subm(cm,1)));
   ++ptests;
   if(big||!denm||fieldmin[mulm(numm,inv[denm])]<=rem){
    R a=av.r,b=bv.r,c=cv.r,den=a+b-ONE,num=t-b*(c-ONE),u;
    if(den==ZERO?num==ZERO:divide(num,den,u)){
     if(den==ZERO)u=R{1,1,0,0};
     if(small(u,min(cutoff,rem))||(big&&member(u,rem,7))){cerr<<"FOUND P4 interior budget "<<n<<" sizes "<<j<<","<<k<<","<<l<<" ";print(a);cerr<<" ";print(u);cerr<<" ";print(b);cerr<<" ";print(c);cerr<<endl;return true;}
    }
   }
  }
 }
 return false;
}
bool member(R t,int n,int mask){
 ++calls;if(!bounded(t,n))return false;
 if(orderof(t)<=n){++hits;return true;}
 if(n<=cutoff)return false;
 Key key{t,mask};auto prev=rejected.find(key);if(prev!=rejected.end()&&prev->second>=n)return false;
 if((mask&1)&&unionjoin(t,n,1))return true;
 if((mask&2)&&!(t==ZERO)&&unionjoin(t,n,2))return true;
 if((mask&4)&&p4(t,n))return true;
 auto q=rejected.emplace(key,n);if(!q.second)q.first->second=max<int>(q.first->second,n);
 if(rejected.size()%1000==0)cerr<<"progress calls "<<calls<<" rejected "<<rejected.size()<<" divs "<<divs<<" ptests "<<ptests<<endl;
 return false;
}

struct RootedQ{int code; vector<int> all,near;};
vector<RootedQ> rooted(int k){
 int edges=k*(k-1)/2;int id[6][6]{};int p=0;
 for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)id[i][j]=id[j][i]=p++;
 vector<uint8_t> seen(1<<edges);vector<RootedQ> res;
 for(int code=0;code<(1<<edges);code++){
  if(seen[code])continue;
  vector<int> perm(k);for(int i=0;i<k;i++)perm[i]=i;
  do{int z=0;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)if(code&(1<<id[i][j]))z|=1<<id[perm[i]][perm[j]];seen[z]=1;}while(next_permutation(perm.begin()+1,perm.end()));
  int nb[6]{};for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)if(code&(1<<id[i][j])){nb[i]|=1<<j;nb[j]|=1<<i;}
  // Co-connected quotients suffice for a minimum-order zero in the full class.
  // We nevertheless enumerate all rooted quotients, including joins.
  RootedQ q{code,{},{}};
  for(int m=0;m<(1<<(k-1));m++){
   bool ok=true;int mask=m<<1;for(int i=1;i<k;i++)if(mask&(1<<i))if((mask^(1<<i))&~nb[i])ok=false;
   if(ok){q.all.push_back(m);if((mask&~nb[0])==0)q.near.push_back(m);}
  }
  res.push_back(move(q));
 }
 assert(all_of(seen.begin(),seen.end(),[](auto b){return b;}));
 return res;
}
U tuples=0,rootedtests=0,rooted_survivors=0,rooted_zero_den=0,rooted_exdiv=0,rooted_integral=0;
vector<RootedQ> qs;
int rootk;MR as[5];int sizes[5];
bool root_tuple(int s){
 int rem=26-s;if(rem<11)return false;
 ++tuples;
 uint32_t mprod[32];mprod[0]=1;uint32_t y[5];for(int i=0;i<rootk-1;i++)y[i]=subm(as[i].m,1);
 for(int m=1;m<(1<<(rootk-1));m++){int b=__builtin_ctz(m);mprod[m]=mulm(mprod[m&(m-1)],y[b]);}
 for(auto const&q:qs){
  ++rootedtests;
  uint32_t rest=0,den=0;
  for(int mask:q.all)rest=addm(rest,mprod[mask]);for(int mask:q.near)den=addm(den,mprod[mask]);
  if(den==0&&rest!=0)continue; // even when a giant module has unknown field image
  if(rem<=cutoff&&den&&fieldmin[mulm(subm(den,rest),inv[den])]>rem)continue;
  ++rooted_survivors;
  R prod[32];prod[0]=ONE;for(int m=1;m<(1<<(rootk-1));m++){int b=__builtin_ctz(m);prod[m]=prod[m&(m-1)]*(as[b].r-ONE);}
  R r=ZERO,d=ZERO;for(int m:q.all)r=r+prod[m];for(int m:q.near)d=d+prod[m];
  R u;if(d==ZERO){++rooted_zero_den;if(!(r==ZERO))continue;u=R{1,1,0,0};}
  else{++rooted_exdiv;if(!divide(d-r,d,u))continue;++rooted_integral;}
  if(!bounded(u,rem))continue;
  if(small(u,min(rem,cutoff))||(rem>cutoff&&member(u,rem,7))){
   cerr<<"FOUND ROOTED k="<<rootk<<" code="<<q.code<<" omitted_budget="<<rem<<" u=";print(u);cerr<<" fixed";
   for(int i=0;i<rootk-1;i++){cerr<<" "<<sizes[i]<<":";print(as[i].r);}cerr<<endl;return true;
  }
 }
 return false;
}
bool tuple_rec(int i,int s,int mx){
 if(i==rootk-1)return s+mx<=26&&root_tuple(s);
 int left=rootk-2-i;
 for(int j=1;s+j+left<=15;j++){
  if(s+j+left+max(mx,j)>26)break;
  // All remaining child sizes are >=1; j<=12 (k=5), <=11 (k=6).
  sizes[i]=j;for(auto a:smalllayers[j]){as[i]=a;if(tuple_rec(i+1,s+j,max(mx,j)))return true;}
 }
 return false;
}
int main(int argc,char**argv){
 cutoff=18;budget=26;bounds();library();fieldinit();rejected.reserve(1000000);
 int from=argc>1?atoi(argv[1]):5,to=argc>2?atoi(argv[2]):6;assert(from>=2&&to<=6&&from<=to);
 for(rootk=from;rootk<=to;rootk++){
  // For k=2,3,4 the quotient is MW4; skip. All rooted cases k=5,6.
  if(rootk<5)continue;
  qs=rooted(rootk);cerr<<"rooted k "<<rootk<<" quotient classes "<<qs.size()<<endl;
  bool hit=tuple_rec(0,0,0);cout<<"ROOTED k "<<rootk<<" found "<<hit<<" tuples "<<tuples<<" tests "<<rootedtests<<" modular_survivors "<<rooted_survivors<<" exact_zero_den "<<rooted_zero_den<<" exact_divisions "<<rooted_exdiv<<" integral "<<rooted_integral<<" recursive_calls "<<calls<<endl;
  if(hit)return 2;
 }
}
