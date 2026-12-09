// Enumerate pairwise-intersecting triples with seven or eight rows, max column degree six.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std; using U=uint64_t;
inline int pc(U x){return __builtin_popcountll(x);} inline int first(U x){return __builtin_ctzll(x);}
bool color_rec(const U*adj,U rem,int used,U*forb,int rank){if(!rem)return true;int best=-1,bs=-1,bd=-1;for(U v=rem;v;v&=v-1){int i=first(v),s=pc(forb[i]),d=pc(adj[i]&rem);if(s>bs||(s==bs&&d>bd)){best=i;bs=s;bd=d;}}if(bs>=rank)return false;rem^=1ull<<best;U avail=((1ull<<min(used+1,rank))-1)&~forb[best];while(avail){U b=avail&-avail;avail^=b;U changed=0;for(U v=adj[best]&rem;v;v&=v-1){int j=first(v);if(!(forb[j]&b)){forb[j]|=b;changed|=1ull<<j;}}if(color_rec(adj,rem,max(used,first(b)+1),forb,rank))return true;for(U v=changed;v;v&=v-1)forb[first(v)]^=b;}return false;}
bool color(const U *adj,int n){U rem=(1ull<<n)-1;bool again=true;while(again){again=false;for(U v=rem;v;v&=v-1){int i=first(v);if(pc(adj[i]&rem)<=4){rem^=1ull<<i;again=true;}}}if(pc(rem)<=5)return true;U forb[64]{};return color_rec(adj,rem,0,forb,5);}
struct G{int st,n,d;};
struct Search{
 int p,q; U rows[24]{},cols[24]{},pg[24][24]{}; int cd[24]{},pn[24]{}; uint64_t nodes=0,canon=0,inter=0,leaves=0,bad=0;
 bool canonical(int i,U mask){for(int j=i-1;j>=0;j--){U v=0;for(int k=0;k<pn[j];k++){U g=pg[j][k];int d=pc(g&mask);if(d)v|=((1ull<<d)-1)<<first(g);}if(v<rows[j])return false;}return true;}
 void finish(){for(int j=0;j<q;j++)if(!cd[j])return;leaves++;U ac[24]{};for(int j=0;j<q;j++)for(int k=0;k<j;k++)if(cols[j]&cols[k]){ac[j]|=1ull<<k;ac[k]|=1ull<<j;}if(color(ac,q))return;
 int er[24],ec[24],n=0;for(int i=0;i<p;i++)for(U s=rows[i];s;s&=s-1){er[n]=i;ec[n]=first(s);n++;}assert(n==3*p);U adj[24]{};for(int a=0;a<n;a++)for(int b=0;b<a;b++){int i=er[a],j=ec[a],k=er[b],l=ec[b];if(i!=k&&j!=l&&((rows[i]>>l&1)||(rows[k]>>j&1))){adj[a]|=1ull<<b;adj[b]|=1ull<<a;}}if(!color(adj,n)){bad++;printf("BAD %d %d %d",p,q,n);for(int i=0;i<p;i++)printf(" %llu",(unsigned long long)rows[i]);puts("");}}
 void rec(int i,const G*g,int ng){nodes++;if(i==p){finish();return;}int rem=p-i-1,suff[25]{},empty=0;pn[i]=ng;for(int k=ng-1;k>=0;k--){suff[k]=suff[k+1]+(g[k].d<6?g[k].n:0);pg[i][k]=((1ull<<g[k].n)-1)<<(q-g[k].st-g[k].n);if(g[k].d==0)empty+=g[k].n;}if(3>suff[0]||empty>3*(rem+1))return;G next[24];choose(i,g,ng,suff,0,3,0,next,0,rem);}
 void choose(int i,const G*g,int ng,const int*suff,int k,int need,U mask,G*next,int nn,int rem){if(k==ng){if(need)return;if(i&&mask<rows[i-1])return;if(!canonical(i,mask)){canon++;return;}for(int j=0;j<i;j++)if(!(rows[j]&mask)){inter++;return;}rows[i]=mask;for(U v=mask;v;v&=v-1){int j=first(v);cd[j]++;cols[j]|=1ull<<i;}rec(i+1,next,nn);for(U v=mask;v;v&=v-1){int j=first(v);cd[j]--;cols[j]^=1ull<<i;}return;}
 auto [st,n,d]=g[k];int low=max(0,need-suff[k+1]),high=min(d<6?n:0,need);if(d==0&&rem==0)low=n;for(int x=low;x<=high;x++){int z=nn;if(n>x)next[z++]={st,n-x,d};if(x)next[z++]={st+n-x,x,d+1};U mask2=mask|(x?((1ull<<x)-1)<<(q-st-n):0);choose(i,g,ng,suff,k+1,need-x,mask2,next,z,rem);}}
};
int main(int argc,char**argv){int pp=argc>1?atoi(argv[1]):0,qq=argc>2?atoi(argv[2]):0;for(int p=7;p<=8;p++)for(int q=6;q<=2*p+1;q++){if((pp&&p!=pp)||(qq&&q!=qq))continue;Search s;s.p=p;s.q=q;G g{0,q,0};s.rec(0,&g,1);printf("COUNT %d %d %llu %llu %llu %llu %llu\n",p,q,(unsigned long long)s.nodes,(unsigned long long)s.canon,(unsigned long long)s.inter,(unsigned long long)s.leaves,(unsigned long long)s.bad);fflush(stdout);}}
