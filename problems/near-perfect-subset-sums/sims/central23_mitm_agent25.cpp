#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
#include <immintrin.h>
#include <omp.h>
using namespace std;
using I=__uint128_t;
using W=uint64_t;
constexpr int Q=23, MD=12, ME=9+MD;
struct Word {array<uint8_t,ME> x{};};
using V=array<uint16_t,MD>;
int mod(int x,int p){x%=p;return x<0?x+p:x;}
int power(int a,int n,int p){int z=1;for(;n;n>>=1,a=a*a%p)if(n&1)z=z*a%p;return z;}
int inv(int a,int p){a=mod(a,p);assert(a);return power(a,p-2,p);}
struct Pole{int x,d,c,l,q;array<int,Q>f{},a{},a2{};};
struct Test {
 int p,w,d;vector<Pole> poles;
 Test(int P,int g,int t,const vector<int>&D):p(P),d(D.size()){
  assert((p-1)%Q==0);for(int i=2;i*i<=p;++i)assert(p%i);
  w=power(g,(p-1)/Q*t,p);assert(w!=1&&power(w,Q,p)==1);
  auto W0=[&](int a){return power(w,mod(a,Q),p);};int cnt[Q]{};for(int x:D)++cnt[x];
  for(int x=0;x<Q;++x)if(cnt[x]){Pole h{};h.x=x;h.d=cnt[x];assert(h.d<=3);h.c=W0(16*x);for(int a=0;a<Q;++a)if(a!=x){int f=mod(1-W0(a-x),p),u=W0(a-x)*inv(f,p)%p;h.f[a]=f;h.a[a]=u;h.a2[a]=u*u%p;if(cnt[a]){h.c=h.c*power(inv(f,p),cnt[a],p)%p;h.l=mod(h.l-cnt[a]*u,p);h.q=mod(h.q-cnt[a]*h.a2[a],p);}}poles.push_back(h);}
 }
 V vec(const Word &X,int n,bool prefix)const{
  V v{};int j=0;
  for(const Pole &h:poles){int c=prefix?h.c:1,l=prefix?h.l:0,q=prefix?h.q:0;
   for(int i=0;i<n;++i){int x=X.x[i];c=c*h.f[x]%p;l+=h.a[x];q+=h.a2[x];}l%=p;q%=p;
   if(prefix){if(h.d==1)v[j++]=2*c%p;else if(h.d==2){v[j++]=c*mod(11+2*l,p)%p;v[j++]=2*c%p;}else {v[j++]=c*mod(-361+11*l+l*l-q,p)%p;v[j++]=c*mod(11+2*l,p)%p;v[j++]=c;}}
   else{v[j++]=c;if(h.d>=2)v[j++]=c*l%p;if(h.d==3)v[j++]=c*mod(l*l-q,p)%p;}
  }assert(j==d);return v;
 }
 bool good(const Word&A,int na,const Word&B,int nb)const{auto u=vec(A,na,true),v=vec(B,nb,false);int s=0;for(int j=0;j<d;++j)s+=u[j]*v[j];return s%p==0;}
 bool direct(const Word&A,int na,const Word&B,int nb,const vector<int>&D)const{int n[Q];fill(n,n+Q,3);for(int x:D)--n[x];for(int j=0;j<na;++j)++n[A.x[j]];for(int j=0;j<nb;++j)++n[B.x[j]];int dp[40]{};dp[0]=1;for(int x=0;x<Q;++x){int a=power(w,x,p);for(int j=0;j<n[x];++j)for(int k=39;k>0;--k)dp[k]=(dp[k]+a*dp[k-1])%p;}return !dp[39];}
};
void gen(const vector<int>&L,int n,int i,int lo,Word&X,vector<Word>&out){if(i==n){out.push_back(X);return;}for(int k=lo;k<int(L.size());++k){X.x[i]=L[k];gen(L,n,i+1,k,X,out);}}
void genp(const vector<int>&L,int n,int i,int lo,Word&X,vector<vector<Word>>&out){if(i==n){out[lo].push_back(X);return;}for(int k=lo;k<int(L.size());++k){X.x[i]=L[k];genp(L,n,i+1,k,X,out);}}
void genD(int d,int i,int lo,int sum,vector<int>&D,vector<vector<int>>&out){if(i==d){if(sum%Q)return;for(int u=2;u<Q;++u){vector<int>E;for(int x:D)E.push_back(u*x%Q);sort(E.begin(),E.end());if(E<D)return;}out.push_back(D);return;}for(int x=lo;x<Q;++x){if(i>=3&&D[i-3]==x)continue;D[i]=x;genD(d,i+1,x,sum+x,D,out);}}
W choose(int n,int k){I a=1;for(int i=1;i<=k;++i)a=a*(n-i+1)/i;return W(a);}
inline __m256i zeros47(__m256i s){const auto recip=_mm256_set1_epi16(65536/47),p=_mm256_set1_epi16(47),zero=_mm256_setzero_si256();auto q=_mm256_mulhi_epu16(s,recip);auto r=_mm256_sub_epi16(s,_mm256_mullo_epi16(q,p));return _mm256_or_si256(_mm256_cmpeq_epi16(r,zero),_mm256_cmpeq_epi16(r,p));}
// All coefficients are 0..46. For d<=12, each 16-bit sum <=25392.
struct SoA{array<vector<uint16_t>,MD>a,b;size_t n=0;SoA(const vector<Word>&S,int nb,const Test&t1,const Test&t2){n=S.size();size_t m=(n+15)&~size_t(15);for(int j=0;j<t1.d;++j){a[j].resize(m);b[j].resize(m);}for(size_t i=0;i<n;++i){auto u=t1.vec(S[i],nb,false),v=t2.vec(S[i],nb,false);for(int j=0;j<t1.d;++j){a[j][i]=u[j];b[j][i]=v[j];}}}};
inline bool uniform(const vector<int>&D,const Word&A,int na,const Word&B,int nb){int n[Q];fill(n,n+Q,3);for(int x:D)--n[x];for(int j=0;j<na;++j)++n[A.x[j]];for(int j=0;j<nb;++j)++n[B.x[j]];I dp[40][Q]{};dp[0][0]=1;int N=0;for(int x=0;x<Q;++x)for(int i=0;i<n[x];++i){++N;for(int k=min(N,39);k>0;--k)for(int y=0;y<Q;++y)dp[k][y]+=dp[k-1][mod(y-x,Q)];}assert(N==78);for(int y=1;y<Q;++y)if(dp[39][y]!=dp[39][0])return false;return true;}
struct Result{W all=0,first=0,both=0,last=0,exact=0;array<W,14>passes{};vector<vector<int>> survivors;};
// Compile-time dimension for a completely unrolled first-field dot product.
template<int d> void scan(const Word&A,int na,const vector<Word>&S,int nb,const SoA&soa,const vector<Test>&T,const vector<int>&D,Result&R){
 auto v=T[0].vec(A,na,true),w=T[1].vec(A,na,true);__m256i u[d],z[d];for(int j=0;j<d;++j){u[j]=_mm256_set1_epi16(v[j]);z[j]=_mm256_set1_epi16(w[j]);}R.all+=S.size();
 for(size_t i=0;i<S.size();i+=16){__m256i s=_mm256_setzero_si256();for(int j=0;j<d;++j)s=_mm256_add_epi16(s,_mm256_mullo_epi16(u[j],_mm256_loadu_si256((const __m256i*)(soa.a[j].data()+i))));unsigned f=_mm256_movemask_epi8(zeros47(s))&0x55555555u;if(i+16>S.size())f&=(1u<<(2*(S.size()-i)))-1;R.first+=__builtin_popcount(f);if(!f)continue;
  __m256i t=_mm256_setzero_si256();for(int j=0;j<d;++j)t=_mm256_add_epi16(t,_mm256_mullo_epi16(z[j],_mm256_loadu_si256((const __m256i*)(soa.b[j].data()+i))));f&=_mm256_movemask_epi8(zeros47(t));R.both+=__builtin_popcount(f);while(f){int k=__builtin_ctz(f)/2;f&=f-1;const auto&B=S[i+k];bool pass=true;for(int j=2;j<int(T.size());++j){if(!T[j].good(A,na,B,nb)){pass=false;break;}++R.passes[j-2];}if(!pass)continue;++R.last;if(uniform(D,A,na,B,nb)){++R.exact;vector<int>E;for(int j=0;j<na;++j)E.push_back(A.x[j]);for(int j=0;j<nb;++j)E.push_back(B.x[j]);R.survivors.push_back(E);}}
 }
}
void run(int d,int index,const vector<int>&D,Result&R){vector<int>L;for(int x=0;x<Q;++x)if(!binary_search(D.begin(),D.end(),x))L.push_back(x);int e=9+d,na=e/2,nb=e-na;vector<Test>T;for(int t=1;t<=11;++t)T.emplace_back(47,5,t,D);T.emplace_back(139,2,1,D);T.emplace_back(277,5,1,D);T.emplace_back(461,2,1,D);T.emplace_back(599,7,1,D);
 // Reproducible direct coefficient comparison on deterministic inputs before filtering.
 for(int k=0;k<8;++k){Word A,B;for(int i=0;i<na;++i)A.x[i]=L[(i*i+3*k+7*i)%L.size()];for(int i=0;i<nb;++i)B.x[i]=L[(i*i+5*k+2*i)%L.size()];for(int j=0;j<int(T.size());++j)assert(T[j].good(A,na,B,nb)==T[j].direct(A,na,B,nb,D));}
 vector<vector<Word>>prefix(L.size());Word X;genp(L,na,0,0,X,prefix);double start=omp_get_wtime();
 for(int h=0;h<int(L.size());++h){if(prefix[h].empty())continue;vector<Word>S;S.reserve(choose(L.size()-h+nb-1,nb));gen(L,nb,0,h,X,S);SoA soa(S,nb,T[0],T[1]);
  #pragma omp parallel num_threads(4)
  {Result local;
   #pragma omp for schedule(dynamic,32)
   for(size_t i=0;i<prefix[h].size();++i){const auto&A=prefix[h][i];switch(d){case 4:scan<4>(A,na,S,nb,soa,T,D,local);break;case 5:scan<5>(A,na,S,nb,soa,T,D,local);break;case 6:scan<6>(A,na,S,nb,soa,T,D,local);break;case 7:scan<7>(A,na,S,nb,soa,T,D,local);break;case 8:scan<8>(A,na,S,nb,soa,T,D,local);break;case 9:scan<9>(A,na,S,nb,soa,T,D,local);break;case 10:scan<10>(A,na,S,nb,soa,T,D,local);break;case 11:scan<11>(A,na,S,nb,soa,T,D,local);break;case 12:scan<12>(A,na,S,nb,soa,T,D,local);break;default:abort();}}
   #pragma omp critical
   {R.all+=local.all;R.first+=local.first;R.both+=local.both;R.last+=local.last;R.exact+=local.exact;for(int j=0;j<14;++j)R.passes[j]+=local.passes[j];R.survivors.insert(R.survivors.end(),local.survivors.begin(),local.survivors.end());}
  }
 }
 assert(R.all==choose(L.size()+e-1,e));cout<<d<<" "<<index<<" D=";for(int x:D)cout<<x<<",";cout<<" all="<<R.all<<" first="<<R.first<<" both="<<R.both<<" next=";for(W x:R.passes)cout<<x<<",";cout<<" last="<<R.last<<" exact="<<R.exact<<" sec="<<omp_get_wtime()-start<<endl;for(const auto&E:R.survivors){cout<<"EXACT D=";for(int x:D)cout<<x<<",";cout<<" E=";for(int x:E)cout<<x<<",";cout<<endl;}
}
int main(int argc,char**argv){int d=argc>1?atoi(argv[1]):4;assert(4<=d&&d<=MD&&d%23);vector<vector<int>>D;vector<int>X(d);genD(d,0,0,0,X,D);int start=argc>2?atoi(argv[2]):0,end=argc>3?min(atoi(argv[3]),int(D.size())):D.size();cout<<"deficit "<<d<<" orbits "<<D.size()<<" range "<<start<<" "<<end<<endl;Result total;for(int i=start;i<end;++i){Result R;run(d,i,D[i],R);total.all+=R.all;total.first+=R.first;total.both+=R.both;total.last+=R.last;total.exact+=R.exact;for(int j=0;j<14;++j)total.passes[j]+=R.passes[j];}cout<<"TOTAL "<<total.all<<" "<<total.first<<" "<<total.both<<" ";for(W x:total.passes)cout<<x<<" ";cout<<total.last<<" "<<total.exact<<endl;}
