// Agent132: one-site overlapping spatial product, exact directed FIFO transfer.
// g++ -O3 -std=c++17 -fopenmp overlap_product132.cpp -o overlap132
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
using Vec=array<u64,3>;
static u128 dot(const Vec&a,const Vec&b){return u128(a[0])*b[0]+u128(a[1])*b[1]+u128(a[2])*b[2];}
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
struct Support{
 bool lower;
 vector<Vec> p;
 struct Node{Vec bound;int l=-1,r=-1;size_t a,b;};
 vector<Node> nodes;
 Support(const vector<Row>& rows,const u32* den,u64 D,bool lo):lower(lo){
  struct Signed{array<int64_t,3> s;Vec v;};vector<Signed> a;a.reserve(rows.size());
  for(const Row&r:rows){need(den[r.pre]>0,"support zero factor");Vec v{};array<int64_t,3>s{};
   for(int j=0;j<3;j++){v[j]=rd(narrow(u128(D)*r.a[j]),den[r.pre],lower);need(v[j]<=u64(INT64_MAX),"support coordinate");s[j]=lower?int64_t(v[j]):-int64_t(v[j]);}
   a.push_back({s,v});
  }
  sort(a.begin(),a.end(),[](const Signed&x,const Signed&y){return x.s<y.s;});
  // Signed orthant skyline: a discarded point is dominated by an earlier point.
  map<int64_t,int64_t> yz;
  for(auto &x:a){auto it=yz.upper_bound(x.s[1]);
   if(it!=yz.begin()&&prev(it)->second<=x.s[2])continue;
   it=yz.lower_bound(x.s[1]);
   while(it!=yz.end()&&it->second>=x.s[2])it=yz.erase(it);
   yz[x.s[1]]=x.s[2];p.push_back(x.v);
  }
  need(!p.empty(),"empty support");nodes.reserve(2*p.size());build(0,p.size());
 }
 int build(size_t a,size_t b){
  int i=int(nodes.size());nodes.push_back({});
  Vec mn=p[a],mx=p[a];for(size_t k=a+1;k<b;k++)for(int j=0;j<3;j++){mn[j]=min(mn[j],p[k][j]);mx[j]=max(mx[j],p[k][j]);}
  nodes[i].a=a;nodes[i].b=b;nodes[i].bound=lower?mn:mx;
  if(b-a>12){
   int ax=0;for(int j=1;j<3;j++)if(mx[j]-mn[j]>mx[ax]-mn[ax])ax=j;
   size_t mid=(a+b)/2;nth_element(p.begin()+a,p.begin()+mid,p.begin()+b,[&](const Vec&x,const Vec&y){return x[ax]<y[ax];});
   int l=build(a,mid),r=build(mid,b);nodes[i].l=l;nodes[i].r=r;
  }return i;
 }
 void query(int i,const Vec&x,u128 &best)const{
  const Node& n=nodes[i];u128 bound=dot(x,n.bound);
  if(lower?bound>=best:bound<=best)return;
  if(n.l<0){for(size_t k=n.a;k<n.b;k++){u128 v=dot(x,p[k]);if(lower?v<best:v>best)best=v;}return;}
  u128 bl=dot(x,nodes[n.l].bound),br=dot(x,nodes[n.r].bound);
  if(lower?bl<br:bl>br){query(n.l,x,best);query(n.r,x,best);}
  else{query(n.r,x,best);query(n.l,x,best);}
 }
 u64 ext(const Vec&x)const{u128 best=lower?~u128(0):0;query(0,x,best);return narrow(best);}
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
    lookup[code]=int(ctx.size());ctx.push_back(z);off[0]+=ls.st[b].size();off[1]+=hs.st[h].size();return;}
   if(b<L)rec(i+1,code,place*3,b+1,c,h);
   if(h<G)rec(i+1,code+place,place*3,b,c,h+1);
   if(!c)rec(i+1,code+2*place,place*3,b,true,h);
  };rec(0,0,1,0,false,0);
  for(auto &c:ctx)for(int j=0;j<3;j++)c.next[j]=lookup[c.code/3+j*pow];
  f[0].assign(off[0],CAP);f[1].assign(off[1],CAP);
 }
 const Local& space(int side)const{return side?hs:ls;}
 u32 val(int side,int s,u32 q)const{if(s<0)return 0;return f[side][ctx[s].off[side]+q];}
 vector<Row> rows(int ix,int side)const{
  const auto& c=ctx[ix];const Local& s=space(side);
  int b=c.b[side],old=c.first==side,sur=b-old,nh=s.c-sur;
  vector<Row> out;out.reserve(s.st[sur].size()*size_t(old?nh:1));
  for(u32 q=0;q<s.st[sur].size();q++){
   const Hole* h=s.holes(sur,q);array<u64,9>w{};u64 a0=0,z0=0;
   for(int j=0;j<nh;j++){w[j]=val(side,c.next[side],h[j].back);a0+=u64(h[j].d)*w[j];}
   if(nh)z0=w[nh-1];
   u64 opp=val(side,c.next[1-side],q),cen=c.center?0:val(side,c.next[2],q);
   auto emit=[&](u32 pre,u64 a,u64 z,int r){
    Vec v;
    if(side==0)v=c.center?Vec{a,z,opp}:Vec{a,cen,opp};
    else v=c.center?Vec{opp,u64(1+r)*opp,a}:Vec{opp,u64(1+r)*cen,a};
    out.push_back({pre,v});
   };
   if(!old)emit(q,a0,z0,lead(s.st[sur][q].mask,s.c));
   else for(int j=0;j<nh;j++){
    u64 wprev=j?w[j-1]:0;
    // Redirect the gap at the departing (but still occupied) site.
    u64 a=a0-u64(h[j].d)*w[j]+u64(h[j].d)*wprev;
    u64 z=j==nh-1?wprev:z0;
    emit(h[j].front,a,z,h[j].afterlead);
   }
  }return out;
 }
 pair<Rate,u64> step(){
  vector<u32> nv(f[0].size());
  vector<u64> wr(f[1].size());
  vector<Rate> rates(ctx.size());
  #pragma omp parallel for schedule(dynamic,4)
  for(int ix=0;ix<int(ctx.size());ix++){
   const auto& c=ctx[ix];auto l=rows(ix,0),h=rows(ix,1);
   size_t nl=ls.st[c.b[0]].size(),nr=hs.st[c.b[1]].size();
   vector<u64> vr(nl,lower?INF:0),ww(nr,lower?INF:0);
   Support sh(h,&f[1][c.off[1]],D,lower);
   for(const auto&r:l){u64 x=sh.ext(r.a);auto &z=vr[r.pre];z=lower?min(z,x):max(z,x);}
   u64 vm=0;for(size_t j=0;j<nl;j++){
    need(vr[j]>0&&vr[j]!=INF,"missing/zero low row");vm=max(vm,vr[j]);
    rates[ix].add(vr[j],narrow(u128(D)*f[0][c.off[0]+j]),lower);
   }
   u64 dv=max<u64>(1,ceildiv(vm,CAP));
   for(size_t j=0;j<nl;j++){u64 x=rd(vr[j],dv,lower);need(x>0&&x<=CAP,"low normalization");nv[c.off[0]+j]=u32(x);}
   // Use OLD numerator and the newly fitted low denominator: this is one
   // directed approximation of Tg, not a second application of T.
   Support sl(l,&nv[c.off[0]],D,lower);
   for(const auto&r:h){u64 x=sl.ext(r.a);auto &z=ww[r.pre];z=lower?min(z,x):max(z,x);}
   for(size_t j=0;j<nr;j++){need(ww[j]>0&&ww[j]!=INF,"missing/zero high row");wr[c.off[1]+j]=ww[j];}
  }
  Rate rate;for(auto x:rates){need(x.set,"missing rate");rate.add(x.p,x.q,lower);}
  u64 mx=0;
  #pragma omp parallel for reduction(max:mx)
  for(size_t j=0;j<wr.size();j++)mx=max(mx,wr[j]);
  u64 dw=max<u64>(1,ceildiv(mx,CAP));
  #pragma omp parallel for
  for(size_t j=0;j<wr.size();j++){u64 x=rd(wr[j],dw,lower);need(x>0&&x<=CAP,"high normalization");f[1][j]=u32(x);}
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
   for(const auto& term:terms[i]){
    u128 a=0,b=0;
    for(size_t j=0;j<term.a->size();j++)a+=u128((*term.a)[j])*f[0][c.off[0]+j];
    for(size_t j=0;j<term.b->size();j++)b+=u128((*term.b)[j])*f[1][c.off[1]+j];
    e+=a*b;
   }res[i]=e;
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
  auto x=index(q);return u128(ff[0][ctx[x.c].off[0]+x.l])*ff[1][ctx[x.c].off[1]+x.h];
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
   auto l=m.rows(i,0),h=m.rows(i,1);u64 nr=m.hs.st[m.ctx[i].b[1]].size();
   for(auto&a:l)for(auto&b:h)predicted[i][u64(a.pre)*nr+b.pre].add(dot(a.a,b.a));
   // Check each support query against all rounded points, independently.
   Support sh(h,&m.f[1][m.ctx[i].off[1]],m.D,lower);
   for(auto&a:l){u128 ex=lower?~u128(0):0;
    for(auto&b:h){Vec z;for(int j=0;j<3;j++)z[j]=rd(narrow(u128(m.D)*b.a[j]),m.f[1][m.ctx[i].off[1]+b.pre],lower);
     u128 v=dot(a.a,z);ex=lower?min(ex,v):max(ex,v);}
    need(sh.ext(a.a)==ex,"support exact oracle");}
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
