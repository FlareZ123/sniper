// Exact interval covering for periodic square loss via coefficient envelopes and factor partitions.
// Compile with -DNFACTORS=6 (or another supported n). Floating point proposes test points only.
#include <array>
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <unordered_map>
using I=int64_t; using Z=__int128_t;
#ifndef NFACTORS
#define NFACTORS 6
#endif
constexpr int N=NFACTORS, MASK=(1<<N)-1, KMAX=N/2;
static_assert(N>=3&&N<=10);
constexpr I S=I(1)<<40; constexpr int NUM=N*N+(N%2), DEN=2*N*N;
constexpr I choose(int n,int k){if(k<0||k>n)return 0;I r=1;for(int j=1;j<=k;j++)r=r*(n-j+1)/j;return r;}
int pop(int x){return __builtin_popcount(unsigned(x));}
int lowbit(int x){return __builtin_ctz(unsigned(x));}
struct C{I x,y;};
C operator+(C a,C b){return {a.x+b.x,a.y+b.y};}
C mul(C a,C b){return {I((Z(a.x)*b.x-Z(a.y)*b.y)/S),I((Z(a.x)*b.y+Z(a.y)*b.x)/S)};}
I normceil(C a){Z n=Z(a.x)*a.x+Z(a.y)*a.y;I k=I(sqrtl((long double)n));while(Z(k)*k<n)++k;while(k>0&&Z(k-1)*(k-1)>=n)--k;return k;}
I cmul(I a,I b){assert(a>=0&&b>=0);return I((Z(a)*b+S-1)/S);}
I cdiv(Z a,I b){assert(a>=0&&b>0);return I((a+b-1)/b);}
C unit(int q,I t){assert(0<=q&&q<4&&0<=t&&t<=S);Z den=Z(S)*S+Z(t)*t;C p{I(Z(S)*(Z(S)*S-Z(t)*t)/den),I(2*Z(S)*S*t/den)};while(q--)p={-p.y,p.x};return p;}
struct R{int q;I lo,hi;};
using Box=std::array<R,N-1>;
struct Ang{I lo,hi;};
// 3.14159265358979 < pi < 3.14159265358980, e.g. Machin plus alternating series.
constexpr I PI_LO=I(Z(314159265358979LL)*S/100000000000000LL);
constexpr I PI_HI=I((Z(314159265358980LL)*S+99999999999999LL)/100000000000000LL);
std::unordered_map<I,Ang> acache;
I atan_small(I t){assert(0<=t&&t<=S/2);I t2=I(Z(t)*t/S),p=t,a=0;for(int j=0;j<20;j++){a+=(j%2?-1:1)*(p/(2*j+1));p=I(Z(p)*t2/S);}return a;}
Ang atan_bounds(I t){auto it=acache.find(t);if(it!=acache.end())return it->second;Ang r;
 if(t<=S/2){I a=atan_small(t);r={a-100,a+100};}
 else {I u=I(Z(S)*(S-t)/(S+t)),a=atan_small(u);r={PI_LO/4-a-102,(PI_HI+3)/4-a+102};}
 acache.emplace(t,r);return r;}
Ang angle(int q,I t){auto a=atan_bounds(t);return {q*PI_LO/2+2*a.lo,(q*PI_HI+1)/2+2*a.hi};}
bool impossible(const Box& box){for(int i=0;i<N-2;i++)if(box[i].q==box[i+1].q&&box[i].lo>box[i+1].hi)return true;
 std::array<Ang,N> th{};th[0]={0,0};for(int i=1;i<N;i++){const auto& r=box[i-1];th[i]={angle(r.q,r.lo).lo,angle(r.q,r.hi).hi};}
 // Canonical orientation: the wrapping gap is largest, and the first internal gap
 // does not exceed the last internal gap. Rotation and reflection allow this.
 I wrap=2*PI_HI-th[N-1].lo;for(int i=0;i<N-1;i++)if(th[i+1].lo-th[i].hi>wrap)return true;
 if(th[1].lo>th[N-1].hi-th[N-2].lo)return true;
 return false;
}
I lower(const std::array<I,N>& D,int n){if(n==1)return S;if(n==2)return 2*S;
 I sigma=I((n*n+n%2)/2)*S;I sum=0;for(int j=1;j<n;j++)sum+=D[j];if(sum<=2*S)return sigma;
 std::array<I,N> U{};U[1]=D[1];for(int j=2;j<n;j++){I u=j*D[j];for(int k=1;k<j;k++)u+=cmul(D[k],U[j-k]);U[j]=std::min(n*S,u);}
 I L=std::max(n*S,I(2*Z(n)*n*S*S/(n*S+D[1])));
 for(int l=1;l<n;l++){I v=n*(l+1)*S;for(int j=1;j<=l;j++)v-=2*(l+1-j)*U[j];L=std::max(L,v);}
 I t=cdiv(D[1],n),v=std::max(I(0),(n*S-U[2])/(2*n)-cmul(t,t));
 L=std::max(L,I(2*Z(n)*S*S/(S+t)+Z(n)*v*S*S/(Z(S+t)*(S+t))));
 const int ab[][2]={{20,10},{16,8},{20,15},{24,12},{25,20},{28,16},{30,20},{24,20},{18,12},{18,18}};
 for(auto& p:ab){I a=p[0],b=p[1],c0=160*a-4*a*a+4*a*b-2*b*b,c1=160*b-8*a*b+4*a*a+3*b*b,c2=4*a*b-2*b*b,c3=b*b;I v=n*c0*S-std::abs(c1)*U[1]-std::abs(c2)*U[2]-std::abs(c3)*(n>3?U[3]:n*S);if(v>0)L=std::max(L,v/800);}
 return std::min(sigma,L);
}
// Cached midpoint elementary symmetric sums for arbitrary subsets. An entry
// e_j(mask) has scaled Euclidean rounding error <= 5*j*choose(pop(mask),j).
struct Mid{
 std::array<C,N> u,lo,hi;std::array<I,N> delta;
 std::array<std::array<C,KMAX+1>,MASK+1> e{};
 std::array<unsigned char,MASK+1> built{};
 Mid(const Box& box){u[0]=lo[0]=hi[0]={S,0};delta[0]=0;for(int i=1;i<N;i++){auto r=box[i-1];u[i]=unit(r.q,(r.lo+r.hi)/2);lo[i]=unit(r.q,r.lo);hi[i]=unit(r.q,r.hi);delta[i]=r.hi-r.lo+1;}e[0][0]={S,0};built[0]=1;}
 void build(int mask){if(built[mask])return;int i=lowbit(mask),m=mask^(1<<i);build(m);e[mask][0]={S,0};for(int j=1;j<=std::min(KMAX,pop(mask));j++)e[mask][j]=e[m][j]+mul(u[i],e[m][j-1]);built[mask]=1;}
 I en(int mask,int j){if(j==0)return S;if(j>pop(mask))return 0;build(mask);return std::min(choose(pop(mask),j)*S,normceil(e[mask][j])+5*j*choose(pop(mask),j));}
 I direct(int mask){int n=pop(mask);if(n<=2)return n*S;
 std::array<I,KMAX+1> E{};E[0]=S;for(int m=mask;m;m&=m-1){int i=lowbit(m);for(int j=n/2;j>=1;j--)E[j]+=cmul(delta[i],E[j-1]);}
 std::array<I,N> D{};for(int j=1;j<=n/2;j++){I d=en(mask,j);for(int m=mask;m;m&=m-1){int i=lowbit(m);d+=cmul(delta[i],en(mask^(1<<i),j-1));}for(int r=2;r<=j;r++)d+=choose(n-r,j-r)*E[r];D[j]=D[n-j]=std::min(choose(n,j)*S,d);}
 return lower(D,n);
 }
};
I dotupper(C a,C b){return I((Z(a.x)*b.x+Z(a.y)*b.y)/S)+6;}
I test(const Box& box,const Mid& mid,int q,I t,I best){C v=unit(q,t);Z B=0;I z=dotupper(v,{S,0});if(z>=S)return best;B+=(2*Z(S)*S+S-z-1)/(S-z);
 for(int i=1;i<N;i++){const auto& r=box[i-1];if(q==r.q&&r.lo<=t&&t<=r.hi)return best;z=std::max(dotupper(v,mid.lo[i]),dotupper(v,mid.hi[i]));if(z>=S)return best;B+=(2*Z(S)*S+S-z-1)/(S-z);if(B>=best)return best;}
 return I(B);
}
uint64_t prune=0,bydirect=0,bypart=0;
bool accepted(const Box& box){if(impossible(box)){++prune;return true;}
 Mid mid(box);I direct=mid.direct(MASK),best=N*N*S;
 if(Z(NUM)*best<=Z(DEN)*direct){++bydirect;return true;}
 const long double pi=acosl(-1.L),quarter=pi/2;std::array<long double,N+1> th{};for(int i=1;i<N;i++){auto r=box[i-1];th[i]=r.q*quarter+2*atanl((long double)((r.lo+r.hi)/2)/S);}std::sort(th.begin(),th.begin()+N);th[N]=2*pi;
 std::array<int,N> idx{};for(int i=0;i<N;i++)idx[i]=i;std::sort(idx.begin(),idx.end(),[&](int a,int b){return th[a+1]-th[a]>th[b+1]-th[b];});
 for(int i:idx){if(th[i+1]==th[i])continue;for(long double f:{.5L,.333333333333333333L,.666666666666666667L}){long double a=th[i]+f*(th[i+1]-th[i]);int q=std::clamp(int(a/quarter),0,3);I t=std::clamp(I(llroundl(S*tanl((a-q*quarter)/2))),I(0),S);best=test(box,mid,q,t,best);if(Z(NUM)*best<=Z(DEN)*direct){++bydirect;return true;}}}
 // The best actual midpoint curvature location (via derivative bisection) is also
 // a useful proposal; it is independently bounded at exact rational v by test().
 for(int i:idx){long double a=th[i],b=th[i+1];if(b-a<1e-10L)continue;
 for(int j=0;j<10;j++){long double m=(a+b)/2,der=0;for(int k=0;k<N;k++){long double s=sinl((m-th[k])/2),c=cosl((m-th[k])/2);der-=c/(s*s*s);}if(der<0)a=m;else b=m;}
 long double v=(a+b)/2;int q=std::clamp(int(v/quarter),0,3);I t=std::clamp(I(llroundl(S*tanl((v-q*quarter)/2))),I(0),S);best=test(box,mid,q,t,best);if(Z(NUM)*best<=Z(DEN)*direct){++bydirect;return true;}}
 // Partition bound: c(PQ)>=c(P)+c(Q), and every factor is again a sine product.
 // Before the full subset DP, test the most promising n-1 and balanced splits.
 std::array<I,MASK+1> L{};L[MASK]=direct;
 auto get=[&](int m){if(!L[m]&&m)L[m]=mid.direct(m);return L[m];};
 for(int i=0;i<N;i++)if(Z(NUM)*best<=Z(DEN)*(S+get(MASK^(1<<i)))){++bypart;return true;}
 for(int m=1;m<MASK;m++)if((m&1)&&pop(m)>=2&&pop(MASK^m)>=2){if(Z(NUM)*best<=Z(DEN)*(get(m)+get(MASK^m))){++bypart;return true;}}
 for(int m=1;m<MASK;m++){get(m);for(int p=(m-1)&m;p;p=(p-1)&m)if(p&(m&-m))L[m]=std::max(L[m],L[p]+L[m^p]);}
 for(int m=1;m<MASK;m++)if(m&1){if(Z(NUM)*best<=Z(DEN)*(L[m]+L[MASK^m])){++bypart;return true;}}
 return false;
}
struct Node{Box box;int depth;};
uint64_t total=0,passed=0;int maxdepth=0,tuples=0;
void run_tuple(const Box& initial){std::vector<Node> st{{initial,0}};uint64_t start=total;int md=0;++tuples;
 while(!st.empty()){auto [box,dep]=st.back();st.pop_back();++total;md=std::max(md,dep);maxdepth=std::max(maxdepth,dep);
  if(accepted(box)){++passed;continue;}
  int k=0;for(int i=1;i<N-1;i++)if(box[i].hi-box[i].lo>box[k].hi-box[k].lo)k=i;
  if(box[k].hi-box[k].lo<=1){fprintf(stderr,"UNRESOLVED depth=%d\n",dep);for(auto r:box)fprintf(stderr,"%d %lld %lld\n",r.q,(long long)r.lo,(long long)r.hi);std::exit(1);}
  I m=(box[k].hi+box[k].lo)/2;Node l{box,dep+1},r{box,dep+1};l.box[k].hi=m;r.box[k].lo=m;st.push_back(r);st.push_back(l);
  if(total%1000000==0)fprintf(stderr,"progress tuple=%d total=%llu depth=%d stack=%zu\n",tuples,(unsigned long long)total,maxdepth,st.size());
 }
 for(auto r:initial)printf("%d",r.q);printf(" nodes=%llu depth=%d cumulative=%llu\n",(unsigned long long)(total-start),md,(unsigned long long)total);fflush(stdout);
}
void tuples_rec(Box& b,int i,int q){if(i==N-1){run_tuple(b);return;}for(int k=q;k<4;k++){b[i]={k,0,S};tuples_rec(b,i+1,k);}}
int main(int argc,char**argv){Box b{};if(argc==N){for(int i=0;i<N-1;i++){int q=atoi(argv[i+1]);assert(0<=q&&q<4&&(i==0||b[i-1].q<=q));b[i]={q,0,S};}run_tuple(b);}else{assert(argc==1);tuples_rec(b,0,0);}
 printf("PASS n=%d ratio=%d/%d tuples=%d nodes=%llu leaves=%llu maxdepth=%d canonical_prunes=%llu direct=%llu partition=%llu\n",N,NUM,DEN,tuples,(unsigned long long)total,(unsigned long long)passed,maxdepth,(unsigned long long)prune,(unsigned long long)bydirect,(unsigned long long)bypart);
}
