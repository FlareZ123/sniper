#include <bits/stdc++.h>
#include <immintrin.h>
using namespace std;using I=__int128_t;using LL=long long;using ULL=unsigned long long;using BITS=__uint128_t;
constexpr int Q=4096,W=1<<28,T=1<<18,MAX=64;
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
struct Term{int mask,k,c;};
vector<Term> terms(int v,vector<pair<int,int>> const&E){int p=E.size(),N=1<<p;vector<array<int,7>>F(N);for(int m=0;m<N;m++){int par[10];iota(par,par+v,0);auto root=[&](int u){while(par[u]!=u)u=par[u];return u;};int r=0;for(int s=m;s;s&=s-1){auto [u,w]=E[__builtin_ctz(unsigned(s))];u=root(u);w=root(w);if(u!=w)par[u]=w,++r;}int k=__builtin_popcount(unsigned(m))-r;int c=1;for(int j=0;j<=k;j++){F[m][j]=j%2?-c:c;c=c*(k-j)/(j+1);}}
 for(int i=0;i<p;i++)for(int m=0;m<N;m++)if(m>>i&1)for(int j=0;j<7;j++)F[m][j]-=F[m^(1<<i)][j];vector<Term>T;for(int m=0;m<N;m++)for(int j=0;j<7;j++)if(F[m][j])T.push_back({m,j,F[m][j]});return T;}
LL choose(int n,int k){LL r=1;for(int i=1;i<=k;i++)r=r*(n-i+1)/i;return r;}
int low(int d){int p=0;for(int z=32;z<3796;z+=32)if(20LL*z*(Q-z)+45LL*z*z<4LL*d*(Q-z)*(Q-z))p=z;else break;return p;}
ULL nodes=0;int maxdepth=0;bool checkint(const LL*h,int d,int a,int b,Mom A,Mom B,int depth){nodes++;maxdepth=max(maxdepth,depth);if(safe(env(A,B,d),a))return true;if(b-a<=1)return false;int m=(a+b)/2;Mom C=moments(h,d,m);return checkint(h,d,a,m,A,C,depth+1)&&checkint(h,d,m,b,C,B,depth+1);}
alignas(64) LL poly[8][128],hp[MAX];
int extras[3],marks[3];int p,k;ULL countk[4],mcounts[56];bool fail=false;
void checkprofile(int total){int d=p+total-6,M=d+6;int shift[8]={};for(int m=1;m<(1<<k);m++)shift[m]=shift[m&(m-1)]+extras[__builtin_ctz(unsigned(m))];for(int j=0;j<MAX;j+=8){auto q=_mm512_setzero_si512();for(int m=0;m<(1<<k);m++)q=_mm512_add_epi64(q,_mm512_loadu_si512(poly[m]+64+j-shift[m]));_mm512_store_si512(hp+j,q);}assert(hp[0]==1);LL totalh=0;for(int j=0;j<d;j++){assert(hp[j]>=0);totalh+=hp[j];}assert(totalh<=choose(M,6));for(int j=d;j<MAX;j++)assert(hp[j]==0);int a=low(d),b=3796;if(!checkint(hp,d,a,b,moments(hp,d,a),moments(hp,d,b),0)){cerr<<"FAIL M "<<M<<" marks";for(int i=0;i<k;i++)cerr<<" "<<marks[i]<<":"<<extras[i];cerr<<"\n";fail=true;return;}countk[k]++;mcounts[M]++;}
void extend(int i,int sum){if(fail)return;if(i==k){checkprofile(sum);return;}for(int x=1;x<=20&&p+sum+x+k-i-1<=55;x++){extras[i]=x;extend(i+1,sum+x);if(fail)return;}}
void subset(vector<Term> const&T,int m){k=__builtin_popcount(unsigned(m));int j=0;for(int s=m;s;s&=s-1)marks[j++]=__builtin_ctz(unsigned(s));for(auto&row:poly)fill(row,row+128,0);for(auto t:T){int b=0;for(int i=0;i<k;i++)if(t.mask>>marks[i]&1)b|=1<<i;int e=__builtin_popcount(unsigned(t.mask))-t.k;assert(e>=0&&e<MAX);poly[b][64+e]+=t.c;}for(int b=0;b<(1<<k);b++){LL a[6]={};for(int j=64;j<128;j++){a[0]+=poly[b][j];for(int i=1;i<6;i++)a[i]+=a[i-1];poly[b][j]=a[5];}}extend(0,0);}
int main(int argc,char**argv){assert(argc==4);ifstream in(argv[1]);int n,v;in>>n>>v>>p;int from=atoi(argv[2]),to=atoi(argv[3]);for(int id=0;id<n;id++){vector<pair<int,int>> E(p);for(auto&[u,w]:E)in>>u>>w;if(id<from||id>=to)continue;auto T=terms(v,E);LL norm=0;for(auto t:T)norm+=abs(t.c);assert(I(norm)*choose(68,5)<(I(1)<<60));vector<int> bundle;map<pair<int,int>,int> mult;for(int i=0;i<p;i++)mult[E[i]]|=1<<i;for(auto [e,m]:mult)if(__builtin_popcount(unsigned(m))>=2)bundle.push_back(m);fill(countk,countk+4,0);fill(mcounts,mcounts+56,0);nodes=0;maxdepth=0;for(int m=0;m<(1<<p);m++)if(__builtin_popcount(unsigned(m))<=3){bool ok=true;for(int b:bundle)if(__builtin_popcount(unsigned(b&~m))>1){ok=false;break;}if(!ok)continue;subset(T,m);if(fail)return 1;}cout<<"PASS "<<v<<" "<<id<<" counts";for(auto x:countk)cout<<" "<<x;cout<<" nodes "<<nodes<<" depth "<<maxdepth<<" bands";for(int M=p;M<=55;M++)cout<<" "<<mcounts[M];cout<<endl;}}
