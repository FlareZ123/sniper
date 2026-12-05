#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <map>
#include <vector>
using namespace std; using i64=int64_t;using i128=__int128_t;using u64=uint64_t;
constexpr i64 W=1LL<<32;constexpr int Q=4096,HI=3926,MAX=55;
i64 chk(i128 x){assert(x>=numeric_limits<i64>::min()&&x<=numeric_limits<i64>::max());return (i64)x;}
i64 fl(i128 a,i128 b){assert(b>0);i128 q=a/b;if(a%b<0)--q;return chk(q);}
i64 ce(i128 a,i128 b){return -fl(-a,b);}
struct I{i64 l=0,h=0;I()=default;I(i64 a,i64 b):l(a),h(b){assert(a<=b);}};
I n(i64 a){return {chk((i128)a*W),chk((i128)a*W)};}
I operator+(I a,I b){return {chk((i128)a.l+b.l),chk((i128)a.h+b.h)};}
I operator-(I a,I b){return {chk((i128)a.l-b.h),chk((i128)a.h-b.l)};}
I operator*(I a,I b){if(a.l>=0&&b.l>=0)return {fl((i128)a.l*b.l,W),ce((i128)a.h*b.h,W)};array<i128,4> v={(i128)a.l*b.l,(i128)a.l*b.h,(i128)a.h*b.l,(i128)a.h*b.h};auto [l,h]=minmax_element(v.begin(),v.end());return {fl(*l,W),ce(*h,W)};}
I operator/(I a,I b){assert(b.l>0);return {fl((i128)a.l*W,a.l>=0?b.h:b.l),ce((i128)a.h*W,a.h>=0?b.l:b.h)};}
I sq(I a){i128 x=(i128)a.l*a.l,y=(i128)a.h*a.h;return {a.l<=0&&a.h>=0?0:fl(min(x,y),W),ce(max(x,y),W)};}
I hull(I a,I b){return {min(a.l,b.l),max(a.h,b.h)};}
I nn(I a){assert(a.h>=0);return {max<i64>(0,a.l),a.h};}
I unit(I a){assert(a.l<=W&&a.h>=0);return {max<i64>(0,a.l),min<i64>(W,a.h)};}
I rat(i64 a,i64 b){return {fl((i128)a*W,b),ce((i128)a*W,b)};}
i64 mid(I x){return chk(((i128)x.l+x.h)/2);}
// Shifted Euler jets: actual W(z)=z^s F(z), with v=F, g=Euler F, h=Euler^2 F.
// A zero polynomial is represented by s=-1. Factoring its initial monomial
// keeps the denominator of every local tilted law at least one, even at z=0.
struct J{int s=-1;I v,g,h;};
J one(){return {0,n(1),n(0),n(0)};}
J shift(J a,int s){if(a.s>=0)a.s+=s;return a;}
struct Ep{int p;I z,g,inv;array<I,MAX+1> pow;array<J,MAX+1> geom;};
map<int,Ep> eps;
J alignJ(J a,int s,const Ep&e){assert(a.s>=s);int k=a.s-s;I w=e.pow[k];return {s,w*a.v,w*(a.g+n(k)*a.v),w*(a.h+n(2*k)*a.g+n(k*k)*a.v)};}
J add(J a,J b,const Ep&e){if(a.s<0)return b;if(b.s<0)return a;int s=min(a.s,b.s);a=alignJ(a,s,e);b=alignJ(b,s,e);return {s,a.v+b.v,a.g+b.g,a.h+b.h};}
J mul(J a,J b){if(a.s<0||b.s<0)return {};return {a.s+b.s,a.v*b.v,a.g*b.v+a.v*b.g,a.h*b.v+n(2)*a.g*b.g+a.v*b.h};}
Ep& ep(int p){auto it=eps.find(p);if(it!=eps.end())return it->second;auto&e=eps[p];e.p=p;e.z=rat(p,Q);e.g=rat(p,Q-p);e.inv=rat(Q*Q,(Q-p)*(Q-p));e.pow[0]=n(1);for(int k=1;k<=MAX;k++){e.pow[k]=unit(e.pow[k-1]*e.z);e.geom[k]=add(e.geom[k-1],shift(one(),k-1),e);}return e;}
struct Rec{I mu,A,ratio,dm,dv;};
Rec merge(Rec a,Rec b){return {hull(a.mu,b.mu),hull(a.A,b.A),hull(a.ratio,b.ratio),hull(a.dm,b.dm),hull(a.dv,b.dv)};}
pair<I,I> moments(J a){assert(a.s>=0&&a.v.l>=W);I m=a.g/a.v;I v=nn(a.h/a.v-sq(m));return {n(a.s)+m,v};}
struct P{uint8_t a,b,s,t;};
Rec record(int kind,P p,const Ep&e){J c=mul(e.geom[p.a-1],e.geom[p.b-1]);J d=add(shift(e.geom[p.b],p.a-1),shift(e.geom[p.a-1],p.b-1),e);J u=e.geom[p.a+p.b-1];if(kind){u=add(c,mul(e.geom[p.s+p.t],d),e);J x=add(c,mul(e.geom[p.s],d),e);d=add(shift(x,p.t-1),mul(e.geom[p.t],shift(d,p.s)),e);}assert(u.s==0&&d.s>=0);auto [mu,vu]=moments(u);auto [md,vd]=moments(d);return {mu,mu+vu,unit(e.pow[d.s]*(d.v/u.v)),md-mu,vd-vu};}
struct Group{int kind,T;vector<P> p;vector<Rec>a,b;vector<I>dif;};
array<array<Group,MAX+1>,2> groups;
struct Keyed{P p;array<i64,5> key;};
void kd(vector<Keyed>&a,int l,int r){if(r-l<=1)return;auto lo=a[l].key,hi=lo;for(int i=l+1;i<r;i++)for(int j=0;j<5;j++){lo[j]=min(lo[j],a[i].key[j]);hi[j]=max(hi[j],a[i].key[j]);}int m=l+(r-l)/2,d=0;for(int j=1;j<5;j++)if(hi[j]-lo[j]>hi[d]-lo[d])d=j;nth_element(a.begin()+l,a.begin()+m,a.begin()+r,[d](auto&x,auto&y){return x.key[d]<y.key[d];});kd(a,l,m);kd(a,m,r);}
int minT(int k){return k?5:3;}int maxT(int k){return k?46:44;}
void prep(){const auto&e=ep(3154);for(int k=0;k<2;k++)for(int T=minT(k);T<=maxT(k);T++){auto&g=groups[k][T];g.kind=k;g.T=T;for(int a=1;2*a<=T;a++)for(int b=a;a+b<=T;b++){if(a+b<3)continue;if(!k){if(a+b==T)g.p.push_back(P{(uint8_t)a,(uint8_t)b,0,0});}else for(int s=1;s<T-a-b;s++)g.p.push_back(P{(uint8_t)a,(uint8_t)b,(uint8_t)s,(uint8_t)(T-a-b-s)});}assert(!g.p.empty());vector<Keyed> v;for(P p:g.p){auto x=record(k,p,e);v.push_back({p,{mid(x.A),mid(x.dm)*4,mid(x.dv),mid(x.ratio)*25,mid(x.mu)}});}kd(v,0,v.size());for(size_t i=0;i<v.size();i++)g.p[i]=v[i].p;size_t m=2*g.p.size()-1;g.a.resize(m);g.b.resize(m);g.dif.resize(m);}}
void build(Group&g,vector<Rec>&v,const Ep&e,int ix,int l,int len){if(len==1){v[ix]=record(g.kind,g.p[l],e);return;}int h=len/2;build(g,v,e,ix+1,l,h);build(g,v,e,ix+2*h,l+h,len-h);v[ix]=merge(v[ix+1],v[ix+2*h]);}
void diff(Group&g,int ix,int len){if(len==1){g.dif[ix]=nn(g.b[ix].mu-g.a[ix].mu);return;}int h=len/2;diff(g,ix+1,h);diff(g,ix+2*h,len-h);g.dif[ix]=hull(g.dif[ix+1],g.dif[ix+2*h]);}
void make(int p,bool first){const auto&e=ep(p);vector<Group*> all;for(int k=0;k<2;k++)for(int T=minT(k);T<=maxT(k);T++)all.push_back(&groups[k][T]);
#pragma omp parallel for schedule(dynamic)
for(int i=0;i<(int)all.size();i++){auto&g=*all[i];build(g,first?g.a:g.b,e,0,0,g.p.size());if(!first)diff(g,0,g.p.size());}}
void rotate(){for(int k=0;k<2;k++)for(int T=minT(k);T<=maxT(k);T++)groups[k][T].a.swap(groups[k][T].b);}
struct Node{Group*g;int ix,l,len;};
struct EData{I F,cor;};
EData combine(const array<Rec,3>&a,const Ep&e,int s,int d){I A,r=e.pow[s],delta=n(s),dv;for(auto&x:a){A=A+x.A;r=unit(r*x.ratio);delta=delta+x.dm;dv=dv+x.dv;}r.h=min(r.h,e.pow[s].h);assert(r.h<W);I w=r/(n(1)-r);return {A-n(d+1)-w*(dv+delta)-w/(n(1)-r)*sq(delta),w*delta};}
// F is curvature divided by z^2. Convex-order interpolation requires F(a),F(b)
// shifted to the same threshold at a. The mean variation is correlated by profile.
i64 test(const array<Rec,3>&a,const array<Rec,3>&b,I dmu,const Ep&e,const Ep&f,int s,int d){auto x=combine(a,e,s,d),y=combine(b,f,s,d);I dm=nn(dmu+f.g-e.g+x.cor-y.cor);i64 up=min<i64>(dm.h,(i64)(d-1)*W);if(e.p>0)up=min(up,ce((i128)(d-1)*(d-1)*(f.p-e.p)*W,4*e.p));I loss(0,ce((i128)up*up,4*W));return (hull(x.F,y.F+f.inv-e.inv)+loss).h;}
struct Counts{u64 nodes=0,leaves=0,covered=0,point=0,axis=0;int depth=0;i64 largest=numeric_limits<i64>::min();};Counts cnt;
long double score(Rec x){return (long double)(x.A.h-x.A.l)+(x.dm.h-x.dm.l)*4.L+(x.dv.h-x.dv.l)*2.L+(x.ratio.h-x.ratio.l)*40.L;}
bool point_cert(const array<Node,3>&b,int A,int B,int s,int d){++cnt.axis;auto&e=ep(A);auto&f=ep(B);array<Rec,3>x,y;I dm;for(int i=0;i<3;i++){auto&g=*b[i].g;auto p=g.p[b[i].l];x[i]=record(g.kind,p,e);y[i]=record(g.kind,p,f);dm=dm+nn(y[i].mu-x[i].mu);}i64 u=test(x,y,dm,e,f,s,d);if(u<0){cnt.largest=max(cnt.largest,u);return true;}if(B-A<=1){cerr<<"UNRESOLVED "<<A<<" "<<B<<" s="<<s<<" d="<<d<<" u="<<u<<"\n";for(int i=0;i<3;i++){auto p=b[i].g->p[b[i].l];cerr<<int(p.a)<<","<<int(p.b)<<","<<int(p.s)<<","<<int(p.t)<<"\n";}return false;}int C=(A+B)/2;return point_cert(b,A,C,s,d)&&point_cert(b,C,B,s,d);}
bool cert(const array<Node,3>&b,const Ep&e,const Ep&f,int s,int d,int depth){++cnt.nodes;cnt.depth=max(cnt.depth,depth);array<Rec,3>x,y;I dm;u64 number=1;for(int i=0;i<3;i++){auto&v=b[i];x[i]=v.g->a[v.ix];y[i]=v.g->b[v.ix];dm=dm+v.g->dif[v.ix];number*=v.len;}i64 u=test(x,y,dm,e,f,s,d);if(u<0){++cnt.leaves;cnt.covered+=number;cnt.largest=max(cnt.largest,u);return true;}int j=-1;long double best=-1;for(int i=0;i<3;i++)if(b[i].len>1){auto z=score(x[i])+score(y[i]);if(z>best){best=z;j=i;}}if(j<0){++cnt.point;if(!point_cert(b,e.p,f.p,s,d))return false;++cnt.leaves;++cnt.covered;return true;}auto l=b,r=b;int h=b[j].len/2;l[j].len=h;l[j].ix++;r[j].len-=h;r[j].ix+=2*h;r[j].l+=h;return cert(l,e,f,s,d,depth+1)&&cert(r,e,f,s,d,depth+1);}
int main(int argc,char**argv){int step=argc>1?atoi(argv[1]):128,start=argc>2?atoi(argv[2]):0,stop=argc>3?atoi(argv[3]):HI;assert(step>0&&0<=start&&start<stop&&stop<=HI);prep();u64 expected=0,groupsN=0;array<u64,51> orders{};for(int a=3;a<=44;a++)for(int b=5;b<=46;b++)for(int c=b;c<=46;c++)for(int ell=1;a+b+c+ell<=55;ell++){u64 ct=(u64)groups[0][a].p.size()*groups[1][b].p.size()*groups[1][c].p.size();expected+=ct;orders[a+b+c+ell-5]+=ct;++groupsN;}cout<<"groups "<<groupsN<<" profiles "<<expected<<"\n";for(int n=1;n<=50;n++)if(orders[n])cout<<"order "<<n<<" "<<orders[n]<<"\n";make(start,true);u64 nodes=0,leaves=0,pts=0,axis=0;int depth=0; i64 upper=numeric_limits<i64>::min();for(int A=start;A<stop;){int B=min(stop,A+step);make(B,false);auto&e=ep(A);auto&f=ep(B);cnt={};for(int a=3;a<=44;a++)for(int b=5;b<=46;b++)for(int c=b;c<=46;c++)for(int ell=1;a+b+c+ell<=55;ell++){auto &g=groups[0][a],&h=groups[1][b],&i=groups[1][c];array<Node,3> v={{{&g,0,0,(int)g.p.size()},{&h,0,0,(int)h.p.size()},{&i,0,0,(int)i.p.size()}}};if(!cert(v,e,f,ell+2,a+b+c+ell-6,0))return 2;}assert(cnt.covered==expected);cout<<"interval "<<A<<" "<<B<<" "<<cnt.nodes<<" "<<cnt.leaves<<" "<<cnt.point<<" "<<cnt.axis<<" "<<cnt.covered<<" "<<cnt.depth<<" "<<cnt.largest<<endl;nodes+=cnt.nodes;leaves+=cnt.leaves;pts+=cnt.point;axis+=cnt.axis;depth=max(depth,cnt.depth);upper=max(upper,cnt.largest);rotate();A=B;}cout<<"PASS "<<nodes<<" "<<leaves<<" "<<pts<<" "<<axis<<" "<<depth<<" "<<upper<<endl;}
