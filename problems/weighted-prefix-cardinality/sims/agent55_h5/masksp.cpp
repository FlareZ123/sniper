#include <algorithm>
#include <cassert>
#include <vector>
using namespace std;
static int len[1<<16], stamp[1<<16], tick=0;
static bool ready=false;
static void setup(){if(ready)return;ready=true;for(int w=1;w<(1<<16);++w)len[w]=31-__builtin_clz((unsigned)w);}
static inline int cmp(int u,int v){if(len[u]<len[v])swap(u,v);int d=len[u]-len[v];if((u>>d)!=v)return 0;return (1<<d)|(u&((1<<d)-1));}
static bool test(const vector<int>& F,int mask){
 ++tick;vector<int> Q;Q.reserve(64);
 auto put=[&](int w){if(!w)return true;if(w==1)return false;if((w&(w-1))==0){int k=len[w];if(k>5||!(mask&(1<<(k-1))))return false;}
  if(stamp[w]!=tick){stamp[w]=tick;Q.push_back(w);}return true;};
 for(int k=1;k<=5;++k)if(mask&(1<<(k-1)))put(1<<k);
 for(int i=0;i<(int)F.size();++i)for(int j=0;j<i;++j)if(!put(cmp(F[i],F[j])))return false;
 for(size_t h=0;h<Q.size();++h){int r=Q[h];for(int c:F)if(!put(cmp(r,c)))return false;}
 return true;
}
extern "C" int udmask(const int* F,int n,int mask){setup();return test(vector<int>(F,F+n),mask);}
extern "C" int graphmask(const int* F,int n,const int* V,const int* rank,const int* bcount,int m,int sparse,int mask,unsigned char* valid,unsigned char* out){
 setup();vector<int>C(F,F+n);if(!test(C,mask))return 0;C.push_back(0);
 for(int i=0;i<m;++i){C[n]=V[i];valid[i]=test(C,mask);}
 C.push_back(0);for(int i=0;i<m;++i){out[i*m+i]=0;if(!valid[i])continue;C[n]=V[i];for(int j=0;j<i;++j){if(!valid[j])continue;C[n+1]=V[j];out[i*m+j]=out[j*m+i]=!(rank[i]<=sparse&&rank[i]==rank[j]&&bcount[i]==bcount[j])&&test(C,mask);}}
 return 1;
}
// A residual reachable in the forward direction and its reversal reachable in
// the reversed code would compose two ambiguity witnesses. Test both seeded
// closures and reject an intersection, even when either seed is not reachable
// in the currently selected subcode alone.
static int fstamp[1<<16],ftick=0;
static inline int revword(int w){int k=len[w],z=1;for(int i=0;i<k;++i)z=(z<<1)|((w>>i)&1);return z;}
static bool closure(const vector<int>& F,int mask,bool mark,bool check){
 ++tick;vector<int> Q;Q.reserve(64);
 auto put=[&](int w){if(!w)return true;if(w==1)return false;if((w&(w-1))==0){int k=len[w];if(k>5||!(mask&(1<<(k-1))))return false;}
  if(check&&fstamp[revword(w)]==ftick)return false;
  if(stamp[w]!=tick){stamp[w]=tick;Q.push_back(w);if(mark)fstamp[w]=ftick;}return true;};
 for(int k=1;k<=5;++k)if(mask&(1<<(k-1)))if(!put(1<<k))return false;
 for(int i=0;i<(int)F.size();++i)for(int j=0;j<i;++j)if(!put(cmp(F[i],F[j])))return false;
 for(size_t h=0;h<Q.size();++h){int r=Q[h];for(int c:F)if(!put(cmp(r,c)))return false;}
 return true;
}
static bool bothtest(const vector<int>& F,int f,int r){
 if(f&r)return false;++ftick;if(!closure(F,f,true,false))return false;
 vector<int>R;R.reserve(F.size());for(int w:F)R.push_back(revword(w));return closure(R,r,false,true);
}
extern "C" int udboth(const int* F,int n,int f,int r){setup();return bothtest(vector<int>(F,F+n),f,r);}
extern "C" int graphboth(const int* F,int n,const int* V,const int* rank,const int* bcount,int m,int sparse,int f,int r,unsigned char* valid,unsigned char* out){
 setup();vector<int>C(F,F+n);if(!bothtest(C,f,r))return 0;C.push_back(0);
 for(int i=0;i<m;++i){C[n]=V[i];valid[i]=bothtest(C,f,r);}
 C.push_back(0);for(int i=0;i<m;++i){out[i*m+i]=0;if(!valid[i])continue;C[n]=V[i];for(int j=0;j<i;++j){if(!valid[j])continue;C[n+1]=V[j];out[i*m+j]=out[j*m+i]=!(rank[i]<=sparse&&rank[i]==rank[j]&&bcount[i]==bcount[j])&&bothtest(C,f,r);}}
 return 1;
}
