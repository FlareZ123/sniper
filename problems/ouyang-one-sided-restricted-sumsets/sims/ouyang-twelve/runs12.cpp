#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;using U=uint64_t;using V=array<U,4>;
const int N=12,MAXG=64,MAXR=26,MAXRUN=10;
int p,m,c,X,d,B[N],G,ng,gs[MAXRUN],freq[MAXG],run[MAXRUN],gap[MAXRUN],cost[N],F[MAXG][N];
unsigned char extra[MAXG][MAXR][MAXR][N];U ALL,runmask[MAXR];V rc[MAXR];
long long cases=0,gnodes=0,gmulti=0,rnodes=0,rawsurv=0,packchecks=0,complete=0,prunecost=0,pruneextra=0,prunemin=0;
inline int pop(U x){return __builtin_popcountll(x);}
inline U rot(U x,int b){assert(b>=0&&b<p);return b?((x<<b)|(x>>(p-b)))&ALL:x;}
inline V addbits(V a,const V&b,int pos){U carry=0;for(int j=0;j<4;j++){U w=rot(b[j],pos),x=a[j]^w;U z=(a[j]&w)|(x&carry);a[j]=x^carry;carry=z;}assert(!carry);return a;}
inline U raw(V a){return a[0]|a[1]|a[2]|a[3];}
// Minimum total number of incidences at c distinct target points. For a
// partial A this is a monotone necessary bound, independent of color.
inline bool mincost(V a){int need=c-(p-pop(raw(a)));if(need<=0)return true;if(need>N)return false;int total=0;U high=a[2]|a[3];int k=min(need,pop(a[0]&~a[1]&~high));total+=k;need-=k;if(!need)return true;k=min(need,pop(a[1]&~a[0]&~high));total+=2*k;need-=k;if(total+3*need>N)return false;if(!need)return true;k=min(need,pop(a[0]&a[1]&~high));total+=3*k;need-=k;if(total+4*need>N)return false;for(int j=4;j<=12&&need;j++){U z=ALL;for(int b=0;b<4;b++)z&=(j>>b&1)?a[b]:~a[b];k=min(need,pop(z));total+=j*k;need-=k;if(total>N)return false;}return !need;}
vector<int> masks;vector<int> mc[12];int epoch=0,seen[4096],bestneed[4096];
bool pack(int avail,int need){if(!need)return true;if(__builtin_popcount((unsigned)avail)<2*need)return false;if(seen[avail]==epoch&&bestneed[avail]<=need)return false;int choose=-1,minn=10000,used=0;for(int b=0;b<N;b++)if(avail>>b&1){int n=0;for(int z:mc[b])if((z&avail)==z)n++;if(n){used|=1<<b;if(n<minn)minn=n,choose=b;}}if(__builtin_popcount((unsigned)used)<2*need)return false;assert(choose>=0);for(int z:mc[choose])if((z&avail)==z&&pack(avail^z,need-1))return true;if(pack(avail^(1<<choose),need))return true;seen[avail]=epoch;bestneed[avail]=need;return false;}
bool feasible(U A,U sum,bool final){int need=pop(sum)-X;if(need<=0)return true;if(need>N)return false;U sh[N],single=0,multiple=0;for(int b=0;b<N;b++){sh[b]=rot(A,B[b]);multiple|=single&sh[b];single|=sh[b];}U ones=single&~multiple;int S=0;for(int b=0;b<N;b++)if(sh[b]&ones)S|=1<<b;int t=__builtin_popcount((unsigned)S);if(t>=need)return true;if(t+(N-t)/2<need)return false;int rem=need-t;int lim=N-t-2*(rem-1);masks.clear();bool have[4096]={};for(U z=multiple;z;z&=z-1){U bit=z&-z;int w=0;for(int b=0;b<N;b++)if(sh[b]&bit)w|=1<<b;if(w&S||__builtin_popcount((unsigned)w)>lim||have[w])continue;have[w]=1;masks.push_back(w);}if((int)masks.size()<rem)return false;if(rem==1)return true;packchecks++;for(auto& x:mc)x.clear();sort(masks.begin(),masks.end(),[](int a,int b){return __builtin_popcount((unsigned)a)<__builtin_popcount((unsigned)b);});for(int z:masks)for(int b=0;b<N;b++)if(z>>b&1)mc[b].push_back(z);++epoch;return pack(4095^S,rem);}
void witness(U A){cerr<<"COUNTEREXAMPLE p="<<p<<" m="<<m<<" B";for(int b:B)cerr<<' '<<b;cerr<<" A";for(int z=0;z<p;z++)if(A>>z&1)cerr<<' '<<z;cerr<<'\n';exit(2);}
// A cyclic word is written as positive runs followed by positive gaps.
// A largest gap is placed first; all remaining permutations are enumerated.
// Baseline endpoint cover costs have already been charged for the multiset.
void words(int k,int left,int pos,U A,V C){rnodes++;if(k==ng){assert(left==0&&pos==p);complete++;if(feasible(A,raw(C),true))witness(A);return;}
 int maxl=left-(ng-k-1),minl=k==ng-1?maxl:1;
 for(int l=minl;l<=maxl;l++){V CC=addbits(C,rc[l],pos);if(!mincost(CC)){prunemin++;continue;}U AA=A|(runmask[l]<<pos);if(k+1==ng||left-l<=2){if(!feasible(AA,raw(CC),false))continue;}
  run[k]=l;
  // Charge extra coverage of previous gap now both adjacent runs are known.
  const unsigned char* ex=k?extra[gap[k-1]][run[k-1]][l]:nullptr;bool ok=true;if(ex)for(int b=0;b<N;b++)if(cost[b]+ex[b]>20){ok=false;break;}if(!ok){pruneextra++;continue;}
  if(ex)for(int b=0;b<N;b++)cost[b]+=ex[b];
  int gl=k==0?gs[ng-1]:1,gh=k==0?gs[ng-1]:d-1;
  for(int g=gl;g<=gh;g++)if(freq[g]){gap[k]=g;bool yes=true;const unsigned char* e2=k==ng-1?extra[g][l][run[0]]:nullptr;if(e2)for(int b=0;b<N;b++)if(cost[b]+e2[b]>20){yes=false;break;}if(!yes)continue;if(e2)for(int b=0;b<N;b++)cost[b]+=e2[b];freq[g]--;words(k+1,left-l,pos+l+g,AA,CC);freq[g]++;if(e2)for(int b=0;b<N;b++)cost[b]-=e2[b];}
  if(ex)for(int b=0;b<N;b++)cost[b]-=ex[b];
 }
}
void gaps(int k,int left){gnodes++;if(k==ng){assert(!left);gmulti++;words(0,m,0,0,V{});return;}int lo=max(k?gs[k-1]:1,left-(ng-k-1)*(d-1)),hi=min(d-1,left/(ng-k));for(int g=lo;g<=hi;g++){bool ok=true;for(int b=0;b<N;b++)if(cost[b]+F[g][b]>20){ok=false;break;}if(!ok){prunecost++;continue;}gs[k]=g;freq[g]++;for(int b=0;b<N;b++)cost[b]+=F[g][b];gaps(k+1,left-g);for(int b=0;b<N;b++)cost[b]-=F[g][b];freq[g]--;}}
void prep(){ALL=(U(1)<<p)-1;G=p-m;c=p-m-8;X=m+8;U bmask=0;for(int x:B)bmask|=U(1)<<x;rc[0]={};runmask[0]=0;for(int l=1;l<=m;l++){runmask[l]=(U(1)<<l)-1;rc[l]=addbits(rc[l-1],V{bmask,0,0,0},l-1);}
 // Gap positions 1..g. The first bordering run is at -(l-1)..0,
 // the second at g+1..g+r. Count union of their translates by B-b.
 for(int g=1;g<d;g++)for(int j=0;j<N;j++){U L[MAXR]={},R[MAXR]={};for(int l=1;l<=m;l++){L[l]=L[l-1];R[l]=R[l-1];for(int b:B){int v=b-B[j]-(l-1);if(v>=1&&v<=g)L[l]|=U(1)<<v;v=b-B[j]+g+l;if(v>=1&&v<=g)R[l]|=U(1)<<v;}}F[g][j]=pop(L[1]|R[1]);for(int l=1;l<=m;l++)for(int r=1;r<=m;r++)extra[g][l][r][j]=pop(L[l]|R[r])-F[g][j];}
}
int main(int argc,char**argv){assert(argc>=4);int pmin=atoi(argv[2]),pmax=atoi(argv[3]),mlo=argc>4?atoi(argv[4]):12,mhi=argc>5?atoi(argv[5]):25;int D,oldp=0,oldm=0;ifstream f(argv[1]);while(f>>p>>D>>m>>d){int dummy;for(int i=0;i<N;i++)f>>dummy;for(int&b:B)f>>b;if(p<pmin||p>pmax||m<mlo||m>mhi)continue;assert(p<64&&d<64&&m<MAXR);bool unit=false;for(int i=1;i<N;i++)if(B[i]-B[i-1]==1)unit=true;if(!unit)continue;if(p!=oldp||m!=oldm){if(p!=oldp){cerr<<"START p="<<p<<" after "<<cases<<" cases gnodes "<<gnodes<<" multisets "<<gmulti<<" rnodes "<<rnodes<<" complete "<<complete<<" pack "<<packchecks<<'\n';oldp=p;}oldm=m;}prep();cases++;for(ng=1;ng<=MAXRUN&&ng<=m;ng++)if(ng<=G&&G<=ng*(d-1)){fill(cost,cost+N,0);fill(freq,freq+MAXG,0);gaps(0,G);}if(cases%100==0)cerr<<"p="<<p<<" cases "<<cases<<" gnodes "<<gnodes<<" multisets "<<gmulti<<" rnodes "<<rnodes<<" complete "<<complete<<" pack "<<packchecks<<'\n';}cerr<<"PASS cases "<<cases<<" gnodes "<<gnodes<<" multisets "<<gmulti<<" rnodes "<<rnodes<<" complete "<<complete<<" pack "<<packchecks<<" prunes "<<prunecost<<' '<<pruneextra<<' '<<prunemin<<'\n';}
