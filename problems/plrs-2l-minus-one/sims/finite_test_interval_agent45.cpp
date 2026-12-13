#include <cstdio>
#include <cstdlib>
#include <algorithm>
#include <cstdint>
using namespace std; using I=__int128;
constexpr int maxL=16;
int L,c[maxL], shard,shards; long long h[maxL],b[256],a[2*maxL],d[maxL],sumc;
uint64_t prefix_count,feasible_prefix,validN,certified,individual,late,unresolved,root_more,root_equal,root_less;
void report(int n,int N,const char* msg){printf("%s L=%d first negative/limit=%d c=",msg,L,n+1);for(int i=1;i<L;i++)printf(" %d",c[i]);printf(" %d\nB=",N);for(int j=0;j<=n;j++)printf(" %lld",b[j]);puts("");fflush(stdout);}
// intersect integer interval with A + D*N >= lower
inline bool restrict_range(long long A,long long D,int lower,int &lo,int &hi){A-=lower;
 if(D<0){if(A<0)return false;hi=min<long long>(hi,A/(-D));}
 else if(D>0){if(A<0){long long need=(-A+D-1)/D;if(need>hi)return false;lo=max<long long>(lo,need);}}
 else if(A<0)return false;
 return lo<=hi;
}
void exact(int N){
 individual++;c[L]=N;long long T=sumc+N-L-1;
 if(T<=0){certified++;return;}
 int pos=0;for(int j=0;j<L;j++)pos=b[j]>0?pos+1:0;
 for(int j=L;j<16*L;j++){
  I t=-T;for(int i=1;i<=L;i++)t+=I(c[i])*b[j-i];
  if(t>1000000000000000000LL||t< -1000000000000000000LL){fprintf(stderr,"overflow\n");exit(1);}b[j]=(long long)t;
  if(j<2*L-1&&t<0){fprintf(stderr,"BUG initial affine\n");exit(1);}
  if(t<0){late++;report(j,N,"COUNTER");return;}
  pos=t>0?pos+1:0;if(pos>=L){certified++;return;}
  if(j>=2*L-1)for(int k=L-1;k<j;k++){if(b[k]!=t)continue;bool eq=true;for(int z=1;z<L;z++)if(b[k-z]!=b[j-z]){eq=false;break;}if(eq){certified++;return;}}
 }
 unresolved++;report(16*L-1,N,"UNRESOLVED");
}
void check(){
 prefix_count++;int lo=1,hi=1<<L;int poslo=lo,poshi=hi;long long forcing=L+1-sumc;
 // A_j recurrence for N=0; d_k precomputed along the DFS, affine b_(L+k)=A_(L+k)+N*d_k for k<L.
 for(int j=L;j<=2*L-2;j++){
  long long A=forcing;for(int i=1;i<L;i++)A+=c[i]*(j-i<L?b[j-i]:a[j-i]);a[j]=A;
  if(!restrict_range(A,d[j-L],0,lo,hi))return;
 }
 feasible_prefix++;validN+=hi-lo+1;
 long long q=1;for(int j=1;j<L;j++)q=2*q-c[j];q*=2;
 int lower=max(lo,(int)q+1); if(lower<=hi)root_more+=hi-lower+1;
 if(lo<=q&&q<=hi)root_equal++;
 int upper=min(hi,(int)q-1);if(upper>=lo)root_less+=upper-lo+1;
 // Nonnegative stationary forcing automatically certifies all such N.
 int cut=min<long long>(hi,L+1-sumc);if(cut>=lo){certified+=cut-lo+1;lo=cut+1;}if(lo>hi)return;
 // A for j=2L-1 remains affine; test a full positive length-L window. Every N outside this exact interval is checked individually.
 long long A=forcing;int j=2*L-1;for(int i=1;i<L;i++)A+=c[i]*(j-i<L?b[j-i]:a[j-i]);a[j]=A;
 poslo=lo;poshi=hi;bool good=true;
 for(int j=L;j<=2*L-1;j++)if(!restrict_range(a[j],d[j-L],1,poslo,poshi)){good=false;break;}
 if(good){certified+=poshi-poslo+1;for(int N=lo;N<poslo;N++)exact(N);for(int N=poshi+1;N<=hi;N++)exact(N);}
 else for(int N=lo;N<=hi;N++)exact(N);
}
// d_k is derivative of Brown gap b_(L+k) in N, valid for 0<=k<L.
void go(int j,long long s,unsigned hash){
 if(j==6 && L>=6 && hash%shards!=shard)return;
 if(j==L){if(hash%shards==shard)check();return;}
 long long base=1;for(int i=1;i<j;i++)base+=c[i]*h[j-i];long long mx=1+s-base;
 // d_j=b_j-1+sum_(i=1)^j c_i d_(j-i).  b_j=mx-c_j, d_0=-1.
 long long dbase=mx-1;for(int i=1;i<j;i++)dbase+=c[i]*d[j-i];
 for(int v=0;v<=mx;v++){
  c[j]=v;h[j]=base+v;b[j]=mx-v;d[j]=dbase-2*v;sumc+=v;
  go(j+1,s+h[j],j<=5?hash*31+v:hash);sumc-=v;
 }
}
int main(int argc,char**argv){
 if(argc!=4)return 1;L=atoi(argv[1]);shard=atoi(argv[2]);shards=atoi(argv[3]);if(L<2||L>12||shards<1||shard<0||shard>=shards)return 1;
 c[1]=1;h[0]=1;h[1]=2;b[0]=b[1]=0;d[0]=-1;d[1]=-2;sumc=1;
 go(2,3,0);
 printf("L=%d shard=%d/%d prefixes=%llu feasible=%llu passing=%llu complete=%llu individual=%llu late=%llu unres=%llu root_less=%llu root_equal=%llu root_more=%llu\n",L,shard,shards,(unsigned long long)prefix_count,(unsigned long long)feasible_prefix,(unsigned long long)validN,(unsigned long long)certified,(unsigned long long)individual,(unsigned long long)late,(unsigned long long)unresolved,(unsigned long long)root_less,(unsigned long long)root_equal,(unsigned long long)root_more);
 return late||unresolved?2:0;
}
