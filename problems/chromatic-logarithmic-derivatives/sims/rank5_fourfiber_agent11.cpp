#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <vector>
#include <climits>
#include <immintrin.h>
using namespace std;
using I=int64_t;using U=uint64_t;using B=__int128_t;
const int Q=4096, MAX=64, W=1<<24, T=1<<18;
struct Jet {I ml,mh,sh;};
struct Pow {alignas(64) int lo[MAX],hi[MAX],l1[MAX],h1[MAX],h2[MAX];};
Pow powers[Q+1];
void init(){for(int a=0;a<=3796;a++){auto &x=powers[a];x.lo[0]=x.hi[0]=W;for(int j=1;j<MAX;j++){x.lo[j]=I(x.lo[j-1])*a/Q;x.hi[j]=(I(x.hi[j-1])*a+Q-1)/Q;}for(int j=0;j<MAX;j++){x.l1[j]=j*x.lo[j];x.h1[j]=j*x.hi[j];I v=I(j)*j*x.hi[j];assert(v<=INT_MAX);x.h2[j]=v;}}}
I scaled(I a,I b,bool up){assert(a>=0&&b>0); B n=B(a)*T+(up?b-1:0);I g=I(double(a)/double(b)*T)+(up?1:0);if(B(g)*b<=n&&B(g+1)*b>n)return g;if(g>0&&B(g-1)*b<=n&&B(g)*b>n)return g-1;return I(n/b);}
alignas(64) int h[MAX];int d;
uint64_t nodes=0,jets=0,tpass=0;int maxdepth=0;
inline __m512i mul32(__m512i a,__m512i b){return _mm512_add_epi64(_mm512_mul_epi32(a,b),_mm512_mul_epi32(_mm512_srli_epi64(a,32),_mm512_srli_epi64(b,32)));}
Jet jet(int a){++jets;auto &x=powers[a];__m512i hl=_mm512_setzero_si512(),hh=hl,ml=hl,mh=hl,sh=hl;
 for(int j=0;j<MAX;j+=16){__m512i u=_mm512_load_si512(h+j);hl=_mm512_add_epi64(hl,mul32(u,_mm512_load_si512(x.lo+j)));hh=_mm512_add_epi64(hh,mul32(u,_mm512_load_si512(x.hi+j)));ml=_mm512_add_epi64(ml,mul32(u,_mm512_load_si512(x.l1+j)));mh=_mm512_add_epi64(mh,mul32(u,_mm512_load_si512(x.h1+j)));sh=_mm512_add_epi64(sh,mul32(u,_mm512_load_si512(x.h2+j)));}
 I L=_mm512_reduce_add_epi64(hl),H=_mm512_reduce_add_epi64(hh);assert(L>0&&H>=L);return {scaled(_mm512_reduce_add_epi64(ml),H,false),min(I(d)*T,scaled(_mm512_reduce_add_epi64(mh),L,true)),min(I(d)*d*T,scaled(_mm512_reduce_add_epi64(sh),L,true))};}
I ex(Jet x){return T*(x.mh+x.sh)-x.ml*x.ml;}
inline bool quad(int a,I ea,I ec,I D){
 B n=max(ea,ec),den=1;I diff=ec-ea;
 if(D>0&&diff>-D&&diff<D){n=B(2)*D*(ea+ec)+B(D)*D+B(diff)*diff;den=B(4)*D;}
 I aq=Q-a;return n*aq*aq < den*B(T)*T*(I(d)*aq*aq+I(Q)*Q);
}
bool safe(int a,int b,Jet A,Jet C){
 I ea=ex(A),ec=ex(C),delta=max(I(0),C.mh-A.ml),D=delta*delta;
 if(quad(a,ea,ec,D))return true;
 I va=T*A.sh-A.ml*A.ml,vc=T*C.sh-C.ml*C.ml,V4=4*max(va,vc)+D,dm=max(I(0),C.ml-A.mh);
 if(a>0 && V4>0 && dm>0){B numerator=B(8)*a*Q*Q*dm*T*T*T;B denominator=B(Q-a)*(Q-a)*(Q-a)*V4; B cor=numerator/denominator;if(cor>(I(1)<<60))cor=I(1)<<60;return quad(a,ea,ec-I(cor),D);}return false;
}
bool interval(int a,int b,Jet A,Jet C,int depth){++nodes;maxdepth=max(maxdepth,depth);if(safe(a,b,A,C))return true;if(b-a<=1)return false;int m=(a+b)/2;Jet M=jet(m);return interval(a,m,A,M,depth+1)&&interval(m,b,M,C,depth+1);}
struct Term{int mask,k,c;};
int p,ng,nt,ell[12],M,need,core,lofirst,hifirst,losecond,hisecond,L,lowermax;vector<array<int,12>> G;vector<vector<pair<int,int>>> Gdiff;vector<Term> term;I expected[8],seen=0,passed=0;bool fail=false;
int sums[4096];alignas(64) int poly[8][128];
I choose(int n,int k){I r=1;for(int i=1;i<=k;i++)r=r*(n-i+1)/i;return r;}
int active_refine(int prefix,unsigned active){unsigned out=0;while(active){int k=__builtin_ctz(active);active&=active-1;for(auto [i,j]:Gdiff[k]){if(i>=prefix||j>=prefix){out|=1u<<k;break;}if(ell[i]<ell[j])break;if(ell[i]>ell[j])return -1;}}return int(out);}
void prepare(int prefix){sums[0]=0;for(int i=0;i<prefix;i++)for(int s=0;s<(1<<i);s++)sums[s+(1<<i)]=sums[s]+ell[i];
 for(auto &a:poly)fill(a,a+128,0);int mask=(1<<prefix)-1;
 for(auto t:term){int m=t.mask>>prefix;int e=sums[t.mask&mask]+__builtin_popcount(unsigned(m))-t.k;assert(e>=0&&e<MAX);poly[m][64+e]+=t.c;}
 for(auto &a:poly){int acc[5]={};for(int i=64;i<128;i++){acc[0]+=a[i];for(int k=1;k<5;k++)acc[k]+=acc[k-1];a[i]=acc[4];}}
}
#include "weights.hpp"
I dot(const int*w){auto sum=_mm512_setzero_si512();for(int j=0;j<MAX;j+=16)sum=_mm512_add_epi64(sum,mul32(_mm512_load_si512(h+j),_mm512_load_si512(w+j)));return _mm512_reduce_add_epi64(sum);}
bool tangent_fast(){for(int r=0;r<NROWS;r++){if(dot(tangentW[M-51][r])>=0){if(r==0||r==NROWS-1||dot(tangentSeparate[M-51][2*r-1])>=0||dot(tangentSeparate[M-51][2*r])>=0)return false;}}return true;}
// Four free lengths, fixed total: each subset mask is paired with its complement.
struct Vec {__m512i a,b,c;};
Vec operator+(Vec x,Vec y){return {_mm512_add_epi64(x.a,y.a),_mm512_add_epi64(x.b,y.b),_mm512_add_epi64(x.c,y.c)};}
Vec operator-(Vec x,Vec y){return {_mm512_sub_epi64(x.a,y.a),_mm512_sub_epi64(x.b,y.b),_mm512_sub_epi64(x.c,y.c)};}
Vec vmax(Vec x,Vec y){return {_mm512_max_epi64(x.a,y.a),_mm512_max_epi64(x.b,y.b),_mm512_max_epi64(x.c,y.c)};}
Vec vmul(Vec x,I c){auto v=_mm512_set1_epi64(c);return {_mm512_mullo_epi64(x.a,v),_mm512_mullo_epi64(x.b,v),_mm512_mullo_epi64(x.c,v)};}
Vec zero(){auto z=_mm512_setzero_si512();return {z,z,z};}
bool neg(Vec x){auto z=_mm512_setzero_si512();return _mm512_cmp_epi64_mask(x.a,z,_MM_CMPINT_LT)==255&&_mm512_cmp_epi64_mask(x.b,z,_MM_CMPINT_LT)==255&&(_mm512_cmp_epi64_mask(x.c,z,_MM_CMPINT_LT)&3)==3;}
Vec V[MAX], F[8][45];
int masks[8]={0,1,2,3,4,5,6,7}; // 0..7 represent complement pairs in a 4-bit cube
int nF=0;uint64_t groups=0,allgroups=0,allpoints=0,vecpasses=0,fullpasses=0;
void initV(){
 for(int e=0;e<MAX;e++){alignas(64) I w[24]={};for(int r=0;r<2*(NROWS-1);r++)for(int j=e;j<=d;j++)w[r]+=choose(j-e+4,4)*I(tangentSeparate[M-51][r][j]);V[e]={_mm512_load_si512(w),_mm512_load_si512(w+8),_mm512_load_si512(w+16)};}
}
void prepare4(int prefix,int Tfree){
 sums[0]=0;for(int i=0;i<prefix;i++)for(int j=0;j<(1<<i);j++)sums[j+(1<<i)]=sums[j]+ell[i];
 int mask=(1<<prefix)-1;
 // Integer signed monomial lists; coefficient norm across all groups <=742.
 int R[16][MAX]={};int el[16],eh[16];fill(el,el+16,MAX);fill(eh,eh+16,-1);
 for(auto t:term){int m=t.mask>>prefix;int e=sums[t.mask&mask]+__builtin_popcount(unsigned(m))-t.k;assert(e>=0&&e<MAX);R[m][e]+=t.c;el[m]=min(el[m],e);eh[m]=max(eh[m],e);}
 int T=Tfree-4,C=L-1;
 for(int m=0;m<8;m++){
  int pc=__builtin_popcount(unsigned(m)),mc=15^m;
  int a=max(0,T-(4-pc)*C),b=min(T,pc*C);
  for(int s=a;s<=b;s++)F[m][s]=zero();
  for(int e=el[m];e<=eh[m];e++)if(int c=R[m][e])for(int s=a;s<=b;s++){
   assert(e+s<MAX);F[m][s]=F[m][s]+vmul(V[e+s],c);
  }
  for(int e=el[mc];e<=eh[mc];e++)if(int c=R[mc][e])for(int s=a;s<=b;s++){
   assert(e+T-s<MAX);F[m][s]=F[m][s]+vmul(V[e+T-s],c);
  }
 }
}
bool all_fiber(int Tfree){int T=Tfree-4,C=L-1;Vec x=zero();for(int m=0;m<8;m++){int pc=__builtin_popcount(unsigned(m));int a=max(0,T-(4-pc)*C),b=min(T,pc*C);Vec u=F[m][a];for(int s=a+1;s<=b;s++)u=vmax(u,F[m][s]);x=x+u;}return neg(x);}
int preparedX=-1;
void rebuild(){int prefix=p-3;if(preparedX!=ell[p-4]){prepare(prefix);preparedX=ell[p-4];}
 int shift[8]={0};for(int m=1;m<8;m++)shift[m]=shift[m&(m-1)]+ell[p-3+__builtin_ctz(unsigned(m))]-1;
 for(int j=0;j<MAX;j+=16){__m512i u=_mm512_setzero_si512();for(int m=0;m<8;m++)u=_mm512_add_epi32(u,_mm512_loadu_si512(poly[m]+64+j-shift[m]));_mm512_store_si512(h+j,u);}}
void fallback(){rebuild();if(tangent_fast()){++passed;++tpass;++fullpasses;return;}I sum=0;for(int j=0;j<=d;j++){assert(h[j]>=0);sum+=h[j];}assert(h[0]==1&&sum<=choose(M,5));for(int j=d+1;j<MAX;j++)assert(h[j]==0);
 const int low[8]={2863,2874,2884,2895,2905,2915,2925,2934},high[8]={3733,3742,3751,3759,3767,3775,3782,3789};const int a=low[M-48],b=high[M-48];
 if(interval(a,b,jet(a),jet(b),0)){++passed;return;}fprintf(stderr,"FAIL core %d M %d lengths",core,M);for(int i=0;i<p;i++)fprintf(stderr," %d",ell[i]);fprintf(stderr,"\n");fail=true;
}
void last4(int total,int shortn,int maxprefix,unsigned active){int prefix=p-4;if(total<4||total>4*L||shortn+4<need)return;bool ready=false,all=false;preparedX=-1;
 for(int x=max(1,total-3*L);x<=min(L,total-3);x++){ell[prefix]=x;for(int y=max(1,total-x-2*L);y<=min(L,total-x-2);y++){ell[prefix+1]=y;for(int z=max(1,total-x-y-L);z<=min(L,total-x-y-1);z++){int w=total-x-y-z;ell[prefix+2]=z;ell[prefix+3]=w;if(shortn+(x<=3)+(y<=3)+(z<=3)+(w<=3)<need)continue;if(max(maxprefix,max(max(x,y),max(z,w)))<lowermax)continue;if(active&&active_refine(p,active)<0)continue;
  if(!ready){prepare4(prefix,total);ready=true;++groups;all=all_fiber(total);allgroups+=all;}
  ++seen;
  if(all){++passed;++tpass;++allpoints;continue;}
  int a=x-1,b=y-1,c=z-1;Vec v=F[0][0]+F[1][a]+F[2][b]+F[3][a+b]+F[4][c]+F[5][a+c]+F[6][b+c]+F[7][a+b+c];
  #ifdef DIAGNOSTIC
  rebuild();alignas(64) I vv[24];_mm512_store_si512(vv,v.a);_mm512_store_si512(vv+8,v.b);_mm512_store_si512(vv+16,v.c);for(int i=0;i<18;i++)assert(vv[i]==dot(tangentSeparate[M-51][i]));
#endif
  if(neg(v)){++passed;++tpass;++vecpasses;continue;}
  fallback();if(fail)return;
 }}}
}
void rec(int i,int rem,int shortn,int maxprefix,unsigned active){if(fail)return;if(i==p-4){last4(rem,shortn,maxprefix,active);return;}int a=max(1,rem-L*(p-i-1)),b=min(L,rem-(p-i-1));if(!i){a=max(a,lofirst);b=min(b,hifirst);}if(i==1){a=max(a,losecond);b=min(b,hisecond);}for(int x=a;x<=b;x++){ell[i]=x;int act=active?active_refine(i+1,active):0;if(act>=0)rec(i+1,rem-x,shortn+(x<=3),max(maxprefix,x),unsigned(act));if(fail)return;}}
int main(int argc,char**argv){assert(argc>=5);core=atoi(argv[1]);L=atoi(argv[2]);lowermax=atoi(argv[3]);assert(1<=lowermax&&lowermax<=L&&L<=12);ifstream in(string("fiber-band-")+argv[1]+"-"+argv[2]+"-"+argv[3]+".txt");assert(in>>p>>ng>>nt);G.resize(ng);for(auto &g:G){vector<pair<int,int>> q;for(int i=0;i<p;i++){in>>g[i];if(i!=g[i])q.emplace_back(i,g[i]);}if(!q.empty())Gdiff.push_back(q);}term.resize(nt);for(auto &t:term)in>>t.mask>>t.k>>t.c;for(auto &x:expected)in>>x;need=p-10;init();int mlo=atoi(argv[4]),mhi=argc>=6?atoi(argv[5]):mlo;lofirst=argc>=7?atoi(argv[6]):1;hifirst=argc>=8?atoi(argv[7]):L;losecond=argc>=9?atoi(argv[8]):1;hisecond=argc>=10?atoi(argv[9]):L;assert(Gdiff.size()<31);assert(51<=mlo&&mlo<=mhi&&mhi<=55);
 for(M=mlo;M<=mhi;M++){d=M-5;initV();groups=allgroups=allpoints=vecpasses=fullpasses=0;seen=passed=nodes=jets=tpass=0;maxdepth=0;auto start=chrono::steady_clock::now();rec(0,M,0,0,(1u<<Gdiff.size())-1);double elapsed=chrono::duration<double>(chrono::steady_clock::now()-start).count();if(fail)return 1;if(lofirst==1&&hifirst==L&&losecond==1&&hisecond==L)assert(seen==expected[M-48]);assert(seen==passed);printf("PASS %d %d %d %d orbits %llu tangent %llu nodes %llu jets %llu depth %d seconds %.3f\n",core,M,lofirst,hifirst,(unsigned long long)seen,(unsigned long long)tpass,(unsigned long long)nodes,(unsigned long long)jets,maxdepth,elapsed);printf("FIBERS %llu all %llu allpoints %llu vecpasses %llu fullpasses %llu\n",(unsigned long long)groups,(unsigned long long)allgroups,(unsigned long long)allpoints,(unsigned long long)vecpasses,(unsigned long long)fullpasses);fflush(stdout);}}
