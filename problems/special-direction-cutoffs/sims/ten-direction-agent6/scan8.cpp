#include <immintrin.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;
using V=__m512i;
int p,hi;V vp,zero,ct,st,X[9];long long tested=0,gated=0,passed=0;int a8,a6,a5,a4,a3,a2,a1;int maxa;
inline V add(V a,V b){V x=_mm512_add_epi8(a,b);return _mm512_mask_sub_epi8(x,_mm512_cmp_epu8_mask(x,vp,_MM_CMPINT_GE),x,vp);}
inline V scalar(V a,int x){V z=zero;for(;x;x--)z=add(z,a);return z;}
inline long long sum(V z){return _mm512_reduce_add_epi64(_mm512_sad_epu8(z,zero));}
inline bool gate(V F){long long c=sum(_mm512_permutexvar_epi8(F,ct))-120*64-120*(64-p);long long s=sum(_mm512_permutexvar_epi8(F,st))-120*64;return c*c+s*s>=1LL*63*63*p*p;}
void exact(V F){gated++;alignas(64) uint8_t u[64];_mm512_store_si512(u,F);int H[128]={},s=0,q=0;for(int j=0;j<p;j++){int r=u[j];H[r]++;if(2*r>=p)r-=p;s+=r;q+=r*r;}for(int c=0;c<p;c++){if(40LL*q<=1LL*p*p*p){passed++;cout<<"PASS "<<p<<' '<<a8<<' '<<a6<<' '<<a5<<' '<<a4<<' '<<a3<<' '<<a2<<' '<<a1<<' '<<c<<' '<<q<<'\n';}int h=H[(hi+p-c)%p];q+=2*s+p-p*h;s+=p-p*h;}}
int main(int argc,char**argv){assert(argc==4);p=atoi(argv[1]);a8=atoi(argv[2]);a6=atoi(argv[3]);assert(p<=63);hi=(p-1)/2;vp=_mm512_set1_epi8(p);zero=_mm512_setzero_si512();alignas(64) uint8_t U[64]={},C[64]={},S[64]={};ifstream in("table"+to_string(p)+".txt");int x;for(int i=0;i<p;i++){in>>x;assert(in&&x>=0&&x<=240);C[i]=x;}for(int i=0;i<p;i++){in>>x;assert(in&&x>=0&&x<=240);S[i]=x;}assert(C[0]==240&&S[0]==120);ct=_mm512_load_si512(C);st=_mm512_load_si512(S);for(int j=1;j<=8;j++){for(int i=0;i<p;i++){int v=1;for(int z=0;z<j;z++)v=v*i%p;U[i]=v;}X[j]=_mm512_load_si512(U);}auto T=chrono::steady_clock::now();V F5=add(scalar(X[8],a8),scalar(X[6],a6));for(a5=0;a5<=hi;a5++,F5=add(F5,X[5])){V F4=F5;for(a4=0;a4<p;a4++,F4=add(F4,X[4])){V F3=F4;int m3=a5?hi*2:hi;for(a3=0;a3<=m3;a3++,F3=add(F3,X[3])){V F2=F3;int m1=(a5||a3)?hi*2:hi;for(a2=0;a2<p;a2++,F2=add(F2,X[2])){V F=F2;tested+=m1+1;for(a1=0;a1<=m1;a1++,F=add(F,X[1]))if(gate(F))exact(F);}}}}long long want=1LL*p*p*p*p*p+p*p;assert(tested==want/2);cout<<"DONE "<<p<<' '<<a8<<' '<<a6<<' '<<tested<<' '<<gated<<' '<<passed<<' '<<chrono::duration<double>(chrono::steady_clock::now()-T).count()<<'\n';}
