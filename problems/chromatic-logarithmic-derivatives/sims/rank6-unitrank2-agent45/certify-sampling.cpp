#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using I=__int128_t;
const int Q=24576,T=64,MAX=56,K=10;
const long long PWR=1LL<<48,WS=1LL<<20;
const I INF=I(1)<<115;
I ceildiv(I x,I y){assert(y>0);return x>=0?(x+y-1)/y:x/y;}
I floordiv(I x,I y){return -ceildiv(-x,y);}
long long binom(int a,int b){if(a<b||b<0)return 0;long long r=1;for(int i=1;i<=b;i++)r=r*(a-i+1)/i;return r;}
long long count(int N,int k){long long c=0;for(int j=0;j<=k;j++)c+=(j%2?-1:1)*binom(k,j)*binom(N-1-20*j,k-1);return c;}
struct Term{int m,e,c;};
struct Sig{int id,n,k,core,unit;long long mult;vector<Term> terms;vector<vector<pair<int,int>>> row;void read(istream&in){int t;in>>id>>mult>>core>>unit>>t;terms.resize(t);row.assign(1<<k,{});long long norm=0;for(auto&a:terms){in>>a.m>>a.e>>a.c;assert(a.m>=0&&a.m<(1<<k)&&a.e>=0&&a.e<=n+5);row[a.m].push_back({a.e,a.c});norm+=abs(a.c);}assert(norm<(1LL<<30));
 // The unit-edge cycle rank is two: remove the common (1-z)^2 factor.
 terms.clear();for(int m=0;m<(1<<k);m++){array<int,16> a{};for(auto [e,c]:row[m])a[e]+=c;for(int pass=0;pass<2;pass++){for(int e=1;e<16;e++)a[e]+=a[e-1];assert(a[15]==0);}row[m].clear();for(int e=0;e<16;e++)if(a[e]){assert(e<=n+3);row[m].push_back({e,a[e]});terms.push_back({m,e,a[e]});}}
 }};
struct Box{int r,N;array<int,K>lo{},hi{};bool tighten(){int a=0,b=0;for(int i=0;i<r;i++){a+=lo[i];b+=hi[i];}if(a>N||b<N)return false;for(int i=0;i<r;i++){int x=max(lo[i],N-(b-hi[i])),y=min(hi[i],N-(a-lo[i]));assert(x<=y);lo[i]=x;hi[i]=y;}return true;}
 array<int,K> middle()const{auto x=lo;int rem=N-accumulate(x.begin(),x.begin()+r,0);while(rem){int i=-1;for(int j=0;j<r;j++)if(x[j]<hi[j]&&(i<0||x[j]<x[i]))i=j;assert(i>=0);x[i]++;rem--;}return x;}};
struct Range{int r,N,masks,sl=0,sh=0;vector<int> l,h;array<int,K>lo,hi;Range(const Box&b):r(b.r),N(b.N),masks(1<<(r-1)),l(masks),h(masks),lo(b.lo),hi(b.hi){for(int i=0;i<r;i++){sl+=lo[i];sh+=hi[i];}assert(sl<=N&&N<=sh);for(int m=0;m<masks;m++){int a=0,b=0;for(int t=m;t;t&=t-1){int i=__builtin_ctz((unsigned)t);a+=lo[i];b+=hi[i];}l[m]=max(a,N-(sh-b));h[m]=min(b,N-(sl-a));assert(l[m]<=h[m]&&l[m]>=0&&h[m]<MAX);}}};
using Row=array<I,MAX>;
struct Pot{vector<Row> f;vector<int>active;explicit Pot(int masks):f(masks){}void finish(const Range&r){active.clear();for(int m=0;m<r.masks;m++){bool nz=false;for(int s=r.l[m];s<=r.h[m];s++)if(f[m][s]){nz=true;break;}if(nz)active.push_back(m);}}};
struct Counts{long long nodes=0,leaf=0,zsplit=0,lsplit=0,support=0,indep=0,affine=0,dual=0,dualupdates=0,join=0,point=0,single=0;int depth=0;void add(const Counts&b){nodes+=b.nodes;leaf+=b.leaf;zsplit+=b.zsplit;lsplit+=b.lsplit;support+=b.support;indep+=b.indep;affine+=b.affine;dual+=b.dual;dualupdates+=b.dualupdates;join+=b.join;point+=b.point;single+=b.single;depth=max(depth,b.depth);}};
I linearmax(const Range&r,const array<I,K>&coef){array<int,K>order{};iota(order.begin(),order.begin()+r.r,0);sort(order.begin(),order.begin()+r.r,[&](int i,int j){return coef[i]>coef[j];});I ans=0;int rem=r.N-r.sl;for(int j=0;j<r.r;j++){int i=order[j],x=min(rem,r.hi[i]-r.lo[i]);ans+=coef[i]*(r.lo[i]+x);rem-=x;}assert(rem==0);return ans;}
I intercept(const Row&f,int l,int h,I slope){I b=-INF;for(int s=l;s<=h;s++)b=max(b,f[s]-slope*s);return b;}
// Exact coordinate minimization of the separable Lagrangian upper bound.
// Each update may be skipped; every retained slope always yields a valid bound.
bool dualtight(const Range&r,const Pot&p,array<I,K>&coef,vector<I>&slope,vector<I>&base,I&bsum,I&bound,Counts&cnt,int passes){
 for(int pass=0;pass<passes;pass++){
  I before=bound;
  for(int m:p.active){int l=r.l[m],h=r.h[m];if(l==h||m==0)continue;I old=slope[m];array<I,K>c=coef;for(int t=m;t;t&=t-1)c[__builtin_ctz((unsigned)t)]-=old;
   array<int,K>order{};iota(order.begin(),order.begin()+r.r,0);sort(order.begin(),order.begin()+r.r,[&](int i,int j){return c[i]>c[j];});
   array<I,MAX>A{},B{},G{};int al=0,bl=0,an=0,bn=0;I z=0;for(int j=0;j<r.r;j++){int i=order[j];z+=c[i]*r.lo[i];if(m>>i&1){al+=r.lo[i];for(int t=r.lo[i];t<r.hi[i]&&an<r.N-r.sl;t++){A[an+1]=A[an]+c[i];an++;}}else{bl+=r.lo[i];for(int t=r.lo[i];t<r.hi[i]&&bn<r.N-r.sl;t++){B[bn+1]=B[bn]+c[i];bn++;}}}
   for(int s=l;s<=h;s++){int a=s-al,b=r.N-s-bl;assert(a>=0&&a<=an&&b>=0&&b<=bn);G[s]=z+A[a]+B[b];}
   const Row&f=p.f[m];array<int,MAX>H{};int q=0;
   for(int s=l;s<=h;s++){while(q>=2&&(f[H[q-1]]-f[H[q-2]])*(s-H[q-1])<=(f[s]-f[H[q-1]])*(H[q-1]-H[q-2]))q--;H[q++]=s;}
   assert(q>=2);int seg=0,opt=h;
   for(int s=l;s<h;s++){while(s>=H[seg+1])seg++;I num=f[H[seg+1]]-f[H[seg]],den=H[seg+1]-H[seg];if(num+den*(G[s+1]-G[s])<=0){opt=s;break;}}
   // At an integer maximizer of the piecewise-linear concave sum, the
   // supporting-slope intervals intersect. Test integer neighbors of a
   // slope from that intersection (or simply keep the old slope).
   I low=-INF,high=INF;int j=0;while(j+1<q&&H[j+1]<opt)j++;
   if(opt<h){int t=j;if(H[t+1]==opt)t++;assert(t+1<q);low=max(low,ceildiv(f[H[t+1]]-f[H[t]],H[t+1]-H[t]));high=min(high,G[opt]-G[opt+1]);}
   if(opt>l){int t=j;assert(H[t]<opt&&opt<=H[t+1]);high=min(high,floordiv(f[H[t+1]]-f[H[t]],H[t+1]-H[t]));low=max(low,G[opt-1]-G[opt]);}
   I cand=low>-INF?low:high;assert(cand>-INF&&cand<INF);
   I best=bound,newSlope=old,newBase=base[m];
   I rowlo=INF,rowhi=-INF;for(int s=l+1;s<=h;s++){I diff=f[s]-f[s-1];rowlo=min(rowlo,diff);rowhi=max(rowhi,diff);}for(I x:{cand,high<INF?high:cand}){x=max(rowlo,min(rowhi,x));I b=intercept(f,l,h,x),g=-INF;for(int s=l;s<=h;s++)g=max(g,G[s]+x*s);I val=bsum-base[m]+b+g;if(val<best){best=val;newSlope=x;newBase=b;}}
   if(newSlope!=old){for(int t=m;t;t&=t-1)coef[__builtin_ctz((unsigned)t)]+=newSlope-old;bsum+=newBase-base[m];base[m]=newBase;slope[m]=newSlope;bound=best;cnt.dualupdates++;if(bound<0)return true;}
  }
  if(bound==before)break;
 }
 return false;
}
// A finite-population polynomial majorant for arbitrary signed row tables.
// Floating point proposes Bernstein coefficients only; integer arithmetic
// certifies every residual and every feasible sample multiset.
long long samcalls=0,samwins[10]={};
static bool sampleupper(const Range&r,const Pot&p,int deg){
 int dir=1,N=r.N-r.sl;if(r.sh-r.N<N){dir=-1;N=r.sh-r.N;}
 deg=min(deg,N);if(deg<2)return false;
 assert(deg<=8);const long long den=binom(N,deg);assert(den>0);
 int B=r.masks;vector<vector<I>>D(deg+1,vector<I>(B));I residual=0;
 long long H[56][9]{};for(int s=0;s<=N;s++)for(int j=0;j<=deg;j++)H[s][j]=binom(s,j)*binom(N-s,deg-j);
 for(int m:p.active){int base=0;for(int t=m;t;t&=t-1){int i=__builtin_ctz((unsigned)t);base+=(dir>0?r.lo[i]:r.hi[i]);}
  int lo=dir>0?r.l[m]-base:base-r.h[m],hi=dir>0?r.h[m]-base:base-r.l[m];assert(lo>=0&&hi<=N&&lo<=hi);
  const Row&f=p.f[m];if(lo==hi){residual+=I(den)*f[base+dir*lo];continue;}
  int q=min(deg,hi-lo);long long qden=binom(N,q);long double M[9][10]{};
  for(int i=0;i<=q;i++){int s=lo+(hi-lo)*i/q;for(int j=0;j<=q;j++)M[i][j]=(long double)(binom(s,j)*binom(N-s,q-j))/qden;M[i][q+1]=(long double)f[base+dir*s];}
  for(int j=0;j<=q;j++){int t=j;for(int i=j+1;i<=q;i++)if(fabsl(M[i][j])>fabsl(M[t][j]))t=i;if(fabsl(M[t][j])<1e-18L)return false;
   for(int a=j;a<=q+1;a++)swap(M[t][a],M[j][a]);long double v=M[j][j];for(int a=j;a<=q+1;a++)M[j][a]/=v;
   for(int i=0;i<=q;i++)if(i!=j){long double c=M[i][j];for(int a=j;a<=q+1;a++)M[i][a]-=c*M[j][a];}}
  I u[9]{};long long ed=binom(deg,q);for(int j=0;j<=deg;j++){long double w=0;for(int i=0;i<=q;i++)w+=M[i][q+1]*(long double)(binom(j,i)*binom(deg-j,q-i))/ed;if(!isfinite(w)||fabsl(w)>ldexpl(1.0L,65))return false;u[j]=(I)roundl(w);}
  I rem=-INF;for(int s=lo;s<=hi;s++){I val=I(den)*f[base+dir*s];for(int j=0;j<=deg;j++)val-=I(H[s][j])*u[j];rem=max(rem,val);}residual+=rem;
  for(int t=0;t<=deg;t++){D[t][m]+=u[0];for(int j=0;j<deg-t;j++)u[j]=u[j+1]-u[j];}
 }
 for(int t=0;t<=deg;t++)for(int i=0;i<r.r-1;i++)for(int m=0;m<B;m++)if(!(m>>i&1))D[t][m]+=D[t][m|(1<<i)];
 array<int,K>cap{};for(int i=0;i<r.r;i++)cap[i]=r.hi[i]-r.lo[i];int masks[1<<8]{};int pc[1<<8];for(int s=0;s<(1<<deg);s++)pc[s]=__builtin_popcount((unsigned)s);
 auto visit=[&](auto&&self,int k,int first,I val)->bool{
  if(k==deg)return residual+I(den)*val<0;
  for(int i=first;i<r.r;i++)if(cap[i]){cap[i]--;I add=0;for(int s=0;s<(1<<k);s++){int m=masks[s]|(1<<i);masks[s|(1<<k)]=m;if(m<B)add+=D[pc[s]+1][m];}
   if(!self(self,k+1,i,val+add)){cap[i]++;return false;}cap[i]++;}
  return true;
 };
 return visit(visit,0,0,D[0][0]);
}
int DUALPASSES=1,SUPPCAP=256;
bool support(const Box&b,const Range&r,const Pot&p,Counts&cnt,int&budget,int level=0){
 cnt.support++;if(--budget<0)return false;
 if(r.r==1){cnt.join++;return p.f[0][0]<0;}
 if(r.r==2){cnt.join++;for(int s=r.l[1];s<=r.h[1];s++){cnt.point++;if(p.f[0][0]+p.f[1][s]>=0)return false;}return true;}
 I independent=0,bsum=0;array<I,K>coef{};vector<I>slope(r.masks),base(r.masks);
 for(int m:p.active){int l=r.l[m],h=r.h[m];I mx=-INF,b=-INF;const Row&f=p.f[m];I sl=h>l?(f[h]-f[l])/(h-l):0;for(int s=l;s<=h;s++){mx=max(mx,f[s]);b=max(b,f[s]-sl*s);}independent+=mx;bsum+=b;slope[m]=sl;base[m]=b;for(int t=m;t;t&=t-1)coef[__builtin_ctz((unsigned)t)]+=sl;}
 if(independent<0){cnt.indep++;return true;}
 I bound=bsum+linearmax(r,coef);if(bound<0){cnt.affine++;return true;}
 if(DUALPASSES&&dualtight(r,p,coef,slope,base,bsum,bound,cnt,DUALPASSES)){cnt.dual++;return true;}
 if(level==0&&r.r>=4){samcalls++;for(int q:{3,5,7}){if(sampleupper(r,p,q)){samwins[q]++;cnt.dual++;return true;}}}
 if(r.r==3){cnt.join++;I c=p.f[0][0];for(int x=b.lo[0];x<=b.hi[0];x++)for(int y=max(b.lo[1],b.N-x-b.hi[2]);y<=min(b.hi[1],b.N-x-b.lo[2]);y++){cnt.point++;if(c+p.f[1][x]+p.f[2][y]+p.f[3][x+y]>=0)return false;}return true;}
 int cut=0;for(int i=1;i<r.r-1;i++)if(r.h[1<<i]-r.l[1<<i]<r.h[1<<cut]-r.l[1<<cut])cut=i;
 Box child;child.r=b.r-1;for(int i=0,j=0;i<b.r;i++)if(i!=cut){child.lo[j]=b.lo[i];child.hi[j++]=b.hi[i];}int m2=1<<(child.r-1);Pot p2(m2);
 for(int x=r.l[1<<cut];x<=r.h[1<<cut];x++){
  child.N=b.N-x;Range rr(child);
  for(int m=0;m<m2;m++){int mm=(m&((1<<cut)-1))|((m>>cut)<<(cut+1));for(int s=rr.l[m];s<=rr.h[m];s++){assert(s>=r.l[mm]&&s<=r.h[mm]&&s+x>=r.l[mm|(1<<cut)]&&s+x<=r.h[mm|(1<<cut)]);p2.f[m][s]=p.f[mm][s]+p.f[mm|(1<<cut)][s+x];}}
  p2.finish(rr);if(!support(child,rr,p2,cnt,budget,level+1))return false;
 }
 return true;
}
// w_j is an outward integer upper bound for WS*z^j*((j-t)^2+j-d-(1-a)^(-2)).
// Six reverse prefix sums evaluate its exact dot product against R/(1-z)^6.
Row weights(int d,int a,int z,int pivot){Row v{};long long pl=PWR,pu=PWR;I den=I(T)*T*(Q-a)*(Q-a);I down=den*(PWR/WS);for(int j=0;j<d;j++){
 I s=I(j*T-pivot)*(j*T-pivot)+I(j-d)*T*T;I n=s*(Q-a)*(Q-a)-I(T)*T*Q*Q;v[j]=ceildiv(n*(n>=0?pu:pl),down);pl=(I(pl)*z)/Q;pu=ceildiv(I(pu)*z,Q);
 }for(int i=0;i<4;i++)for(int j=MAX-2;j>=0;j--)v[j]+=v[j+1];return v;}
Pot potential(const Sig&sig,const Range&r,const Row&v){Pot p(r.masks);int all=(1<<r.r)-1;for(int m=0;m<r.masks;m++){
 const auto&a=sig.row[m];const auto&b=sig.row[m^all];if(a.empty()&&b.empty())continue;
 for(int s=r.l[m];s<=r.h[m];s++){I x=0;for(auto[e,c]:a){assert(e+s<MAX);x+=c*v[e+s];}for(auto[e,c]:b){assert(e+r.N-s<MAX);x+=c*v[e+r.N-s];}p.f[m][s]=x;}
 }p.finish(r);return p;}
int pivot(const Sig&sig,const Box&b,int d,int a,int z){auto x=b.middle();array<int,1<<K>sum{};for(int m=1;m<(1<<b.r);m++)sum[m]=sum[m&(m-1)]+x[__builtin_ctz((unsigned)m)];long double zz=(long double)(a+z)/(2*Q);array<long double,MAX>pw{};pw[0]=1;for(int j=1;j<MAX;j++)pw[j]=pw[j-1]*zz;long double R=0,M=0;for(auto t:sig.terms){int e=t.e+sum[t.m];long double v=t.c*pw[e];R+=v;M+=v*e;}long double mu=R>0?M/R+4*zz/(1-zz):d/2.;return int(llround(T*max((long double)0,min((long double)(d-1),mu))));}
// Direct numerator tangent, with separate lower/upper integer weights.
struct Weights{Row lo{},hi{};};
Weights directweights(int d,int a,int z,int t){
 const long long PW=1LL<<40, S=1LL<<38;long long pl=PW,pu=PW;I A=Q-a,B=Q-z,den=I(T)*T*Q*Q*A*A*(PW/S);Weights w;
 for(int e=0;e<MAX;e++){
  I t0=I(e*T-t)*B+I(4*T)*z;
  I n=(t0*t0+I(T)*T*(I(4)*Q*Q+I(e-d-4)*B*B))*A*A-I(T)*T*Q*Q*B*B;
  w.lo[e]=floordiv(n*(n>=0?pl:pu),den);w.hi[e]=ceildiv(n*(n>=0?pu:pl),den);
  pl=I(pl)*z/Q;pu=ceildiv(I(pu)*z,Q);
 }return w;
}
Pot directpotential(const Sig&sig,const Range&r,const Weights&w){Pot p(r.masks);int all=(1<<r.r)-1;for(int m=0;m<r.masks;m++){
 const auto&a=sig.row[m];const auto&b=sig.row[m^all];if(a.empty()&&b.empty())continue;
 for(int s=r.l[m];s<=r.h[m];s++){I x=0;for(auto[e,c]:a){assert(e+s<MAX);x+=c*(c>=0?w.hi[e+s]:w.lo[e+s]);}for(auto[e,c]:b){assert(e+r.N-s<MAX);x+=c*(c>=0?w.hi[e+r.N-s]:w.lo[e+r.N-s]);}p.f[m][s]=x;}
 }p.finish(r);return p;}
bool endpoint(const Sig&sig,const Box&b,const Range&r,int d,int a,int z,int t,Counts&cnt,int cap){auto w=directweights(d,a,z,t);auto p=directpotential(sig,r,w);if(support(b,r,p,cnt,cap))return true;
 bool singleton=true;for(int i=0;i<b.r;i++)if(b.lo[i]!=b.hi[i]){singleton=false;break;}
 if(singleton){auto v=weights(d,a,z,t);auto pp=potential(sig,r,v);cap=1;return support(b,r,pp,cnt,cap);}return false;
}
bool certify(const Sig&sig,int d,Box b,int a,int z,Counts&cnt,int depth=0){if(!b.tighten())return true;cnt.nodes++;cnt.depth=max(cnt.depth,depth);int t=pivot(sig,b,d,a,z);Range r(b);if(endpoint(sig,b,r,d,a,a,t,cnt,SUPPCAP)&&endpoint(sig,b,r,d,a,z,t,cnt,SUPPCAP)){cnt.leaf++;return true;}
 int cut=0;for(int i=1;i<b.r;i++)if(b.hi[i]-b.lo[i]>b.hi[cut]-b.lo[cut])cut=i;int width=b.hi[cut]-b.lo[cut];
 if(z-a>Q/128||(width==0&&z-a>1)){int m=(a+z)/2;assert(a<m&&m<z);cnt.zsplit++;return certify(sig,d,b,a,m,cnt,depth+1)&&certify(sig,d,b,m,z,cnt,depth+1);}
 if(width>0){Box l=b,r=b;int m=(b.lo[cut]+b.hi[cut])/2;l.hi[cut]=m;r.lo[cut]=m+1;cnt.lsplit++;return certify(sig,d,l,a,z,cnt,depth+1)&&certify(sig,d,r,a,z,cnt,depth+1);}
 cerr<<"UNRESOLVED n="<<sig.n<<" k="<<sig.k<<" id="<<sig.id<<" d="<<d<<" z="<<a<<","<<z<<" lengths";for(int i=0;i<b.r;i++)cerr<<" "<<b.lo[i];cerr<<"\n";return false;
}
int main(int argc,char**argv){assert(argc>=2);int i0=argc>2?atoi(argv[2]):0,i1=argc>3?atoi(argv[3]):10000000,N0=argc>4?atoi(argv[4]):0,N1=argc>5?atoi(argv[5]):10000;if(argc>6)DUALPASSES=atoi(argv[6]);if(argc>7)SUPPCAP=atoi(argv[7]);ifstream in(argv[1]);int C,n,k;in>>C>>n>>k;assert(k<=K&&n>=6&&n<=10);Counts all;long long sigprofiles=0,indexed=0,bands=0;auto start=chrono::steady_clock::now();for(int id=0;id<C;id++){Sig s;s.n=n;s.k=k;s.read(in);assert(s.id==id);if(id<i0||id>=i1)continue;Counts cc;long long prof=0;int B=0;for(int N=max(k,N0);N<=min(50-n,N1);N++){Box b;b.r=k;b.N=N;for(int i=0;i<k;i++){b.lo[i]=1;b.hi[i]=20;}int d=n+N-1,zmax=min(Q*23/24,(int)ceildiv(I(Q)*(d-3),d-1));assert(zmax>0);Counts c;vector<int>axis={0,Q/2,Q*5/8,Q*3/4,Q*7/8,zmax};axis.erase(remove_if(axis.begin(),axis.end(),[&](int x){return x>zmax;}),axis.end());sort(axis.begin(),axis.end());axis.erase(unique(axis.begin(),axis.end()),axis.end());assert(axis.front()==0&&axis.back()==zmax);for(int i=0;i+1<(int)axis.size();i++)if(!certify(s,d,b,axis[i],axis[i+1],c))return 1;
 cc.add(c);prof+=count(N,k);B++;}
 all.add(cc);sigprofiles+=prof;indexed+=prof*s.mult;bands+=B;cout<<"DONE "<<n<<" "<<k<<" "<<id<<" "<<s.mult<<" "<<B<<" "<<prof<<" "<<cc.nodes<<" "<<cc.leaf<<" "<<cc.zsplit<<" "<<cc.lsplit<<" "<<cc.support<<" "<<cc.indep<<" "<<cc.affine<<" "<<cc.dual<<" "<<cc.dualupdates<<" "<<cc.join<<" "<<cc.point<<" "<<cc.depth<<" SAMPLE "<<samcalls<<" "<<samwins[3]<<" "<<samwins[5]<<" "<<samwins[7]<<endl;
 }cout<<"TOTAL "<<n<<" "<<k<<" "<<bands<<" "<<sigprofiles<<" "<<indexed<<" "<<all.nodes<<" "<<all.leaf<<" "<<all.zsplit<<" "<<all.lsplit<<" "<<all.support<<" "<<all.indep<<" "<<all.affine<<" "<<all.dual<<" "<<all.dualupdates<<" "<<all.join<<" "<<all.point<<" "<<all.depth<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
}
