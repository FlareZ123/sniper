#include <bits/stdc++.h>
#include <omp.h>
using namespace std; using LL=long long; using I=__int128_t; using ULL=unsigned long long;
constexpr int K=4,B=16,Q=4096,MAX=64,CAP=20,TD=16;
constexpr LL W=1LL<<36,T=1LL<<20;
using Poly=array<LL,MAX>;using RPoly=array<Poly,B>;
struct Sig {int id,v,p,aut,core,mask;LL multiplicity;RPoly R{},H{};LL norm=0;};
struct Box {array<int,K> l{1,1,1,1},u{CAP,CAP,CAP,CAP};int N=0;};
struct Stats {ULL groups=0,intervals=0,bulk=0,affine=0,conditional=0,enumerated=0,axis_splits=0,box_splits=0,point=0,pointnodes=0,failed=0;};
struct PW {array<LL,MAX> lo{},hi{};};PW pw[Q+1];
LL floorq(I a,I b){assert(b>0);I q=a/b,r=a%b;if(r<0)--q;assert(q>=LLONG_MIN&&q<=LLONG_MAX);return LL(q);}
LL ceilq(I a,I b){assert(b>0);I q=a/b,r=a%b;if(r>0)++q;assert(q>=LLONG_MIN&&q<=LLONG_MAX);return LL(q);}
LL choose(int n,int k){LL r=1;for(int i=1;i<=k;i++)r=r*(n-i+1)/i;return r;}
void initpow(){for(int z=0;z<=Q;z++){auto &a=pw[z];a.lo[0]=a.hi[0]=W;for(int e=1;e<MAX;e++){a.lo[e]=I(a.lo[e-1])*z/Q;a.hi[e]=(I(a.hi[e-1])*z+Q-1)/Q;}}}
void load(Sig &s,istream&in,int v,int p){s.v=v;s.p=p;in>>s.id>>s.multiplicity>>s.aut>>s.core>>s.mask;RPoly base{};for(int m=0;m<B;m++)for(int j=0;j<v;j++)in>>base[m][j];
 // R_A = sum_{F subset A} (-1)^(|A|-|F|) (1-z)^|F| H_F.
 for(int f=0;f<B;f++){int k=__builtin_popcount(unsigned(f));for(int a=0;a<B;a++)if((a&f)==f){int sign=(__builtin_popcount(unsigned(a))-k)%2?-1:1;for(int j=0;j<v;j++)for(int t=0;t<=k;t++)s.R[a][j+t]+=sign*(t%2?-1:1)*choose(k,t)*base[f][j];}}
 for(int a=0;a<B;a++){LL acc[K]={};for(int e=0;e<MAX;e++){s.norm+=abs(s.R[a][e]);acc[0]+=s.R[a][e];for(int i=1;i<K;i++)acc[i]+=acc[i-1];s.H[a][e]=acc[K-1];}}
 assert(I(s.norm)*choose(MAX+K,K-1)<(I(1)<<60));
}
int sum4(array<int,4> const&a){return a[0]+a[1]+a[2]+a[3];}
bool feasible(Box const&x){return sum4(x.l)<=x.N&&sum4(x.u)>=x.N;}
pair<int,int> range(Box const&x,int m){int l=0,u=0,lc=0,uc=0;for(int i=0;i<4;i++){if(m>>i&1){l+=x.l[i];u+=x.u[i];}else{lc+=x.l[i];uc+=x.u[i];}}return {max(l,x.N-uc),min(u,x.N-lc)};}
array<int,4> representative(Box const&x){auto y=x.l;int rem=x.N-sum4(y);while(rem){int j=-1;for(int i=0;i<4;i++)if(y[i]<x.u[i]&&(j<0||y[i]<y[j]))j=i;assert(j>=0);y[j]++;rem--;}return y;}
Poly profile(Sig const&s,array<int,4> const&x){Poly h{};int shift[B]={};for(int m=1;m<B;m++)shift[m]=shift[m&(m-1)]+x[__builtin_ctz(unsigned(m))];for(int m=0;m<B;m++)for(int e=shift[m];e<MAX;e++)h[e]+=s.H[m][e-shift[m]];int M=s.p+sum4(x),d=M-6;assert(h[0]==1);LL mass=0;for(int j=0;j<d;j++){assert(h[j]>=0);mass+=h[j];}assert(mass<=choose(M,6));for(int j=d;j<MAX;j++)assert(h[j]==0);return h;}
long double mean(Poly const&h,int z){long double x=(long double)z/Q,p=1,a=0,b=0;for(int j=0;j<MAX;j++,p*=x){a+=h[j]*p;b+=j*h[j]*p;}assert(a>0);return b/a;}
int pivot(Sig const&s,Box const&x,int a,int b){auto h=profile(s,representative(x));return (int)llround(TD*(mean(h,a)+mean(h,b))/2);}
// Signed numerator tangent.  For h=R/(1-z)^K, multiply
// h E[(J-t)^2+J - d - (1-a)^(-2)] by (1-z)^(K+2).
// Every R monomial z^e gets the following exact rational weight.
struct G {array<LL,MAX> lo{},hi{};LL maxabs=0;};
G weights(int d,int a,int z,int t){G g;I A=Q-a,Z=Q-z;I den=I(TD)*TD*Q*Q*A*A;for(int e=0;e<MAX;e++){I y=Z*(TD*e-t)+I(K)*TD*z;I num=K*den+y*y*A*A+I(TD)*TD*Z*Z*(e-d-K)*A*A-I(TD)*TD*Z*Z*Q*Q;LL l=num>=0?pw[z].lo[e]:pw[z].hi[e],u=num>=0?pw[z].hi[e]:pw[z].lo[e];g.lo[e]=floorq(num*l,den);g.hi[e]=ceilq(num*u,den);g.maxabs=max({g.maxabs,abs(g.lo[e]),abs(g.hi[e])});}return g;}
struct Rows {LL constant=0;array<array<LL,MAX>,4> U{};array<array<LL,MAX>,3> P{};};
Rows make_rows(Sig const&s,Box const&x,int a,int z,int t){auto g=weights(s.p+x.N-6,a,z,t);assert(I(g.maxabs)*s.norm<(I(1)<<60));array<array<LL,MAX>,B> F{};for(int m=0;m<B;m++){auto [lo,hi]=range(x,m);for(int e=0;e<s.v+K;e++)if(LL c=s.R[m][e]){auto &w=c>0?g.hi:g.lo;for(int j=lo;j<=hi;j++){assert(e+j<MAX);F[m][j]+=c*w[e+j];}}}Rows r;r.constant=F[0][0]+F[15][x.N];for(int i=0;i<4;i++){int m=1<<i;auto [lo,hi]=range(x,m);for(int j=lo;j<=hi;j++)r.U[i][j]=F[m][j]+F[15^m][x.N-j];}for(int i=1;i<4;i++){int m=1|(1<<i);auto [lo,hi]=range(x,m);for(int j=lo;j<=hi;j++)r.P[i-1][j]=F[m][j]+F[15^m][x.N-j];}return r;}
LL independent(Rows const&r,Box const&x){LL ans=r.constant;for(int i=0;i<4;i++){auto [a,b]=range(x,1<<i);ans+=*max_element(r.U[i].begin()+a,r.U[i].begin()+b+1);}for(int i=1;i<4;i++){auto [a,b]=range(x,1|(1<<i));ans+=*max_element(r.P[i-1].begin()+a,r.P[i-1].begin()+b+1);}return ans;}
I affine(Rows const&r,Box const&x){I ans=r.constant;array<LL,4> coeff{};auto use=[&](auto const&f,int m){auto [a,b]=range(x,m);LL slope=a==b?0:(f[b]-f[a])/(b-a);I best=-(I(1)<<100);for(int j=a;j<=b;j++)best=max(best,I(f[j])-I(slope)*j);ans+=best;for(int i=0;i<4;i++)if(m>>i&1)coeff[i]+=slope;};for(int i=0;i<4;i++)use(r.U[i],1<<i);for(int i=1;i<4;i++)use(r.P[i-1],1|(1<<i));array<int,4> order{0,1,2,3};sort(order.begin(),order.end(),[&](int i,int j){return coeff[i]>coeff[j];});int rem=x.N-sum4(x.l);for(int i:order){int v=min(rem,x.u[i]-x.l[i]);rem-=v;ans+=I(coeff[i])*(x.l[i]+v);}assert(rem==0);return ans;}
// Condition on x0. The remaining three complementary-pair terms are unary.
// First use their independent/affine support, then exact max-plus join.
bool conditional_bound(Rows const&r,Box const&x,Stats&st){auto [a,b]=range(x,1);for(int x0=a;x0<=b;x0++){Box y=x;y.l[0]=y.u[0]=x0;assert(feasible(y));int rem=x.N-x0;array<array<LL,MAX>,3> V{};array<int,3> lo{},hi{};LL c=r.constant+r.U[0][x0],ind=c;for(int i=1;i<4;i++){tie(lo[i-1],hi[i-1])=range(y,1<<i);LL mx=LLONG_MIN;for(int j=lo[i-1];j<=hi[i-1];j++){V[i-1][j]=r.U[i][j]+r.P[i-1][x0+j];mx=max(mx,V[i-1][j]);}ind+=mx;}if(ind<0)continue;array<LL,3> slopes{};for(int i=0;i<3;i++)slopes[i]=lo[i]==hi[i]?0:(V[i][hi[i]]-V[i][lo[i]])/(hi[i]-lo[i]);auto slope=slopes;sort(slope.begin(),slope.end());bool passed=false;for(LL lam:slope){I bound=I(c)+I(lam)*rem;for(int i=0;i<3;i++){I mx=-(I(1)<<100);for(int j=lo[i];j<=hi[i];j++)mx=max(mx,I(V[i][j])-I(lam)*j);bound+=mx;}if(bound<0){passed=true;break;}}if(passed)continue;
 st.enumerated++;for(int i=lo[0];i<=hi[0];i++){int l=max(lo[1],rem-i-hi[2]),u=min(hi[1],rem-i-lo[2]);for(int j=l;j<=u;j++)if(c+V[0][i]+V[1][j]+V[2][rem-i-j]>=0)return false;}}
 return true;}
bool endpoint(Sig const&s,Box const&x,int a,int z,int t,Stats&st){auto r=make_rows(s,x,a,z,t);if(independent(r,x)<0){st.bulk++;return true;}if(affine(r,x)<0){st.affine++;return true;}if(conditional_bound(r,x,st)){st.conditional++;return true;}return false;}
struct Mom {LL lo,hi,A;};
Mom moment(Poly const&h,int z){I l=0,u=0,l1=0,u1=0,u2=0;for(int j=0;j<MAX;j++)if(h[j]){l+=I(h[j])*pw[z].lo[j];u+=I(h[j])*pw[z].hi[j];l1+=I(h[j])*pw[z].lo[j]*j;u1+=I(h[j])*pw[z].hi[j]*j;u2+=I(h[j])*pw[z].hi[j]*j*(j+1);}assert(l>0&&u>=l&&u1>=l1);LL lo=floorq(T*l1,u),hi=ceilq(T*u1,l),A=T*ceilq(T*u2,l)-lo*lo;return {lo,hi,A};}
bool point_interval(Poly const&h,int d,int a,int b,Mom A,Mom Bm,Stats&st){st.pointnodes++;LL delta=Bm.hi-A.lo;assert(delta>=0);I num=I(4)*max(A.A,Bm.A)+I(delta)*delta-I(4)*T*T*d;if(num*(Q-a)*(Q-a)<I(4)*T*T*Q*Q)return true;if(b-a<=1)return false;int m=(a+b)/2;Mom C=moment(h,m);return point_interval(h,d,a,m,A,C,st)&&point_interval(h,d,m,b,C,Bm,st);}
bool certify(Sig const&s,Box x,int a,int b,Stats&st){if(!feasible(x))return true;for(int i=0;i<4;i++){auto [l,u]=range(x,1<<i);x.l[i]=l;x.u[i]=u;}assert(feasible(x));int t=pivot(s,x,a,b);st.intervals++;if(endpoint(s,x,a,a,t,st)&&endpoint(s,x,a,b,t,st))return true;int widest=-1;for(int i=0;i<4;i++)if(x.l[i]<x.u[i]&&(widest<0||x.u[i]-x.l[i]>x.u[widest]-x.l[widest]))widest=i;
 if(widest<0){st.point++;auto h=profile(s,x.l);bool ok=point_interval(h,s.p+x.N-6,a,b,moment(h,a),moment(h,b),st);if(!ok){st.failed++;
 #pragma omp critical
 {cerr<<"UNRESOLVED "<<s.v<<' '<<s.id<<" N "<<x.N<<" axis "<<a<<' '<<b<<" x";for(int i:x.l)cerr<<' '<<i;cerr<<endl;}}return ok;}
 if(b-a>128){st.axis_splits++;int m=(a+b)/2;return certify(s,x,a,m,st)&&certify(s,x,m,b,st);}st.box_splits++;Box y=x;int mid=(x.l[widest]+x.u[widest])/2;x.u[widest]=mid;y.l[widest]=mid+1;return certify(s,x,a,b,st)&&certify(s,y,a,b,st);}
LL compositions(int N){LL c=0;for(int a=1;a<=CAP;a++)for(int b=1;b<=CAP;b++)for(int d=1;d<=CAP;d++){int e=N-a-b-d;if(e>=1&&e<=CAP)c++;}return c;}
int main(int argc,char**argv){assert(argc==4);initpow();ifstream in(argv[1]);int v,p,n;LL markcount;in>>v>>p>>n>>markcount;vector<Sig> S(n);for(auto&s:S)load(s,in,v,p);assert(in);int begin=atoi(argv[2]),end=min(n,atoi(argv[3]));atomic<bool>failed=false;
 vector<int> grid{0,2048,2560,2816,3072,3328,3584,3840,3926};vector<LL> cnt(56);for(int N=4;N<=55-p;N++)cnt[N]=compositions(N);
 #pragma omp parallel for schedule(dynamic,1)
 for(int id=begin;id<end;id++){if(failed)continue;auto&s=S[id];Stats st;LL counts=0;for(int N=4;N<=55-p;N++){if(!cnt[N])continue;Box x;x.N=N;bool ok=true;for(size_t j=1;j<grid.size();j++)if(!certify(s,x,grid[j-1],grid[j],st)){ok=false;break;}if(!ok){failed=true;break;}st.groups++;counts+=cnt[N];}if(failed)continue;
 #pragma omp critical
 {cout<<"PASS "<<v<<' '<<id<<" marks "<<s.multiplicity<<" aut "<<s.aut<<" groups "<<st.groups<<" profiles "<<counts<<" indexed "<<counts*s.multiplicity<<" intervals "<<st.intervals<<" bulk "<<st.bulk<<" affine "<<st.affine<<" conditional "<<st.conditional<<" enum "<<st.enumerated<<" axis "<<st.axis_splits<<" box "<<st.box_splits<<" point "<<st.point<<" pointnodes "<<st.pointnodes<<endl;}}
 return failed?1:0;}
