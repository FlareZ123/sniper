// Exact alternate eight-row m=34 enumeration. High columns first, forced pair completion.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <set>
#include <vector>
using namespace std;
using U=uint64_t; using P=uint32_t;
int pc(U x){return __builtin_popcountll(x);} int first(U x){return __builtin_ctzll(x);}
int id[8][8], A[28], B[28]; P pm[256], incident[8]; const P ALL=(1u<<28)-1;
void init(){int k=0;for(int a=0;a<8;a++)for(int b=a+1;b<8;b++){id[a][b]=id[b][a]=k;A[k]=a;B[k]=b;incident[a]|=1u<<k;incident[b]|=1u<<k;k++;}for(int x=0;x<256;x++)for(int k=0;k<28;k++)if((x>>A[k]&1)&&(x>>B[k]&1))pm[x]|=1u<<k;}
int maskpair(int k){return (1<<A[k])|(1<<B[k]);}
// Returns an actual odd-cycle edge set, or zero when bipartite.
P oddcycle(P edges){int color[8],par[8],depth[8];fill(color,color+8,-1);int Q[8];for(int s=0;s<8;s++)if(color[s]<0){int l=0,r=0;color[s]=0;par[s]=-1;depth[s]=0;Q[r++]=s;while(l<r){int a=Q[l++];for(P z=edges&incident[a];z;z&=z-1){int k=first(z),b=A[k]^B[k]^a;if(color[b]<0){color[b]=color[a]^1;par[b]=a;depth[b]=depth[a]+1;Q[r++]=b;}else if(color[a]==color[b]){P ans=1u<<k;int x=a,y=b;while(depth[x]>depth[y]){ans|=1u<<id[x][par[x]];x=par[x];}while(depth[y]>depth[x]){ans|=1u<<id[y][par[y]];y=par[y];}while(x!=y){ans|=(1u<<id[x][par[x]])|(1u<<id[y][par[y]]);x=par[x];y=par[y];}assert(pc(ans)%2==1);return ans;}}}}return 0;}
bool bip(U* adj,int n){U all=(1ull<<n)-1,seen=0,c0=0,c1=0;while(U left=all&~seen){U todo=left&-left;c0|=todo;seen|=todo;while(todo){int k=first(todo);todo^=1ull<<k;bool a=(c0>>k)&1;U nei=adj[k];if(nei&(a?c0:c1))return false;U f=nei&~seen;seen|=f;todo|=f;if(a)c1|=f;else c0|=f;}}return true;}
bool color_rec(const U*adj,U rem,int used,U*forb,int rank){if(!rem)return true;int best=-1,bs=-1,bd=-1;for(U v=rem;v;v&=v-1){int i=first(v),s=pc(forb[i]),d=pc(adj[i]&rem);if(s>bs||(s==bs&&d>bd)){best=i;bs=s;bd=d;}}if(bs>=rank)return false;rem^=1ull<<best;U avail=((1ull<<min(used+1,rank))-1)&~forb[best];while(avail){U b=avail&-avail;avail^=b;U changed=0;for(U v=adj[best]&rem;v;v&=v-1){int j=first(v);if(!(forb[j]&b)){forb[j]|=b;changed|=1ull<<j;}}if(color_rec(adj,rem,max(used,first(b)+1),forb,rank))return true;for(U v=changed;v;v&=v-1)forb[first(v)]^=b;}return false;}
bool color(const U *adj,int n){U rem=(1ull<<n)-1;bool again=true;while(again){again=false;for(U v=rem;v;v&=v-1){int i=first(v);if(pc(adj[i]&rem)<=6){rem^=1ull<<i;again=true;}}}if(pc(rem)<=7)return true;U forb[64]{};return color_rec(adj,rem,0,forb,7);}
vector<vector<int>> seqs(int n,int sum,int cap){vector<vector<int>> ans; vector<int> v;auto rec=[&](auto&&self,int left,int rem,int maxd)->void{if(!rem){if(!left)ans.push_back(v);return;}for(int d=min(maxd,left-2*(rem-1));d>=max(2,(left+rem-1)/rem);--d){v.push_back(d);self(self,left-d,rem-1,d);v.pop_back();}};rec(rec,sum,n,cap);return ans;}
struct Search{
 int q,h,n2;vector<int>d;int cols[17]{},rd[8]{};int pref[17][8]{},ng[17]{};int suff[18]{};vector<int> bysize[7];
 uint64_t nodes=0,canprune=0,capprune=0,highpack=0,highleaves=0,forcedprune=0,oddnodes=0,oddprune=0,lowleaves=0,dupes=0,packprune=0,mixedprune=0,parityprune=0,colprune=0,edgeleaves=0,bad=0;
 set<vector<int>> done;vector<int> low;
 bool canadd(int x,int upto){for(int j=0;j<upto;j++)if(!(x&cols[j])&&pc(x)+d[j]>=7)return false;return true;}
 bool lowadd(int k){int a=A[k],b=B[k];if(rd[a]>=6||rd[b]>=6||!canadd(maskpair(k),h))return false;rd[a]++;rd[b]++;low.push_back(k);return true;}
 void lowpop(){int k=low.back();low.pop_back();rd[A[k]]--;rd[B[k]]--;}
 bool pack(){bool reach[256]{};reach[0]=true;for(int i=0;i<q;i++){int c=cols[i];for(int x=0;x<256;x++)if(reach[x]&&!(x&c)){int y=x|c;if(pc(y)>=7)return true;reach[y]=true;}}return false;}
 void finish(){for(int i=0;i<8;i++)if(rd[i]<2)return;vector<int> sorted=low;sort(sorted.begin(),sorted.end());if(!done.insert(sorted).second){dupes++;return;}lowleaves++;for(int i=0;i<n2;i++)cols[h+i]=maskpair(sorted[i]);if(pack()){packprune++;return;}U rows[8]{};for(int j=0;j<q;j++)for(U s=cols[j];s;s&=s-1)rows[first(s)]|=1ull<<j;
  for(int i=0;i<8;i++)for(int j=0;j<q;j++)if(rd[i]+d[j]>=7&&!(rows[i]>>j&1)){bool far=true;for(U s=cols[j];s;s&=s-1)if(rows[first(s)]&rows[i]){far=false;break;}if(far){mixedprune++;return;}}
  // If three or more high-weight unique-intersection column pairs make an odd cycle at a row,
  // one compatible pair merges and the rank-six induction finishes.
  for(int i=0;i<8;i++){U adj[17]{};for(U a=rows[i];a;a&=a-1)for(U b=a&(a-1);b;b&=b-1){int j=first(a),k=first(b);if(d[j]+d[k]>=7&&pc(cols[j]&cols[k])==1){adj[j]|=1ull<<k;adj[k]|=1ull<<j;}}if(!bip(adj,q)){parityprune++;return;}}
  U cadj[17]{};for(int j=0;j<q;j++)for(int k=0;k<j;k++)if(cols[j]&cols[k]){cadj[j]|=1ull<<k;cadj[k]|=1ull<<j;}if(color(cadj,q)){colprune++;return;}
  edgeleaves++;int er[34],ec[34],n=0;for(int i=0;i<8;i++)for(U v=rows[i];v;v&=v-1){er[n]=i;ec[n]=first(v);n++;}assert(n==34);U adj[34]{};for(int a=0;a<n;a++)for(int b=0;b<a;b++){int i=er[a],j=ec[a],k=er[b],l=ec[b];if(i!=k&&j!=l&&((rows[i]>>l&1)||(rows[k]>>j&1))){adj[a]|=1ull<<b;adj[b]|=1ull<<a;}}if(!color(adj,n)){bad++;printf("BAD 8 %d 34",q);for(int i=0;i<8;i++)printf(" %llu",(unsigned long long)rows[i]);puts("");fflush(stdout);}}
 bool deficit(int left){int v=0;for(int i=0;i<8;i++)v+=max(0,2-rd[i]);return v<=2*left;}
 void extras(int left,int start){if(!deficit(left))return;if(!left){finish();return;}for(int k=start;k<28;k++)if(lowadd(k)){extras(left-1,k);lowpop();}}
 // Branch on actual odd cycles of still-unique pairs. Every successful extension repeats at least one edge.
 void parity(P unique,int left){oddnodes++;if(!deficit(left)){oddprune++;return;}P cycle=0;for(int j=0;j<h;j++){cycle=oddcycle(unique&pm[cols[j]]);if(cycle)break;}if(!cycle){extras(left,0);return;}if(!left){oddprune++;return;}for(P z=cycle;z;z&=z-1){int k=first(z);if(lowadd(k)){parity(unique&~(1u<<k),left-1);lowpop();}}}
 void highfinish(P covered,P repeated){highleaves++;P missing=ALL&~covered;int need=pc(missing);if(need>n2){forcedprune++;return;}done.clear();int added=0;for(P z=missing;z;z&=z-1){if(!lowadd(first(z))){forcedprune++;while(added--)lowpop();return;}added++;}parity(covered&~repeated,n2-need);while(added--)lowpop();}
 bool cap(int i,P covered){int missing=pc(ALL&~covered);if(missing>suff[i]+n2)return false;for(int a=0;a<8;a++){int need=pc(incident[a]&~covered),slots=6-rd[a],avail=0;for(int j=i;j<q&&slots>0;j++,slots--)avail+=d[j]-1;if(need>avail)return false;}return true;}
 void rec(int i,P covered,P repeated){nodes++;if(!cap(i,covered)){capprune++;return;}if(i==h){highfinish(covered,repeated);return;}
  for(int x:bysize[d[i]]){if(i&&d[i]==d[i-1]&&x<cols[i-1])continue;bool good=true;for(int k=0;k<ng[i];k++){int g=pref[i][k],n=pc(x&g);if(n&&((x&g)!=(((1<<n)-1)<<first(g)))){good=false;break;}}if(!good)continue;
   // Earlier equal-degree column canonical prefix comparison.
   for(int j=i-1;j>=0&&d[j]==d[i];j--){int v=0;for(int k=0;k<ng[j];k++){int g=pref[j][k],n=pc(x&g);if(n)v|=((1<<n)-1)<<first(g);}if(v<cols[j]){good=false;break;}}if(!good){canprune++;continue;}
   for(U s=x;s;s&=s-1)if(rd[first(s)]>=6){good=false;break;}if(!good)continue;if(!canadd(x,i)){highpack++;continue;}
   cols[i]=x;for(U s=x;s;s&=s-1)rd[first(s)]++;int n=0;for(int k=0;k<ng[i];k++){int g=pref[i][k],a=g&~x,b=g&x;if(a)pref[i+1][n++]=a;if(b)pref[i+1][n++]=b;}ng[i+1]=n;P pair=pm[x];rec(i+1,covered|pair,repeated|(covered&pair));for(U s=x;s;s&=s-1)rd[first(s)]--;
  }
 }
 void run(){h=q;while(h&&d[h-1]==2)h--;n2=q-h;for(int x=1;x<256;x++)if(pc(x)>=3&&pc(x)<=6)bysize[pc(x)].push_back(x);for(int i=h-1;i>=0;i--)suff[i]=suff[i+1]+d[i]*(d[i]-1)/2;ng[0]=1;pref[0][0]=255;rec(0,0,0);}
};
int main(int argc,char**argv){init();int qq=argc>1?atoi(argv[1]):0,kk=argc>2?atoi(argv[2]):-1;for(int q=9;q<=17;q++){if(qq&&q!=qq)continue;auto ss=seqs(q,34,6);for(int k=0;k<(int)ss.size();k++){if(kk>=0&&k!=kk)continue;auto d=ss[k];int S=0,Ucap=0;for(int x:d){S+=x*(x-1)/2;Ucap+=x*x/4;}if(S<28||S+Ucap<56){printf("SKIP %d %d %d %d\n",q,k,S,Ucap);continue;}Search s;s.q=q;s.d=d;auto t=chrono::steady_clock::now();s.run();printf("COUNT %d %d %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %.3f\n",q,k,(unsigned long long)s.nodes,(unsigned long long)s.canprune,(unsigned long long)s.capprune,(unsigned long long)s.highpack,(unsigned long long)s.highleaves,(unsigned long long)s.forcedprune,(unsigned long long)s.oddnodes,(unsigned long long)s.oddprune,(unsigned long long)s.lowleaves,(unsigned long long)s.dupes,(unsigned long long)s.packprune,(unsigned long long)s.mixedprune,(unsigned long long)s.parityprune,(unsigned long long)s.colprune,(unsigned long long)s.edgeleaves,(unsigned long long)s.bad,chrono::duration<double>(chrono::steady_clock::now()-t).count());fflush(stdout);}}}
