#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Mask=__uint128_t;
constexpr int edge(int i,int j){return j*(j-1)/2+i;}
using Rows=array<unsigned,16>;
Rows rows(int n,Mask a){Rows R{};for(int j=1;j<n;++j)for(int i=0;i<j;++i)if(a>>edge(i,j)&1)R[i]|=1u<<j;else R[j]|=1u<<i;return R;}
int pc(unsigned a){return __builtin_popcount(a);}
bool transitive(Rows const&R,unsigned s){ // Every 3-subset acyclic iff all outdegrees distinct (0,...,k-1).
 unsigned seen=0;for(unsigned x=s;x;x&=x-1){int i=__builtin_ctz(x),d=pc(R[i]&s);if(seen>>d&1)return false;seen|=1u<<d;}return true;
}
bool regcarousel(Rows const&R,unsigned s,int m){int k=(m-1)/2;for(unsigned x=s;x;x&=x-1){int i=__builtin_ctz(x);if(pc(R[i]&s)!=k)return false;if(m>=5){unsigned u=R[i]&s,v=s&~(R[i]|(1u<<i));if(!transitive(R,u)||!transitive(R,v))return false;}}return true;}
// Even C_n iff it duplicates a vertex in the unique odd regular locally transitive C_(n-1).
bool isEvenCarousel(int n,Mask a){auto R=rows(n,a);unsigned all=(1u<<n)-1;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j){unsigned s=all&~((1u<<i)|(1u<<j));if((R[i]&s)==(R[j]&s)&&regcarousel(R,all&~(1u<<j),n-1))return true;}return false;}
// All extension counts, for n old vertices and a new last vertex. Every old
// (m-1)-set has zero or one adjacency pattern making a regular m-set.
// A pattern bit 1 means the old vertex beats the new vertex.
vector<int> counts(int n,int m,Mask a){auto R=rows(n,a);unsigned all=(1u<<n)-1;int old=0,k=(m-1)/2;vector<int> ext(1u<<n);
 for(unsigned s=1;s<=all;++s){int j=pc(s);if(j==m){old+=regcarousel(R,s,m);continue;}if(j!=m-1)continue;
  unsigned p=0;bool ok=true;for(unsigned x=s;x;x&=x-1){int i=__builtin_ctz(x),d=pc(R[i]&s);if(d==k-1)p|=1u<<i;else if(d!=k){ok=false;break;}}
  if(!ok||pc(p)!=k)continue;
  if(m>=5){Rows T=R;for(unsigned x=s;x;x&=x-1){int i=__builtin_ctz(x);if(p>>i&1)T[i]|=1u<<n;else T[n]|=1u<<i;}if(!regcarousel(T,s|(1u<<n),m))continue;}
  unsigned free=all^s;for(unsigned b=free;;b=(b-1)&free){++ext[p|b];if(b==0)break;}
 }
 for(int &x:ext)x+=old;return ext;
}
Mask carousel(int n){Mask a=0;int q=n+(n%2==0);for(int j=1;j<n;++j)for(int i=0;i<j;++i)if(j-i<=q/2)a|=Mask(1)<<edge(i,j);return a;}
Mask relabel(int n,Rows const&R,array<int,8> const&p){Mask a=0;for(int j=1;j<n;++j)for(int i=0;i<j;++i)if(R[p[i]]>>p[j]&1)a|=Mask(1)<<edge(i,j);return a;}
// Individualize-refine canonical form. Every returned mask is an actual
// relabeling of the input, so deduplication is sound even without relying on
// completeness of refinement. The recursion branches over every vertex of
// the smallest nonsingleton invariant cell.
using Colors=array<int,16>;
struct Sig {array<int,17> a{};int v;};
Mask canonRec(int n,Rows const&R,Colors col){int cells=0;
 for(;;){array<Sig,16> sig;for(int v=0;v<n;++v){sig[v].a.fill(0);sig[v].a[0]=col[v];sig[v].v=v;for(unsigned x=R[v];x;x&=x-1)++sig[v].a[1+col[__builtin_ctz(x)]];}
  sort(sig.begin(),sig.begin()+n,[](auto const&a,auto const&b){return a.a<b.a;});Colors c{};int k=0;for(int i=0;i<n;++i){if(i>0&&sig[i].a!=sig[i-1].a)++k;c[sig[i].v]=k;}
  int nc=k+1;col=c;if(nc==cells)break;cells=nc;
 }
 if(cells==n){array<int,16> p{};for(int i=0;i<n;++i)p[col[i]]=i;Mask a=0;for(int j=1;j<n;++j)for(int i=0;i<j;++i)if(R[p[i]]>>p[j]&1)a|=Mask(1)<<edge(i,j);return a;}
 int size[16]={};for(int i=0;i<n;++i)++size[col[i]];int pick=-1;for(int c=0;c<cells;++c)if(size[c]>1&&(pick<0||size[c]<size[pick]))pick=c;
 Mask best=~Mask(0);for(int v=0;v<n;++v)if(col[v]==pick){auto d=col;d[v]=cells;best=min(best,canonRec(n,R,d));}return best;
}
Mask canon(int n,Mask a){auto R=rows(n,a);Colors c{};for(int i=0;i<n;++i)c[i]=pc(R[i]);return canonRec(n,R,c);}
int choose(int n,int k){if(k<0||k>n)return 0;int b=1;for(int j=1;j<=k;++j)b=b*(n-j+1)/j;return b;}
void searchEven(int n,int m,vector<Mask> pool,int start,int target){
 vector<int> threshold(n+1);threshold[n]=target;for(int k=n;k>start;--k)threshold[k-1]=((k-m)*threshold[k]+k-1)/k;
 cout<<"target n="<<n<<" m="<<m<<" thresholds:";for(int k=start;k<=n;k++)cout<<" "<<k<<":"<<threshold[k];cout<<endl;
 for(int k=start;k<n;k++){vector<Mask> next;uint64_t total=0,eq=0;int maxc=-1;for(Mask a:pool){auto cs=counts(k,m,a);for(unsigned b=0;b<cs.size();++b){int v=cs[b];++total;maxc=max(maxc,v);if(v<threshold[k+1])continue;Mask full=a|(Mask(b)<<edge(0,k));if(k+1==n){assert(v==target&&isEvenCarousel(n,full));++eq;}else next.push_back(canon(k+1,full));}}cout<<"order="<<k+1<<" extensions="<<total<<" max="<<maxc<<" retained="<<(k+1==n?eq:next.size())<<endl;if(k+1==n){assert(eq>0);break;}sort(next.begin(),next.end());next.erase(unique(next.begin(),next.end()),next.end());pool=move(next);cout<<"  dedup_classes="<<pool.size()<<endl;if(pool.empty())abort();}
}
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):14;int first=argc>2?atoi(argv[2]):5;for(int m=first;m<n;m+=2)searchEven(n,m,{carousel(m)},m,2*choose((n+m-1)/2,m));}
