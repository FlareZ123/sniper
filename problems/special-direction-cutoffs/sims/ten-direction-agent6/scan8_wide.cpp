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
int p,hi,cap,threshold; V vp,zero,ct[3],st[3]; long long tested=0,gated=0,passed=0; int a8,a6,a5,a4,a3,a2,a1;
inline V addv(V a,V b){
 // Compare before adding; unsigned a+b can wrap for p>128.
 V x=_mm512_add_epi8(a,b); auto m=_mm512_cmp_epu8_mask(a,_mm512_sub_epi8(vp,b),_MM_CMPINT_GE);return _mm512_mask_sub_epi8(x,m,x,vp);
}
template<int B> struct W{V v[B];};
template<int B> inline W<B> add(W<B>a,W<B>b){W<B>r;for(int j=0;j<B;j++)r.v[j]=addv(a.v[j],b.v[j]);return r;}
template<int B> inline W<B> scalar(W<B>a,int x){W<B>z;for(int j=0;j<B;j++)z.v[j]=zero;for(;x;x--)z=add(z,a);return z;}
template<int B> inline V lookup(V F,const V *T){
 if constexpr(B==1)return _mm512_permutexvar_epi8(F,T[0]);
 V z=_mm512_permutex2var_epi8(T[0],F,T[1]);
 if constexpr(B==3)z=_mm512_mask_permutexvar_epi8(z,_mm512_cmp_epu8_mask(F,_mm512_set1_epi8(128),_MM_CMPINT_GE),F,T[2]);
 return z;
}
inline long long sum(V z){return _mm512_reduce_add_epi64(z);}
template<int B> inline bool gate(W<B> F){V c=zero,s=zero;for(int j=0;j<B;j++){c=_mm512_add_epi64(c,_mm512_sad_epu8(lookup<B>(F.v[j],ct),zero));s=_mm512_add_epi64(s,_mm512_sad_epu8(lookup<B>(F.v[j],st),zero));}long long C=sum(c)-120*64*B-120*(64*B-p),S=sum(s)-120*64*B;return C*C+S*S>=1LL*threshold*threshold*p*p;}
template<int B> void exact(W<B> F){gated++;alignas(64) uint8_t u[64*B];for(int j=0;j<B;j++)_mm512_store_si512(u+64*j,F.v[j]);int H[256]={},s=0,q=0;for(int j=0;j<p;j++){int r=u[j];assert(r<p);H[r]++;if(2*r>=p)r-=p;s+=r;q+=r*r;}for(int c=0;c<p;c++){if(q<=cap){passed++;cout<<"PASS "<<p<<' '<<a8<<' '<<a6<<' '<<a5<<' '<<a4<<' '<<a3<<' '<<a2<<' '<<a1<<' '<<c<<' '<<q<<'\n';}int h=H[(hi+p-c)%p];q+=2*s+p-p*h;s+=p-p*h;}}
template<int B> void run(){W<B>X[9];alignas(64) uint8_t U[64*B]={},C[64*B]={},S[64*B]={};ifstream in("table"+to_string(p)+".txt");int x;for(int i=0;i<p;i++){in>>x;assert(in&&x>=0&&x<=240);C[i]=x;}for(int i=0;i<p;i++){in>>x;assert(in&&x>=0&&x<=240);S[i]=x;}assert(C[0]==240&&S[0]==120);for(int j=0;j<B;j++){ct[j]=_mm512_load_si512(C+64*j);st[j]=_mm512_load_si512(S+64*j);}for(int j=1;j<=8;j++){for(int i=0;i<p;i++){int v=1;for(int z=0;z<j;z++)v=v*i%p;U[i]=v;}for(int b=0;b<B;b++)X[j].v[b]=_mm512_load_si512(U+64*b);}auto T=chrono::steady_clock::now();W<B>F5=add(scalar(X[8],a8),scalar(X[6],a6));for(a5=0;a5<=hi;a5++,F5=add(F5,X[5])){W<B>F4=F5;for(a4=0;a4<p;a4++,F4=add(F4,X[4])){W<B>F3=F4;int m3=a5?hi*2:hi;for(a3=0;a3<=m3;a3++,F3=add(F3,X[3])){W<B>F2=F3;int m1=(a5||a3)?hi*2:hi;for(a2=0;a2<p;a2++,F2=add(F2,X[2])){W<B> F=F2;tested+=m1+1;for(a1=0;a1<=m1;a1++,F=add(F,X[1]))if(gate(F))exact(F);}}}}long long want=1LL*p*p*p*p*p+p*p;assert(tested==want/2);cout<<"DONE "<<p<<' '<<a8<<' '<<a6<<' '<<tested<<' '<<gated<<' '<<passed<<' '<<chrono::duration<double>(chrono::steady_clock::now()-T).count()<<'\n';}
int main(int argc,char**argv){assert(argc==6);p=atoi(argv[1]);a8=atoi(argv[2]);a6=atoi(argv[3]);cap=atoi(argv[4]);threshold=atoi(argv[5]);assert(p<=191);hi=(p-1)/2;vp=_mm512_set1_epi8(p);zero=_mm512_setzero_si512();if(p<=64)run<1>();else if(p<=128)run<2>();else run<3>();}
