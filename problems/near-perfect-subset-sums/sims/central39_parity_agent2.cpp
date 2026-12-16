// A2: exact necessary parity screen for a full C73 cycle + five extras.
// C++17; optional OpenMP and AVX512F. Scalar fallback is exhaustive.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
#ifdef __AVX512F__
#include <immintrin.h>
#endif
using namespace std;
using U=uint64_t; using W=__uint128_t; using I=__int128_t;
constexpr int P=73,R=39,H=36,M=78;
constexpr W MASK=(W(1)<<P)-1;
using E=array<int,5>; using V=array<int,P>;
int mod(int x,int q=P){x%=q;return x<0?x+q:x;}
int pc(W x){return __builtin_popcountll(U(x))+__builtin_popcountll(U(x>>64));}
int bit(W x){assert(x);return U(x)?__builtin_ctzll(U(x)):64+__builtin_ctzll(U(x>>64));}
W rot(W x,int k){k=mod(k);return k?((x<<k)|(x>>(P-k)))&MASK:x;}
E scale(E a,int k){for(int&x:a)x=mod(x*k);sort(a.begin(),a.end());return a;}
vector<E> profiles(){set<E> seen;vector<E> out;for(int a=0;a<P;a++)for(int b=a;b<P;b++)for(int c=b;c<P;c++)for(int d=c;d<P;d++){int e=mod(-a-b-c-d);if(e<d)continue;E t{a,b,c,d,e};if(seen.count(t))continue;out.push_back(t);for(int k=1;k<P;k++)seen.insert(scale(t,k));}assert(seen.size()==270655&&out.size()==3771);return out;}
int scalarMoment(int B){ // difference of signed one-index incidence scalars mod P
 array<int,R> f{};f[0]=1;for(int i=0;i<M-2;i++)for(int k=R-1;k>0;k--)f[k]=mod(f[k]+(i<B-1?-1:1)*f[k-1]);return mod(-2*f[R-1]);
}
struct Data {
 E e; V n{}; vector<int> supp,reg; int s,d;
 array<V,P> B{}; array<array<U,P>,P>C{};
 vector<W> vm; vector<U> rawq, q; vector<vector<U>> rawq2,q2,rawL,L; vector<U> diag; array<U,H> piv{};
 U projection(U x)const{for(int j=H-1;j>=0;j--)if(x>>j&1)x^=piv[j];return x;}
 U eval(W v)const{
  U z=0;for(int y=1;y<=H;y++){int a=0;for(W t=v;t;t&=t-1)a+=B[y][bit(t)];assert(a%2==0);if((a/2)%2)z|=U(1)<<(y-1);}
  for(W t=v;t;t&=t-1){int x=bit(t);for(W w=t&(t-1);w;w&=w-1)z^=C[x][bit(w)];}return z;
 }
 Data(E ee):e(ee){assert(mod(accumulate(e.begin(),e.end(),0))==0);n.fill(1);for(int x:e)n[x]++;for(int x=0;x<P;x++)(n[x]>1?supp:reg).push_back(x);s=supp.size();
  for(int m=0;m<32;m++){int k=__builtin_popcount(m),z=0;for(int i=0;i<5;i++)if(m>>i&1)z+=e[i];for(int x=0;x<P;x++)B[mod((R-k)*x+z)][x]+=(k%2?-1:1);}
  for(int y=0;y<P;y++){assert(accumulate(B[y].begin(),B[y].end(),0)==0);for(int x=0;x<P;x++)assert(B[y][x]==-B[mod(-y)][x]);for(int x:supp)assert(B[y][x]==0);}
  array<W,R+1> f{};f[0]=1;for(int x=0;x<P;x++)for(int t=0;t<n[x];t++)for(int k=R;k>0;k--)f[k]^=rot(f[k-1],x);
  assert(f[R]==0||f[R]==MASK); // unsigned uniform, reduced mod 2
  for(int x=0;x<P;x++){
   auto g=f;for(int k=1;k<=R;k++)g[k]^=rot(g[k-1],x);W a=rot(g[R-1],x);for(int y=1;y<=H;y++)assert(int(((a>>y)^a)&1)==mod(B[y][x],2));
   for(int z=x;z<P;z++){if(x==z&&n[x]==1)continue;auto h=g;for(int k=1;k<=R-2;k++)h[k]^=rot(h[k-1],z);W w=rot(h[R-2],x+z);if(w&1)w^=MASK;C[x][z]=C[z][x]=U(w>>1)&((U(1)<<H)-1);}
  }
  for(int x:supp){for(int y:supp)if(x!=y)assert(C[x][y]==0);if(n[x]>=3)assert(C[x][x]==0);diag.push_back(C[x][x]);}
  array<W,H> rows{};for(int y=1;y<=H;y++)for(int x:reg)if(mod(B[y][x],2))rows[y-1]|=W(1)<<x;
  vector<int> pp,free;int k=0;for(int x:reg){int i=k;while(i<H&&!(rows[i]>>x&1))i++;if(i==H){free.push_back(x);continue;}swap(rows[k],rows[i]);for(int j=0;j<H;j++)if(j!=k&&(rows[j]>>x&1))rows[j]^=rows[k];pp.push_back(x);k++;}
  for(int x:free){W v=W(1)<<x;for(int i=0;i<k;i++)if(rows[i]>>x&1)v|=W(1)<<pp[i];vm.push_back(v);}
  // Free coordinates identify v uniquely. The all-regular mask is in the kernel.
  W all=0,sum=0;for(int x:reg)all|=W(1)<<x;for(W v:vm)sum^=v;assert(sum==all);
  // Complementing every parity bit preserves the signed-zero property;
  // fix the last free coordinate to zero and allow B=15,31,47,63.
  vm.pop_back();d=vm.size();assert(d<=38&&d>=1);
  rawq.resize(d);rawq2.assign(d,vector<U>(d));rawL.assign(s,vector<U>(d));
  for(int i=0;i<d;i++){rawq[i]=eval(vm[i]);for(int j=0;j<i;j++)rawq2[i][j]=rawq2[j][i]=eval(vm[i]^vm[j])^rawq[i]^rawq[j];for(int j=0;j<s;j++)for(W t=vm[i];t;t&=t-1)rawL[j][i]^=C[supp[j]][bit(t)];}
  for(U x:diag)for(int j=H-1;j>=0;j--)if(x>>j&1){if(piv[j])x^=piv[j];else{piv[j]=x;break;}}
  // Use total odd parity to eliminate the last extra parity.
  // Q' = Q + (1 + parity(v))*L_last; L'_j=L_j+L_last.
  q.resize(d);q2.assign(d,vector<U>(d));L.assign(s-1,vector<U>(d));
  for(int i=0;i<d;i++){int wi=pc(vm[i])&1;q[i]=projection(rawq[i]^(wi?0:rawL[s-1][i]));for(int j=0;j<i;j++){int wj=pc(vm[j])&1;q2[i][j]=q2[j][i]=projection(rawq2[i][j]^(wi?rawL[s-1][j]:0)^(wj?rawL[s-1][i]:0));}for(int j=0;j<s-1;j++)L[j][i]=projection(rawL[j][i]^rawL[s-1][i]);}
  // Deterministic literal mod8 check of every kernel basis single and pair.
  // These check the interpolation inputs; the proof establishes degree <=2.
  for(int i=0;i<d;i++){check(vm[i],rawq[i]);for(int j=0;j<i;j++)check(vm[i]^vm[j],rawq[i]^rawq[j]^rawq2[i][j]);}
 }
 void check(W v,U want)const{ // independent signed DP mod 8, no extra signs
  array<array<int,P>,R+1> f{};f[0][0]=1;int done=0;for(int x=0;x<P;x++)for(int t=0;t<n[x];t++){int sg=(t==0&&(v>>x&1))?-1:1;done++;for(int k=min(R,done);k>0;k--)for(int y=0;y<P;y++)f[k][y]=mod(f[k][y]+sg*f[k-1][mod(y-x)],8);}
  U got=0;for(int y=1;y<=H;y++){int a=mod(f[R][y]-f[R][0],8);assert(a%4==0);if(a)got|=U(1)<<(y-1);}assert(got==want);
 }
 U lin(U u,const vector<U>&a)const{U z=0;for(;u;u&=u-1)z^=a[__builtin_ctzll(u)];return z;}
 U quad(U u,const vector<U>&a,const vector<vector<U>>&aa)const{U z=0;for(U t=u;t;t&=t-1){int i=__builtin_ctzll(t);z^=a[i]^lin(t&(t-1),aa[i]);}return z;}
 bool exact(const V&b)const{
  array<array<I,P>,R+1> f{};f[0][0]=1;int done=0;for(int x=0;x<P;x++)for(int t=0;t<n[x];t++){int sg=t<b[x]?-1:1;done++;for(int k=min(R,done);k>0;k--)for(int y=0;y<P;y++)f[k][y]+=sg*f[k-1][mod(y-x)];}return all_of(f[R].begin(),f[R].end(),[](I a){return a==0;});
 }
 struct Counts{U projected=0,admissible=0,exact=0;};
 void candidate(U u,Counts&ct,bool verbose)const{
  ct.projected++;W v=0;for(U t=u;t;t&=t-1)v^=vm[__builtin_ctzll(t)];V b{};int total=pc(v),moment=0;for(W t=v;t;t&=t-1){int x=bit(t);b[x]=1;moment+=x;}
  U z=quad(u,rawq,rawq2);vector<U>a(s);for(int j=0;j<s;j++)a[j]=lin(u,rawL[j]);
  auto rec=[&](auto&&self,int j,int B0,int m0,U z0)->void{if(j==s){if(B0!=15&&B0!=31&&B0!=47&&B0!=63)return;if(mod(m0)||z0)return;ct.admissible++;if(exact(b)){ct.exact++;if(verbose){
    #pragma omp critical
    {cerr<<"EXACT";for(int x:e)cerr<<' '<<x;cerr<<" mask "<<u<<" b";for(int x:b)cerr<<' '<<x;cerr<<'\n';}
   }}return;}
   int x=supp[j];for(int k=0;k<=n[x];k++){b[x]=k;self(self,j+1,B0+k,m0+k*x,z0^((k&1)?a[j]:0)^(((k*(k-1)/2)&1)?diag[j]:0));}};
  rec(rec,0,total,moment,z);
 }
 Counts search(bool verbose,int limit=-1)const{
  int low=min(15,d),hi=d-low,A=min(7,low),K=1<<A,J=1<<(low-A),N=1<<low;
  vector<U> Q(N);vector<vector<U>> LL(s-1,vector<U>(N));for(int m=1;m<N;m++){int i=__builtin_ctz(m),n=m&(m-1);Q[m]=Q[n]^q[i]^lin(n,q2[i]);for(int j=0;j<s-1;j++)LL[j][m]=LL[j][n]^L[j][i];}
  U hits=0,ad=0,ex=0;int end=limit<0?1<<hi:min(limit,1<<hi);
  #pragma omp parallel for schedule(dynamic,32) reduction(+:hits,ad,ex)
  for(int h=0;h<end;h++){
   U u=U(h)<<low,qh=quad(u,q,q2);vector<U> lh(s-1),der(low),t(K),v(J);for(int j=0;j<s-1;j++)lh[j]=lin(u,L[j]);for(int i=0;i<low;i++)der[i]=lin(u,q2[i]);for(int i=1;i<K;i++)t[i]=t[i&(i-1)]^der[__builtin_ctz(i)];for(int j=1;j<J;j++)v[j]=v[j&(j-1)]^der[A+__builtin_ctz(j)];
   Counts ct;
#ifdef __AVX512F__
   if(K>=8&&s<=4){
    __m512i lhi[3];for(int k=0;k<s-1;k++)lhi[k]=_mm512_set1_epi64(lh[k]);
    for(int j=0;j<J;j++){__m512i qhi=_mm512_set1_epi64(qh^v[j]);for(int k=0;k<K;k+=8){int m=j*K+k;__m512i z=_mm512_xor_si512(_mm512_xor_si512(_mm512_loadu_si512(Q.data()+m),_mm512_loadu_si512(t.data()+k)),qhi);__m512i a[3];for(int l=0;l<s-1;l++)a[l]=_mm512_xor_si512(_mm512_loadu_si512(LL[l].data()+m),lhi[l]);unsigned ok=_mm512_cmpeq_epi64_mask(z,_mm512_setzero_si512());
      if(s>=2)ok|=_mm512_cmpeq_epi64_mask(z,a[0]);
      if(s>=3){ok|=_mm512_cmpeq_epi64_mask(z,a[1]);ok|=_mm512_cmpeq_epi64_mask(z,_mm512_xor_si512(a[0],a[1]));}
      if(s>=4){z=_mm512_xor_si512(z,a[2]);ok|=_mm512_cmpeq_epi64_mask(z,_mm512_setzero_si512())|_mm512_cmpeq_epi64_mask(z,a[0])|_mm512_cmpeq_epi64_mask(z,a[1])|_mm512_cmpeq_epi64_mask(z,_mm512_xor_si512(a[0],a[1]));}
      for(;ok;ok&=ok-1)candidate(u|U(m+__builtin_ctz(ok)),ct,verbose);
    }}
   }else
#endif
   for(int j=0;j<J;j++)for(int k=0;k<K;k++){int m=j*K+k;U z=Q[m]^qh^v[j]^t[k];array<U,16>a{};bool ok=false;for(int b=0;b<(1<<(s-1));b++){if(b){int l=__builtin_ctz(b);a[b]=a[b&(b-1)]^LL[l][m]^lh[l];}if(z==a[b]){ok=true;break;}}if(ok)candidate(u|U(m),ct,verbose);}
   hits+=ct.projected;ad+=ct.admissible;ex+=ct.exact;
  }
  return {hits,ad,ex};
 }
};
int main(int argc,char**argv){for(int B:{15,31,47,63})assert(scalarMoment(B)!=0);auto es=profiles();int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):3771;int maxsupp=argc>3?atoi(argv[3]):4,minsup=argc>4?atoi(argv[4]):2;assert(0<=lo&&lo<=hi&&hi<=3771);for(int i=lo;i<hi;i++){auto e=es[i];int s=set<int>(e.begin(),e.end()).size();if(s<minsup||s>maxsupp||scale(e,P-1)==e)continue;auto t0=chrono::steady_clock::now();Data d(e);auto z=d.search(false);double sec=chrono::duration<double>(chrono::steady_clock::now()-t0).count();cout<<i;for(int x:e)cout<<' '<<x;cout<<" d "<<d.d<<" projected "<<z.projected<<" admissible "<<z.admissible<<" exact "<<z.exact<<" sec "<<sec<<endl;}}
