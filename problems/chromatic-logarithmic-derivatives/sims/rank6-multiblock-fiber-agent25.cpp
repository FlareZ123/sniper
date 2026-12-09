#include <bits/stdc++.h>
#include <immintrin.h>
using namespace std;using I=__int128_t;using LL=long long;using ULL=unsigned long long;
constexpr int Q=4096,W=1<<28,T=1<<18,MAX=64,CAP=20;
const LL U=4LL*T*T;
struct Pow {array<LL,MAX> lo{},hi{},lo1{},hi1{},hi2{};};
Pow powers[Q+1];bool powready[Q+1]{};
void initpow(int z){if(powready[z])return;powready[z]=true;auto &p=powers[z];p.lo[0]=p.hi[0]=W;for(int j=1;j<MAX;j++){p.lo[j]=p.lo[j-1]*z/Q;p.hi[j]=(p.hi[j-1]*z+Q-1)/Q;}for(int j=0;j<MAX;j++){p.lo1[j]=p.lo[j]*j;p.hi1[j]=p.hi[j]*j;p.hi2[j]=p.hi1[j]*(j+1);}}
struct Mom {LL lo,hi,e;};
Mom moments(const int *h,int n,int z){initpow(z);auto&p=powers[z];LL l=0,u=0,l1=0,u1=0,u2=0;
 for(int j=0;j<n;j++){LL x=h[j];l+=x*p.lo[j];u+=x*p.hi[j];l1+=x*p.lo1[j];u1+=x*p.hi1[j];u2+=x*p.hi2[j];}
 assert(l>0&&u>=l);LL lo=I(T)*l1/u,hi=(I(T)*u1+l-1)/l,s=(I(T)*u2+l-1)/l;return {lo,hi,T*s-lo*lo};}
LL env(Mom a,Mom b,int d){LL dt=b.hi-a.lo;return 4*max(a.e,b.e)+dt*dt-U*d;}
map<pair<int,int>,array<LL,42>> cache;
LL lowmax(int d,int a,int b){auto key=make_pair(a,b);auto it=cache.find(key);if(it!=cache.end())return it->second[d];array<LL,42> v{};array<LL,21> E{};LL cur=LLONG_MIN/4;int h[20];fill(h,h+20,1);for(int e=8;e<=20;e++){cur=max(cur,env(moments(h,e,a),moments(h,e,b),e));E[e]=cur;}for(int j=4;j<=41;j++)v[j]=E[min(20,49-j)];return cache.emplace(key,v).first->second[d];}
bool safe(LL f,int a){return I(f)*(Q-a)*(Q-a)<I(U)*Q*Q;}
struct Vec{__m512i v;};
inline Vec zero(){return {_mm512_setzero_si512()};}
inline Vec operator+(Vec x,Vec y){return {_mm512_add_epi64(x.v,y.v)};}
inline Vec operator-(Vec x,Vec y){return {_mm512_sub_epi64(x.v,y.v)};}
inline Vec vmax(Vec x,Vec y){return {_mm512_max_epi64(x.v,y.v)};}
inline Vec vmin(Vec x,Vec y){return {_mm512_min_epi64(x.v,y.v)};}
inline Vec vmul(Vec x,LL y){return {_mm512_mullo_epi64(x.v,_mm512_set1_epi64(y))};}
inline Vec vdivproposal(Vec x,int y){return {_mm512_cvttpd_epi64(_mm512_mul_pd(_mm512_cvtepi64_pd(x.v),_mm512_set1_pd(1./y)))};}
inline bool nonpos(Vec x){return _mm512_cmp_epi64_mask(x.v,_mm512_setzero_si512(),_MM_CMPINT_LE)==255;}
inline int slo(int n,int k,int t){return max(0,t-(n-k)*CAP);}
inline int shi(int k,int t){return min(t,k*CAP);}
struct Term{int mask,k,c;};
struct Core{int id,p;vector<vector<pair<int,int>>> G;vector<Term> term;vector<int> small;LL expected[47];bool label;};
vector<Core> load(string path){ifstream in(path);int r,n;in>>r>>n;assert(r==5&&n==48);vector<Core>C;for(int i=0;i<n;i++){Core c;int ng,nt,nw;in>>c.id>>c.p>>ng>>nt>>nw;c.label=ng==0;for(int k=0;k<ng;k++){vector<pair<int,int>> q;for(int j=0,x;j<c.p;j++){in>>x;if(x!=j)q.emplace_back(j,x);}if(!q.empty())c.G.push_back(q);}assert(c.G.size()<64);c.term.resize(nt);for(auto&t:c.term)in>>t.mask>>t.k>>t.c;c.small.resize(nw);for(int &x:c.small)in>>x;for(LL&x:c.expected)in>>x;C.push_back(c);}return C;}
struct Band{vector<pair<int,int>> intervals;LL w[8][MAX]{};};
Band bands[42];
void loadweights(string path){ifstream in(path);int d,n;while(in>>d>>n){assert(d>=22&&d<=41&&n<=4);auto&v=bands[d];for(int i=0;i<n;i++){int a,b,t;in>>a>>b>>t;v.intervals.push_back({a,b});for(int k=0;k<2;k++)for(LL&x:v.w[2*i+k])in>>x;}}}
LL choose(int n,int k){LL r=1;for(int i=1;i<=k;i++)r=r*(n-i+1)/i;return r;}
struct alignas(64) Table{Vec s[47];};
// At level n, pair complementary masks using the last free coordinate as the distinguished bit.
vector<Table> F[13];vector<int> masks[13];
Vec V[MAX];
LL cnt[13][47];int ell[12],M,d,p,firstlo,firsthi;const Core*core;
ULL seen=0,bulkpts=0,pointpts=0,fallbackpts=0,nonsimple=0,nodes=0,groups[13],bulk[13],affpasses[13],indpasses[13];
int maxdepth=0;bool fail=false;
ULL refine(int prefix,ULL active){ULL out=0;while(active){int k=__builtin_ctzll(active);active&=active-1;for(auto [i,j]:core->G[k]){if(i>=prefix||j>=prefix){out|=1ULL<<k;break;}if(ell[i]<ell[j])break;if(ell[i]>ell[j])return ~0ULL;}}return out;}
LL count(int i,int rem,ULL active){if(!active)return cnt[p-i][rem];if(i==p)return rem==0;LL v=0;for(int x=slo(p-i,1,rem);x<=shi(1,rem);x++){ell[i]=x+1;ULL a=refine(i+1,active);if(a!=~0ULL)v+=count(i+1,rem-x,a);}return v;}
void prep(int tot){const auto&w=bands[d].w;LL maxv=0,norm=0;for(auto t:core->term)norm+=abs(t.c);for(int e=0;e<MAX;e++){alignas(64) LL z[8]={};for(int r=0;r<8;r++)for(int j=e;j<d;j++)z[r]+=choose(j-e+4,4)*w[r][j];for(LL q:z)maxv=max(maxv,llabs(q));V[e]={_mm512_load_si512(z)};}assert(I(maxv)*norm*(5LL*tot+10)<(I(1)<<62));
 int full=(1<<p)-1,half=1<<(p-1);vector<vector<Term>> ts(half);for(auto t:core->term)ts[t.mask<half?t.mask:full^t.mask].push_back(t);for(int n=1;n<=p;n++){F[n].resize(1<<(n-1));masks[n].clear();}
 for(int m=0;m<half;m++)if(!ts[m].empty()){masks[p].push_back(m);int k=__builtin_popcount((unsigned)m);for(int s=slo(p,k,tot);s<=shi(k,tot);s++){Vec q=zero();for(auto t:ts[m]){int e=t.mask<half?s+k-t.k:M-s-k-t.k;assert(e>=0&&e<MAX);q=q+vmul(V[e],t.c);}F[p][m].s[s]=q;}}
 for(int n=p-1;n>=1;n--){for(int m:masks[n+1])if(masks[n].empty()||masks[n].back()!=m/2)masks[n].push_back(m/2);}
}
void condition(int n,int rem,int x){int child=n-1,t=rem-x;const auto &pm=masks[n];size_t j=0;for(int m:masks[child]){bool a=j<pm.size()&&pm[j]==2*m;if(a)j++;bool b=j<pm.size()&&pm[j]==2*m+1;if(b)j++;assert(a||b);int pc=__builtin_popcount((unsigned)m);int l=slo(child,pc,t),h=shi(pc,t);auto &q=F[child][m];if(a&&b){auto &v=F[n][2*m];auto&w=F[n][2*m+1];for(int s=l;s<=h;s++)q.s[s]=v.s[s]+w.s[s+x];}else if(a){auto &v=F[n][2*m];for(int s=l;s<=h;s++)q.s[s]=v.s[s];}else{auto&w=F[n][2*m+1];for(int s=l;s<=h;s++)q.s[s]=w.s[s+x];}}assert(j==pm.size());}
bool independent(int n,int rem){Vec q=zero();for(int m:masks[n]){int pc=__builtin_popcount((unsigned)m),l=slo(n,pc,rem),h=shi(pc,rem);auto &v=F[n][m];Vec mx=v.s[l];for(int s=l+1;s<=h;s++)mx=vmax(mx,v.s[s]);q=q+mx;}return nonpos(q);}
// Signed affine majorants with per-lane proposed slope; residual maxima are exact.
bool affine(int n,int rem){Vec q=zero(),A[12];for(int i=0;i<n;i++)A[i]=zero();for(int m:masks[n]){int pc=__builtin_popcount((unsigned)m),l=slo(n,pc,rem),h=shi(pc,rem);auto &v=F[n][m];if(l==h){q=q+v.s[l];continue;}Vec b=vdivproposal(v.s[h]-v.s[l],h-l);Vec mx=v.s[l]-vmul(b,l);for(int s=l+1;s<=h;s++)mx=vmax(mx,v.s[s]-vmul(b,s));q=q+mx;for(int a=m;a;a&=a-1){int i=__builtin_ctz((unsigned)a);A[i]=A[i]+b;}}
 // componentwise sort and maximize linear part with exact fixed total and equal caps.
 for(int i=1;i<n;i++)for(int j=i;j>0;j--){Vec a=vmax(A[j],A[j-1]),b=vmin(A[j],A[j-1]);A[j-1]=a;A[j]=b;}
 for(int i=0;i<n&&rem;i++){int x=min(rem,CAP);q=q+vmul(A[i],x);rem-=x;}return nonpos(q);
}
bool checkint(const int*h,int a,int b,int depth){nodes++;maxdepth=max(maxdepth,depth);LL c=lowmax(d,a,b);if(c<=0||safe(env(moments(h,d,a),moments(h,d,b),d)+c,a))return true;if(b-a<=1)return false;int m=(a+b)/2;return checkint(h,a,m,depth+1)&&checkint(h,m,b,depth+1);}
void fallback(){for(int m:core->small){int s=0;while(m){s+=ell[__builtin_ctz((unsigned)m)];m&=m-1;}if(s<3){nonsimple++;return;}}int ss[4096]={};for(int i=0;i<p;i++)for(int m=0;m<(1<<i);m++)ss[m+(1<<i)]=ss[m]+ell[i];int h[MAX]={};for(auto t:core->term){int e=ss[t.mask]-t.k;assert(e>=0&&e<MAX);h[e]+=t.c;}for(int k=0;k<5;k++)for(int j=1;j<MAX;j++)h[j]+=h[j-1];assert(h[0]==1);for(int j=0;j<d;j++)assert(h[j]>=0);for(int j=d;j<MAX;j++)assert(h[j]==0);for(auto [a,b]:bands[d].intervals)if(!checkint(h,a,b,0)){cerr<<"FAIL core "<<core->id<<" M "<<M<<" interval "<<a<<" "<<b<<" lengths";for(int j=0;j<p;j++)cerr<<" "<<ell[j];cerr<<"\n";fail=true;return;}fallbackpts++;}
void point(Vec q){seen++;if(nonpos(q)){pointpts++;return;}fallback();}
void rec(int n,int rem,ULL active){if(fail)return;int i=p-n;++groups[n];
 if(n>=3&&i!=0){if(independent(n,rem)){indpasses[n]++;bulk[n]++;LL k=count(i,rem,active);seen+=k;bulkpts+=k;return;}if(n>=4&&affine(n,rem)){affpasses[n]++;bulk[n]++;LL k=count(i,rem,active);seen+=k;bulkpts+=k;return;}}
 if(n==3){auto&A=F[3];int l=slo(3,1,rem),h=shi(1,rem);for(int x=l;x<=h;x++){ell[i]=x+1;ULL a=active?refine(i+1,active):0;if(a==~0ULL)continue;int t=rem-x;for(int y=slo(2,1,t);y<=shi(1,t);y++){ell[i+1]=y+1;ell[i+2]=t-y+1;if(a&&refine(p,a)==~0ULL)continue;Vec q=zero();for(int m:masks[3])q=q+A[m].s[((m&1)?x:0)+((m&2)?y:0)];point(q);if(fail)return;}}return;}
 if(n==2){for(int x=slo(2,1,rem);x<=shi(1,rem);x++){ell[i]=x+1;ell[i+1]=rem-x+1;if(active&&refine(p,active)==~0ULL)continue;Vec q=zero();for(int m:masks[2])q=q+F[2][m].s[m?x:0];point(q);if(fail)return;}return;}
 int l=slo(n,1,rem),h=shi(1,rem);if(i==0){l=max(l,firstlo-1);h=min(h,firsthi-1);}for(int x=l;x<=h;x++){ell[i]=x+1;ULL a=active?refine(i+1,active):0;if(a==~0ULL)continue;condition(n,rem,x);rec(n-1,rem-x,a);if(fail)return;}
}
int main(int argc,char**argv){assert(argc>=5);auto C=load(argv[1]);loadweights(argv[2]);int id=atoi(argv[3]),mlo=atoi(argv[4]),mhi=argc>=6?atoi(argv[5]):mlo;firstlo=argc>=7?atoi(argv[6]):1;firsthi=argc>=8?atoi(argv[7]):21;assert(27<=mlo&&mlo<=mhi&&mhi<=46);for(const auto&c:C)if(c.id==id){core=&c;p=c.p;for(int i=0;i<=p;i++)for(int s=0;s<47;s++){LL v=0;if(!i)v=s==0;else for(int x=0;x<=min(CAP,s);x++)v+=cnt[i-1][s-x];cnt[i][s]=v;}
 for(M=mlo;M<=mhi;M++){d=M-5;assert(!bands[d].intervals.empty());seen=bulkpts=pointpts=fallbackpts=nonsimple=nodes=0;maxdepth=0;fill(groups,groups+13,0);fill(bulk,bulk+13,0);fill(affpasses,affpasses+13,0);fill(indpasses,indpasses+13,0);auto start=chrono::steady_clock::now();prep(M-p);rec(p,M-p,(1ULL<<c.G.size())-1);double sec=chrono::duration<double>(chrono::steady_clock::now()-start).count();if(fail)return 1;if(firstlo==1&&firsthi==21)assert(seen==ULL(c.expected[M]));assert(seen==bulkpts+pointpts+fallbackpts+nonsimple);cout<<"PASS "<<id<<" "<<M<<" count "<<seen<<" bulk "<<bulkpts<<" point "<<pointpts<<" fallback "<<fallbackpts<<" nonsimple "<<nonsimple<<" nodes "<<nodes<<" depth "<<maxdepth<<" label "<<c.label<<" seconds "<<fixed<<setprecision(3)<<sec<<"\n";for(int n=3;n<=p;n++)cout<<"n "<<n<<" groups "<<groups[n]<<" ind "<<indpasses[n]<<" aff "<<affpasses[n]<<"\n";cout<<flush;}}
}
