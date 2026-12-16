#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=uint32_t;using C=uint64_t;
constexpr int MAX=20;
int N,K,M,H; int d[MAX], remd[MAX]; U a[MAX];
C seqs=0,nodes=0,complete=0,oldfree=0,saturated=0;C partialPruned=0,coreTests=0,coreRejects=0;int mode=1;
bool dfs(const U *b,int v,U used,int r){if(!r)return true;for(U cand=b[v]&~used;cand;cand&=cand-1){int w=countr_zero(cand);if(dfs(b,w,used|(U(1)<<w),r-1))return true;}return false;}
bool path(const U *g,const int *deg,int k){U b[MAX]{};for(int u=0;u<N;u++){b[u]=g[u];for(U t=g[u];t;t&=t-1){int v=countr_zero(t);if(deg[u]>deg[v])b[u]&=~(U(1)<<v);}}for(int i=0;i<N;i++)if(dfs(b,i,U(1)<<i,k-1))return true;return false;}
bool inserted(int i,int j){int nd[MAX];U b[MAX];copy(d,d+N,nd);copy(a,a+N,b);nd[i]++;nd[j]++;b[i]|=U(1)<<j;b[j]|=U(1)<<i;return path(b,nd,K);}
// All rows of the prefix are complete. For equal final degrees, the lex-max
// adjacency matrix (over all degree-preserving relabelings) has row u >= row v
// when the two diagonal positions u,v are skipped. Once row i is complete the
// comparison with every earlier equal-degree row is exact.
bool rowOrder(int i){for(int u=i-1;u>=0&&d[u]==d[i];u--){U x=(a[u]^a[i])&~((U(1)<<u)|(U(1)<<i));if(x){int w=countr_zero(x);if(!(a[u]&(U(1)<<w)))return false;}}return true;}
bool graphical(int i){int b[MAX];int s=0,n=N-i;for(int j=0;j<n;j++){b[j]=remd[i+j];if(b[j]<0||b[j]>=n)return false;s+=b[j];}if(s%2)return false;sort(b,b+n,greater<int>());int l=0;for(int k=1;k<=n;k++){l+=b[k-1];int r=k*(k-1);for(int j=k;j<n;j++)r+=min(k,b[j]);if(l>r)return false;}return true;}
void printGraph(){cout<<"WITNESS "<<N<<" "<<K<<" "<<M<<" degrees";for(int i=0;i<N;i++)cout<<" "<<d[i];cout<<" edges";for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)if(a[i]>>j&1)cout<<" "<<i<<","<<j;cout<<endl;}
bool localFinal(){int highIso=0;for(int i=0;i<N;i++)if(d[i]>=3){bool any=false;for(U t=a[i];t;t&=t-1)if(d[countr_zero(t)]>=3){any=true;break;}if(!any){highIso++;if(d[i]!=d[0]||highIso>1)return false;}}return true;}
// At this boundary all high-high and low-high incidences are fixed.
// A low vertex has one or two high neighbors, and the remaining low graph
// is a matching on the degree-two vertices with exactly one high neighbor.
bool corePath(const U *g,const int *deg,const int *prefix){
 U b[MAX]{};U mask=(U(1)<<H)-1;
 for(int u=0;u<H;u++){b[u]=g[u]&mask;for(U t=b[u];t;t&=t-1){int v=countr_zero(t);if(deg[u]>deg[v])b[u]&=~(U(1)<<v);}}
 for(int u=0;u<H;u++){int r=K-prefix[u]-1;if(r<=0||dfs(b,u,U(1)<<u,r))return true;}return false;
}
bool coreCheck(){
 int pref[MAX]{};U mask=(U(1)<<H)-1;
 for(int v=H;v<N;v++){
   int m=popcount(a[v]&mask);if(!m)return false;
   if(d[v]==1&&m!=1)return false;
   int p=1+(d[v]==2&&m==1);
   if(d[N-1]==1&&p==2)return false;
   for(U t=a[v]&mask;t;t&=t-1){int u=countr_zero(t);pref[u]=max(pref[u],p);}
 }
 if(!localFinal())return false;
 if(corePath(a,d,pref))return false;
 for(int u=0;u<H;u++)for(int v=u+1;v<H;v++)if(!(a[u]>>v&1)){
    U b[MAX];int nd[MAX];copy(a,a+N,b);copy(d,d+N,nd);b[u]|=U(1)<<v;b[v]|=U(1)<<u;nd[u]++;nd[v]++;
    if(!corePath(b,nd,pref))return false;
 }
 return true;
}
void row(int i);
struct Cell{int l,r,low,hi;};
void choices(int i,const vector<Cell>&cs,int p,int need){if(p==(int)cs.size()){if(need)return;remd[i]=0;bool ok=true;if(mode&&d[i]==2){bool high=false;for(U t=a[i];t;t&=t-1)if(d[countr_zero(t)]>=3)high=true;ok=high;}if(mode&&d[N-1]==1&&d[i]==2){for(U t=a[i];t;t&=t-1)if(d[countr_zero(t)]==2)ok=false;}if(ok&&rowOrder(i)&&graphical(i+1)){// Exact monotone paths in this partial graph remain valid in every completion.
 if(i+1>=K/2 && path(a,d,K))partialPruned++;else row(i+1);
}remd[i]=need;return;}
 int minrest=0,maxrest=0;for(int q=p+1;q<(int)cs.size();q++){minrest+=cs[q].low;maxrest+=cs[q].hi;}
 auto c=cs[p];for(int t=max(c.low,need-maxrest);t<=min(c.hi,need-minrest);t++){for(int j=c.l;j<c.l+t;j++){a[i]|=U(1)<<j;a[j]|=U(1)<<i;remd[j]--;}
 choices(i,cs,p+1,need-t);
 for(int j=c.l;j<c.l+t;j++){a[i]&=~(U(1)<<j);a[j]&=~(U(1)<<i);remd[j]++;}}
}
void row(int i){nodes++;if(mode&&i==H){coreTests++;if(!coreCheck()){coreRejects++;return;}}if(i==N){complete++;if(mode&&!localFinal())return;if(path(a,d,K))return;oldfree++;for(int u=0;u<N;u++)for(int v=u+1;v<N;v++)if(!(a[u]>>v&1)&&!inserted(u,v))return;saturated++;printGraph();return;}
 int need=remd[i];vector<Cell> cs;for(int l=i+1;l<N;){int r=l+1;while(r<N&&d[r]==d[l]&&a[r]==a[l])r++;int low=0,hi=r-l;if(remd[l]==0)hi=0;if(remd[l]==N-i-1)low=r-l;if(mode&&d[l]==1&&d[i]!=d[0])hi=0;if(mode&&d[N-1]==1&&d[i]==2&&d[l]==2)hi=0;if(low>hi)return;cs.push_back({l,r,low,hi});l=r;}
 choices(i,cs,0,need);remd[i]=need;
}
void degseq(int i,int lo,int sum){if(i==N){if(sum)return;if(mode&&d[0]==1&&(d[N-1]<4||d[N-2]==d[N-1]))return;reverse(d,d+N);H=0;while(H<N&&d[H]>=3)H++;copy(d,d+N,remd);fill(a,a+N,0);if(graphical(0)){seqs++;C old=saturated;row(0);if(saturated!=old)cout<<"sequence done "<<seqs<<" total witnesses "<<saturated<<endl;}reverse(d,d+N);return;}for(int x=lo;x<=N-1&&x*(N-i)<=sum;x++){if(sum-x>(N-i-1)*(N-1))continue;d[i]=x;degseq(i+1,mode&&i==0?max(2,x):x,sum-x);}}
int main(int argc,char**argv){N=atoi(argv[1]);K=atoi(argv[2]);M=atoi(argv[3]);mode=argc>=5?atoi(argv[4]):0;assert(0<N&&N<=MAX&&2<=K&&K<=N);degseq(0,mode?1:0,2*M);cout<<"DONE N="<<N<<" K="<<K<<" M="<<M<<" mode="<<mode<<" seqs="<<seqs<<" nodes="<<nodes<<" pruned="<<partialPruned<<" complete="<<complete<<" oldfree="<<oldfree<<" coreTests="<<coreTests<<" coreRejects="<<coreRejects<<" saturated="<<saturated<<endl;}
