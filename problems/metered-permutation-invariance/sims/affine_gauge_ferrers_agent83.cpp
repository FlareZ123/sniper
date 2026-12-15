// Agent83: rational affine normalized gauge on A118's insertion-closed Ferrers board.
// Exact minimum over the two common hidden-age extrema, with directed arithmetic.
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
int n,t,L,G,K0,B,K1,sgn,A,D,H,amp; vector<int> board,young; int divi;
constexpr int HBASE=1024;
int weight[J],maxH=HBASE;I rscale=SCALE;
struct Gauge{uint16_t lo,hi;uint16_t normal()const{return sgn>0?hi:lo;}};
vector<Gauge> gauge[J];
struct Bounds{I lo,hi;}; vector<Bounds> recip;
vector<vector<V>> prevfull;bool needrate=false;
struct Rate{
 Z num=0,den=1;bool have=false;
 void add(Z a,I b){if(!needrate)return;assert(a*sgn>0&&b*sgn>0);a*=sgn;b*=sgn;assert(b>0);
  if(!have||(sgn>0?a*den<num*b:a*den>num*b)){num=a;den=b;have=true;}}
 void merge(const Rate &r){if(!r.have)return;if(!have||(sgn>0?r.num*den<num*r.den:r.num*den>num*r.den)){num=r.num;den=r.den;have=true;}}
};
string dec(Z x){assert(x>=0);if(!x)return "0";string s;while(x){s.push_back('0'+int(x%10));x/=10;}reverse(s.begin(),s.end());return s;}
Z zgcd(Z a,Z b){while(b){Z r=a%b;a=b;b=r;}return a;}
Z floorZ(Z x,Z d){assert(d>0);return x/d-(x<0&&x%d!=0);}
I normscore(V f,int N){assert(N>=HBASE&&N<=maxH);auto b=recip[N];return I(f)*(f>=0?b.lo:b.hi);}
I rawlo(I row,int N,int oldH){
 assert(N>=HBASE&&N<=maxH&&oldH>=HBASE&&oldH<=maxH);
 auto b=recip[oldH];Z z=floorZ(Z(row)*N*(row>=0?b.lo:b.hi),SCALE);
 assert(z>=INT64_MIN&&z<=INT64_MAX);return I(z);
}
V down(I raw){I d=SCALE*divi;I v=raw/d-(raw<0&&raw%d);assert(v>=-CAP&&v<=CAP);return V(v);}
void setdiv(int d){assert(d>=1);divi=d;}
int chooseDiv(int maxabs){
 // Each reciprocal incurs relative error <= maxH/SCALE. For each
 // homogeneous sign normalization the exact W_new/W_old <= rscale/SCALE.
 Z a=Z(n)*maxabs*rscale*(SCALE+maxH)*(SCALE+maxH)+Z(SCALE)*SCALE*SCALE;
 Z b=Z(CAP-2)*SCALE*SCALE*SCALE;int d=max(1,int((a+b-1)/b));assert(d<=1024);return d;
}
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
// H(q)=HBASE+sum v_y (b-1-age_y), positive affine reverse age.
void normalize(){
 for(int y=0;y<L;y++)weight[y]=int(amp*pow(0.72,max(0,y-K0))+0.5);
 for(int b=0;b<=t;b++){
  gauge[b].resize(nc[b]);int mh=HBASE;I rs=SCALE;
#pragma omp parallel for reduction(max:mh,rs) schedule(dynamic,1)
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
    assert(!U&&lo<=hi);
    int hmin=HBASE+(b-1)*r.sumv-hi,hmax=HBASE+(b-1)*r.sumv-lo;
    assert(HBASE<=hmin&&hmin<=hmax&&hmax<65536);
    gauge[b][r.off+a]={uint16_t(hmin),uint16_t(hmax)};
    mh=max(mh,hmax);rs=max(rs,(I(hmax)*SCALE+hmin-1)/hmin);
   }
  }
  maxH=max(maxH,mh);rscale=max(rscale,rs);
 }
 recip.resize(maxH+1);for(int h=HBASE;h<=maxH;h++)recip[h]={SCALE/h,SCALE/h+(SCALE%h!=0)};
 cout<<"# affine gauge amp "<<amp<<" maxH "<<maxH<<" ratio "<<rscale<<"/"<<SCALE<<" weights";for(int y=0;y<L;y++)cout<<" "<<weight[y];cout<<endl;
}
void prepare(){mrank.resize(1u<<L);for(int m=0;m<(1<<L);m++){int b=pc(m);if(b>t)continue;Row r{};r.m=m;r.k=boardDetail(m);r.off=nc[b];r.P=patterns(b,r.k).size();nc[b]+=r.P;assert(nc[b]<INT32_MAX);mrank[m]=rows[b].size();int last=-1;for(int y=0;y<L;y++)if(!(m>>y&1)){int j=r.nh++;if(j)r.gaps[j-1]=y-last;else r.R=y;last=y;r.target[j]=m|(1<<y);r.rank[j]=y-j;}if(r.nh)r.gaps[r.nh-1]=L-last;else r.R=L;rows[b].push_back(r);}
 for(int b=0;b<t&&b<L;b++)for(auto&r:rows[b])for(int j=0;j<r.nh;j++){r.target[j]=mrank[r.target[j]];r.mp[j]=getmap(b,r.k,rows[b+1][r.target[j]].k,r.rank[j]);}
 normalize();
 for(int p=0;p<=t;p++){layers[p].resize(1u<<p);for(int S=0;S<(1<<p);S++)if(p-pc(S)<=G)layers[p][S].resize(nc[pc(S)]);}}
inline I runmin(int h,I slope){return h==G?I(h)*slope:I(h)*min<I>(0,slope);}
struct Scratch {vector<V> f,l;};
// With fixed survivor H, both incoming visible and hidden numerators
// are linear in H; for fixed tail leading run the entire ratio is
// fractional linear in H, so it suffices to minimize over both endpoints.
I endpoint(int H,int sumv,I vis,I last,I far,int h,int Nold,int extra){
 I a=I(H+sumv)*vis,b=I(H)*far,slope=I(H+sumv)*last-b;
 I row=a+I(G)*b+runmin(h,slope);
 return rawlo(row,Nold,H+extra);
}
I rowmin(Gauge g,int sumv,I vis,I last,I far,int h,int Nold,int extra){
 I a=endpoint(g.lo,sumv,vis,last,far,h,Nold,extra);
 return g.lo==g.hi?a:min(a,endpoint(g.hi,sumv,vis,last,far,h,Nold,extra));
}
void job(int p,int S,Scratch &scratch,Rate &rr){
 int b=pc(S),h=p-b;auto&cur=layers[p][S];auto&far=layers[p+1][S];const V* low=b<L?layers[p+1][S|(1u<<p)].data():nullptr;bool full=p==t-1;
 V* of=nullptr,*ol=nullptr;const V *pf=nullptr,*pl=nullptr;
 if(full){if(h<G){scratch.f.resize(far.size());of=scratch.f.data();if(needrate)pf=prevfull[rotateMask(S)].data();}
  if(b<L){auto&old=layers[t][S|(1u<<p)];scratch.l.resize(old.size());fill(scratch.l.begin(),scratch.l.end(),SENT);ol=scratch.l.data();
   if(needrate)pl=prevfull[rotateMask(S|(1u<<p))].data();}}
 for(const auto&r:rows[b]){
  int k=r.nh;const V*in[J];V*out[J];const Gauge*en[J];const V*old[J];int add[J],sum=r.sumv;
  for(int j=0;j<k;j++){
   int off=rows[b+1][r.target[j]].off,y=r.rank[j]+j;in[j]=low+off;en[j]=gauge[b+1].data()+off;
   add[j]=b*weight[y];if(full){out[j]=ol+off;if(needrate)old[j]=pl+off;}
  }
  for(int a=0;a<r.P;a++){
   int idx=r.off+a;Gauge g=gauge[b][idx];I f=h<G?normscore(far[idx],g.normal()):0,z=0,w[J+1];w[0]=0;
   for(int j=0;j<k;j++){
    int q=r.mp[j][a].newest;I v=normscore(in[j][q],en[j][q].normal());w[j+1]=v;z+=r.gaps[j]*v;
   }
   I base=rowmin(g,sum,z,w[k],f,h,g.normal(),0);
   if(needrate)rr.add(base,cur[idx]);cur[idx]=down(base);
   if(full){
    if(of){I row=rowmin(g,sum,z,w[k],f,h+1,g.normal(),0);if(needrate)rr.add(row,pf[idx]);of[idx]=down(row);}
    for(int j=0;j<k;j++){
     int q=r.mp[j][a].oldest;I d=w[j]-w[j+1],vis=z+r.gaps[j]*d,last=j+1<k?w[k]:w[j];
     I row=rowmin(g,sum,vis,last,f,h,en[j][q].normal(),add[j]);
     if(needrate)rr.add(row,old[j][q]);V &v=out[j][q];V a=down(row);if(a<v)v=a;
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
int physicalH(const vector<int>&q){int b=0,total=0,e=0;for(int y:q)if(y<L){total+=weight[y];e+=b++*weight[y];}return HBASE+(b-1)*total-e;}
void oracle(){
 assert(n<=8&&t<=5);mt19937 rng(83022);using boost::multiprecision::cpp_rational;
 for(int mode=0;mode<2;mode++){
 vector<vector<V>> orig[J];vector<vector<cpp_rational>> brute[J];vector<vector<unsigned char>> seen[J];vector<vector<int>> mins[J],maxs[J];
 for(int p=0;p<=t;p++){
  for(auto &v:layers[p])for(auto &x:v)x=mode?sgn*(1+int(rng()%10000)):int(rng()%20001)-10000;
  orig[p]=layers[p];brute[p].resize(1u<<p);seen[p].resize(1u<<p);mins[p].resize(1u<<p);maxs[p].resize(1u<<p);
  for(unsigned S=0;S<(1u<<p);S++){size_t z=layers[p][S].size();brute[p][S].resize(z);seen[p][S].resize(z);mins[p][S].assign(z,INT32_MAX);maxs[p][S].assign(z,0);}
 }
 setdiv(chooseDiv(10000));needrate=mode;Rate rr=step();unsigned full=(1u<<n)-1;size_t count=0;vector<int> q;
 cpp_rational witness=0;if(mode){assert(rr.have);witness=cpp_rational(cpp_int(dec(rr.num)),cpp_int(dec(rr.den*SCALE)));}
 function<void(unsigned)> walk=[&](unsigned O){
  count++;Proj P=project(q);int HP=physicalH(q);Gauge GP=gauge[P.b][P.idx];assert(GP.lo<=HP&&HP<=GP.hi);
  int &v=mins[P.p][P.S][P.idx],&u=maxs[P.p][P.S][P.idx];v=min(v,HP);u=max(u,HP);
  vector<int> surv=q;if(P.p==t)surv.erase(surv.begin());cpp_rational exact=0;
  for(int a=0;a<n;a++){
   unsigned vac=(full^O)&((1u<<(a+1))-1);if(!vac)continue;int y=largest(vac);auto qq=surv;qq.push_back(y);Proj T=project(qq);
   int HT=physicalH(qq),NT=gauge[T.b][T.idx].normal();
   exact+=cpp_rational(int(orig[T.p][T.S][T.idx]))*HT*GP.normal()/(NT*HP);
  }
  auto &z=brute[P.p][P.S][P.idx];auto &flag=seen[P.p][P.S][P.idx];if(!flag||exact<z){z=exact;flag=1;}
  if(mode)assert(witness*int(orig[P.p][P.S][P.idx])<=exact);
  if(P.p<t)for(unsigned u=full^O;u;u&=u-1){int x=__builtin_ctz(u);q.push_back(x);walk(O|(1u<<x));q.pop_back();}
 };
 walk(0);
 int maxgap=0;
 for(int p=0;p<=t;p++)for(unsigned S=0;S<(1u<<p);S++)for(size_t i=0;i<layers[p][S].size();i++){
  assert(seen[p][S][i]&&mins[p][S][i]==gauge[pc(S)][i].lo&&maxs[p][S][i]==gauge[pc(S)][i].hi);
  cpp_rational d=brute[p][S][i]/divi;cpp_int a=numerator(d),b=denominator(d),floor=a/b-(a<0&&a%b!=0);
  assert(layers[p][S][i]<=floor);int gap=floor.convert_to<int>()-int(layers[p][S][i]);maxgap=max(maxgap,gap);assert(gap<=1);
 }
 cout<<"SELFTEST PASS affine rational mode="<<mode<<" literal_queues="<<count<<" max_floor_gap="<<maxgap<<" signed_rate="<<mode<<endl;
 }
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
  Z rn=0,rd=1;if(rr.have){rn=rr.num;rd=rr.den*Z(SCALE);Z g=zgcd(rn,rd);rn/=g;rd/=g;}
  cout<<"h "<<h<<" div "<<(h?divi:0)<<" min "<<mn<<" max "<<mx<<" empty "<<layers[0][0][0]<<" rate "<<dec(rn)<<"/"<<dec(rd);
  if(rr.have)cout<<" approx "<<(long double)rn/(long double)rd;cout<<endl;
  if(h==H||(rr.have&&sgn*(Z(D)*rn-Z(A)*rd)>=0&&h>=24))break;
  needrate=h>=20;setdiv(chooseDiv(max(abs(mn),abs(mx))));rr=step();
 }
}
