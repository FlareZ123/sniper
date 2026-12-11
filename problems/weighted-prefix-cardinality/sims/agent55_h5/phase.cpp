// Exact finite phase-compatibility checker for positive-a words with <=5 a's,
// <=5 b's. A pure marker b^m is implicit. Each residual state records an
// unmatched nonempty suffix of internal b-gaps and the two terminal runs.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <vector>
using namespace std;
struct Word { int l,r,g,n; };
static Word W[1<<16];static bool ready=false;
static void init(){
 if(ready)return;ready=true;
 for(int w=2;w<(1<<16);++w){
  int n=31-__builtin_clz((unsigned)w);int a=0,b=0,l=0,g=1,k=0;
  for(int j=n-1;j>=0;--j){
   if(w>>j&1)++b;
   else{if(a==0)l=b;else {g=(g<<3)|b;++k;}++a;b=0;}
  }
  if(a>=1&&a<=5&&l<=5&&b<=5)W[w]={l,b,g,k};else W[w]={-1,-1,0,0};
 }
}
static inline int glen(int g){return (31-__builtin_clz((unsigned)g))/3;}
// Returns encoded suffix of longer gap string, or zero for mismatch.
static inline int compare(int u,int v,int nu,int nv){
 if(nu<nv){swap(u,v);swap(nu,nv);}int d=3*(nu-nv);
 if((u>>d)!=v)return 0;return (1<<d)|(u&((1<<d)-1));
}
static inline int key(int g,int r,int s){assert(g>1&&g<8192&&r>=0&&r<6&&s>=0&&s<6);return (g*6+r)*6+s;}
static uint32_t stamp[8192*36],tick=0;
static inline bool member(int D,int d,int m){return (D>>(d%m))&1;}
static bool test(const vector<int>& F,int m,int D){
 assert(m>=1&&m<=5&&!(D&1));for(int d=1;d<m;++d)assert(member(D,d,m)==member(D,m-d,m));
 if(++tick==0){fill(begin(stamp),end(stamp),0);tick=1;}
 vector<int> Q;Q.reserve(256);
 auto put=[&](int g,int r,int s){
  if(!g)return true;
  if(g==1)return member(D,abs(r-s),m);
  int z=key(g,r,s);if(stamp[z]!=tick){stamp[z]=tick;Q.push_back(z);}return true;
 };
 for(int i=0;i<(int)F.size();++i){auto u=W[F[i]];assert(u.l>=0);
  for(int j=0;j<i;++j){auto v=W[F[j]];assert(v.l>=0);int d=abs(u.l-v.l)%m;
   if(d&&!member(D,d,m))continue;
   int z=compare(u.g,v.g,u.n,v.n);
   if(!(u.n>=v.n?put(z,u.r,v.r):put(z,v.r,u.r)))return false;
  }
 }
 for(size_t h=0;h<Q.size();++h){int z=Q[h],s=z%6;z/=6;int r=z%6,g=z/6;int n=glen(g),shift=3*(n-1),first=(g>>shift)&7,tail=(1<<shift)|(g&((1<<shift)-1));
  for(int w:F){auto u=W[w];int gap=first-s-u.l;if(gap<0||gap%m)continue;
   int v=compare(tail,u.g,n-1,u.n);
   if(!(n-1>=u.n?put(v,r,u.r):put(v,u.r,r)))return false;
  }
 }
 return true;
}
extern "C" int udphase(const int* F,int n,int m,int D){init();return test(vector<int>(F,F+n),m,D);}
extern "C" int graphphase(const int* F,int n,const int* V,const int* rank,const int* bcount,int k,int sparse,int m,int D,unsigned char* valid,unsigned char* out){
 init();vector<int>C(F,F+n);if(!test(C,m,D))return 0;C.push_back(0);
 for(int i=0;i<k;++i){C[n]=V[i];valid[i]=test(C,m,D);}
 C.push_back(0);for(int i=0;i<k;++i){out[i*k+i]=0;if(!valid[i])continue;C[n]=V[i];for(int j=0;j<i;++j){if(!valid[j])continue;C[n+1]=V[j];out[i*k+j]=out[j*k+i]=!(rank[i]<=sparse&&rank[i]==rank[j]&&bcount[i]==bcount[j])&&test(C,m,D);}}
 return 1;
}
