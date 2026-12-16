// Exact enumeration of the reduced 32-observation, rank-seven frontier.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;using U=uint64_t;
inline int pc(U x){return __builtin_popcountll(x);}inline int first(U x){return __builtin_ctzll(x);}
struct Group{int st,n,d;};
bool color_rec(const U*adj,U rem,int used,U*forb,int rank){if(!rem)return true;int best=-1,bs=-1,bd=-1;for(U v=rem;v;v&=v-1){int i=first(v),s=pc(forb[i]),d=pc(adj[i]&rem);if(s>bs||(s==bs&&d>bd)){best=i;bs=s;bd=d;}}if(bs>=rank)return false;rem^=1ull<<best;U avail=((1ull<<min(used+1,rank))-1)&~forb[best];while(avail){U b=avail&-avail;avail^=b;U changed=0;for(U v=adj[best]&rem;v;v&=v-1){int j=first(v);if(!(forb[j]&b)){forb[j]|=b;changed|=1ull<<j;}}if(color_rec(adj,rem,max(used,first(b)+1),forb,rank))return true;for(U v=changed;v;v&=v-1)forb[first(v)]^=b;}return false;}
struct Search{
 int p,q;U rows[12]{},cols[12]{},pg[12][12]{};int cd[12]{},pn[12]{};uint64_t nodes=0,canon=0,rowprune=0,colprune=0,leaves=0,bad=0;
 bool canonical(int i,U mask,int deg){for(int j=i-1;j>=0&&pc(rows[j])==deg;j--){U v=0;for(int k=0;k<pn[j];k++){U g=pg[j][k];int d=pc(g&mask);if(d)v|=((1ull<<d)-1)<<first(g);}if(v<rows[j])return false;}return true;}
 bool column_possible(int i,int rem,int left,int cap){int pending=0,need[12]{};for(int j=0;j<q;j++)for(int k=0;k<j;k++)if(!(cols[j]&cols[k])){if(cd[j]==4||cd[k]==4||!rem)return false;pending++;need[j]++;need[k]++;}if(2*pending>left*(cap-1))return false;for(int j=0;j<q;j++)if(need[j]>min(4-cd[j],rem)*(cap-1))return false;return true;}
 void finish(){for(int j=0;j<q;j++)if(cd[j]<3)return;for(int j=0;j<q;j++)for(int k=0;k<j;k++)if(!(cols[j]&cols[k]))return;leaves++;int er[32],ec[32],n=0;for(int i=0;i<p;i++)for(U s=rows[i];s;s&=s-1){er[n]=i;ec[n]=first(s);n++;}assert(n==32);U adj[32]{},forb[32]{};for(int a=0;a<n;a++)for(int b=0;b<a;b++){int i=er[a],j=ec[a],k=er[b],l=ec[b];if(i!=k&&j!=l&&((rows[i]>>l&1)||(rows[k]>>j&1))){adj[a]|=1ull<<b;adj[b]|=1ull<<a;}}if(!color_rec(adj,(1ull<<32)-1,0,forb,7)){bad++;printf("BAD %d %d 32",p,q);for(int i=0;i<p;i++)printf(" %llu",(unsigned long long)rows[i]);puts("");fflush(stdout);}}
 void rec(int i,int left,int cap,const Group*g,int ng){nodes++;if(i==p){if(!left)finish();return;}int rem=p-i-1,lo=(left+p-i-1)/(p-i),hi=min({cap,left-3*rem,q,4});int suff[12]{};pn[i]=ng;for(int k=ng-1;k>=0;k--){suff[k]=suff[k+1]+(g[k].d<4?g[k].n:0);pg[i][k]=((1ull<<g[k].n)-1)<<(q-g[k].st-g[k].n);}for(int d=hi;d>=max(3,lo);d--){if(d>suff[0]||left-d>rem*d)continue;Group next[12];choose(i,g,ng,suff,0,d,d,0,next,0,0,left,rem);}}
 void choose(int i,const Group*g,int ng,const int*suff,int k,int deg,int need,U mask,Group*next,int nn,int minneeded,int left,int rem){if(k==ng){if(need||minneeded>left-deg)return;if(i&&pc(rows[i-1])==deg&&mask<rows[i-1])return;if(!canonical(i,mask,deg)){canon++;return;}for(int j=0;j<i;j++)if(!(rows[j]&mask)){rowprune++;return;}rows[i]=mask;for(U v=mask;v;v&=v-1){int j=first(v);cd[j]++;cols[j]|=1ull<<i;}if(column_possible(i,rem,left-deg,deg))rec(i+1,left-deg,deg,next,nn);else colprune++;for(U v=mask;v;v&=v-1){int j=first(v);cd[j]--;cols[j]^=1ull<<i;}return;}auto [st,n,d]=g[k];int low=max(0,need-suff[k+1]),high=min(d<4?n:0,need);for(int x=low;x<=high;x++){if(d+rem<3&&n>x)continue;if(d+1+rem<3&&x)continue;int z=nn;if(n>x)next[z++]={st,n-x,d};if(x)next[z++]={st+n-x,x,d+1};U mask2=mask|(x?((1ull<<x)-1)<<(q-st-n):0);choose(i,g,ng,suff,k+1,deg,need-x,mask2,next,z,minneeded+(n-x)*max(0,3-d)+x*max(0,2-d),left,rem);}}
};
int main(int argc,char**argv){int pp=argc>1?atoi(argv[1]):0,qq=argc>2?atoi(argv[2]):0;for(int p=8;p<=9;p++)for(int q=p;q<=9;q++){if((pp&&p!=pp)||(qq&&q!=qq))continue;Search s{p,q};Group g{0,q,0};auto t=chrono::steady_clock::now();s.rec(0,32,4,&g,1);printf("COUNT %d %d %llu %llu %llu %llu %llu %llu %.3f\n",p,q,(unsigned long long)s.nodes,(unsigned long long)s.canon,(unsigned long long)s.rowprune,(unsigned long long)s.colprune,(unsigned long long)s.leaves,(unsigned long long)s.bad,chrono::duration<double>(chrono::steady_clock::now()-t).count());fflush(stdout);}}
