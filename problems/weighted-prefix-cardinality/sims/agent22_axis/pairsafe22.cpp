#include <vector>
#include <algorithm>
#include <cstdint>
using namespace std;
static int le[1<<16],seen[1<<16],tick=0;
static bool ready=false;
static void init(){if(ready)return;ready=true;for(int u=1;u<(1<<16);++u)le[u]=31-__builtin_clz((unsigned)u);}
static inline int cmp(int u,int v){if(le[u]<le[v])swap(u,v);int d=le[u]-le[v];if((u>>d)!=v)return 0;return (1<<d)|(u&((1<<d)-1));}
static bool add(const vector<int>& F,const vector<int>& R,int w,vector<int>&out){
 ++tick;out=R;for(int r:R)seen[r]=tick;
 auto put=[&](int u){if(!u)return true;if(u==1)return false;if(seen[u]!=tick){seen[u]=tick;out.push_back(u);}return true;};
 for(int c:F)if(!put(cmp(c,w)))return false;
 for(int r:R)if(!put(cmp(r,w)))return false;
 for(size_t h=R.size();h<out.size();++h){int r=out[h];if(!put(cmp(r,w)))return false;for(int c:F)if(!put(cmp(r,c)))return false;}
 return true;
}
extern "C" int pairsafe22(const int* F,int n,const int* V,int m,uint8_t* out){
 init();vector<int>C,R,T;for(int i=0;i<n;++i){if(!add(C,R,F[i],T))return 0;C.push_back(F[i]);R.swap(T);}
 vector<vector<int>>res(m);vector<int>valid(m);
 for(int i=0;i<m;++i)valid[i]=add(C,R,V[i],res[i]);
 C.push_back(0);
 for(int i=0;i<m;++i){out[i*m+i]=0;C[n]=V[i];for(int j=i+1;j<m;++j){bool x=valid[i]&&valid[j]&&add(C,res[i],V[j],T);out[i*m+j]=out[j*m+i]=!x;}}
 return 1;
}
