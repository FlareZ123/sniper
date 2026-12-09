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
using namespace std;
using I=int64_t;using U=uint64_t;using B=__int128_t;
const int Q=4096, MAX=64, W=1<<28, T=1<<18;
struct Jet {I ml,mh,sh;};
struct Pow {alignas(64) I lo[MAX],hi[MAX],l1[MAX],h1[MAX],h2[MAX];};
Pow powers[Q+1];
void init(){for(int a=0;a<=Q;a++){auto &x=powers[a];x.lo[0]=x.hi[0]=W;for(int j=1;j<MAX;j++){x.lo[j]=x.lo[j-1]*a/Q;x.hi[j]=(x.hi[j-1]*a+Q-1)/Q;}for(int j=0;j<MAX;j++){x.l1[j]=j*x.lo[j];x.h1[j]=j*x.hi[j];x.h2[j]=I(j)*j*x.hi[j];}}}
I fl(I x,I y){assert(x>=0&&y>0);return x/y;}
I scaled(I a,I b,bool up){assert(a>=0&&b>0); B n=B(a)*T+(up?b-1:0);return I(n/b);}
I h[MAX];int d;
uint64_t nodes=0,jets=0;int maxdepth=0;
Jet jet(int a){++jets;auto &x=powers[a];I hl=0,hh=0,ml=0,mh=0,sh=0;
 for(int j=0;j<=d;j++){I u=h[j];hl+=u*x.lo[j];hh+=u*x.hi[j];ml+=u*x.l1[j];mh+=u*x.h1[j];sh+=u*x.h2[j];}
 assert(hl>0&&hh>=hl);return {scaled(ml,hh,false),min(I(d)*T,scaled(mh,hl,true)),min(I(d)*d*T,scaled(sh,hl,true))};}
I ex(Jet x){return T*(x.mh+x.sh)-x.ml*x.ml;}
// Convex-order upper bound with exact varying-threshold correction.
bool safe(int a,int b,Jet A,Jet C){
 I ea=ex(A),ec=ex(C),delta=max(I(0),C.mh-A.ml),D=delta*delta;
 // V <= max of endpoint variances plus D/4.
 I va=T*A.sh-A.ml*A.ml,vc=T*C.sh-C.ml*C.ml;
 I V4=4*max(va,vc)+D;
 // tau(z) >= tau(a)+slope * (mu_z-mu_a); slope = 2 a/(1-a)^3 / Vmax.
 // scaled by T^2, conservative lower bound at theta=1.
 I dm=max(I(0),C.ml-A.mh);
 if(a>0 && V4>0 && dm>0){B numerator=B(8)*a*Q*Q*dm*T*T*T;B denominator=B(Q-a)*(Q-a)*(Q-a)*V4; B cor=numerator/denominator; if(cor>I(1)<<60)cor=I(1)<<60;ec-=I(cor);}
 // max [(1-theta)ea+theta ec+D theta(1-theta)] < T^2[d+tau(a)].
 B n=max(ea,ec),den=1;
 I diff=ec-ea;
 if(D>0&&diff>-D&&diff<D){n=B(2)*D*(ea+ec)+B(D)*D+B(diff)*diff;den=B(4)*D;}
 I aq=Q-a;
 return n*aq*aq < den*B(T)*T*(I(d)*aq*aq+I(Q)*Q);
}
bool interval(int a,int b,Jet A,Jet C,int depth){++nodes;maxdepth=max(maxdepth,depth);if(safe(a,b,A,C))return true;if(b-a<=1)return false;int m=(a+b)/2;Jet M=jet(m);return interval(a,m,A,M,depth+1)&&interval(m,b,M,C,depth+1);}
struct Term{int mask,k,c;};
int p,ng,nt,ell[12],M,need,core,lofirst,hifirst,L,lowermax;vector<array<int,12>> G;vector<Term> term;I expected[8],seen=0,passed=0,skipped=0;bool fail=false;
int sums[4096];I poly[8][MAX];
I choose(int n,int k){I r=1;for(int i=1;i<=k;i++)r=r*(n-i+1)/i;return r;}
bool canonical(int prefix){for(auto &g:G){for(int i=0;i<prefix;i++){if(g[i]>=prefix)break;if(ell[i]<ell[g[i]])break;if(ell[i]>ell[g[i]])return false;}}return true;}
void prepare(int prefix){sums[0]=0;for(int i=0;i<prefix;i++)for(int s=0;s<(1<<i);s++)sums[s+(1<<i)]=sums[s]+ell[i];
 for(auto &a:poly)fill(a,a+MAX,0);int mask=(1<<prefix)-1;
 for(auto t:term){int m=t.mask>>prefix;int e=sums[t.mask&mask]+__builtin_popcount(unsigned(m))-t.k;assert(e>=0&&e<MAX);poly[m][e]+=t.c;}
 for(auto &a:poly){I acc[5]={};for(int i=0;i<MAX;i++){acc[0]+=a[i];for(int k=1;k<5;k++)acc[k]+=acc[k-1];a[i]=acc[4];}}
}
void evaluate(){++seen;
 // all l>=4 or fewer than two short classes already excluded; enumerate residual only.
 int shift[8]={0};for(int m=1;m<8;m++)shift[m]=shift[m&(m-1)]+ell[p-3+__builtin_ctz(unsigned(m))]-1;
 fill(h,h+MAX,0);for(int m=0;m<8;m++)for(int j=shift[m];j<MAX;j++)h[j]+=poly[m][j-shift[m]];
 I sum=0;for(int j=0;j<=d;j++){if(h[j]<0){fprintf(stderr,"NEG j=%d h=%lld l=",j,(long long)h[j]);for(int i=0;i<p;i++)fprintf(stderr," %d",ell[i]);fprintf(stderr,"\n");abort();}sum+=h[j];}assert(h[0]==1&&sum<=choose(M,5));for(int j=d+1;j<MAX;j++)assert(h[j]==0);
 const bool cap6=(L==6&&lowermax==1);
 const int a=cap6?2048:0,b=cap6?3796:Q;
 // Cap-six run uses the inherited two extreme-axis bounds; other runs cover [0,1].
 Jet A=cap6?jet(a):Jet{0,0,0};
 if(interval(a,b,A,jet(b),0)){++passed;return;}
 fprintf(stderr,"FAIL core %d M %d lengths",core,M);for(int i=0;i<p;i++)fprintf(stderr," %d",ell[i]);fprintf(stderr,"\n");fail=true;
}
void last3(int total,int shortn){int prefix=p-3;if(total<3||total>3*L||shortn+3<need)return;bool ready=false;
 for(int x=max(1,total-2*L);x<=min(L,total-2);x++){ell[prefix]=x;for(int y=max(1,total-x-L);y<=min(L,total-x-1);y++){int z=total-x-y;ell[prefix+1]=y;ell[prefix+2]=z;if(shortn+(x<=3)+(y<=3)+(z<=3)<need)continue;if(*max_element(ell,ell+p)<lowermax)continue;if(!canonical(p))continue;if(!ready){prepare(prefix);ready=true;}evaluate();if(fail)return;}}
}
void rec(int i,int rem,int shortn){if(fail)return;if(i==p-3){last3(rem,shortn);return;}int a=max(1,rem-L*(p-i-1)),b=min(L,rem-(p-i-1));if(!i){a=max(a,lofirst);b=min(b,hifirst);}for(int x=a;x<=b;x++){ell[i]=x;if(canonical(i+1))rec(i+1,rem-x,shortn+(x<=3));if(fail)return;}}
int main(int argc,char**argv){assert(argc>=5);core=atoi(argv[1]);L=atoi(argv[2]);lowermax=atoi(argv[3]);assert(1<=lowermax&&lowermax<=L&&L<=12);ifstream in(string("band-")+argv[1]+"-"+argv[2]+"-"+argv[3]+".txt");assert(in>>p>>ng>>nt);G.resize(ng);for(auto &g:G)for(int i=0;i<p;i++)in>>g[i];term.resize(nt);for(auto &t:term)in>>t.mask>>t.k>>t.c;for(auto &x:expected)in>>x;need=p-10;init();int mlo=atoi(argv[4]),mhi=argc>=6?atoi(argv[5]):mlo;lofirst=argc>=7?atoi(argv[6]):1;hifirst=argc>=8?atoi(argv[7]):L;assert(48<=mlo&&mlo<=mhi&&mhi<=55);
 for(M=mlo;M<=mhi;M++){d=M-5;seen=passed=nodes=jets=0;maxdepth=0;auto start=chrono::steady_clock::now();rec(0,M,0);double elapsed=chrono::duration<double>(chrono::steady_clock::now()-start).count();if(fail)return 1;if(lofirst==1&&hifirst==L)assert(seen==expected[M-48]);assert(seen==passed);printf("PASS %d %d %d %d orbits %llu nodes %llu jets %llu depth %d seconds %.3f\n",core,M,lofirst,hifirst,(unsigned long long)seen,(unsigned long long)nodes,(unsigned long long)jets,maxdepth,elapsed);fflush(stdout);}}
