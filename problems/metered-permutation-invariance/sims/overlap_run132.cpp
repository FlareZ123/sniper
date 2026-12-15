// Agent132: leading-run conditioned shared-site product, rank-four exact FIFO transfer.
// g++ -O3 -std=c++17 -fopenmp overlap_run132.cpp -o overlap_run132
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <limits>
#include <map>
#include <numeric>
#include <random>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <vector>
#include <omp.h>
using namespace std;
using u32=uint32_t; using u64=uint64_t; using u128=__uint128_t;
constexpr u64 INF=numeric_limits<u64>::max();
static void need(bool b,const char* m){if(!b)throw runtime_error(m);}
static u64 narrow(u128 x){need(x<=INF,"uint64 overflow");return u64(x);}
static u64 ceildiv(u64 a,u64 b){need(b>0,"zero divisor");return a/b+(a%b!=0);}
static u64 rd(u64 a,u64 b,bool lower){return lower?a/b:ceildiv(a,b);}
static string dec(u128 x){if(!x)return "0";string s;while(x){s.push_back(char('0'+x%10));x/=10;}reverse(s.begin(),s.end());return s;}
static int lead(int mask,int cap){int i=0;while(i<cap&&(mask>>i&1))++i;return i;}
static unsigned APPROX_PPM=0;
using Vec=array<u64,4>;
static u128 dot(const Vec&a,const Vec&b){return u128(a[0])*b[0]+u128(a[1])*b[1]+u128(a[2])*b[2]+u128(a[3])*b[3];}
struct State{u64 code;int mask;};
struct Hole{u32 front,back;uint8_t y,d,afterlead;};
struct Local {
 int c,K,O;
 vector<vector<State>> st;
 vector<vector<Hole>> tr;
 vector<unordered_map<u64,u32>> ids;
 Local(int c_,int k,int o):c(c_),K(k),O(o),st(c+1),tr(c+1),ids(c+1){
  need(c>=1&&c<=9&&K>=0&&O>=0,"local dimensions");
  function<void(u64,int,int)> rec=[&](u64 code,int mask,int b){
   u64 z=canon(code,b,mask);
   auto [it,ins]=ids[b].emplace(z,u32(st[b].size()));
   if(ins)st[b].push_back({z,mask});
   for(int y=0;y<c;y++)if(!(mask>>y&1))rec(code|(u64(y+1)<<(4*b)),mask|(1<<y),b+1);
  }; rec(0,0,0);
  for(int b=0;b<c;b++){
   tr[b].reserve(st[b].size()*size_t(c-b));
   for(auto s:st[b]){
    int prev=-1;vector<int> ys;
    for(int y=0;y<c;y++)if(!(s.mask>>y&1))ys.push_back(y);
    for(int j=0;j<int(ys.size());j++){
     int y=ys[j],nm=s.mask|(1<<y),d=(j+1<int(ys.size())?ys[j+1]:c)-y;
     u64 fr=(s.code<<4)|u64(y+1),bk=s.code|(u64(y+1)<<(4*b));
     tr[b].push_back({index(fr,b+1,nm),index(bk,b+1,nm),uint8_t(y),uint8_t(d),uint8_t(lead(nm,c))});
     prev=y;
    }
    (void)prev;
   }
  }
 }
 u64 canon(u64 code,int b,int mask) const {
  int named=0,m=mask;
  for(int i=0;i<min(K,b);i++){int y=__builtin_ctz(unsigned(m));named|=1<<y;m&=m-1;}
  int fixed=0; array<int,9> a{};array<bool,9> keep{};
  for(int i=0;i<b;i++){a[i]=int(code>>(4*i)&15)-1;keep[i]=i<O||(named>>a[i]&1);if(keep[i])fixed|=1<<a[i];}
  int left=mask&~fixed;u64 out=0;
  for(int i=0;i<b;i++){
   int y=a[i];if(!keep[i]){need(left!=0,"anonymous rank");y=31-__builtin_clz(unsigned(left));left&=~(1<<y);}
   out|=u64(y+1)<<(4*i);
  }
  return out;
 }
 u32 index(u64 code,int b,int mask) const {
  auto it=ids[b].find(canon(code,b,mask));need(it!=ids[b].end(),"canonical index");return it->second;
 }
 const Hole* holes(int b,u32 q)const{return b==c?nullptr:&tr[b][size_t(q)*(c-b)];}
};
struct Context{
 int code,b[2],first;bool center;
 array<int,3> next;
 size_t off[2];
};
struct Row{u32 pre;Vec a;};
struct Rate{
 u64 p=0,q=1;bool set=false;
 void add(u64 a,u64 b,bool lower){need(b>0,"rate denominator");
  if(!set||(lower?u128(a)*q<u128(p)*b:u128(a)*q>u128(p)*b)){p=a;q=b;set=true;}}
};
#include "grid_support132.hpp"
struct Support: grid132::Support<4,3>{
 static vector<Vec> norm(const vector<Row>& rows,const u32* den,u64 D,bool lo){vector<Vec> p;p.reserve(rows.size());for(const auto&r:rows){need(den[r.pre]>0,"support zero factor");Vec a{};for(int i=0;i<4;i++)a[i]=rd(narrow(u128(D)*r.a[i]),den[r.pre],lo);p.push_back(a);}return p;}
 Support(const vector<Row>& rows,const u32* den,u64 D,bool lo):grid132::Support<4,3>(norm(rows,den,D,lo),lo){}
};
struct MassCache{
 const Local& s;
 unordered_map<u64,vector<u64>> low,high;
 explicit MassCache(const Local& x):s(x){}
 const vector<u64>& lm(int b,int marks){
  u64 key=(u64(b)<<32)|u32(marks);auto it=low.find(key);if(it!=low.end())return it->second;
  vector<u64> a(1,1);
  for(int i=0;i<b;i++){
   vector<u64> z(s.st[i+1].size(),0);int nh=s.c-i;
   for(u32 q=0;q<a.size();q++)if(a[q]){
    const Hole* hs=s.holes(i,q);
    for(int j=0;j<nh;j++){u64 w=(marks>>i&1)?u64(j==nh-1):u64(hs[j].d);
     if(w)z[hs[j].back]=narrow(u128(z[hs[j].back])+u128(a[q])*w);}
   }a.swap(z);
  }return low.emplace(key,move(a)).first->second;
 }
 const vector<u64>& hm(int b,u64 exp){
  u64 key=(u64(b)<<56)|exp;auto it=high.find(key);if(it!=high.end())return it->second;
  vector<u64> a(1,1); // stage zero has leading run zero, hence (1+0)^e = 1.
  for(int i=0;i<b;i++){
   vector<u64> z(s.st[i+1].size(),0);int nh=s.c-i,e=int(exp>>(4*(i+1))&15);
   for(u32 q=0;q<a.size();q++)if(a[q]){
    const Hole* hs=s.holes(i,q);
    for(int j=0;j<nh;j++){u128 w=hs[j].d;for(int k=0;k<e;k++)w*=1+hs[j].afterlead;
     z[hs[j].back]=narrow(u128(z[hs[j].back])+u128(a[q])*w);}
   }a.swap(z);
  }return high.emplace(key,move(a)).first->second;
 }
};
struct Term{const vector<u64>* a;const vector<u64>* b;};
struct Model{
 int n,t,L,G,pow;bool lower;u32 CAP;u64 D;
 Local ls,hs;
 vector<Context> ctx;vector<int> lookup;
 array<vector<u32>,2> f;
 MassCache ml,mh;vector<vector<Term>> terms;bool prepared=false;
 Model(int n_,int t_,int L_,int kl,int ol,int kh,int oh,bool lo,u32 cap,u64 res):
  n(n_),t(t_),L(L_),G(n_-L_-1),lower(lo),CAP(cap),D(res),ls(L,kl,ol),hs(G,kh,oh),ml(ls),mh(hs){
  need(t>=1&&t<n&&t<=11&&CAP>0&&D>0,"model parameters");
  pow=1;for(int i=1;i<t;i++)pow*=3;lookup.assign(pow*3,-1);
  size_t off[2]={0,0};
  function<void(int,int,int,int,bool,int)> rec=[&](int i,int code,int place,int b,bool c,int h){
   if(i==t){Context z;z.code=code;z.b[0]=b;z.b[1]=h;z.first=code%3;z.center=c;z.off[0]=off[0];z.off[1]=off[1];
    lookup[code]=int(ctx.size());ctx.push_back(z);off[0]+=ls.st[b].size()*size_t(rslots(h));off[1]+=hs.st[h].size();return;}
   if(b<L)rec(i+1,code,place*3,b+1,c,h);
   if(h<G)rec(i+1,code+place,place*3,b,c,h+1);
   if(!c)rec(i+1,code+2*place,place*3,b,true,h);
  };rec(0,0,1,0,false,0);
  for(auto &c:ctx)for(int j=0;j<3;j++)c.next[j]=lookup[c.code/3+j*pow];
  f[0].assign(off[0],CAP);f[1].assign(off[1],CAP);
 }
 int rslots(int h)const{return h==G?1:h+1;}
 int rslot(int h,int r)const{if(h==G)return r==G?0:-1;return r>=0&&r<=h?r:-1;}
 u32 valHigh(int s,u32 q)const{if(s<0)return 0;return f[1][ctx[s].off[1]+q];}
 u32 valLow(int s,int r,u32 q)const{if(s<0)return 0;const auto& c=ctx[s];int k=rslot(c.b[1],r);if(k<0)return 0;return f[0][c.off[0]+size_t(k)*ls.st[c.b[0]].size()+q];}
 vector<Row> rowsLow(int ix,int r0,int r1)const{
  const auto& c=ctx[ix];const Local& s=ls;int b=c.b[0],old=c.first==0,sur=b-old,nh=s.c-sur;
  vector<Row> out;out.reserve(s.st[sur].size()*size_t(old?nh:1));
  for(u32 q=0;q<s.st[sur].size();q++){
   const Hole* h=s.holes(sur,q);array<u64,9>w{};u64 a0=0,z0=0;
   for(int j=0;j<nh;j++){w[j]=valLow(c.next[0],r0,h[j].back);a0+=u64(h[j].d)*w[j];}
   if(nh)z0=w[nh-1];
   u64 f0=valLow(c.next[1],r0,q),f1=valLow(c.next[1],r1,q),cen=c.center?0:valLow(c.next[2],r0,q);
   auto emit=[&](u32 pre,u64 a,u64 z){out.push_back({pre,Vec{a,c.center?z:cen,f0,f1}});};
   if(!old)emit(q,a0,z0);
   else for(int j=0;j<nh;j++){u64 wprev=j?w[j-1]:0;u64 a=a0-u64(h[j].d)*w[j]+u64(h[j].d)*wprev;u64 z=j==nh-1?wprev:z0;emit(h[j].front,a,z);}
  }return out;
 }
 struct Group{int r,r0,r1;vector<Row> high;};
 vector<Group> rowsHigh(int ix)const{
  const auto& c=ctx[ix];const Local& s=hs;int b=c.b[1],old=c.first==1,sur=b-old,nh=s.c-sur;
  vector<Group> out;vector<int> ids(size_t(G+1)*(G+1)*(G+1),-1);
  for(u32 q=0;q<s.st[sur].size();q++){
   const Hole* h=s.holes(sur,q);array<u64,9>w{};array<u64,2> B{};int r0=lead(s.st[sur][q].mask,G),r1=nh?h[0].afterlead:r0;
   for(int j=0;j<nh;j++){w[j]=valHigh(c.next[1],h[j].back);B[j==0]+=u64(h[j].d)*w[j];}
   u64 opp=valHigh(c.next[0],q),cen=c.center?0:valHigh(c.next[2],q);
   auto emit=[&](u32 pre,int r,const array<u64,2>&a){int id=(r*(G+1)+r0)*(G+1)+r1;if(ids[id]<0){ids[id]=out.size();out.push_back({r,r0,r1,{}});}out[ids[id]].high.push_back({pre,Vec{opp,u64(1+r)*(c.center?opp:cen),a[0],a[1]}});};
   if(!old)emit(q,r0,B);
   else for(int j=0;j<nh;j++){auto a=B;a[j==0]-=u64(h[j].d)*w[j];if(j)a[j==1]+=u64(h[j].d)*w[j-1];emit(h[j].front,h[j].afterlead,a);}
  }return out;
 }
 pair<Rate,u64> step(){
  vector<u32> nv(f[0].size()),wr(f[1].size());
  vector<u64> units(ctx.size()),maxima(ctx.size());vector<Rate> rates(ctx.size());
  #pragma omp parallel for schedule(dynamic,2)
  for(int ix=0;ix<int(ctx.size());ix++){
   const auto& c=ctx[ix];auto groups=rowsHigh(ix);size_t nl=ls.st[c.b[0]].size(),nr=hs.st[c.b[1]].size(),ns=rslots(c.b[1]);
   vector<u64> vr(nl*ns,lower?INF:0),ww(nr,lower?INF:0);map<pair<int,int>,vector<Row>> cache;
   auto get=[&](const Group&g)->const vector<Row>&{auto key=make_pair(g.r0,g.r1);auto it=cache.find(key);if(it==cache.end())it=cache.emplace(key,rowsLow(ix,g.r0,g.r1)).first;return it->second;};
   for(auto&g:groups){int k=rslot(c.b[1],g.r);need(k>=0,"high feature");Support sh(g.high,&f[1][c.off[1]],D,lower);for(const auto&r:get(g)){u64 x=sh.ext_bound(r.a,APPROX_PPM);auto &z=vr[size_t(k)*nl+r.pre];z=lower?min(z,x):max(z,x);}}
   for(size_t k=0;k<ns;k++){u64 vm=0;for(size_t j=0;j<nl;j++){size_t z=k*nl+j;need(vr[z]>0&&vr[z]!=INF,"missing/zero low row");vm=max(vm,vr[z]);rates[ix].add(vr[z],narrow(u128(D)*f[0][c.off[0]+z]),lower);}
    u64 dv=max<u64>(1,ceildiv(vm,CAP));for(size_t j=0;j<nl;j++){size_t z=k*nl+j;u64 x=rd(vr[z],dv,lower);need(x>0&&x<=CAP,"low normalization");nv[c.off[0]+z]=u32(x);}}
   for(auto&g:groups){int k=rslot(c.b[1],g.r);Support sl(get(g),&nv[c.off[0]+size_t(k)*nl],D,lower);for(const auto&r:g.high){u64 x=sl.ext_bound(r.a,APPROX_PPM);auto &z=ww[r.pre];z=lower?min(z,x):max(z,x);}}
   u64 wm=0;for(size_t j=0;j<nr;j++){need(ww[j]>0&&ww[j]!=INF,"missing/zero high row");wm=max(wm,ww[j]);}
   u64 unit=max<u64>(1,ceildiv(wm,numeric_limits<u32>::max()));units[ix]=unit;
   for(size_t j=0;j<nr;j++){u64 x=rd(ww[j],unit,lower);need(x>0&&x<=numeric_limits<u32>::max(),"compact high staging");wr[c.off[1]+j]=u32(x);maxima[ix]=max(maxima[ix],narrow(u128(x)*unit));}
  }
  Rate rate;for(auto x:rates){need(x.set,"missing rate");rate.add(x.p,x.q,lower);}
  u64 mx=*max_element(maxima.begin(),maxima.end()),dw=max<u64>(1,ceildiv(mx,CAP));
  #pragma omp parallel for schedule(dynamic,4)
  for(int ix=0;ix<int(ctx.size());ix++){const auto& c=ctx[ix];size_t nr=hs.st[c.b[1]].size();for(size_t j=0;j<nr;j++){u64 x=rd(narrow(u128(units[ix])*wr[c.off[1]+j]),dw,lower);need(x>0&&x<=CAP,"high normalization");f[1][c.off[1]+j]=u32(x);}}
  f[0].swap(nv);return {rate,dw};
 }
 void prep(){
  if(prepared)return;terms.resize(ctx.size());
  for(size_t i=0;i<ctx.size();i++){
   const Context& c=ctx[i];int code=c.code,b=0,h=0;bool seen=false;u64 e0=0;
   vector<pair<int,int>> marks;
   for(int k=0;k<t;k++){int d=code%3;code/=3;
    if(d==0){if(seen)marks.push_back({b,h});b++;}
    else if(d==1)h++;
    else{seen=true;e0+=u64(1)<<(4*h);}
   }
   need(b==c.b[0]&&h==c.b[1]&&seen==c.center,"prefix context");
   for(unsigned I=0;I<(1u<<marks.size());I++){
    int m=0;u64 e=e0;
    for(size_t j=0;j<marks.size();j++)if(I>>j&1){m|=1<<marks[j].first;e+=u64(1)<<(4*marks[j].second);}
    terms[i].push_back({&ml.lm(b,m),&mh.hm(h,e)});
   }
  }prepared=true;
 }
 u128 prefix(){
  prep();vector<u128> res(ctx.size());
  #pragma omp parallel for schedule(dynamic,4)
  for(size_t i=0;i<ctx.size();i++){
   const Context& c=ctx[i];u128 e=0;
   size_t nl=ls.st[c.b[0]].size();int ns=rslots(c.b[1]);
   for(const auto& term:terms[i]){
    array<u128,10> hb{};for(size_t j=0;j<term.b->size();j++){int k=rslot(c.b[1],lead(hs.st[c.b[1]][j].mask,G));need(k>=0,"prefix feature");hb[k]+=u128((*term.b)[j])*f[1][c.off[1]+j];}
    for(int k=0;k<ns;k++){u128 a=0;for(size_t j=0;j<term.a->size();j++)a+=u128((*term.a)[j])*f[0][c.off[0]+size_t(k)*nl+j];e+=a*hb[k];}
   }
res[i]=e;
  }u128 total=0;for(auto x:res)total+=x;return total;
 }
 struct Ind{int c;u32 l,h;};
 Ind index(const vector<int>& q)const{
  int co=0,pl=1,bl=0,bh=0,ml=0,mh=0;u64 cl=0,ch=0;
  for(int y:q){int s=y<L?0:(y==L?2:1);co+=s*pl;pl*=3;
   if(s==0){cl|=u64(y+1)<<(4*bl++);ml|=1<<y;}
   if(s==1){int z=y-L-1;ch|=u64(z+1)<<(4*bh++);mh|=1<<z;}
  }int i=lookup[co];need(i>=0,"literal context");return {i,ls.index(cl,bl,ml),hs.index(ch,bh,mh)};
 }
 u128 eval(const vector<int>& q,const array<vector<u32>,2>& ff)const{
  auto x=index(q);const auto&c=ctx[x.c];int k=rslot(c.b[1],lead(hs.st[c.b[1]][x.h].mask,G));return u128(ff[0][c.off[0]+size_t(k)*ls.st[c.b[0]].size()+x.l])*ff[1][c.off[1]+x.h];
 }
 u128 literal(const vector<int>&q,const array<vector<u32>,2>& ff)const{
  int mask=0;for(int y:q)mask|=1<<y;vector<int> holes;
  for(int y=0;y<n;y++)if(!(mask>>y&1))holes.push_back(y);
  vector<int> p(q.begin()+1,q.end());p.push_back(0);u128 ans=0;
  for(size_t i=0;i<holes.size();i++){p.back()=holes[i];int d=(i+1<holes.size()?holes[i+1]:n)-holes[i];ans+=u128(d)*eval(p,ff);}
  return ans;
 }
};
struct Ext{u128 lo=~u128(0),hi=0;void add(u128 x){lo=min(lo,x);hi=max(hi,x);}bool operator==(const Ext&z)const{return lo==z.lo&&hi==z.hi;}};
static u64 oracle(){
 mt19937 gen(132);u64 checked=0,configs=0;
 for(int n=5;n<=8;n++)for(int t=2;t<=min(5,n-1);t++)for(int L=1;L<=n-2;L++)for(int shape=0;shape<2;shape++)for(int sg=0;sg<2;sg++){
  bool lower=sg==0;Model m(n,t,L,shape?1:0,shape?1:0,shape?2:0,shape?1:0,lower,32768,65536);
  for(auto&v:m.f)for(auto&x:v)x=1000+gen()%31769;
  auto old=m.f;vector<map<u64,Ext>> predicted(m.ctx.size()),actual(m.ctx.size());
  for(size_t i=0;i<m.ctx.size();i++){
   u64 nr=m.hs.st[m.ctx[i].b[1]].size();
   for(const auto&g:m.rowsHigh(i)){auto l=m.rowsLow(i,g.r0,g.r1);const auto&h=g.high;
    for(auto&a:l)for(auto&b:h)predicted[i][u64(a.pre)*nr+b.pre].add(dot(a.a,b.a));
    Support sh(h,&m.f[1][m.ctx[i].off[1]],m.D,lower);
    for(auto&a:l){u128 ex=lower?~u128(0):0;for(auto&b:h){Vec z;for(int j=0;j<4;j++)z[j]=rd(narrow(u128(m.D)*b.a[j]),m.f[1][m.ctx[i].off[1]+b.pre],lower);u128 v=dot(a.a,z);ex=lower?min(ex,v):max(ex,v);}need(sh.ext(a.a)==ex,"support exact oracle");u128 ax=sh.ext_bound(a.a,250);need(lower?(ax<=ex&&ax*1000000>=ex*999750):(ax>=ex&&ax*1000000<=ex*1000250),"support directed interpolation oracle");}
   }
  }
  u128 e=0;vector<int> q;
  function<void(int,u64)> rec=[&](int mask,u64 mass){
   if(int(q.size())==t){
    auto x=m.index(q);u128 row=m.literal(q,old);u64 nr=m.hs.st[m.ctx[x.c].b[1]].size();
    actual[x.c][u64(x.l)*nr+x.h].add(row);e+=u128(mass)*m.eval(q,old);checked++;return;
   }
   for(int y=0;y<n;y++)if(!(mask>>y&1)){int z=y+1;while(z<n&&(mask>>z&1))z++;
    q.push_back(y);rec(mask|(1<<y),mass*u64(z-y));q.pop_back();}
  };rec(0,1);
  need(actual==predicted,"literal common-completion extrema");need(e==m.prefix(),"exact marked prefix");
  auto [rate,d]=m.step();
  function<void(int)> verify=[&](int mask){
   if(int(q.size())==t){
    u128 row=m.literal(q,old),x=m.eval(q,old),y=m.eval(q,m.f);
    need(lower?row*m.D>=u128(d)*y:row*m.D<=u128(d)*y,"directed product step");
    need(lower?row*rate.q>=u128(rate.p)*x:row*rate.q<=u128(rate.p)*x,"pointwise rate");return;
   }for(int y=0;y<n;y++)if(!(mask>>y&1)){q.push_back(y);verify(mask|(1<<y));q.pop_back();}
  };verify(0);configs++;
 }
 cout<<"ORACLE PASS configs="<<configs<<" literal_queues="<<checked<<endl;return checked;
}
int main(int argc,char**argv){
 try{
  if(const char* x=getenv("PARK_PPM"))APPROX_PPM=stoul(x);need(APPROX_PPM<1000000,"PARK_PPM");
  if(argc==2&&string(argv[1])=="--oracle"){omp_set_num_threads(2);oracle();return 0;}
  need(argc==15,"usage: n t L KL OL KH OH sign steps CAP D prefix_from prefix_stride threads");
  int n=stoi(argv[1]),t=stoi(argv[2]),L=stoi(argv[3]),kl=stoi(argv[4]),ol=stoi(argv[5]),kh=stoi(argv[6]),oh=stoi(argv[7]),sign=stoi(argv[8]),steps=stoi(argv[9]);
  u32 cap=stoul(argv[10]);u64 D=stoull(argv[11]);int from=stoi(argv[12]),stride=stoi(argv[13]),threads=stoi(argv[14]);
  need((sign==1||sign==-1)&&steps>=0&&stride>=1&&threads>=1,"parameters");omp_set_num_threads(threads);
  Model m(n,t,L,kl,ol,kh,oh,sign==1,cap,D);
  cout<<"PARAM n="<<n<<" t="<<t<<" L="<<L<<" G="<<m.G<<" sign="<<sign<<" CAP="<<cap<<" D="<<D<<" contexts="<<m.ctx.size()<<" low="<<m.f[0].size()<<" high="<<m.f[1].size()<<endl;
  auto start=chrono::steady_clock::now();
  for(int h=0;h<=steps;h++){
   if(h==0||(h>=from&&((h-from)%stride==0||h==steps)))cout<<"PREFIX h="<<h<<" E="<<dec(m.prefix())<<endl;
   auto [r,d]=m.step();
   double sec=chrono::duration<double>(chrono::steady_clock::now()-start).count();
   cout<<"STEP h="<<h<<" rate="<<r.p<<"/"<<r.q<<" divisor="<<d<<" approx="<<double(r.p)/r.q<<" sec="<<sec<<endl;
  }
 }catch(const exception&e){cerr<<"ERROR "<<e.what()<<endl;return 1;}
}
