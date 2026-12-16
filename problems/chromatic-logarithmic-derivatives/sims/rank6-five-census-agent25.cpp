#include <bits/stdc++.h>
#include <immintrin.h>
using namespace std;using I=__int128_t;using LL=long long;using ULL=unsigned long long;using BITS=__uint128_t;
#ifndef LANES
#define LANES 16
#endif
constexpr int Q=4096,W=1<<28,T=1<<18,MAX=64,CAP=20,P=10;
const LL U=4LL*T*T;
struct Pow {alignas(64) array<LL,MAX> lo{},hi{},lo1{},hi1{},hi2{};};
Pow powers[Q+1];bool powready[Q+1]{};
void initpow(int z){if(powready[z])return;powready[z]=true;auto &p=powers[z];p.lo[0]=p.hi[0]=W;for(int j=1;j<MAX;j++){p.lo[j]=p.lo[j-1]*z/Q;p.hi[j]=(p.hi[j-1]*z+Q-1)/Q;}for(int j=0;j<MAX;j++){p.lo1[j]=p.lo[j]*j;p.hi1[j]=p.hi[j]*j;p.hi2[j]=p.hi1[j]*(j+1);assert(I(p.hi2[j])*28989675<LLONG_MAX);}}
struct Mom {LL lo,hi,e;};
Mom moments(const LL *h,int d,int z){initpow(z);auto&p=powers[z];auto l=_mm512_setzero_si512(),u=l,l1=l,u1=l,u2=l;
 for(int j=0;j<MAX;j+=8){auto x=_mm512_load_si512(h+j);l=_mm512_add_epi64(l,_mm512_mullo_epi64(x,_mm512_load_si512(p.lo.data()+j)));u=_mm512_add_epi64(u,_mm512_mullo_epi64(x,_mm512_load_si512(p.hi.data()+j)));l1=_mm512_add_epi64(l1,_mm512_mullo_epi64(x,_mm512_load_si512(p.lo1.data()+j)));u1=_mm512_add_epi64(u1,_mm512_mullo_epi64(x,_mm512_load_si512(p.hi1.data()+j)));u2=_mm512_add_epi64(u2,_mm512_mullo_epi64(x,_mm512_load_si512(p.hi2.data()+j)));}
 LL a=_mm512_reduce_add_epi64(l),b=_mm512_reduce_add_epi64(u),c=_mm512_reduce_add_epi64(l1),e=_mm512_reduce_add_epi64(u1),f=_mm512_reduce_add_epi64(u2);assert(a>0&&b>=a&&c>=0&&e>=c&&f>=0);LL lo=I(T)*c/b,hi=(I(T)*e+a-1)/a,s=(I(T)*f+a-1)/a;return {lo,hi,T*s-lo*lo};}

LL env(Mom a,Mom b,int d){LL dt=b.hi-a.lo;assert(dt>=0);return 4*max(a.e,b.e)+dt*dt-U*d;}
bool safe(LL f,int a){return I(f)*(Q-a)*(Q-a)<I(U)*Q*Q;}
struct Vec{__m512i v[LANES/8];};
inline Vec zero(){Vec q;for(auto&v:q.v)v=_mm512_setzero_si512();return q;}
inline Vec operator+(Vec x,Vec y){for(int i=0;i<LANES/8;i++)x.v[i]=_mm512_add_epi64(x.v[i],y.v[i]);return x;}
inline Vec operator-(Vec x,Vec y){for(int i=0;i<LANES/8;i++)x.v[i]=_mm512_sub_epi64(x.v[i],y.v[i]);return x;}
inline Vec vmax(Vec x,Vec y){for(int i=0;i<LANES/8;i++)x.v[i]=_mm512_max_epi64(x.v[i],y.v[i]);return x;}
inline Vec vmin(Vec x,Vec y){for(int i=0;i<LANES/8;i++)x.v[i]=_mm512_min_epi64(x.v[i],y.v[i]);return x;}
inline Vec vmul(Vec x,LL y){auto b=_mm512_set1_epi64(y);for(auto&v:x.v)v=_mm512_mullo_epi64(v,b);return x;}
inline Vec vdivproposal(Vec x,int y){for(auto&v:x.v)v=_mm512_cvttpd_epi64(_mm512_mul_pd(_mm512_cvtepi64_pd(v),_mm512_set1_pd(1./y)));return x;}
inline bool nonpos(Vec x){for(auto&v:x.v)if(_mm512_cmp_epi64_mask(v,_mm512_setzero_si512(),_MM_CMPINT_LE)!=255)return false;return true;}
inline int slo(int n,int k,int t){return max(0,t-(n-k)*CAP);}
inline int shi(int k,int t){return min(t,k*CAP);}
struct Term{int mask,k,c;};
struct Core{int id;array<int,10> mult;vector<vector<pair<int,int>>> G;vector<Term> term;LL expected[56];};
vector<Core> load(string path){ifstream in(path);int n;assert(in>>n);assert(n==71);vector<Core>C;for(int i=0;i<n;i++){Core c;int ng,nt;in>>c.id>>ng>>nt;assert(c.id==i);for(auto&x:c.mult)in>>x;assert(accumulate(c.mult.begin(),c.mult.end(),0)==P);for(int k=0;k<ng;k++){vector<pair<int,int>> q;for(int j=0,x;j<P;j++){in>>x;if(x!=j)q.emplace_back(j,x);}if(!q.empty())c.G.push_back(q);}assert(c.G.size()<128);c.term.resize(nt);for(auto&t:c.term)in>>t.mask>>t.k>>t.c;for(LL&x:c.expected)in>>x;C.push_back(c);}return C;}
struct Band{vector<pair<int,int>> intervals;LL w[LANES][MAX]{};};
Band bands[50];
int low(int d){int p=0;for(int z=32;z<3796;z+=32)if(20LL*z*(Q-z)+45LL*z*z<4LL*d*(Q-z)*(Q-z))p=z;else break;return p;}
void loadweights(string path){ifstream in(path);int d,n;while(in>>d>>n){assert(d>=4&&d<=49&&n<=LANES/2&&n>0);auto&v=bands[d];int old=low(d);for(int i=0;i<n;i++){int a,b,t;in>>a>>b>>t;assert(a==old&&a<b);old=b;v.intervals.push_back({a,b});for(int k=0;k<2;k++)for(LL&x:v.w[2*i+k])in>>x;}assert(old==3796);}}
LL choose(int n,int k){LL r=1;for(int i=1;i<=k;i++)r=r*(n-i+1)/i;return r;}
struct alignas(64) Table{Vec s[47];};
vector<Table> F[P+1];vector<int> masks[P+1];
Vec V[MAX];
LL cnt[P+1][22][47];int ell[P],M,d,firstlo,firsthi;bool startgroup[P+1];const Core*core;
ULL seen=0,bulkpts=0,pointpts=0,fallbackpts=0,nodes=0,groups[P+1],bulk[P+1],affpasses[P+1],indpasses[P+1];
int maxdepth=0;bool fail=false;bool useaffine=true;
BITS refine(int prefix,BITS active){BITS out=0;while(active){int k=ULL(active)?__builtin_ctzll(ULL(active)):64+__builtin_ctzll(ULL(active>>64));active&=active-1;for(auto [i,j]:core->G[k]){if(i>=prefix||j>=prefix){out|=BITS(1)<<k;break;}if(ell[i]<ell[j])break;if(ell[i]>ell[j])return ~BITS(0);}}return out;}
inline int lower(int i){return startgroup[i]?1:max(2,ell[i-1]);}
LL count(int i,int rem,BITS active){if(i==P)return rem==0;if(!active)return cnt[i][lower(i)][rem];LL v=0;for(int x=max(lower(i)-1,slo(P-i,1,rem));x<=shi(1,rem);x++){ell[i]=x+1;BITS a=refine(i+1,active);if(a!=~BITS(0))v+=count(i+1,rem-x,a);}return v;}
void prep(int tot){const auto&w=bands[d].w;LL maxv=0,norm=0;for(auto t:core->term)norm+=abs(t.c);for(int e=0;e<MAX;e++){alignas(64) LL z[LANES]={};for(int r=0;r<LANES;r++){I s=0;for(int j=e;j<d;j++)s+=I(choose(j-e+5,5))*w[r][j];assert(s>=LLONG_MIN&&s<=LLONG_MAX);z[r]=s;maxv=max(maxv,llabs(z[r]));}for(int r=0;r<LANES/8;r++)V[e].v[r]=_mm512_load_si512(z+8*r);}assert(I(maxv)*norm<(I(1)<<60));useaffine=I(maxv)*norm*(6LL*tot+10)<(I(1)<<62);
 int full=(1<<P)-1,half=1<<(P-1);vector<vector<Term>> ts(half);for(auto t:core->term)ts[t.mask<half?t.mask:full^t.mask].push_back(t);for(int n=1;n<=P;n++){F[n].resize(1<<(n-1));masks[n].clear();}
 for(int m=0;m<half;m++)if(!ts[m].empty()){masks[P].push_back(m);int k=__builtin_popcount((unsigned)m);for(int s=slo(P,k,tot);s<=shi(k,tot);s++){Vec q=zero();for(auto t:ts[m]){int e=t.mask<half?s+k-t.k:M-s-k-t.k;assert(e>=0&&e<MAX);q=q+vmul(V[e],t.c);}F[P][m].s[s]=q;}}
 for(int n=P-1;n>=1;n--){for(int m:masks[n+1])if(masks[n].empty()||masks[n].back()!=m/2)masks[n].push_back(m/2);}
}
void condition(int n,int rem,int x){int child=n-1,t=rem-x;const auto &pm=masks[n];size_t j=0;for(int m:masks[child]){bool a=j<pm.size()&&pm[j]==2*m;if(a)j++;bool b=j<pm.size()&&pm[j]==2*m+1;if(b)j++;assert(a||b);int pc=__builtin_popcount((unsigned)m);int l=slo(child,pc,t),h=shi(pc,t);auto &q=F[child][m];if(a&&b){auto &v=F[n][2*m];auto&w=F[n][2*m+1];for(int s=l;s<=h;s++)q.s[s]=v.s[s]+w.s[s+x];}else if(a){auto &v=F[n][2*m];for(int s=l;s<=h;s++)q.s[s]=v.s[s];}else{auto&w=F[n][2*m+1];for(int s=l;s<=h;s++)q.s[s]=w.s[s+x];}}assert(j==pm.size());}
bool independent(int n,int rem){Vec q=zero();for(int m:masks[n]){int pc=__builtin_popcount((unsigned)m),l=slo(n,pc,rem),h=shi(pc,rem);auto &v=F[n][m];Vec mx=v.s[l];for(int s=l+1;s<=h;s++)mx=vmax(mx,v.s[s]);q=q+mx;}return nonpos(q);}
// Signed affine majorants with per-lane proposed slope; residual maxima are exact.
bool affine(int n,int rem){Vec q=zero(),A[P];for(int i=0;i<n;i++)A[i]=zero();for(int m:masks[n]){int pc=__builtin_popcount((unsigned)m),l=slo(n,pc,rem),h=shi(pc,rem);auto &v=F[n][m];if(l==h){q=q+v.s[l];continue;}Vec b=vdivproposal(v.s[h]-v.s[l],h-l);Vec mx=v.s[l]-vmul(b,l);for(int s=l+1;s<=h;s++)mx=vmax(mx,v.s[s]-vmul(b,s));q=q+mx;for(int a=m;a;a&=a-1){int i=__builtin_ctz((unsigned)a);A[i]=A[i]+b;}}
 for(int i=1;i<n;i++)for(int j=i;j>0;j--){Vec a=vmax(A[j],A[j-1]),b=vmin(A[j],A[j-1]);A[j-1]=a;A[j]=b;}
 for(int i=0;i<n&&rem;i++){int x=min(rem,CAP);q=q+vmul(A[i],x);rem-=x;}return nonpos(q);
}
bool checkint(const LL*h,int a,int b,Mom A,Mom B,int depth){nodes++;maxdepth=max(maxdepth,depth);if(safe(env(A,B,d),a))return true;if(b-a<=1)return false;int m=(a+b)/2;Mom C=moments(h,d,m);return checkint(h,a,m,A,C,depth+1)&&checkint(h,m,b,C,B,depth+1);}
alignas(64) LL poly[8][128],hp[MAX];int oldprefix[P-3];bool oldvalid=false;
void rebuild(){constexpr int K=P-3;if(!oldvalid||!equal(ell,ell+K,oldprefix)){int ss[1<<K]={};for(int i=0;i<K;i++)for(int m=0;m<(1<<i);m++)ss[m+(1<<i)]=ss[m]+ell[i];for(auto &row:poly)fill(row,row+128,0);for(auto t:core->term){int m=t.mask>>K,e=ss[t.mask&((1<<K)-1)]+__builtin_popcount(unsigned(m))-t.k;assert(e>=0&&e<MAX);poly[m][64+e]+=t.c;}for(auto&row:poly){LL a[6]={};for(int j=64;j<128;j++){a[0]+=row[j];for(int k=1;k<6;k++)a[k]+=a[k-1];row[j]=a[5];}}copy(ell,ell+K,oldprefix);oldvalid=true;}
 int shift[8]={};for(int m=1;m<8;m++)shift[m]=shift[m&(m-1)]+ell[K+__builtin_ctz(unsigned(m))]-1;
 for(int j=0;j<MAX;j+=8){auto q=_mm512_setzero_si512();for(int m=0;m<8;m++){assert(64+j-shift[m]>=0&&64+j-shift[m]+7<128);q=_mm512_add_epi64(q,_mm512_loadu_si512(poly[m]+64+j-shift[m]));}_mm512_store_si512(hp+j,q);}
}
void fallback(){rebuild();
#ifdef DIAGNOSTIC
int ss[1<<P]={};for(int i=0;i<P;i++)for(int m=0;m<(1<<i);m++)ss[m+(1<<i)]=ss[m]+ell[i];LL h[MAX]={};for(auto t:core->term)h[ss[t.mask]-t.k]+=t.c;{LL a[6]={};for(int j=0;j<MAX;j++){a[0]+=h[j];for(int k=1;k<6;k++)a[k]+=a[k-1];h[j]=a[5];}}if(!equal(h,h+MAX,hp)){cerr<<"mismatch M "<<M<<" lengths";for(int x:ell)cerr<<" "<<x;cerr<<"\n";for(int j=0;j<MAX;j++)if(h[j]!=hp[j])cerr<<j<<" "<<h[j]<<" "<<hp[j]<<"\n";abort();}
#endif
assert(hp[0]==1);LL total=0;for(int j=0;j<d;j++){assert(hp[j]>=0);total+=hp[j];}assert(total<=choose(M,6));for(int j=d;j<MAX;j++)assert(hp[j]==0);for(auto [a,b]:bands[d].intervals)if(!checkint(hp,a,b,moments(hp,d,a),moments(hp,d,b),0)){cerr<<"FAIL core "<<core->id<<" M "<<M<<" interval "<<a<<" "<<b<<" lengths";for(int j=0;j<P;j++)cerr<<" "<<ell[j];cerr<<"\n";fail=true;return;}fallbackpts++;}

void point(Vec q){seen++;if(nonpos(q)){pointpts++;return;}fallback();}
void rec(int n,int rem,BITS active){if(fail)return;int i=P-n;++groups[n];if(!cnt[i][lower(i)][rem])return;
 if(n>=3&&i!=0&&M<30){if(independent(n,rem)){indpasses[n]++;bulk[n]++;LL k=count(i,rem,active);seen+=k;bulkpts+=k;return;}if(n>=4&&useaffine&&affine(n,rem)){affpasses[n]++;bulk[n]++;LL k=count(i,rem,active);seen+=k;bulkpts+=k;return;}}
 if(n==3){auto&A=F[3];assert(masks[3]==vector<int>({0,1,2,3}));int l=max(lower(i)-1,slo(3,1,rem)),h=shi(1,rem);for(int x=l;x<=h;x++){ell[i]=x+1;BITS a=active?refine(i+1,active):0;if(a==~BITS(0))continue;int t=rem-x;Vec u=A[0].s[0]+A[1].s[x];for(int y=max(lower(i+1)-1,slo(2,1,t));y<=shi(1,t);y++){ell[i+1]=y+1;ell[i+2]=t-y+1;if(ell[i+2]<lower(i+2))continue;if(a&&refine(P,a)==~BITS(0))continue;Vec q=u+A[2].s[y]+A[3].s[x+y];point(q);if(fail)return;}}return;}
 int l=max(lower(i)-1,slo(n,1,rem)),h=shi(1,rem);if(i==0){l=max(l,firstlo-1);h=min(h,firsthi-1);}for(int x=l;x<=h;x++){ell[i]=x+1;BITS a=active?refine(i+1,active):0;if(a==~BITS(0))continue;condition(n,rem,x);rec(n-1,rem-x,a);if(fail)return;}
}
int main(int argc,char**argv){assert(argc>=6);auto C=load(argv[1]);loadweights(argv[2]);int id=atoi(argv[3]),mlo=atoi(argv[4]),mhi=atoi(argv[5]);firstlo=argc>=7?atoi(argv[6]):1;firsthi=argc>=8?atoi(argv[7]):21;assert(10<=mlo&&mlo<=mhi&&mhi<=55);for(const auto&c:C)if(c.id==id){core=&c;int at=0;fill(startgroup,startgroup+P+1,false);for(int k:c.mult)if(k){startgroup[at]=true;at+=k;}assert(at==P);startgroup[P]=true;
 for(int i=P;i>=0;i--)for(int lo=1;lo<=21;lo++)for(int s=0;s<47;s++){LL v=0;if(i==P)v=s==0;else for(int x=lo-1;x<=min(CAP,s);x++)v+=cnt[i+1][startgroup[i+1]?1:max(2,x+1)][s-x];cnt[i][lo][s]=v;}
 for(M=mlo;M<=mhi;M++){d=M-6;if(!c.expected[M]){cout<<"PASS "<<id<<" "<<M<<" count 0\n";continue;}assert(!bands[d].intervals.empty());seen=bulkpts=pointpts=fallbackpts=nodes=0;maxdepth=0;oldvalid=false;fill(groups,groups+P+1,0);fill(bulk,bulk+P+1,0);fill(affpasses,affpasses+P+1,0);fill(indpasses,indpasses+P+1,0);auto start=chrono::steady_clock::now();prep(M-P);rec(P,M-P,(BITS(1)<<c.G.size())-1);double sec=chrono::duration<double>(chrono::steady_clock::now()-start).count();if(fail)return 1;if(firstlo==1&&firsthi==21)assert(seen==ULL(c.expected[M]));assert(seen==bulkpts+pointpts+fallbackpts);cout<<"PASS "<<id<<" "<<M<<" count "<<seen<<" bulk "<<bulkpts<<" point "<<pointpts<<" fallback "<<fallbackpts<<" nodes "<<nodes<<" depth "<<maxdepth<<" seconds "<<fixed<<setprecision(3)<<sec<<"\n";for(int n=3;n<=P;n++)cout<<"n "<<n<<" groups "<<groups[n]<<" ind "<<indpasses[n]<<" aff "<<affpasses[n]<<"\n";cout<<flush;}}
}
