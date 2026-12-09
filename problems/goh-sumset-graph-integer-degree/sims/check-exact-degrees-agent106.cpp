#include <cassert>
#include <algorithm>
#include <cstdint>
#include <cstdio>
using U=uint64_t;
int pop(U n){return __builtin_popcountll(n);}
int ctz(U n){return __builtin_ctzll(n);}
U sumset(U A,U B){U s=0; for(U b=B;b;b&=b-1)s|=A<<ctz(b);return s;}
int delta(U C,U S){int d=pop(C)-1;for(U x=C;x;x&=x-1){int v=ctz(x), deg=0;for(U y=C^(1ull<<v);y;y&=y-1)deg+=!(S&(1ull<<(v+ctz(y))));d=std::min(d,deg);}return d;}
int opt(int m,int n,int d){return std::max(2*m+n-1,std::min(3*m+n-2,2*m+n+d-2));}
int main(){long long checks=0;for(int L=1;L<=14;L++){for(U A=(1ull<<L)|1;A<(1ull<<(L+1));A+=2){for(U B=(A-1)&A;B;B=(B-1)&A){U C=A^B;int m=pop(B),n=pop(C);U S=sumset(A,B);int d=delta(C,S);assert(pop(S)>=opt(m,n,d));if(d>0)assert(d*(std::min(3*m+n-2,2*m+2*n-3))<=(n-1)*pop(S));checks++;}}}printf("exhaustive colored normalized sets, span <=14: %lld\n",checks);long long sharp=0;for(int m=1;m<=20;m++)for(int n=1;n<=20;n++)for(int d=0;d<n;d++){U B,C,A;if(d==0){B=((1ull<<m)-1)<<1;A=(1ull<<(m+n))-1;C=A^B;}else{B=(1ull<<m)-1;C=((1ull<<n)-1)<<(m+d-1);A=B|C;}
// Sumsets must fit in the 64-bit representation.
if(2*(63-__builtin_clzll(A))>=64)continue;U S=sumset(A,B);assert(pop(S)==opt(m,n,d));assert(delta(C,S)==d);sharp++;}printf("sharp examples with safe 64-bit spans: %lld\n",sharp);}
