// Exact moment-envelope chromatic curvature certificate, Agent45.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <immintrin.h>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using I=__int128_t; using U=__uint128_t; using LL=int64_t;
constexpr int MAXM=55, MAXP=12, MAXD=MAXM-5, GRID=4096;
constexpr LL POWS=1LL<<28, MS=1LL<<18;
constexpr int PAD=56;
alignas(64) LL loPow[GRID+1][PAD],hiPow[GRID+1][PAD],loJ[GRID+1][PAD],hiJ[GRID+1][PAD],hiK[GRID+1][PAD];
LL CH[56][56];
struct Term{int u,k,c;};
struct Core {int id,p; bool conn; vector<int>S,C,subsets;vector<vector<int>> A;vector<Term>T;};
vector<Core> cores; int L=46; vector<int> l;
int rankR=4;
I cycleEx[GRID+1][56];
uint64_t raw,invalid,skip,tests,nodes,evals,unresolved,witness;
int maxdepth;alignas(64) LL hh[PAD];int d;
LL baseh[4][MAXM+1];
int split=2;
struct Mom{LL muLo,muHi,m2Hi;};
Mom moms[GRID+1];uint64_t stamp[GRID+1];uint64_t epoch=0;
void init(){
 for(int n=0;n<=55;n++){CH[n][0]=CH[n][n]=1;for(int j=1;j<n;j++)CH[n][j]=CH[n-1][j-1]+CH[n-1][j];}
 for(int a=0;a<=GRID;a++){
  loPow[a][0]=hiPow[a][0]=POWS;
  for(int j=1;j<=MAXD;j++){
   loPow[a][j]=loPow[a][j-1]*a/GRID;
   hiPow[a][j]=(hiPow[a][j-1]*a+GRID-1)/GRID;
   loJ[a][j]=j*loPow[a][j];hiJ[a][j]=j*hiPow[a][j];hiK[a][j]=j*j*hiPow[a][j];
  }
 }
 assert(I(CH[MAXM][5])*MAXD*MAXD*POWS<INT64_MAX);
}
void terms(Core &K){
 int n=1<<K.p; vector<int> count(n);
 for(int a=0;a<32;a++){
  int x=0;for(int j=0;j<K.p;j++)if(__builtin_parity(a&K.S[j]))x|=1<<j;
  if(!count[x]){K.C.push_back(x);count[x]=1;}
 }
 assert(count[0]==1);for(int x:count)assert(x<=1);
 for(int j=0;j<K.p;j++)for(int x=0;x<n;x++)if(x>>j&1)count[x]+=count[x^(1<<j)];
 vector<array<int,6>> a(n);
 for(int x=0;x<n;x++){assert(count[x]&&!(count[x]&(count[x]-1)));a[x][__builtin_ctz(count[x])]=1;}
 for(int j=0;j<K.p;j++)for(int x=0;x<n;x++)if(x>>j&1)for(int k=0;k<=5;k++)a[x][k]-=a[x^(1<<j)][k];
 int norm=0;
 for(int x=0;x<n;x++){
  bool active=false;
  for(int k=0;k<=rankR;k++){
   int c=0;for(int j=k;j<=rankR;j++)c+=((k&1)?-1:1)*CH[j][k]*a[x][j];
   if(c){K.T.push_back({x,k,c});norm+=abs(c);active=true;}
  }
  if(active)K.subsets.push_back(x);
 }
 assert(norm<=742);
}
void read_cores(string path){
 ifstream in(path);int n;in>>n;assert(n==67);
 for(int id=0;id<n;id++){
  Core K;int a;in>>K.id>>K.p>>a>>K.conn;assert(K.id==id&&5<=K.p&&K.p<=12&&a>0);
  K.S.resize(K.p);for(int &x:K.S)in>>x;
  K.A.resize(a,vector<int>(K.p));
  for(auto &P:K.A){int seen=0;for(int &x:P){in>>x;assert(0<=x&&x<K.p&&!(seen>>x&1));seen|=1<<x;}}
  assert(in);
  if(id==3||id==4||id==21||id==22){
   // Find the unique coloop by a singleton nonzero binary cycle vector.
   int col=-1;
   for(int a=1;a<32;a++){int mask=0;for(int j=0;j<K.p;j++)if(__builtin_parity(a&K.S[j]))mask|=1<<j;if(__builtin_popcount((unsigned)mask)==1){assert(col<0||col==__builtin_ctz((unsigned)mask));col=__builtin_ctz((unsigned)mask);}}
   assert(col>=0);K.S.erase(K.S.begin()+col);--K.p;
   for(auto&P:K.A){assert(P[col]==col);P.erase(P.begin()+col);for(int&x:P){assert(x!=col);x-=x>col;}}
   terms(K);assert(K.C.size()==16);
   auto C=K.C;sort(C.begin(),C.end());
   for(auto &P:K.A){vector<int>D;for(int x:C){int y=0;for(int j=0;j<K.p;j++)if(x>>j&1)y|=1<<P[j];D.push_back(y);}sort(D.begin(),D.end());assert(C==D);}
  }
  cores.push_back(move(K));
 }
}
bool simple(const Core&K){for(int x:K.C)if(x){int s=0;for(int v=x;v&&s<3;v&=v-1)s+=l[__builtin_ctz(v)];if(s<3)return false;}return true;}
void make_base(const Core&K,int i){
 // The last two lengths are represented by shifts of four series.
 // In the base, both are 1. Each term exponent is therefore nonnegative.
 int ss[1<<MAXP];
 for(int x:K.subsets){int s=0;for(int v=x;v;v&=v-1){int j=__builtin_ctz(v);s+=j<i?l[j]:1;}ss[x]=s;}
 for(int g=0;g<4;g++)fill_n(baseh[g],MAXM+1,0);
 for(auto t:K.T){int e=ss[t.u]-t.k;assert(0<=e&&e<=MAXM);baseh[t.u>>i][e]+=t.c;}
 for(int g=0;g<(1<<(K.p-i));g++)for(int k=0;k<rankR;k++)for(int j=1;j<=MAXM;j++)baseh[g][j]+=baseh[g][j-1];
}
void make_h(const Core&K,int M){
 d=M-rankR;int a=l[K.p-2]-1,b=l[K.p-1]-1;LL total=0;
 for(int j=0;j<=M;j++){
  LL x=baseh[0][j]+(j>=a?baseh[1][j-a]:0)+(j>=b?baseh[2][j-b]:0)+(j>=a+b?baseh[3][j-a-b]:0);
  if(j>d){assert(x==0);}else{assert(x>=0);hh[j]=x;total+=x;}
 }
 assert(hh[0]==1&&total<=CH[M][rankR]);
 for(int j=d+1;j<PAD;j++)hh[j]=0;
 ++epoch;assert(epoch!=0);
}
// Floating division is only an initial integer guess. All rounding directions
// are verified by exact 128-bit comparisons, with exact division fallback.
LL floor_ratio(I N,LL D){
 assert(N>=0&&D>0);LL q=(LL)((double)N/(double)D);
 if(I(q)*D<=N&&I(q+1)*D>N)return q;
 return (LL)(N/D);
}
Mom mom(int a){
 if(a==0)return {0,0,0};
 if(stamp[a]==epoch)return moms[a];
 ++evals;
 __m512i SloV=_mm512_setzero_si512(),ShiV=SloV,JloV=SloV,JhiV=SloV,KhiV=SloV;
 for(int j=0;j<=d;j+=8){
  __m512i h=_mm512_load_si512(hh+j);
  SloV=_mm512_add_epi64(SloV,_mm512_mullo_epi64(h,_mm512_load_si512(loPow[a]+j)));
  ShiV=_mm512_add_epi64(ShiV,_mm512_mullo_epi64(h,_mm512_load_si512(hiPow[a]+j)));
  JloV=_mm512_add_epi64(JloV,_mm512_mullo_epi64(h,_mm512_load_si512(loJ[a]+j)));
  JhiV=_mm512_add_epi64(JhiV,_mm512_mullo_epi64(h,_mm512_load_si512(hiJ[a]+j)));
  KhiV=_mm512_add_epi64(KhiV,_mm512_mullo_epi64(h,_mm512_load_si512(hiK[a]+j)));
 }
 LL Slo=_mm512_reduce_add_epi64(SloV),Shi=_mm512_reduce_add_epi64(ShiV),Jlo=_mm512_reduce_add_epi64(JloV),Jhi=_mm512_reduce_add_epi64(JhiV),Khi=_mm512_reduce_add_epi64(KhiV);
 assert(Slo>=POWS&&Shi>=Slo&&Jhi>=Jlo);
 Mom m={floor_ratio(I(MS)*Jlo,Shi),min<LL>(MS*d,floor_ratio(I(MS)*Jhi+Slo-1,Slo)),min<LL>(MS*d*d,floor_ratio(I(MS)*Khi+Slo-1,Slo))};
 stamp[a]=epoch;moms[a]=m;return m;
}
I var(Mom m){return I(MS)*m.m2Hi-I(m.muLo)*m.muLo;}
I val(Mom m){return var(m)+I(MS)*m.muHi;}
bool bound_quadratic(I A,I B,I D,I den,I rhs){
 // max_{0<=t<=1} ((1-t)A+t B+t(1-t)D), with scale MS^2.
 // rhs/den is threshold in that scale; avoid division and roundoff.
 I h=A>B?A-B:B-A;
 if(h>=D)return max(A,B)*den<rhs;
 // D>0, |A-B|<D; stationary point is interior.
 // Compare 4D times both sides, exactly.
 return (2*D*(A+B)+D*D+h*h)*den<4*D*rhs;
}
void init_cycles(){
 for(int a=0;a<=GRID;a++){
  LL Slo=0,Shi=0,Jlo=0,Jhi=0,Khi=0;
  I Emax=-(I(1)<<100);
  for(int j=0;j<=MAXD;j++){
   Slo+=loPow[a][j];Shi+=hiPow[a][j];Jlo+=loJ[a][j];Jhi+=hiJ[a][j];Khi+=hiK[a][j];
   int ell=j+2; // h_cycle=1+z+...+z^(ell-2), d_cycle=ell-1
   if(ell>=9){Mom m={floor_ratio(I(MS)*Jlo,Shi),floor_ratio(I(MS)*Jhi+Slo-1,Slo),floor_ratio(I(MS)*Khi+Slo-1,Slo)};
    Emax=max(Emax,val(m)-I(MS)*MS*(ell-1));cycleEx[a][ell]=Emax;
   }
  }
  // Components have at least 8 edges, so ell<=47; no larger entry is needed.
 }
}
bool safe_interval(int a,int b,Mom ma,Mom mb,I cyc){
 I A=val(ma),B=val(mb);LL diff=max<LL>(0,mb.muHi-ma.muLo);I D=I(diff)*diff;
 I den=I(GRID-a)*(GRID-a),rhs=(I(MS)*MS*d-cyc)*den+I(MS)*MS*GRID*GRID;
 if(bound_quadratic(A,B,D,den,rhs))return true;
 if(a>0){LL dl=max<LL>(0,mb.muLo-ma.muHi);I vmax=4*max(var(ma),var(mb))+D;
  if(dl>0&&vmax>0){
   I numer=I(8)*a*GRID*GRID*dl*MS*MS*MS;
   I denom=I(GRID-a)*(GRID-a)*(GRID-a)*vmax;
   I correction=numer/denom;
   if(bound_quadratic(A,B-correction,D,den,rhs))return true;
  }
 }
 return false;
}
int cycmax;uint64_t rank4_only,pop_only;
bool cert(int a,int b,int depth){
 ++nodes;maxdepth=max(maxdepth,depth);I cyc=cycleEx[b][cycmax];
 // If the cycle's excess is nonpositive, the prior strict rank<=4 theorem suffices.
 if(cyc<=0){++rank4_only;return true;}
 I den=I(GRID-a)*(GRID-a);
 // Popoviciu bound on the component plus the cycle upper envelope.
 if((I(MS)*MS*d*d+4*cyc)*den<4*I(MS)*MS*GRID*GRID){++pop_only;return true;}
 if(safe_interval(a,b,mom(a),mom(b),cyc))return true;
 if(b-a==1){++unresolved;return false;}
 int m=(a+b)/2;return cert(a,m,depth+1)&&cert(m,b,depth+1);
}
void test(const Core&K,int M,bool omitPrior){
 ++raw;if(!simple(K)){++invalid;return;}
 ++tests;make_h(K,M);cycmax=55-M;assert(9<=cycmax&&cycmax<=47);
 if(!cert(0,GRID,0)){++witness;cout<<"INCONCLUSIVE component "<<K.id<<" M "<<M<<" lengths";for(int v:l)cout<<" "<<v;cout<<endl;exit(4);}
}
bool prefix(const Core&K,int n){
 for(const auto&A:K.A){for(int j=0;j<n;j++){if(A[j]>=n)break;if(l[A[j]]<l[j])return false;if(l[A[j]]>l[j])break;}}
 return true;
}
void compose(const Core&K,int i,int rem,int M,bool omitPrior,int firstLo,int firstHi){
 if(i==K.p){test(K,M,omitPrior);return;}
 if(i==K.p-2)make_base(K,i);
 int a=1,b=rem+1;
 if(i==0){a=max(a,firstLo);b=min(b,firstHi);}
 for(int j=a;j<=b;j++){l[i]=j;if(prefix(K,i+1))compose(K,i+1,rem-(j-1),M+j,omitPrior,firstLo,firstHi);}
}
int main(int argc,char**argv){
 assert(argc>=3);init();init_cycles();read_cores(argv[1]);int id=atoi(argv[2]);assert(id==3||id==4||id==21||id==22);auto &K=cores[id];
 L=argc>3?atoi(argv[3]):46;assert(K.p<=L&&L<=46);bool omitPrior=argc>4?atoi(argv[4]):1;
 int firstLo=argc>5?atoi(argv[5]):1,firstHi=argc>6?atoi(argv[6]):L;
 l.resize(K.p);auto t=chrono::steady_clock::now();
 compose(K,0,L-K.p,0,omitPrior,firstLo,firstHi);
 assert(raw==invalid+skip+tests&&unresolved==0&&witness==0);
 cout<<"PASS component "<<id<<" p "<<K.p<<" limit "<<L<<" first "<<firstLo<<" "<<firstHi<<" raw "<<raw<<" invalid "<<invalid<<" skip "<<skip<<" tests "<<tests<<" nodes "<<nodes<<" evals "<<evals<<" rank4_only "<<rank4_only<<" pop_only "<<pop_only<<" depth "<<maxdepth<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<endl;
}
