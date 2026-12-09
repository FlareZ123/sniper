#include <cstdio>
#include <cstdint>
#include <cstdlib>
#include <cassert>
#include <algorithm>
using namespace std;
constexpr int N=2048;
uint16_t val[N],supp[N],shift[N][16],period[N];
int parity(int x){return __builtin_parity(x);}
void init(){int coords[11],n=0;for(int x=1;x<16;x++)if(__builtin_popcount(x)>1)coords[n++]=x;assert(n==11);for(int f=0;f<N;f++){int b=0;for(int j=0;j<11;j++)if(f>>j&1)b|=1<<coords[j];val[f]=b;for(int w=0;w<16;w++){int s=0;for(int x=0;x<16;x++)s+=1-2*(((b>>x)&1)^parity(w&x));if(s)supp[f]|=1<<w;}for(int d=0;d<16;d++){bool ok=true;for(int x=0;x<16;x++)if(((b>>x)^(b>>(x^d))^(b>>d))&1)ok=false;if(ok)period[f]|=1<<d;}for(int w=0;w<16;w++){int s=0;for(int x=0;x<16;x++)if(supp[f]>>x&1)s|=1<<(x^w);shift[f][w]=s;}}}
inline bool shadow(int a,int b,int c){int ab=a^b,ac=a^c,bc=b^c,abc=a^b^c;for(unsigned A=supp[a];A;A&=A-1){int u=__builtin_ctz(A);unsigned B=supp[b]&shift[ab][u];for(;B;B&=B-1){int v=__builtin_ctz(B);if(supp[c]&shift[ac][u]&shift[bc][v]&shift[abc][u^v])return true;}}return false;}
int main(int argc,char**argv){init();int lo=argc>1?atoi(argv[1]):1,hi=argc>2?atoi(argv[2]):N;uint64_t total=0,no=0,noper=0,per[5]={};for(int a=lo;a<hi;a++)for(int b=a+1;b<N;b++)if(b<(a^b))for(int c=b+1;c<N;c++)if(c<(a^c)&&c<(b^c)&&c<(a^b^c)){++total;if(shadow(a,b,c))continue;++no;int p=period[a]&period[b]&period[c];int d=__builtin_ctz(__builtin_popcount(p));++per[d];if(p==1)++noper;{if(no<=30)printf("no-shadow %d %d %d tables %04x %04x %04x\n",a,b,c,val[a],val[b],val[c]);}}printf("range %d %d total %llu no shadow %llu no period %llu; period dimensions",lo,hi,(unsigned long long)total,(unsigned long long)no,(unsigned long long)noper);for(int i=0;i<5;i++)printf(" %llu",(unsigned long long)per[i]);puts("");}
