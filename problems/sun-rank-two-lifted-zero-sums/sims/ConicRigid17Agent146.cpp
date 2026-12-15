// Exact cap-three, equal-three-sum rigidity bounds on F_17 conics.
// Incremental affine carry equations with rollback; no heuristic pruning.
#include <array>
#include <vector>
#include <algorithm>
#include <cstdio>
#include <cstdint>
using namespace std;
constexpr int P=17,N=P*P,V=18;
int inv[P];int mod(int x){x%=P;return x<0?x+P:x;}
struct Eq{array<int,V+2> a{};};
struct Sys{int n;array<Eq,V> piv{};array<bool,V> used{};vector<int> hist;
 bool add(Eq r){for(int i=0;i<n;++i)if(r.a[i]){int k=r.a[i];if(used[i]){for(int j=i;j<n+2;++j)r.a[j]=mod(r.a[j]-k*piv[i].a[j]);}else{for(int j=i;j<n+2;++j)r.a[j]=mod(r.a[j]*inv[k]);piv[i]=r;used[i]=1;hist.push_back(i);return 1;}}return !r.a[n]&&!r.a[n+1];}
 void undo(int x){while((int)hist.size()>x){used[hist.back()]=0;hist.pop_back();}}};
struct Ref{bool used=false;array<int,3> c{};int sx=0,sy=0;};
struct Search{
 vector<int> pts;int n;array<int,V> h{},bestH{};int best=-1;uint64_t nodes=0,tests=0;Sys sys;array<Ref,N> ref{};vector<int> refs;
 bool triple(int a,int b,int c){int sx=pts[a]/P+pts[b]/P+pts[c]/P,sy=pts[a]%P+pts[b]%P+pts[c]%P;int key=(sx%P)*P+sy%P;auto& r=ref[key];if(!r.used){r.used=true;r.c={a,b,c};r.sx=sx;r.sy=sy;refs.push_back(key);return true;}Eq eq;for(int i:{a,b,c})eq.a[i]=mod(eq.a[i]+1);for(int i:r.c)eq.a[i]=mod(eq.a[i]-1);eq.a[n]=mod((r.sx-sx)/P);eq.a[n+1]=mod((r.sy-sy)/P);return sys.add(eq);}
 bool add(int k,int x){++tests;if(x>=1){for(int a=0;a<k;++a)if(h[a])for(int b=a;b<k;++b)if(h[b]>(b==a))if(!triple(a,b,k))return false;}if(x>=2){for(int a=0;a<k;++a)if(h[a])if(!triple(a,k,k))return false;}if(x==3&&!triple(k,k,k))return false;return true;}
 void undo(int x,int y){sys.undo(x);while((int)refs.size()>y){ref[refs.back()].used=false;refs.pop_back();}}
 void dfs(int k,int m){++nodes;if(m+3*(n-k)<=best)return;if(k==n){best=m;bestH=h;return;}for(int x=3;x>=0;--x){if(m+x+3*(n-k-1)<=best)break;h[k]=x;int a=sys.hist.size(),b=refs.size();if(!x||add(k,x))dfs(k+1,m+x);undo(a,b);}h[k]=0;}
 void run(){sys.n=n;dfs(0,0);printf("best=%d nodes=%llu tests=%llu profile:",best,(unsigned long long)nodes,(unsigned long long)tests);for(int i=0;i<n;++i)if(bestH[i])printf(" (%d,%d)^%d",pts[i]/P,pts[i]%P,bestH[i]);puts("");fflush(stdout);}
};
int main(){
 for(int a=1;a<P;++a)for(int b=1;b<P;++b)if(a*b%P==1)inv[a]=b;
 const int expect[]={27,36,36},sizes[]={17,16,18};
 const uint64_t nodes[]={17825697,144500,2845693},tests[]={39703433,261914,5998773};
 for(int t=0;t<3;++t){Search s;for(int x=0;x<P;++x)for(int y=0;y<P;++y)if((t==0&&mod(y-x*x)==0)||(t==1&&mod(x*y)==1)||(t==2&&mod(x*x-3*y*y)==1))s.pts.push_back(x*P+y);s.n=s.pts.size();printf("type=%d n=%d\n",t,s.n);s.run();if(s.n!=sizes[t]||s.best!=expect[t]||s.nodes!=nodes[t]||s.tests!=tests[t])return 1;}
 puts("PASS: cap-three bounds 27,36,36");
}
