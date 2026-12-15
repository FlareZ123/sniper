// Agent83: signed count-growth envelopes using A118 affine hidden-run lift.
// New balanced convex-hull compression and exact pre-compression growth witnesses.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <functional>
#include <map>
#include <numeric>
#include <sstream>
#include <string>
#include <tuple>
#include <vector>
#include <omp.h>
#include <random>
#include <iostream>
using namespace std;
struct V { int16_t a=0,b=0; }; using C=uint64_t; using I=int64_t;
constexpr int CAP=32760, SENT=32767, J=19;
int n,t,L,G,K0,B,K1,sgn,A,D,H; vector<int> board,young; int divi,offset; uint64_t magic;
bool needrate=false;using Z=__int128_t;
struct Rate{
 I num=0,den=1;bool have=false;
 void add(I a,I b){if(!needrate)return;a*=sgn;b*=sgn;assert(a>0&&b>0);
  if(!have||(sgn>0?Z(a)*den<Z(num)*b:Z(a)*den>Z(num)*b)){num=a;den=b;have=true;}}
 void merge(const Rate &x){if(!x.have)return;if(!have||(sgn>0?Z(x.num)*den<Z(num)*x.den:Z(x.num)*den>Z(num)*x.den)){*this=x;}}
};
vector<vector<V>> prevfull;
unsigned rotateMask(unsigned S){return ((S<<1)&((1u<<t)-1))|(S>>(t-1));}
I valueNum(V x,int h,int r){return h?I(h-r)*x.a+I(r)*x.b:x.a;}
void checkrate(Rate& rr,I raw,int den,V old,int h,int r){if(needrate)rr.add(raw*max(1,h),I(den)*valueNum(old,h,r));}
int pc(unsigned m){return __builtin_popcount(m);} int largest(unsigned m){assert(m);return 31-__builtin_clz(m);}
int threshold(int b,int k,int j){return j<k?b:min(b,board[min(j,(int)board.size()-1)]);}
int upper(int b,int j){return b-min(b,young[min(j,(int)young.size()-1)]);}
unsigned hidden(int b,int k,int j,unsigned U){int a=threshold(b,k,j),z=upper(b,j);return a<z?U&(((1u<<z)-1)^((1u<<a)-1)):0u;}
int detail(int m){int b=pc(m);return max(min(K0,b),min(b,pc(m&((1u<<B)-1))+K1));}
struct PList{vector<C> c;bool ready=false;}; PList pats[J][J];
const vector<C>& patterns(int b,int k){auto &p=pats[b][k];if(p.ready)return p.c;p.ready=true;
 function<void(int,unsigned,C)> rec=[&](int j,unsigned U,C c){if(!U){p.c.push_back(c);return;}unsigned Q=hidden(b,k,j,U);for(unsigned V=U^Q;V;V&=V-1){int a=__builtin_ctz(V);rec(j+1,U^(1u<<a),c|(C(a)<<(4*j)));}if(Q){int a=largest(Q);rec(j+1,U^(1u<<a),c|(C(a)<<(4*j)));}};
 rec(0,(1u<<b)-1,0);sort(p.c.begin(),p.c.end());assert(adjacent_find(p.c.begin(),p.c.end())==p.c.end());return p.c;}
C canon(int b,int k,const int*q){unsigned U=(1u<<b)-1;C c=0;for(int j=0;j<b;j++){int T=threshold(b,k,j),Z=upper(b,j),a=q[j];if(T<=a&&a<Z){unsigned Q=hidden(b,k,j,U);assert(Q);a=largest(Q);}assert(U>>a&1);c|=C(a)<<(4*j);U^=1u<<a;}return c;}
int rankcode(int b,int k,const int*q){C c=canon(b,k,q);auto&v=patterns(b,k);auto i=lower_bound(v.begin(),v.end(),c);assert(i!=v.end()&&*i==c);return i-v.begin();}
struct Pair {uint32_t newest,oldest;}; using Maps=map<tuple<int,int,int>,vector<Pair>>;
Maps maps[J];
const Pair* getmap(int b,int k,int l,int h){assert(l<=k+1&&(l<=k||h<l));auto [it,fresh]=maps[b].try_emplace({k,l,h});auto&v=it->second;if(fresh){auto &p=patterns(b,k);v.resize(p.size());for(size_t a=0;a<p.size();a++){int q[J],qq[J];for(int j=0;j<b;j++)q[j]=(p[a]>>(4*j))&15;
 for(int j=0;j<=b;j++)qq[j]=j==h?b:q[j-(j>h)];v[a].newest=rankcode(b+1,l,qq);
 for(int j=0;j<=b;j++)qq[j]=j==h?0:q[j-(j>h)]+1;v[a].oldest=rankcode(b+1,l,qq);
 }}return v.data();}
struct Row{int m,k,off,P,nh,R;int gaps[J],target[J],rank[J];const Pair* mp[J];};
vector<Row> rows[J];vector<int> mrank;size_t nc[J];vector<vector<V>> layers[J];
void prepare(){mrank.resize(1u<<L);for(int m=0;m<(1<<L);m++){int b=pc(m);if(b>t)continue;Row r{};r.m=m;r.k=detail(m);r.off=nc[b];r.P=patterns(b,r.k).size();nc[b]+=r.P;assert(nc[b]<INT32_MAX);mrank[m]=rows[b].size();int last=-1;for(int y=0;y<L;y++)if(!(m>>y&1)){int j=r.nh++;if(j)r.gaps[j-1]=y-last;else r.R=y;last=y;r.target[j]=m|(1<<y);r.rank[j]=y-j;}if(r.nh)r.gaps[r.nh-1]=L-last;else r.R=L;rows[b].push_back(r);}
 for(int b=0;b<t&&b<L;b++)for(auto&r:rows[b])for(int j=0;j<r.nh;j++){r.target[j]=mrank[r.target[j]];r.mp[j]=getmap(b,r.k,rows[b+1][r.target[j]].k,r.rank[j]);}
 for(int p=0;p<=t;p++){layers[p].resize(1u<<p);for(int S=0;S<(1<<p);S++)if(p-pc(S)<=G)layers[p][S].resize(nc[pc(S)]);}}
// Values at r are rational linear interpolation between endpoints at 0 and h.
// A saturated tail has only r=h; its two stored endpoints coincide.
int floorDiv(I x,I d){assert(d>0);return int(x/d-(x<0&&x%d));}
void setdiv(int d){assert(d>0);divi=d;}
inline int16_t down(I x,I den){int v=floorDiv(x,den*divi);assert(-CAP<=v&&v<=CAP);return int16_t(v);}
struct Line {I a=0,b=0; I at(int r)const{return a+b*r;}};
Line lin(V v,int h,int mul){return h?Line{I(h)*v.a*mul,I(v.b-v.a)*mul}:Line{I(v.a)*mul,0};}
Line sub(Line a,Line b){return {a.a-b.a,a.b-b.b};}
void add(Line &a,Line b,int w){a.a+=w*b.a;a.b+=w*b.b;}
// Balanced affine minorant: maximize signed interpolation at the
// occupancy-count proxy mu=h/(G-h+1). The proxy is ONLY a choice
// of supporting line; no probabilistic assumption enters the bound.
// Lower convex hull gives an unconstrained optimum; if an endpoint
// is below the constant minimum, an optimum with a=m or b=m suffices.
// Round endpoints downward; all constraints remain valid.
V compress(const int16_t *f,int h){
 if(h==G)return {f[h],f[h]};if(!h)return {f[0],f[0]};if(h==1)return {f[0],f[1]};
 int m=*min_element(f,f+h+1),a=m,b=m;I best=I(h)*(G-h+1)*m;int d=G-h+1;
 auto take=[&](int x,int y){
  if(x<m||y<m||x>CAP||y>CAP)return;
  for(int r=0;r<=h;r++)if(I(h-r)*x+I(r)*y>I(h)*f[r])return;
  I obj=I(h)*(d-1)*x+I(h)*y;
  if(obj>best){best=obj;a=x;b=y;}
 };
 int hull[J],k=0;
 for(int r=0;r<=h;r++){
  while(k>=2){
   int i=hull[k-2],j=hull[k-1];
   if(I(f[j]-f[i])*(r-j)<I(f[r]-f[j])*(j-i))break;--k;
  }hull[k++]=r;
 }
 for(int z=1;z<k;z++)if(hull[z]*d>=h){
  int i=hull[z-1],j=hull[z],dd=j-i,s=f[j]-f[i];
  take(floorDiv(I(f[i])*dd-I(i)*s,dd),floorDiv(I(f[i])*dd+I(h-i)*s,dd));break;
 }
 // Both endpoint-constrained candidates are feasible and individually maximal.
 int x=f[0],y=f[h];
 for(int r=1;r<h;r++){x=min(x,floorDiv(I(h)*f[r]-I(r)*m,h-r));y=min(y,floorDiv(I(h)*f[r]-I(h-r)*m,r));}
 take(x,m);take(m,y);
 assert(m<=a&&a<=CAP&&m<=b&&b<=CAP);
 for(int r=0;r<=h;r++)assert(I(h-r)*a+I(r)*b<=I(h)*f[r]);
 return {int16_t(a),int16_t(b)};
}
// Frozen survivor with h hidden cars; an inserted visible oldest does not
// change this hidden geometry. s is the second occupied run, after first hole.
// The entire hidden-newest contribution is (G-r)*v(r)+(s+1)^2*v.b.
I ordinary(Line B,Line Z,Line F,int h,int r){
 I val=B.at(r)+I(r)*Z.at(r);
 if(h<G){int u=(G-h==1||F.b<0)?h-r+1:1;
  val+=I(G-r)*F.at(r)+I(u)*u*F.b;}
 return val;
}
// Oldest hidden: predecessor has H=h+1 hidden cars. If the oldest is
// in the leading run, its deletion fixes the new run i for every arrival.
// Otherwise filling the first tail hole changes r by q+1, with correction
// (s+1)(q+1) F.b; all other letters preserve r.
I oldtail(Line B,Line Z,Line F,int H,int r){
 I best=INT64_MAX;
 auto base=[&](int i){return B.at(i)+I(r)*Z.at(i)+I(G-r)*F.at(i);};
 if(r>0)best=min(base(0),base(r-1));
 if(r<H){
  assert(H<G);int d=H-r;
  I k=F.b<0?I(d)*(d+1):(G-H==1?d+1:1);
  best=min(best,base(r)+k*F.b);
 }
 assert(best!=INT64_MAX);return best;
}
struct Scratch {vector<V> f;vector<int16_t> raw;};
void job(int p,int S,Scratch &scratch,Rate& rr){
 int b=pc(S),h=p-b,first=h==G?h:0,dw=max(1,h),dt=max(1,h+1),den=dw*dt;
 auto&cur=layers[p][S];auto&far=layers[p+1][S];const V* low=b<L?layers[p+1][S|(1u<<p)].data():nullptr;bool full=p==t-1;
 V* of=nullptr; int16_t* ol=nullptr;const V*pf=nullptr,*pl=nullptr;
 if(full){if(h<G){scratch.f.resize(far.size());of=scratch.f.data();if(needrate)pf=prevfull[rotateMask(S)].data();}
  if(b<L){auto&old=layers[t][S|(1u<<p)];scratch.raw.resize(old.size()*size_t(h+1));fill(scratch.raw.begin(),scratch.raw.end(),SENT);ol=scratch.raw.data();if(needrate)pl=prevfull[rotateMask(S|(1u<<p))].data();}}
 for(const auto&r:rows[b]){
  int k=r.nh;const V*in[J];int16_t*out[J];const V*old[J];
  for(int j=0;j<k;j++){int off=rows[b+1][r.target[j]].off;in[j]=low+off;if(full){out[j]=ol+size_t(off)*(h+1);if(needrate)old[j]=pl+off;}}
  for(int a=0;a<r.P;a++){
   int idx=r.off+a; Line F=h<G?lin(far[idx],h+1,dw):Line{},B{},W[J+1]{};
   for(int j=0;j<k;j++){W[j+1]=lin(in[j][r.mp[j][a].newest],h,dt);add(B,W[j+1],r.gaps[j]);}
   Line Z=W[k]; I raw[J];int16_t vals[J];
   for(int i=first;i<=h;i++){raw[i]=ordinary(B,Z,F,h,i);if(needrate)checkrate(rr,raw[i],den,cur[idx],h,i);vals[i]=down(raw[i],den);}
   cur[idx]=compress(vals,h);
   if(full){
    if(of){int H=h+1;for(int i=H==G?H:0;i<=H;i++){I x=oldtail(B,Z,F,H,i);if(needrate)checkrate(rr,x,den,pf[idx],H,i);vals[i]=down(x,den);}of[idx]=compress(vals,H);}
    for(int j=0;j<k;j++){
     Line delta=sub(W[j],W[j+1]);int q=r.mp[j][a].oldest;int16_t *ptr=out[j]+size_t(q)*(h+1);
     for(int i=first;i<=h;i++){I val=raw[i]+I(r.gaps[j]+(j+1==k?i:0))*delta.at(i);if(needrate)checkrate(rr,val,den,old[j][q],h,i);ptr[i]=min(ptr[i],down(val,den));}
    }
   }
  }
 }
 if(full){
  if(of)copy(scratch.f.begin(),scratch.f.end(),far.begin());
  if(b<L){auto&old=layers[t][S|(1u<<p)];for(size_t i=0;i<old.size();i++){auto *f=ol+i*(h+1);for(int j=first;j<=h;j++)assert(f[j]!=SENT);old[i]=compress(f,h);}}
 }
}
Rate step(){
 Rate all;if(needrate)prevfull=layers[t];
 for(int p=0;p<t;p++){
#pragma omp parallel
 {Scratch scratch;Rate rr;
#pragma omp for schedule(dynamic,1)
  for(int S=0;S<(1<<p);S++)if(pc(S)<=L&&p-pc(S)<=G)job(p,S,scratch,rr);
#pragma omp critical
  all.merge(rr);}
 }
 vector<vector<V>> rotated(1u<<t);for(unsigned S=0;S<(1u<<t);S++)rotated[rotateMask(S)].swap(layers[t][S]);layers[t].swap(rotated);
 return all;
}
void init(){
 size_t total=0,full=0;
 for(int p=0;p<=t;p++)for(int S=0;S<(1<<p);S++){
  int b=pc(S),h=p-b;auto&v=layers[p][S];if(v.empty())continue;total+=v.size();if(p==t)full+=v.size();
  fill(v.begin(),v.end(),V{int16_t(sgn*CAP),int16_t(sgn*CAP)});
 }
 printf("n=%d t=%d L=%d K=%d B=%d K1=%d board=",n,t,L,K0,B,K1);for(int a:board)printf("%d,",a);printf(" young=");for(int a:young)printf("%d,",a);printf(" affine=1 sign=%d A=%d D=%d cap=%d full=%zu total=%zu\n",sgn,A,D,CAP,full,total);fflush(stdout);
}
struct Proj{int p,S,b,idx,h,r;};
Proj project(const vector<int>&q){
 int p=q.size(),S=0,b=0,m=0,age[J],a[J],j=0;unsigned occ=0;
 for(int i=0;i<p;i++){occ|=1u<<q[i];if(q[i]<L){S|=1u<<i;m|=1u<<q[i];age[q[i]]=b++;}}
 for(unsigned u=m;u;u&=u-1)a[j++]=age[__builtin_ctz(u)];
 const auto &r=rows[b][mrank[m]];int run=0;while(run<G&&(occ>>(L+run)&1))run++;
 return {p,S,b,r.off+rankcode(b,r.k,a),p-b,run};
}
void oracle(){
 assert(n<=8&&t<=5);mt19937 rng(830221);I common=1;for(int h=1;h<=t;h++)common=lcm(common,I(h));
 for(int mode=0;mode<2;mode++){
 vector<vector<V>> orig[J];for(int p=0;p<=t;p++){
  for(int S=0;S<(1<<p);S++)for(auto &x:layers[p][S]){
   auto next=[&](){return int16_t(mode?sgn*(100+int(rng()%12000)):int(rng()%20001)-10000);};
   int h=p-pc(S);x.a=next();x.b=h==0||h==G?x.a:next();}
  orig[p]=layers[p];}
 setdiv(n);needrate=mode;Rate rr=step();unsigned full=(1u<<n)-1;size_t count=0;vector<int>q;
 function<void(unsigned)> walk=[&](unsigned O){
  count++;Proj P=project(q);vector<int>surv=q;if(P.p==t)surv.erase(surv.begin());I raw=0;
  for(int a=0;a<n;a++){unsigned vac=(full^O)&((1u<<(a+1))-1);if(!vac)continue;int y=largest(vac);auto qq=surv;qq.push_back(y);Proj T=project(qq);
   raw+=valueNum(orig[T.p][T.S][T.idx],T.h,T.r)*(common/max(1,T.h));}
  I v=valueNum(layers[P.p][P.S][P.idx],P.h,P.r),old=valueNum(orig[P.p][P.S][P.idx],P.h,P.r);
  assert(Z(v)*divi*common<=Z(raw)*max(1,P.h));
  if(mode)assert(rr.have&&Z(rr.num)*old*common<=Z(rr.den)*raw*max(1,P.h));
  if(P.p<t)for(unsigned u=full^O;u;u&=u-1){int x=__builtin_ctz(u);q.push_back(x);walk(O|(1u<<x));q.pop_back();}
 };
 walk(0);cout<<"SELFTEST PASS affine-count mode="<<mode<<" literal_queues="<<count<<" raw_rate="<<(mode?rr.num:0)<<"/"<<(mode?rr.den:1)<<endl;
 }
 // Check the balanced compression against every small integer endpoint pair.
 int origG=G;size_t cases=0;for(int h=1;h<=5;h++)for(G=h+1;G<=h+4;G++){
  for(int z=0;z<100;z++){int16_t f[J];for(int i=0;i<=h;i++)f[i]=int(rng()%15)-7;V v=compress(f,h);
   int m=*min_element(f,f+h+1),d=G-h+1,best=INT32_MIN;for(int a=m;a<=f[0];a++)for(int b=m;b<=f[h];b++){
    bool ok=true;for(int r=0;r<=h;r++)if(valueNum(V{int16_t(a),int16_t(b)},h,r)>I(h)*f[r])ok=false;
    if(ok)best=max(best,(d-1)*a+b);
   }
   assert((d-1)*v.a+v.b<=best&&best-((d-1)*v.a+v.b)<d);cases++;
  }
 }G=origG;cout<<"SELFTEST PASS compression_cases="<<cases<<endl;
}
int main(int argc,char**argv){assert(argc==13);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);K0=atoi(argv[4]);B=atoi(argv[5]);K1=atoi(argv[6]);stringstream ss(argv[7]);string part;while(getline(ss,part,',')){int x=stoi(part);assert(x>=0&&x<=t&& (board.empty()||x<=board.back()));board.push_back(x);}stringstream ys(argv[8]);while(getline(ys,part,',')){int x=stoi(part);assert(x>=0&&x<=t&&(young.empty()||x<=young.back()));young.push_back(x);}sgn=atoi(argv[9]);A=atoi(argv[10]);D=atoi(argv[11]);H=atoi(argv[12]);G=n-L;assert(n<=1000&&t>=1&&t<=12&&L>=1&&L<=18&&G>=0&&t<n&&K0>=0&&K0<=t&&B>=0&&B<=L&&K1>=0&&K1<=t&&abs(sgn)==1&&A>=0&&D>0&&!board.empty()&&!young.empty());prepare();init();
#ifdef ORACLE
 oracle();return 0;
#endif
 Rate rr;
 for(int h=0;h<=H;h++){int mn=SENT,mx=-SENT;
#pragma omp parallel for reduction(min:mn) reduction(max:mx) schedule(dynamic,1)
 for(int S=0;S<(1<<t);S++)for(int p=0;p<=t;p++)if(S<(1<<p))for(V x:layers[p][S]){mn=min(mn,min(int(x.a),int(x.b)));mx=max(mx,max(int(x.a),int(x.b)));}
 assert(mn>=-CAP&&mx<=CAP&&(sgn>0?mn>0:mx<0));
 I rn=rr.have?rr.num:0,rd=rr.have?rr.den:1,g=gcd(rn,rd);rn/=g;rd/=g;
 printf("h %d div %d min %d max %d empty %d rate %lld/%lld approx %.12f\n",h,h?divi:0,mn,mx,int(layers[0][0][0].a),(long long)rn,(long long)rd,double(rn)/rd);fflush(stdout);
 if(h==H||(rr.have&&sgn*(I(D)*rn-I(A)*rd)>=0&&h>=24))break;
 needrate=h>=25&&(h%5==0||h==H-1);setdiv(max(1,(n*max(abs(mn),abs(mx))+CAP-1)/CAP));rr=step();}
}
