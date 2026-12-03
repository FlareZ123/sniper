/* Independent covering enumeration (deliberately no automorphism pruning).
 * Every rooted BFS layer has a nondecreasing list of nonempty predecessor
 * neighborhoods; all within-layer edge patterns are retained.
 * For n<=12, split by root eccentricity d and first layer size if desired.
 */
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U=uint32_t;
const int N=12;
int n,d,nfirst;
int a[N]{},start[N+1]{};
U g[N]{};
uint64_t total=0,passed4=0,geom=0,fail=0,hist[N+1]{};
int ctz(U x){return __builtin_ctz(x);} int pop(U x){return __builtin_popcount(x);}
U nbr(U x){U t=0;while(x){int i=ctz(x);x&=x-1;t|=g[i];}return t;}
void flip(int u,int v){g[u]^=1u<<v;g[v]^=1u<<u;}
int dist[N][N];
bool bipartite(U s){int q[N],col[N];std::fill(col,col+n,-1);for(int r=0;r<n;r++)if((s>>r&1)&&col[r]<0){int l=0,h=1;q[0]=r;col[r]=0;while(l<h){int v=q[l++];for(U t=g[v]&s;t;t&=t-1){int w=ctz(t);if(col[w]==col[v])return false;if(col[w]<0){col[w]=1-col[v];q[h++]=w;}}}}return true;}
int gam(U full){for(int k=1;k<=n;k++){for(U s=1;s<=full;s++)if(pop(s)==k&&(nbr(s)|s)==full){U t=s&-s;for(int z=0;z<n;z++)t|=nbr(t)&s;if(t==s)return k;}}return n;}
int beta(U full){for(int k=n;k>=1;k--)for(U s=1;s<=full;s++)if(pop(s)==k&&bipartite(s))return k;return 0;}
void inspect(){++total;U full=(1u<<n)-1;
 // A deep root has no center within two edges and square radius >=2.
 for(int v=1;v<start[3];v++){U f=1u<<v,s=f;for(int j=0;j<4;j++){f=nbr(f)&~s;s|=f;}if(s==full)return;}
 ++passed4;
 // Independent queue BFS, all eccentricities and literal square-center set.
 int rad=n;
 int ec[N];
 for(int v=0;v<n;v++){std::fill(dist[v],dist[v]+n,-1);int q[N],l=0,h=1;q[0]=v;dist[v][v]=0;while(l<h){int w=q[l++];for(U t=g[w];t;t&=t-1){int u=ctz(t);if(dist[v][u]<0){dist[v][u]=dist[v][w]+1;q[h++]=u;}}}assert(h==n);ec[v]=*std::max_element(dist[v],dist[v]+n);rad=std::min(rad,ec[v]);}
 int R=2*((rad+1)/2);std::vector<int>S;for(int v=0;v<n;v++)if(ec[v]<=R)S.push_back(v);
 for(int v=0;v<n;v++){int h=n;for(int s:S)h=std::min(h,dist[v][s]);if((v==0&&h!=3)||(v!=0&&h>2))return;}
 for(int s:S){bool ok=false;for(int t:S)if(s!=t&&dist[s][t]<=2)ok=true;if(!ok)return;}
 ++geom;int b=beta(full),c=gam(full);assert(b>=c+1);++hist[b-c];if(b-c<=2){++fail;std::cout<<"WITNESS "<<n<<" "<<b<<" "<<c<<" edges ";for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(g[u]>>v&1)std::cout<<u<<","<<v<<" ";std::cout<<std::endl;}
}
void grow(int i);
void inner(int i,int u,int v){int end=start[i+1];if(u>=end-1){grow(i+1);return;}if(v>=end){inner(i,u+1,u+2);return;}inner(i,u,v+1);flip(u,v);inner(i,u,v+1);flip(u,v);}
void back(int i,int pos,U low,U covered){int m=start[i],end=start[i+1],base=start[i-1];U lim=1u<<a[i-1];if(pos==end){if(i==2&&covered!=lim-1)return;if(i==3){U reached=0;for(U t=covered;t;t&=t-1)reached|=g[base+ctz(t)];U all1=((1u<<a[1])-1)<<1;if((reached&all1)!=all1)return;}inner(i,m,m+1);return;}for(U s=low;s<lim;s++){for(U t=s;t;t&=t-1)flip(pos,base+ctz(t));back(i,pos+1,s,covered|s);for(U t=s;t;t&=t-1)flip(pos,base+ctz(t));}}
void grow(int i){if(i>d){inspect();return;}back(i,start[i],1,0);}
void comp(int i,int rem){if(i>d){if(rem)return;if(d==5&&(a[1]==1||a[2]==1||a[3]==1))return;if(d==6&&a[2]==1)return;start[0]=0;for(int j=0;j<=d;j++)start[j+1]=start[j]+a[j];assert(start[d+1]==n);grow(1);return;}int lo=1,hi=rem-(d-i);if(i==1&&nfirst){lo=hi=nfirst;if(hi>rem-(d-i))return;}for(int k=lo;k<=hi;k++){a[i]=k;comp(i+1,rem-k);}}
int main(int argc,char**argv){n=argc>1?atoi(argv[1]):12;d=argc>2?atoi(argv[2]):5;nfirst=argc>3?atoi(argv[3]):0;assert(6<=n&&n<=12&&5<=d&&d<n);a[0]=1;auto t=std::chrono::steady_clock::now();comp(1,n-1);std::cout<<"n="<<n<<" d="<<d<<" first="<<nfirst<<" covering="<<total<<" passed4="<<passed4<<" metric="<<geom<<" failures="<<fail<<" histogram=";for(int i=0;i<=n;i++)if(hist[i])std::cout<<i<<":"<<hist[i]<<" ";std::cout<<" sec="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count()<<std::endl;return fail?1:0;}
