#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <map>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
#ifdef _OPENMP
#include <omp.h>
#endif
using namespace std; using boost::multiprecision::cpp_int;
using i64=int64_t; using i128=__int128_t; using u64=uint64_t;
constexpr i64 W=1LL<<32;
constexpr int Q=4096, HI=3926, MAXT=47;
i64 floor_div(i128 a,i128 b){assert(b>0);i128 q=a/b,r=a%b;if(r<0)--q;assert(q>=numeric_limits<i64>::min()&&q<=numeric_limits<i64>::max());return (i64)q;}
i64 ceil_div(i128 a,i128 b){return -floor_div(-a,b);}
i64 checked(i128 x){assert(x>=numeric_limits<i64>::min()&&x<=numeric_limits<i64>::max());return (i64)x;}
struct I{ i64 l=0,h=0; I()=default; I(i64 a,i64 b):l(a),h(b){assert(a<=b);} };
I n(i64 x){return {checked((i128)x*W),checked((i128)x*W)};}
I operator+(I a,I b){return {checked((i128)a.l+b.l),checked((i128)a.h+b.h)};}
I operator-(I a,I b){return {checked((i128)a.l-b.h),checked((i128)a.h-b.l)};}
I operator*(I a,I b){
 // The common case is nonnegative operands.
 if(a.l>=0&&b.l>=0)return {floor_div((i128)a.l*b.l,W),ceil_div((i128)a.h*b.h,W)};
 if(a.h<=0&&b.l>=0)return {floor_div((i128)a.l*b.h,W),ceil_div((i128)a.h*b.l,W)};
 if(a.l>=0&&b.h<=0)return b*a;
 array<i128,4> v={(i128)a.l*b.l,(i128)a.l*b.h,(i128)a.h*b.l,(i128)a.h*b.h};auto [l,h]=minmax_element(v.begin(),v.end());return {floor_div(*l,W),ceil_div(*h,W)};
}
I operator/(I a,I b){assert(b.l>0);if(a.l>=0)return {floor_div((i128)a.l*W,b.h),ceil_div((i128)a.h*W,b.l)};if(a.h<=0)return {floor_div((i128)a.l*W,b.l),ceil_div((i128)a.h*W,b.h)};return {floor_div((i128)a.l*W,b.l),ceil_div((i128)a.h*W,b.l)};}
I sq(I a){i128 x=(i128)a.l*a.l,y=(i128)a.h*a.h;return {a.l<=0&&a.h>=0?0:floor_div(min(x,y),W),ceil_div(max(x,y),W)};}
I hull(I a,I b){return {min(a.l,b.l),max(a.h,b.h)};}
I rational(cpp_int p, cpp_int q){assert(q>0);bool neg=p<0;if(neg)p=-p;cpp_int x=p*W;cpp_int v=x/q;assert(v<numeric_limits<i64>::max()-1);i64 a=v.convert_to<i64>(),b=a+(x%q!=0);return neg?I(-b,-a):I(a,b);}
I nonneg(I x){return {max<i64>(0,x.l),max<i64>(0,x.h)};}
I unit(I x){assert(x.l<=W&&x.h>=0);return {max<i64>(0,x.l),min<i64>(W,x.h)};}
I half(I x){return {floor_div(x.l,2),ceil_div(x.h,2)};}
struct Local {I mu,A,ratio,dm,dv;}; // U mean/A, V/U, mu_V-mu_U, var_V-var_U
struct Endpoint {I z,g,inv2;array<I,MAXT+5> pow;array<I,MAXT+5> mu,A;array<array<Local,26>,MAXT+1> loc;};
map<int,Endpoint> eps;
Endpoint& ep(int p){auto it=eps.find(p);if(it!=eps.end())return it->second;auto&e=eps[p];array<cpp_int,MAXT+5> P,B;P[0]=B[0]=1;for(int j=1;j<=MAXT+4;j++){P[j]=P[j-1]*p;B[j]=B[j-1]*Q;}e.z=rational(p,Q);e.g=rational(p,Q-p);e.inv2=rational(cpp_int(Q)*Q,cpp_int(Q-p)*(Q-p));for(int j=0;j<=MAXT+4;j++)e.pow[j]=rational(P[j],B[j]);
 for(int c=0;c<=MAXT;c++){
  cpp_int u0=0,u1=0,u2=0;
  for(int j=0;j<=c;j++){cpp_int w=P[j]*B[c-j];u0+=w;u1+=j*w;u2+=j*j*w;}
  cpp_int vu=u2*u0-u1*u1;e.mu[c]=rational(u1,u0);e.A[c]=rational(vu+u1*u0,u0*u0);
  if(c==0)continue;
  for(int a=1;a<=(c+2)/2;a++){
   int b=c+2-a;cpp_int v0=0,v1=0,v2=0;
   for(int j=0;j<=c;j++){int coeff=(j>=a-1)+(j>=b-1&&j<c);cpp_int w=coeff*P[j]*B[c-j];v0+=w;v1+=j*w;v2+=j*j*w;}
   auto &t=e.loc[c][a];t.mu=e.mu[c];t.A=e.A[c];
   if(v0==0){assert(p==0);t.ratio=n(0);t.dm=n(a-1);t.dv=n(0);}
   else {assert(v0>0&&v0<=u0);cpp_int vv=v2*v0-v1*v1;t.ratio=rational(v0,u0);t.dm=rational(v1*u0-u1*v0,v0*u0);t.dv=rational(vv*u0*u0-vu*v0*v0,v0*v0*u0*u0);}
  }
 }
 return e;
}
struct Profile {uint8_t ell=0;array<uint8_t,3> c{},a{};};
struct Rec {I mu,A,dm,da,q;}; // P mean, P mean+variance, C-P mean and mean+variance, C/P
Rec merge(Rec a,Rec b){return {hull(a.mu,b.mu),hull(a.A,b.A),hull(a.dm,b.dm),hull(a.da,b.da),hull(a.q,b.q)};}
struct Corr {I gamma,cost;};
I odds(I r){assert(r.l>=0&&r.h<W);return {floor_div((i128)r.l*W,W-r.l),ceil_div((i128)r.h*W,W-r.h)};}
I odds2(I r){assert(r.l>=0&&r.h<W);return odds(r)/(n(1)-r);}
Corr correction(I r,I dm,I dv){I w=odds(r);I gam=w*dm;I co=gam+w*dv+odds2(r)*sq(dm);return {gam,co};}
Rec record(int k,const Profile &p,const Endpoint&e){
 if(k==0){int ell=p.ell;assert(ell>=1);if(ell==1)return {n(0),n(0),n(0),n(0),n(0)};int c=ell-1;return {e.mu[c],e.A[c],e.mu[c-1]-e.mu[c],e.A[c-1]-e.A[c],unit((n(1)-e.pow[ell-1])/(n(1)-e.pow[ell]))};}
 int s=p.ell+k-1;assert(s>=1);I mu,A,r=e.pow[s],dm=n(s),dv;
 for(int i=0;i<k;i++){auto&v=e.loc[p.c[i]][p.a[i]];mu=mu+v.mu;A=A+v.A;r=unit(r*v.ratio);dm=dm+v.dm;dv=dv+v.dv;}
 // Exact mathematical bound D/U <= z^s, even under rounding.
 r.h=min(r.h,e.pow[s].h);assert(r.l<=r.h&&r.h<W);
 I rp=unit(e.z*r);rp.h=min(rp.h,e.pow[s+1].h);assert(rp.l<=rp.h&&rp.h<W);
 Corr C=correction(r,dm,dv),P=correction(rp,dm+n(1),dv);
 I q=unit((n(1)-r)/(n(1)-rp));
 return {nonneg(mu+e.g-P.gamma),nonneg(A+e.inv2-n(1)-P.cost),P.gamma-C.gamma,P.cost-C.cost,q};
}
struct Group {int k=0,T=0;vector<Profile> p;vector<Rec> A,B;vector<I> dif;};
array<array<Group,MAXT+1>,4> groups;
vector<pair<int,int>> pairs;
array<int,4> maxt={41,42,43,44};
void gen(int k,int i,int begin,int S,Profile &p){
 if(i==k){for(int T=S+1;T<=maxt[k];T++){p.ell=T-S;groups[k][T].p.push_back(p);}return;}
 for(int j=begin;j<(int)pairs.size();j++){int c=pairs[j].first,a=pairs[j].second;if(S+c*(k-i)>=maxt[k])break;assert(i<k&&k<=3);p.c.at(i)=c;p.a.at(i)=a;gen(k,i+1,j,S+c,p);}
}
struct Keyed{Profile p;array<i64,5> key;};
void kd(vector<Keyed>&a,int l,int r){if(r-l<=1)return;array<i64,5> lo,hi;lo=hi=a[l].key;for(int i=l+1;i<r;i++)for(int j=0;j<5;j++){lo[j]=min(lo[j],a[i].key[j]);hi[j]=max(hi[j],a[i].key[j]);}int m=l+(r-l)/2,d=0;for(int j=1;j<5;j++)if(hi[j]-lo[j]>hi[d]-lo[d])d=j;nth_element(a.begin()+l,a.begin()+m,a.begin()+r,[d](auto&x,auto&y){return x.key[d]<y.key[d];});kd(a,l,m);kd(a,m,r);}
i64 mid(I x){return checked(((i128)x.l+x.h)/2);}
void prepare(int kmax){auto &e=ep(3154);for(int c=1;c<=MAXT;c++)for(int a=1;a<=(c+2)/2;a++)pairs.emplace_back(c,a);
 for(int k=0;k<=kmax;k++){Profile p;gen(k,0,0,0,p);for(int T=k+1;T<=maxt[k];T++){auto&g=groups[k][T];g.k=k;g.T=T;assert(!g.p.empty());vector<Keyed> a; a.reserve(g.p.size());for(auto &p:g.p){auto r=record(k,p,e);a.push_back({p,{mid(r.A),mid(r.da),mid(r.dm)*3,mid(r.q)*10,mid(r.mu)}});}kd(a,0,a.size());for(size_t i=0;i<a.size();i++)g.p[i]=a[i].p;size_t m=2*g.p.size()-1;g.A.resize(m);g.B.resize(m);g.dif.resize(m);}}
}
void build_rec(Group&g,vector<Rec>&v,const Endpoint&e,int ix,int l,int len){if(len==1){v[ix]=record(g.k,g.p[l],e);return;}int h=len/2;build_rec(g,v,e,ix+1,l,h);build_rec(g,v,e,ix+2*h,l+h,len-h);v[ix]=merge(v[ix+1],v[ix+2*h]);}
void build_dif(Group&g,int ix,int len){if(len==1){g.dif[ix]=nonneg(g.B[ix].mu-g.A[ix].mu);return;}int h=len/2;build_dif(g,ix+1,h);build_dif(g,ix+2*h,len-h);g.dif[ix]=hull(g.dif[ix+1],g.dif[ix+2*h]);}
void make_endpoint(int kmax,int p,bool first){const Endpoint&e=ep(p);vector<Group*> all;for(int k=0;k<=kmax;k++)for(int T=k+1;T<=maxt[k];T++)all.push_back(&groups[k][T]);
 #pragma omp parallel for schedule(dynamic)
 for(int i=0;i<(int)all.size();i++){auto&g=*all[i];build_rec(g,first?g.A:g.B,e,0,0,g.p.size());if(!first)build_dif(g,0,g.p.size());}
}
void rotate(int kmax){for(int k=0;k<=kmax;k++)for(int T=k+1;T<=maxt[k];T++)groups[k][T].A.swap(groups[k][T].B);}
struct EndData{I A,cor;};
EndData combine(const array<Rec,3>&a,const Endpoint&e){I rr=e.z,dm=n(1),da=n(1),A;for(auto&r:a){A=A+r.A;rr=unit(rr*r.q);dm=dm+r.dm;da=da+r.da;}rr.h=min(rr.h,e.z.h);assert(rr.l<=rr.h&&rr.h<W);I w=odds(rr);I cor=w*dm;I ac=A-w*da-odds2(rr)*sq(dm);return {nonneg(ac),cor};}
// Convex-order bound with a profile-dependent pivot: only the variation of the mean enters.
i64 test(const array<Rec,3>&a,const array<Rec,3>&b,I dmu,const Endpoint&e,const Endpoint&f,int d,int pa,int pb){EndData x=combine(a,e),y=combine(b,f);I delta=nonneg(dmu+x.cor-y.cor);i64 up=min<i64>(delta.h,(i64)(d-1)*W);if(pa>0)up=min(up,ceil_div((i128)(d-1)*(d-1)*(pb-pa)*W,4*pa));I dm(0,up);I loss=sq(half(dm));I result=I(max(x.A.l,y.A.l),max(x.A.h,y.A.h))+loss-n(d)-e.inv2;return result.h;}
struct Node {Group*g;int ix,l,len;};
struct Counts{u64 nodes=0,leaves=0,split=0,point=0,axis=0,covered=0;int depth=0; i64 largest=numeric_limits<i64>::min();};
Counts cnt;
bool point_cert(const array<Node,3>&b,int A,int B,int d,int dep){++cnt.axis;auto&e=ep(A);auto&f=ep(B);array<Rec,3> x,y;I dm;for(int i=0;i<3;i++){auto &g=*b[i].g;auto&p=g.p[b[i].l];x[i]=record(g.k,p,e);y[i]=record(g.k,p,f);dm=dm+nonneg(y[i].mu-x[i].mu);}i64 u=test(x,y,dm,e,f,d,A,B);if(u<0){cnt.largest=max(cnt.largest,u);return true;}if(B-A<=1){cerr<<"UNRESOLVED d="<<d<<" interval="<<A<<","<<B<<" upper="<<u<<"\n";for(int i=0;i<3;i++){auto &g=*b[i].g;auto&p=g.p[b[i].l];cerr<<"k="<<g.k<<" ell="<<int(p.ell);for(int j=0;j<g.k;j++)cerr<<" c:a="<<int(p.c[j])<<":"<<int(p.a[j]);cerr<<"\n";}return false;}int C=(A+B)/2;return point_cert(b,A,C,d,dep+1)&&point_cert(b,C,B,d,dep+1);}
// Select the group with the broadest moment enclosure, not merely the largest count.
long double score(const Rec&r){return (long double)(r.A.h-r.A.l)+(r.da.h-r.da.l)*2.L+(r.dm.h-r.dm.l)*8.L+(r.q.h-r.q.l)*30.L;}
bool cert(const array<Node,3>&b,const Endpoint&e,const Endpoint&f,int A,int B,int d,int dep){++cnt.nodes;cnt.depth=max(cnt.depth,dep);array<Rec,3>x,y;I dm;u64 number=1;for(int i=0;i<3;i++){auto &v=b[i];x[i]=v.g->A[v.ix];y[i]=v.g->B[v.ix];dm=dm+v.g->dif[v.ix];number*=v.len;}
 i64 u=test(x,y,dm,e,f,d,A,B);if(u<0){++cnt.leaves;cnt.covered+=number;cnt.largest=max(cnt.largest,u);return true;}
 int j=-1;long double best=-1;for(int i=0;i<3;i++)if(b[i].len>1){long double s=score(x[i])+score(y[i]);if(s>best){best=s;j=i;}}
 if(j<0){++cnt.point;if(!point_cert(b,A,B,d,0))return false;++cnt.leaves;++cnt.covered;return true;}
 ++cnt.split;auto l=b,r=b;int h=b[j].len/2;l[j].len=h;l[j].ix++;r[j].len-=h;r[j].ix+=2*h;r[j].l+=h;return cert(l,e,f,A,B,d,dep+1)&&cert(r,e,f,A,B,d,dep+1);
}
int main(int argc,char**argv){int mode=argc>1?atoi(argv[1]):0;int step=argc>2?atoi(argv[2]):64;int stop=argc>3?atoi(argv[3]):HI;int start=argc>4?atoi(argv[4]):0;assert(0<=mode&&mode<=2&&step>0&&0<=start&&start<stop&&stop<=HI);array<array<int,3>,3> choices={{{2,1,1},{2,2,0},{3,1,0}}};auto ks=choices[mode];int kmax=ks[0];prepare(kmax);array<u64,51> orders{};u64 expected=0,triples=0;
 for(int x=ks[0]+1;x<=maxt[ks[0]];x++)for(int y=ks[1]+1;y<=maxt[ks[1]];y++)for(int z=ks[2]+1;z<=maxt[ks[2]];z++)if(x+y+z<=47&&(!(ks[0]==ks[1])||x<=y)&&(!(ks[1]==ks[2])||y<=z)){u64 c=(u64)groups[ks[0]][x].p.size()*groups[ks[1]][y].p.size()*groups[ks[2]][z].p.size();expected+=c;orders[x+y+z+3]+=c;++triples;}
 cout<<"mode "<<mode<<" branch_budgets "<<triples<<" indexed_profiles "<<expected<<" step "<<step<<" start "<<start<<" stop "<<stop<<"\n";for(int n=1;n<=50;n++)if(orders[n])cout<<"order "<<n<<" profiles "<<orders[n]<<"\n";cout.flush();
 make_endpoint(kmax,start,true);u64 tot_nodes=0,tot_leaves=0,tot_axis=0,tot_point=0;int depth=0,intervals=0;i64 largest=numeric_limits<i64>::min();
 for(int A=start;A<stop;){int B=min(stop,A+step);make_endpoint(kmax,B,false);auto&e=ep(A);auto&f=ep(B);cnt=Counts{};
  for(int x=ks[0]+1;x<=maxt[ks[0]];x++)for(int y=ks[1]+1;y<=maxt[ks[1]];y++)for(int z=ks[2]+1;z<=maxt[ks[2]];z++)if(x+y+z<=47&&(!(ks[0]==ks[1])||x<=y)&&(!(ks[1]==ks[2])||y<=z)){
   auto&g=groups[ks[0]][x];auto&h=groups[ks[1]][y];auto&i=groups[ks[2]][z];array<Node,3> b={{{&g,0,0,(int)g.p.size()},{&h,0,0,(int)h.p.size()},{&i,0,0,(int)i.p.size()}}};if(!cert(b,e,f,A,B,x+y+z+2,0))return 2;
  }
  assert(cnt.covered==expected);cout<<"interval "<<A<<" "<<B<<" nodes "<<cnt.nodes<<" leaves "<<cnt.leaves<<" point "<<cnt.point<<" axis "<<cnt.axis<<" covered "<<cnt.covered<<" maxdepth "<<cnt.depth<<" upper "<<cnt.largest<<"\n";cout.flush();++intervals;tot_nodes+=cnt.nodes;tot_leaves+=cnt.leaves;tot_axis+=cnt.axis;tot_point+=cnt.point;depth=max(depth,cnt.depth);largest=max(largest,cnt.largest);rotate(kmax);A=B;
 }
 cout<<"PASS mode "<<mode<<" intervals "<<intervals<<" nodes "<<tot_nodes<<" leaves "<<tot_leaves<<" point "<<tot_point<<" axis "<<tot_axis<<" depth "<<depth<<" upper "<<largest<<"\n";
}
