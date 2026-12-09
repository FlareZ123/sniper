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
using I=int64_t;using U=unsigned long long;using B=__int128_t;
const int Q=4096,MAX=64,W=1<<24,T=1<<18;
struct Jet{I ml,mh,sh;};
struct Pow{alignas(64) int lo[MAX],hi[MAX],l1[MAX],h1[MAX],h2[MAX];};
Pow powers[Q+1];
void init(){for(int a=0;a<=3796;a++){auto &x=powers[a];x.lo[0]=x.hi[0]=W;for(int j=1;j<MAX;j++){x.lo[j]=I(x.lo[j-1])*a/Q;x.hi[j]=(I(x.hi[j-1])*a+Q-1)/Q;}for(int j=0;j<MAX;j++){x.l1[j]=j*x.lo[j];x.h1[j]=j*x.hi[j];I v=I(j)*j*x.hi[j];assert(v<=INT_MAX);x.h2[j]=v;}}}
I scaled(I a,I b,bool up){assert(a>=0&&b>0);B n=B(a)*T+(up?b-1:0);I g=I(double(a)/double(b)*T)+(up?1:0);if(B(g)*b<=n&&B(g+1)*b>n)return g;if(g>0&&B(g-1)*b<=n&&B(g)*b>n)return g-1;return I(n/b);}
alignas(64) int h[MAX];int d;
U nodes=0,jets=0;int maxdepth=0;
inline __m512i mul32(__m512i a,__m512i b){return _mm512_add_epi64(_mm512_mul_epi32(a,b),_mm512_mul_epi32(_mm512_srli_epi64(a,32),_mm512_srli_epi64(b,32)));}
Jet jet(int a){++jets;auto &x=powers[a];__m512i hl=_mm512_setzero_si512(),hh=hl,ml=hl,mh=hl,sh=hl;
 for(int j=0;j<MAX;j+=16){__m512i u=_mm512_load_si512(h+j);hl=_mm512_add_epi64(hl,mul32(u,_mm512_load_si512(x.lo+j)));hh=_mm512_add_epi64(hh,mul32(u,_mm512_load_si512(x.hi+j)));ml=_mm512_add_epi64(ml,mul32(u,_mm512_load_si512(x.l1+j)));mh=_mm512_add_epi64(mh,mul32(u,_mm512_load_si512(x.h1+j)));sh=_mm512_add_epi64(sh,mul32(u,_mm512_load_si512(x.h2+j)));}
 I L=_mm512_reduce_add_epi64(hl),H=_mm512_reduce_add_epi64(hh);assert(L>0&&H>=L);return {scaled(_mm512_reduce_add_epi64(ml),H,false),min(I(d)*T,scaled(_mm512_reduce_add_epi64(mh),L,true)),min(I(d)*d*T,scaled(_mm512_reduce_add_epi64(sh),L,true))};}
I ex(Jet x){return T*(x.mh+x.sh)-x.ml*x.ml;}
inline bool quad(int a,I ea,I ec,I D){B n=max(ea,ec),den=1;I diff=ec-ea;if(D>0&&diff>-D&&diff<D){n=B(2)*D*(ea+ec)+B(D)*D+B(diff)*diff;den=B(4)*D;}I aq=Q-a;return n*aq*aq<den*B(T)*T*(I(d)*aq*aq+I(Q)*Q);}
bool safe(int a,int b,Jet A,Jet C){I ea=ex(A),ec=ex(C),delta=max(I(0),C.mh-A.ml),D=delta*delta;if(quad(a,ea,ec,D))return true;I va=T*A.sh-A.ml*A.ml,vc=T*C.sh-C.ml*C.ml,V4=4*max(va,vc)+D,dm=max(I(0),C.ml-A.mh);if(a>0&&V4>0&&dm>0){B numerator=B(8)*a*Q*Q*dm*T*T*T;B denominator=B(Q-a)*(Q-a)*(Q-a)*V4;B cor=numerator/denominator;if(cor>(I(1)<<60))cor=I(1)<<60;return quad(a,ea,ec-I(cor),D);}return false;}
bool interval(int a,int b,Jet A,Jet C,int depth){++nodes;maxdepth=max(maxdepth,depth);if(safe(a,b,A,C))return true;if(b-a<=1)return false;int m=(a+b)/2;Jet M=jet(m);return interval(a,m,A,M,depth+1)&&interval(m,b,M,C,depth+1);}
struct Term{int mask,k,c;};
int p,ng,nt,ell[12],M,need,core,lofirst,hifirst,losecond,hisecond,L,lowermax;vector<vector<pair<int,int>>> Gdiff;vector<Term> term;I expected[8],seen=0,passed=0;bool fail=false;
int sums[4096];alignas(64) int poly[8][128];
I choose(int n,int k){I r=1;for(int i=1;i<=k;i++)r=r*(n-i+1)/i;return r;}
int active_refine(int prefix,unsigned active){unsigned out=0;while(active){int k=__builtin_ctz(active);active&=active-1;for(auto [i,j]:Gdiff[k]){if(i>=prefix||j>=prefix){out|=1u<<k;break;}if(ell[i]<ell[j])break;if(ell[i]>ell[j])return -1;}}return int(out);}
void prepare(int prefix){sums[0]=0;for(int i=0;i<prefix;i++)for(int s=0;s<(1<<i);s++)sums[s+(1<<i)]=sums[s]+ell[i];for(auto &a:poly)fill(a,a+128,0);int mask=(1<<prefix)-1;for(auto t:term){int m=t.mask>>prefix;int e=sums[t.mask&mask]+__builtin_popcount(unsigned(m))-t.k;assert(e>=0&&e<MAX);poly[m][64+e]+=t.c;}for(auto &a:poly){int acc[5]={};for(int i=64;i<128;i++){acc[0]+=a[i];for(int k=1;k<5;k++)acc[k]+=acc[k-1];a[i]=acc[4];}}}
#include "weights.hpp"
struct Vec{__m512i a,b,c;};
Vec operator+(Vec x,Vec y){return {_mm512_add_epi64(x.a,y.a),_mm512_add_epi64(x.b,y.b),_mm512_add_epi64(x.c,y.c)};}
Vec vmax(Vec x,Vec y){return {_mm512_max_epi64(x.a,y.a),_mm512_max_epi64(x.b,y.b),_mm512_max_epi64(x.c,y.c)};}
Vec vmul(Vec x,I c){auto v=_mm512_set1_epi64(c);return {_mm512_mullo_epi64(x.a,v),_mm512_mullo_epi64(x.b,v),_mm512_mullo_epi64(x.c,v)};}
Vec zero(){auto z=_mm512_setzero_si512();return {z,z,z};}
bool neg(Vec x){auto z=_mm512_setzero_si512();return _mm512_cmp_epi64_mask(x.a,z,_MM_CMPINT_LT)==255&&_mm512_cmp_epi64_mask(x.b,z,_MM_CMPINT_LT)==255&&(_mm512_cmp_epi64_mask(x.c,z,_MM_CMPINT_LT)&3)==3;}
Vec V[MAX],F[16][56],H[8][56],K[4][56];
U groups[6]={},bulk[6]={},bulkpoints[6]={},vecpasses=0,fullpasses=0;I cnt[6][61][3][2];
void initV(){for(int e=0;e<MAX;e++){alignas(64) I w[24]={};for(int r=0;r<18;r++)for(int j=e;j<=d;j++)w[r]+=choose(j-e+4,4)*I(tangentSeparate[M-51][r][j]);V[e]={_mm512_load_si512(w),_mm512_load_si512(w+8),_mm512_load_si512(w+16)};}}
void initcount(){for(int n=0;n<=5;n++)for(int s=0;s<=60;s++)for(int k=0;k<=2;k++)for(int b=0;b<=1;b++){I v=0;if(!n)v=s==0&&k==0&&!b;else for(int x=1;x<=L&&x<=s;x++)v+=cnt[n-1][s-x][max(0,k-(x<=3))][b&&x<lowermax];cnt[n][s][k][b]=v;}}
I count(int i,int rem,int shortn,bool big,unsigned active){if(rem<0||rem>60||p-i>5)return 0;int k=max(0,need-shortn);I n=cnt[p-i][rem][k][!big];if(!active||!n||i==p)return n;I v=0;for(int x=max(1,rem-L*(p-i-1));x<=min(L,rem-(p-i-1));x++){ell[i]=x;int a=active_refine(i+1,active);if(a>=0)v+=count(i+1,rem-x,shortn+(x<=3),big||x>=lowermax,unsigned(a));}return v;}
inline int slo(int n,int k,int t){return max(0,t-(n-k)*(L-1));}
inline int shi(int k,int t){return min(t,k*(L-1));}
void prepare5(int prefix,int t){sums[0]=0;for(int i=0;i<prefix;i++)for(int j=0;j<(1<<i);j++)sums[j+(1<<i)]=sums[j]+ell[i];int mask=(1<<prefix)-1;int R[32][MAX]={},el[32],eh[32];fill(el,el+32,MAX);fill(eh,eh+32,-1);for(auto u:term){int m=u.mask>>prefix,e=sums[u.mask&mask]+__builtin_popcount(unsigned(m))-u.k;assert(e>=0&&e<MAX);R[m][e]+=u.c;el[m]=min(el[m],e);eh[m]=max(eh[m],e);}for(int m=0;m<16;m++){int pc=__builtin_popcount(unsigned(m)),mc=31^m,a=slo(5,pc,t),b=shi(pc,t);for(int s=a;s<=b;s++)F[m][s]=zero();for(int e=el[m];e<=eh[m];e++)if(int c=R[m][e])for(int s=a;s<=b;s++){assert(e+s<MAX);F[m][s]=F[m][s]+vmul(V[e+s],c);}for(int e=el[mc];e<=eh[mc];e++)if(int c=R[mc][e])for(int s=a;s<=b;s++){assert(e+t-s<MAX);F[m][s]=F[m][s]+vmul(V[e+t-s],c);}}}
template<int N>bool bound(Vec (&A)[N][56],int n,int t){Vec v=zero();for(int m=0;m<N;m++){int pc=__builtin_popcount(unsigned(m)),a=slo(n,pc,t),b=shi(pc,t);Vec u=A[m][a];for(int s=a+1;s<=b;s++)u=vmax(u,A[m][s]);v=v+u;}return neg(v);}
template<int N>void condition(Vec (&A)[2*N][56],Vec (&Bv)[N][56],int n,int t,int x){for(int m=0;m<N;m++){int pc=__builtin_popcount(unsigned(m)),a=slo(n,pc,t),b=shi(pc,t);for(int s=a;s<=b;s++)Bv[m][s]=A[2*m][s]+A[2*m+1][s+x];}}
void acceptbulk(int n,I k){seen+=k;passed+=k;++bulk[n];bulkpoints[n]+=k;}
int oldprefix[12],oldvalid=0;
void rebuild(){int prefix=p-3;if(!oldvalid||!equal(ell,ell+prefix,oldprefix)){prepare(prefix);copy(ell,ell+prefix,oldprefix);oldvalid=1;}int shift[8]={0};for(int m=1;m<8;m++)shift[m]=shift[m&(m-1)]+ell[p-3+__builtin_ctz(unsigned(m))]-1;for(int j=0;j<MAX;j+=16){__m512i u=_mm512_setzero_si512();for(int m=0;m<8;m++)u=_mm512_add_epi32(u,_mm512_loadu_si512(poly[m]+64+j-shift[m]));_mm512_store_si512(h+j,u);}}
void fallback(){rebuild();I sum=0;for(int j=0;j<=d;j++){assert(h[j]>=0);sum+=h[j];}assert(h[0]==1&&sum<=choose(M,5));for(int j=d+1;j<MAX;j++)assert(h[j]==0);const int low[5]={2895,2905,2915,2925,2934},high[5]={3759,3767,3775,3782,3789};const int a=low[M-51],b=high[M-51];if(interval(a,b,jet(a),jet(b),0)){++passed;++fullpasses;return;}fprintf(stderr,"FAIL core %d M %d lengths",core,M);for(int i=0;i<p;i++)fprintf(stderr," %d",ell[i]);fprintf(stderr,"\n");fail=true;}
void last3(int total,int shortn,bool big,unsigned active){int i=p-3,t=total-3;++groups[3];I n=cnt[3][total][max(0,need-shortn)][!big];if(!n)return;if(bound(K,3,t)){acceptbulk(3,count(i,total,shortn,big,active));return;}for(int z=max(1,total-2*L);z<=min(L,total-2);z++){ell[i]=z;int act=active?active_refine(i+1,active):0;if(act<0)continue;Vec u=K[0][0]+K[1][z-1];for(int w=max(1,total-z-L);w<=min(L,total-z-1);w++){int v=total-z-w;ell[i+1]=w;ell[i+2]=v;if(shortn+(z<=3)+(w<=3)+(v<=3)<need||(!big&&max(z,max(w,v))<lowermax))continue;if(act&&active_refine(p,unsigned(act))<0)continue;++seen;Vec q=u+K[2][w-1]+K[3][z+w-2];
#ifdef DIAGNOSTIC
 rebuild();alignas(64) I vv[24];_mm512_store_si512(vv,q.a);_mm512_store_si512(vv+8,q.b);_mm512_store_si512(vv+16,q.c);for(int r=0;r<18;r++){I s=0;for(int j=0;j<=d;j++)s+=I(h[j])*tangentSeparate[M-51][r][j];assert(s==vv[r]);}
#endif
 if(neg(q)){++passed;++vecpasses;}else{fallback();if(fail)return;}}}}
void last4(int total,int shortn,bool big,unsigned active){int i=p-4,t=total-4;++groups[4];if(bound(H,4,t)){acceptbulk(4,count(i,total,shortn,big,active));return;}for(int y=max(1,total-3*L);y<=min(L,total-3);y++){int r=total-y,s=shortn+(y<=3);bool b=big||y>=lowermax;if(!cnt[3][r][max(0,need-s)][!b])continue;ell[i]=y;int act=active?active_refine(i+1,active):0;if(act<0)continue;condition(H,K,3,r-3,y-1);last3(r,s,b,unsigned(act));if(fail)return;}}
void last5(int total,int shortn,bool big,unsigned active){int i=p-5,t=total-5;if(!cnt[5][total][max(0,need-shortn)][!big])return;++groups[5];prepare5(i,t);if(bound(F,5,t)){acceptbulk(5,count(i,total,shortn,big,active));return;}for(int x=max(1,total-4*L);x<=min(L,total-4);x++){int r=total-x,s=shortn+(x<=3);bool b=big||x>=lowermax;if(!cnt[4][r][max(0,need-s)][!b])continue;ell[i]=x;int act=active?active_refine(i+1,active):0;if(act<0)continue;condition(F,H,4,r-4,x-1);last4(r,s,b,unsigned(act));if(fail)return;}}
void rec(int i,int rem,int shortn,bool big,unsigned active){if(fail)return;if(i==p-5){last5(rem,shortn,big,active);return;}int a=max(1,rem-L*(p-i-1)),b=min(L,rem-(p-i-1));if(!i){a=max(a,lofirst);b=min(b,hifirst);}if(i==1){a=max(a,losecond);b=min(b,hisecond);}for(int x=a;x<=b;x++){ell[i]=x;int act=active?active_refine(i+1,active):0;if(act>=0)rec(i+1,rem-x,shortn+(x<=3),big||x>=lowermax,unsigned(act));if(fail)return;}}
int main(int argc,char**argv){assert(argc>=5);core=atoi(argv[1]);L=atoi(argv[2]);lowermax=atoi(argv[3]);assert(1<=lowermax&&lowermax<=L&&L<=12);ifstream in(string("fiber-band-")+argv[1]+"-"+argv[2]+"-"+argv[3]+".txt");assert(in>>p>>ng>>nt);for(int k=0;k<ng;k++){vector<pair<int,int>> q;for(int i=0,j;i<p;i++){in>>j;if(i!=j)q.emplace_back(i,j);}if(!q.empty())Gdiff.push_back(q);}term.resize(nt);int norm=0;for(auto &u:term){in>>u.mask>>u.k>>u.c;norm+=abs(u.c);}assert(norm<=742);for(auto &x:expected)in>>x;need=p-10;assert(need>=0&&need<=2);init();initcount();int mlo=atoi(argv[4]),mhi=argc>=6?atoi(argv[5]):mlo;lofirst=argc>=7?atoi(argv[6]):1;hifirst=argc>=8?atoi(argv[7]):L;losecond=argc>=9?atoi(argv[8]):1;hisecond=argc>=10?atoi(argv[9]):L;assert(Gdiff.size()<31);assert(51<=mlo&&mlo<=mhi&&mhi<=55);
 for(M=mlo;M<=mhi;M++){d=M-5;initV();fill(groups,groups+6,0);fill(bulk,bulk+6,0);fill(bulkpoints,bulkpoints+6,0);seen=passed=nodes=jets=vecpasses=fullpasses=0;oldvalid=maxdepth=0;auto start=chrono::steady_clock::now();rec(0,M,0,false,(1u<<Gdiff.size())-1);double elapsed=chrono::duration<double>(chrono::steady_clock::now()-start).count();if(fail)return 1;if(lofirst==1&&hifirst==L&&losecond==1&&hisecond==L)assert(seen==expected[M-48]);assert(seen==passed);assert(U(seen)==bulkpoints[5]+bulkpoints[4]+bulkpoints[3]+vecpasses+fullpasses);printf("PASS %d %d %d %d %d %d orbits %llu nodes %llu jets %llu depth %d seconds %.3f\n",core,M,lofirst,hifirst,losecond,hisecond,(U)seen,nodes,jets,maxdepth,elapsed);printf("BULK5 %llu %llu %llu BULK4 %llu %llu %llu BULK3 %llu %llu %llu vec %llu fallback %llu\n",groups[5],bulk[5],bulkpoints[5],groups[4],bulk[4],bulkpoints[4],groups[3],bulk[3],bulkpoints[3],vecpasses,fullpasses);fflush(stdout);}}
