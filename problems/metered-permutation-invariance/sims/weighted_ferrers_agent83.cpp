// Agent83: extremum-normalized pair gauge on A118's two-ended Ferrers quotient.
// Projection, rank code, and cyclic fiber layout adapted from rate_ferrers118.cpp.
// New normalization, weighted common-completion transfer, pre-rounding signed
// growth witness, exact-rational literal oracle. No hidden-tail independence assumption.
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
#include <boost/multiprecision/cpp_int.hpp>
#include <cmath>
#include <iostream>
#include <limits>
#include <random>
using namespace std;
using V=int16_t; using C=uint64_t;using I=int64_t;using Z=__int128_t;using boost::multiprecision::cpp_int;
constexpr int FP=30;constexpr I SCALE=I(1)<<FP;
constexpr int CAP=32760, SENT=32767, J=19;
int n,t,L,G,K0,B,K1,sgn,A,D,H,amp,gaugeSpan=0; vector<int> board,young; int divi;
int weight[J];vector<uint16_t> gaugeNorm[J];vector<cpp_int> pa,pb;
struct Bounds{I lo,hi;};vector<Bounds> power,divpower;
vector<vector<V>> prevfull;bool needrate=false;
struct Rate{
 Z num=0,den=1;bool have=false;
 void add(Z a,I b){if(!needrate)return;assert(a*sgn>0&&b*sgn>0);a*=sgn;b*=sgn;assert(b>0);
  if(!have||(sgn>0?a*den<num*b:a*den>num*b)){num=a;den=b;have=true;}}
 void merge(const Rate &r){if(!r.have)return;if(!have||(sgn>0?r.num*den<num*r.den:r.num*den>num*r.den)){num=r.num;den=r.den;have=true;}}
};
string dec(Z x){assert(x>=0);if(!x)return "0";string s;while(x){s.push_back('0'+int(x%10));x/=10;}reverse(s.begin(),s.end());return s;}
Z zgcd(Z a,Z b){while(b){Z r=a%b;a=b;b=r;}return a;}
Bounds rationalpower(int e,int d=1){
 assert(abs(e)<=gaugeSpan&&d>0);cpp_int a=(e>=0?pa[e]:pb[-e])*SCALE,b=(e>=0?pb[e]:pa[-e])*d,q=a/b;
 assert(q>=0&&q<cpp_int(INT64_MAX-1));I x=q.convert_to<I>();return {x,x+(a%b!=0)};
}
I weighted(V f,int e){assert(abs(e)<=gaugeSpan);auto b=power[e+gaugeSpan];Z z=Z(f)*(f>=0?b.lo:b.hi);assert(z>=INT64_MIN&&z<=INT64_MAX);return I(z);}
Z rawscore(I row,int e){assert(abs(e)<=gaugeSpan);auto b=power[e+gaugeSpan];return Z(row)*(row>=0?b.lo:b.hi);}
V down(I row,int e=0){assert(abs(e)<=gaugeSpan);auto b=divpower[e+gaugeSpan];Z z=Z(row)*(row>=0?b.lo:b.hi),unit=Z(1)<<(2*FP);
 Z a=z>=0?z>>(2*FP):-((-z+unit-1)>>(2*FP));assert(a>=-CAP&&a<=CAP);return V(a);}
void setdiv(int d){divi=d;divpower.resize(2*gaugeSpan+1);for(int e=-gaugeSpan;e<=gaugeSpan;e++)divpower[e+gaugeSpan]=rationalpower(e,d);}
int chooseDiv(int maxabs){I m=power[0].hi+1024;Z a=Z(n)*(maxabs+1)*m*m,b=Z(CAP-4)*SCALE*SCALE;int d=max(1,int((a+b-1)/b));assert(d<=1024);return d;}
unsigned rotateMask(unsigned S){return ((S<<1)&((1u<<t)-1))|(S>>(t-1));}
int pc(unsigned m){return __builtin_popcount(m);} int largest(unsigned m){assert(m);return 31-__builtin_clz(m);}
int threshold(int b,int k,int j){return j<k?b:min(b,board[min(j,(int)board.size()-1)]);}
int upper(int b,int j){return b-min(b,young[min(j,(int)young.size()-1)]);}
unsigned hidden(int b,int k,int j,unsigned U){int a=threshold(b,k,j),z=upper(b,j);return a<z?U&(((1u<<z)-1)^((1u<<a)-1)):0u;}
int boardDetail(int m){int b=pc(m);return max(min(K0,b),min(b,pc(m&((1u<<B)-1))+K1));}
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
struct Row{int m,k,off,P,nh,R,sumv;int gaps[J],target[J],rank[J];const Pair* mp[J];};
vector<Row> rows[J];vector<int> mrank;size_t nc[J];vector<vector<V>> layers[J];
// For every Ferrers pattern, optimize E=Σ visible-age * spatial weight.
// Known ages are fixed; the remaining admissible intervals expand with rank.
// Since spatial weights are nonincreasing, greedy min/max eligible age
// assignments attain the two extrema (exchange with the later assignment).
void normalize(){
 for(int y=0;y<L;y++)weight[y]=int(amp*pow(0.72,max(0,y-K0))+0.5);
 for(int b=0;b<=t;b++){
  gaugeNorm[b].resize(nc[b]);int maxspan=0;
#pragma omp parallel for reduction(max:maxspan) schedule(dynamic,1)
  for(size_t ri=0;ri<rows[b].size();ri++){
   auto &r=rows[b][ri];int site[J],j=0;for(unsigned U=r.m;U;U&=U-1){site[j++]=__builtin_ctz(U);r.sumv+=weight[site[j-1]];}assert(j==b);
   const auto &pat=patterns(b,r.k);
   for(int a=0;a<r.P;a++){
    unsigned avail=(1u<<b)-1;int q[J],lo=0,hi=0;
    for(int j=0;j<b;j++){q[j]=(pat[a]>>(4*j))&15;int T=threshold(b,r.k,j),Z=upper(b,j);
     if(q[j]<T||q[j]>=Z)avail^=1u<<q[j];hi+=q[j]*weight[site[j]];
    }
    unsigned U=avail;
    for(int j=0;j<b;j++){
     int x=q[j],T=threshold(b,r.k,j),Z=upper(b,j);
     if(T<=x&&x<Z){unsigned E=hidden(b,r.k,j,U);assert(E);x=__builtin_ctz(E);U^=1u<<x;}
     lo+=x*weight[site[j]];
    }
    assert(!U&&lo<=hi&&hi<65536);gaugeNorm[b][r.off+a]=sgn>0?lo:hi;maxspan=max(maxspan,hi-lo);
   }
  }
  gaugeSpan=max(gaugeSpan,maxspan);
 }
 pa.resize(2*gaugeSpan+1);pb.resize(2*gaugeSpan+1);pa[0]=pb[0]=1;
 for(int e=1;e<=2*gaugeSpan;e++){pa[e]=pa[e-1]*1023;pb[e]=pb[e-1]*1024;}
 power.resize(2*gaugeSpan+1);for(int e=-gaugeSpan;e<=gaugeSpan;e++)power[e+gaugeSpan]=rationalpower(e);
 cout<<"# gauge amp "<<amp<<" gaugeSpan "<<gaugeSpan<<" weights";for(int y=0;y<L;y++)cout<<" "<<weight[y];cout<<endl;
}
void prepare(){mrank.resize(1u<<L);for(int m=0;m<(1<<L);m++){int b=pc(m);if(b>t)continue;Row r{};r.m=m;r.k=boardDetail(m);r.off=nc[b];r.P=patterns(b,r.k).size();nc[b]+=r.P;assert(nc[b]<INT32_MAX);mrank[m]=rows[b].size();int last=-1;for(int y=0;y<L;y++)if(!(m>>y&1)){int j=r.nh++;if(j)r.gaps[j-1]=y-last;else r.R=y;last=y;r.target[j]=m|(1<<y);r.rank[j]=y-j;}if(r.nh)r.gaps[r.nh-1]=L-last;else r.R=L;rows[b].push_back(r);}
 for(int b=0;b<t&&b<L;b++)for(auto&r:rows[b])for(int j=0;j<r.nh;j++){r.target[j]=mrank[r.target[j]];r.mp[j]=getmap(b,r.k,rows[b+1][r.target[j]].k,r.rank[j]);}
 normalize();
 for(int p=0;p<=t;p++){layers[p].resize(1u<<p);for(int S=0;S<(1<<p);S++)if(p-pc(S)<=G)layers[p][S].resize(nc[pc(S)]);}}
inline I runmin(int h,I slope){return h==G?I(h)*slope:I(h)*min<I>(0,slope);}
struct Scratch {vector<V> f,l;};
void job(int p,int S,Scratch &scratch,Rate &rr){
 int b=pc(S),h=p-b;auto&cur=layers[p][S];auto&far=layers[p+1][S];const V* low=b<L?layers[p+1][S|(1u<<p)].data():nullptr;bool full=p==t-1;
 V* of=nullptr,*ol=nullptr;const V *pf=nullptr,*pl=nullptr;
 if(full){if(h<G){scratch.f.resize(far.size());of=scratch.f.data();if(needrate)pf=prevfull[rotateMask(S)].data();}
  if(b<L){auto&old=layers[t][S|(1u<<p)];scratch.l.resize(old.size());fill(scratch.l.begin(),scratch.l.end(),SENT);ol=scratch.l.data();
   if(needrate)pl=prevfull[rotateMask(S|(1u<<p))].data();}}
 for(const auto&r:rows[b]){
  int k=r.nh;const V*in[J];V*out[J];const uint16_t*en[J];const V*old[J];int add[J],sum=r.sumv;
  for(int j=0;j<k;j++){
   int off=rows[b+1][r.target[j]].off,y=r.rank[j]+j;in[j]=low+off;en[j]=gaugeNorm[b+1].data()+off;
   add[j]=b*weight[y];if(full){out[j]=ol+off;if(needrate)old[j]=pl+off;}
  }
  for(int a=0;a<r.P;a++){
   int idx=r.off+a,E=gaugeNorm[b][idx];I f=h<G?I(far[idx])*SCALE:0,z=I(G)*f,w[J+1];w[0]=0;
   for(int j=0;j<k;j++){
    int q=r.mp[j][a].newest,e=add[j]+E-en[j][q];I v=weighted(in[j][q],e);w[j+1]=v;z+=r.gaps[j]*v;
   }
   I slope=w[k]-f,base=z+runmin(h,slope);
   if(needrate)rr.add(rawscore(base,0),cur[idx]);cur[idx]=down(base);
   if(full){
    if(of){I row=z+runmin(h+1,slope);if(needrate)rr.add(rawscore(row,0),pf[idx]);of[idx]=down(row);}
    for(int j=0;j<k;j++){
     int q=r.mp[j][a].oldest,e=int(en[j][q])-E-sum;I d=w[j]-w[j+1],row=(j+1<k?base:z+runmin(h,slope+d))+r.gaps[j]*d;
     if(needrate)rr.add(rawscore(row,e),old[j][q]);V &v=out[j][q];V a=down(row,e);if(a<v)v=a;
    }
   }
  }
 }
 if(full){if(of)copy(scratch.f.begin(),scratch.f.end(),far.begin());if(b<L)copy(scratch.l.begin(),scratch.l.end(),layers[t][S|(1u<<p)].begin());}
}
Rate step(){
 Rate all;
 if(needrate)prevfull=layers[t];
 for(int p=0;p<t;p++){
#pragma omp parallel
 {Scratch scratch;Rate rr;
#pragma omp for schedule(dynamic,1)
  for(int S=0;S<(1<<p);S++)if(pc(S)<=L&&p-pc(S)<=G)job(p,S,scratch,rr);
#pragma omp critical
  all.merge(rr);
 }
 }
 vector<vector<V>> rotated(1u<<t);for(unsigned S=0;S<(1u<<t);S++)rotated[rotateMask(S)].swap(layers[t][S]);layers[t].swap(rotated);
 return all;
}
int floorDiv(int64_t x,int64_t d){return x/d-(x<0&&x%d);}
void init(){int scale=1;size_t total=0,full=0;for(int p=0;p<=t;p++)for(int S=0;S<(1<<p);S++){int b=pc(S);auto&v=layers[p][S];if(v.empty())continue;total+=v.size();if(p==t)full+=v.size();for(auto&r:rows[b]){int R=r.R;if(R==L&&sgn>0)R+=p-b; // hidden tail min sign; R=L requires all L occupied
 int f=CAP*sgn;assert(abs(f)<=CAP);fill(v.begin()+r.off,v.begin()+r.off+r.P,V(f));}}
 printf("n=%d t=%d L=%d K=%d B=%d K1=%d board=",n,t,L,K0,B,K1);for(int a:board)printf("%d,",a);printf(" young=");for(int a:young)printf("%d,",a);printf(" count=1 sign=%d A=%d D=%d cap=%d full=%zu total=%zu\n",sgn,A,D,CAP,full,total);fflush(stdout);}
struct Proj{int p,S,b,idx;};
Proj project(const vector<int>&q){
 int p=q.size(),S=0,b=0,m=0,age[J],a[J],j=0;
 for(int i=0;i<p;i++)if(q[i]<L){S|=1u<<i;m|=1u<<q[i];age[q[i]]=b++;}
 for(unsigned u=m;u;u&=u-1)a[j++]=age[__builtin_ctz(u)];
 const auto &r=rows[b][mrank[m]];
 return {p,S,b,r.off+rankcode(b,r.k,a)};
}
int physicalE(const vector<int>&q){int b=0,E=0;for(int y:q)if(y<L)E+=b++*weight[y];return E;}
void oracle(){
 assert(n<=8&&t<=5);mt19937 rng(83022);vector<vector<V>> orig[J],brute[J];vector<vector<int>> ext[J];
 for(int p=0;p<=t;p++){
  for(auto &v:layers[p])for(auto &x:v)x=int(rng()%20001)-10000;
  orig[p]=layers[p];brute[p]=layers[p];ext[p].resize(1u<<p);
  for(unsigned S=0;S<(1u<<p);S++){
   fill(brute[p][S].begin(),brute[p][S].end(),SENT);ext[p][S].assign(layers[p][S].size(),sgn>0?INT32_MAX:INT32_MIN);
  }
 }
 setdiv(chooseDiv(10000));step();unsigned full=(1u<<n)-1;size_t count=0;vector<int> q;
 function<void(unsigned)> walk=[&](unsigned O){
  count++;Proj P=project(q);int E=physicalE(q),E0=gaugeNorm[P.b][P.idx];assert(sgn*(E-E0)>=0);
  int &v=ext[P.p][P.S][P.idx];v=sgn>0?min(v,E):max(v,E);
  vector<int> surv=q;if(P.p==t)surv.erase(surv.begin());Proj S=project(surv);int ES=gaugeNorm[S.b][S.idx],out=physicalE(surv)-E+E0-ES;
  I row=0;cpp_int exact=0;
  for(int a=0;a<n;a++){
   unsigned vac=(full^O)&((1u<<(a+1))-1);if(!vac)continue;int y=largest(vac);auto qq=surv;qq.push_back(y);Proj T=project(qq);
   int e=physicalE(qq)-physicalE(surv)+ES-gaugeNorm[T.b][T.idx],total=e+out;assert(abs(total)<=gaugeSpan);
   V f=orig[T.p][T.S][T.idx];row+=weighted(f,e);exact+=cpp_int(f)*pa[gaugeSpan+total]*pb[gaugeSpan-total];
  }
  V z=down(row,out);auto &ans=brute[P.p][P.S][P.idx];ans=min(ans,z);
  assert(cpp_int(z)*divi*pa[gaugeSpan]*pb[gaugeSpan]<=exact);
  if(P.p<t)for(unsigned u=full^O;u;u&=u-1){int x=__builtin_ctz(u);q.push_back(x);walk(O|(1u<<x));q.pop_back();}
 };
 walk(0);
 for(int p=0;p<=t;p++){assert(layers[p]==brute[p]);for(unsigned S=0;S<(1u<<p);S++)for(size_t i=0;i<ext[p][S].size();i++)assert(ext[p][S][i]==gaugeNorm[pc(S)][i]);}
 cout<<"SELFTEST PASS literal_queues="<<count<<" exact_greedy_extrema=1 signed_rational=1"<<endl;
}
int main(int argc,char**argv){
 assert(argc==14);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);K0=atoi(argv[4]);B=atoi(argv[5]);K1=atoi(argv[6]);
 stringstream ss(argv[7]);string part;while(getline(ss,part,',')){int x=stoi(part);assert(x>=0&&x<=t&&(board.empty()||x<=board.back()));board.push_back(x);}
 stringstream ys(argv[8]);while(getline(ys,part,',')){int x=stoi(part);assert(x>=0&&x<=t&&(young.empty()||x<=young.back()));young.push_back(x);}
 sgn=atoi(argv[9]);A=atoi(argv[10]);D=atoi(argv[11]);H=atoi(argv[12]);amp=atoi(argv[13]);G=n-L;
 assert(t>=1&&t<=12&&L>=1&&L<=18&&G>=0&&t<n&&K0>=0&&K0<=t&&B>=0&&B<=L&&K1>=0&&K1<=t&&abs(sgn)==1&&A>=0&&D>0&&!board.empty()&&!young.empty()&&amp>=0&&amp<=150);
 prepare();init();
#ifdef ORACLE
 oracle();return 0;
#endif
 Rate rr;
 for(int h=0;h<=H;h++){
  int mn=SENT,mx=-SENT;
#pragma omp parallel for reduction(min:mn) reduction(max:mx) schedule(dynamic,1)
  for(int S=0;S<(1<<t);S++)for(int p=0;p<=t;p++)if(S<(1<<p))for(V x:layers[p][S]){mn=min(mn,int(x));mx=max(mx,int(x));}
  assert(mn>=-CAP&&mx<=CAP&&(sgn>0?mn>0:mx<0));
  Z rn=0,rd=1;if(rr.have){rn=rr.num;rd=rr.den*Z(SCALE)*SCALE;Z g=zgcd(rn,rd);rn/=g;rd/=g;}
  cout<<"h "<<h<<" div "<<(h?divi:0)<<" min "<<mn<<" max "<<mx<<" empty "<<layers[0][0][0]<<" rate "<<dec(rn)<<"/"<<dec(rd);
  if(rr.have)cout<<" approx "<<(long double)rn/(long double)rd;cout<<endl;
  if(h==H||(rr.have&&sgn*(Z(D)*rn-Z(A)*rd)>=0&&h>=24))break;
  needrate=h>=20;setdiv(chooseDiv(max(abs(mn),abs(mx))));rr=step();
 }
}
