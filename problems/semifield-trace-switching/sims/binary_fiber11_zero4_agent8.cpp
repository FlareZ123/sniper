#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <set>
#include <vector>
#include <immintrin.h>
#include <omp.h>
using namespace std;
constexpr int Q=2048,N=Q-1,M=89,H=23;
int expv[2*N],lg[Q],tr[Q];
using Coeff=array<int,5>; using Roots=array<int,4>;
const int E[2][5]={{1,24,15,76,83},{28,31,19,66,25}};
int V[2][M][5];
uint32_t word[2][2*N+16];
int mul(int a,int b){return a&&b?expv[lg[a]+lg[b]]:0;}
int inv(int a){assert(a);return expv[N-lg[a]];}
void init(){int x=1;fill(lg,lg+Q,-1);for(int i=0;i<N;i++){assert(x&&lg[x]==-1);expv[i]=expv[i+N]=x;lg[x]=i;x<<=1;if(x&Q)x^=0x805;}assert(x==1);for(x=0;x<Q;x++){int s=x,y=x;for(int j=1;j<11;j++){y=mul(y,y);s^=y;}assert(s==0||s==1);tr[x]=s;}for(int k=0;k<2;k++){for(int i=0;i<M;i++)for(int j=0;j<5;j++)V[k][i][j]=expv[H*i*E[k][j]%N];for(int i=0;i<N;i++){uint32_t w=0;for(int j=0;j<H;j++)w|=uint32_t(tr[expv[(i+M*j*(k?5:1))%N]])<<j;word[k][i]=word[k][i+N]=w;}for(int i=2*N;i<2*N+16;i++)word[k][i]=word[k][i%N];}}
Coeff null4(int k,const Roots& z){int a[4][5],piv[4],r=0;for(int i=0;i<4;i++)copy(V[k][z[i]],V[k][z[i]]+5,a[i]);for(int j=0;j<5;j++){int i=r;while(i<4&&!a[i][j])i++;if(i==4)continue;for(int l=0;l<5;l++)swap(a[i][l],a[r][l]);int t=inv(a[r][j]);for(int l=j;l<5;l++)a[r][l]=mul(t,a[r][l]);for(int i=0;i<4;i++)if(i!=r&&a[i][j]){int t=a[i][j];for(int l=j;l<5;l++)a[i][l]^=mul(t,a[r][l]);}piv[r++]=j;}assert(r==4);int f=0;while(find(piv,piv+r,f)!=piv+r)f++;Coeff b{};b[f]=1;for(int i=0;i<r;i++)b[piv[i]]=a[i][f];return b;}
int eval(int k,int t,const Coeff& b){int x=0;for(int j=0;j<5;j++)x^=mul(V[k][t][j],b[j]);return x;}
Roots canonical(Roots z){Roots best=z;for(int a:z)for(int j=0,m=1;j<11;j++,m=2*m%M){Roots s{};for(int i=0;i<4;i++)s[i]=(z[i]-a+M)*m%M;sort(s.begin(),s.end());best=min(best,s);}return best;}
struct Result{int lo=N,hi=0;uint64_t cases=0,low=0,high=0;int a=0,b=0;};
Result check(const Roots& z){Coeff c[2]={null4(0,z),null4(1,z)};int logs[2][M],zz[2]={},common=0;for(int t=0;t<M;t++){for(int k=0;k<2;k++){logs[k][t]=lg[eval(k,t,c[k])];zz[k]+=logs[k][t]<0;}common+=logs[0][t]<0&&logs[1][t]<0;}assert(zz[0]>=4&&zz[0]<=5&&zz[1]>=4&&zz[1]<=5&&common==4);Result r;
for(int a=0;a<N;a+=H){uint32_t w0[M];int base=0;for(int t=0;t<M;t++){w0[t]=logs[0][t]<0?0:word[0][a+logs[0][t]];if(logs[1][t]<0)base+=__builtin_popcount(w0[t]);}
for(int b=0;b<N;b+=16){__m512i acc=_mm512_set1_epi32(base);for(int t=0;t<M;t++)if(logs[1][t]>=0){__m512i s=_mm512_loadu_si512((const void*)(word[1]+logs[1][t]+b));s=_mm512_xor_si512(s,_mm512_set1_epi32(w0[t]));acc=_mm512_add_epi32(acc,_mm512_popcnt_epi32(s));}alignas(64) int out[16];_mm512_store_si512((void*)out,acc);for(int j=0;j<16&&b+j<N;j++){int w=out[j];assert(!(w&1));r.cases++;r.low+=w<=489;r.high+=w>=N-489;if(w<r.lo){r.lo=w;r.a=a;r.b=b+j;}r.hi=max(r.hi,w);if(a==0&&b==0&&j==0){int direct=0;for(int t=0;t<M;t++)for(int h=0;h<H;h++){int p=eval(0,t,c[0]),q=eval(1,t,c[1]);direct+=tr[mul(p,expv[M*h])]^tr[mul(q,expv[M*h*5%N])];}assert(w==direct);}}}}
assert(r.cases==uint64_t(M)*N);return r;}
int main(int argc,char**argv){init();vector<Roots> reps;uint64_t nr=0;for(int i=1;i<M;i++)for(int j=i+1;j<M;j++)for(int k=j+1;k<M;k++){Roots z={0,i,j,k};nr++;if(canonical(z)==z)reps.push_back(z);}assert(nr==109736&&reps.size()==2494);int first=argc>1?atoi(argv[1]):0,last=argc>2?atoi(argv[2]):reps.size();assert(0<=first&&first<last&&last<=(int)reps.size());uint64_t count=0,low=0,high=0;int lo=N,hi=0;int besti=-1,besta=-1,bestb=-1;
#pragma omp parallel for schedule(dynamic,1) reduction(+:count,low,high) reduction(max:hi)
for(int i=first;i<last;i++){auto r=check(reps[i]);count+=r.cases;low+=r.low;high+=r.high;hi=max(hi,r.hi);
#pragma omp critical
{if(r.lo<lo){lo=r.lo;besti=i;besta=r.a;bestb=r.b;}}}
assert(count==uint64_t(last-first)*M*N);cout<<"range="<<first<<".."<<last<<" count="<<count<<" min="<<lo<<" max="<<hi<<" low="<<low<<" high="<<high<<" best="<<besti<<","<<besta<<","<<bestb<<" roots=";for(int x:reps[besti])cout<<x<<",";cout<<"\n";}
