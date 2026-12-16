#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <iostream>
#include <limits>
#include <numeric>
#include <vector>
using namespace std;
using u32=uint32_t;using u64=uint64_t;using i64=int64_t;
int C[35][35],N,R,V,A,INF;
static inline int rankmask(u32 m){int z=0,j=1;while(m){int p=__builtin_ctz(m);m&=m-1;z+=C[p][j++];}return z;}
static inline bool allowed(u32 m){int j=1;while(m){int p=__builtin_ctz(m);m&=m-1;if(3*j>p+1)return true;++j;}return false;}
static inline u32 nextmask(u32 x){u32 u=x&-x,v=x+u;return v+(((v^x)/u)>>2);}
static inline u32 fpartner(u32 m){u32 c=((1u<<N)-1)^m,f=0;for(int j=0;j<R;j++){c&=c-1;u32 b=c&-c;f|=b;c&=c-1;}return f;}
static inline u32 gpartner(u32 m){int p=N-2*R,h=R;u32 g=0;for(int t=N-1;t>=0;t--){p+=((m>>t)&1u)?1:-1;if(p<0)return 0;if(p<h){assert(h-p==1);g|=1u<<t;h=p;}}assert(h==0&&__builtin_popcount(g)==R);return g;}
struct Edge{int to,next,cap;};
struct Flow{
 int n,s,t;vector<int> head,lev,it,q;vector<Edge> e;
 Flow(int n_,int s_,int t_,size_t reserve):n(n_),s(s_),t(t_),head(n,-1),lev(n),it(n),q(n){e.reserve(reserve);}
 void add(int u,int v,int c){assert(u>=0&&u<n&&v>=0&&v<n&&c>0);int j=e.size();assert(j>=0&&j<INT32_MAX-2);e.push_back({v,head[u],c});head[u]=j;e.push_back({u,head[v],0});head[v]=j+1;}
 bool bfs(){fill(lev.begin(),lev.end(),-1);int l=0,r=0;q[r++]=s;lev[s]=0;while(l<r){int u=q[l++];if(lev[t]>=0&&lev[u]>=lev[t])continue;for(int k=head[u];k>=0;k=e[k].next){int v=e[k].to;if(e[k].cap&&lev[v]<0){lev[v]=lev[u]+1;q[r++]=v;}}}return lev[t]>=0;}
 int dfs(int u,int lim){if(u==t)return lim;int tot=0;for(int &k=it[u];k>=0&&tot<lim;k=e[k].next){auto &a=e[k];if(a.cap&&lev[a.to]==lev[u]+1){int z=dfs(a.to,min(lim-tot,a.cap));if(z){a.cap-=z;e[k^1].cap+=z;tot+=z;if(tot==lim)break;}}}if(tot==0)lev[u]=-1;return tot;}
 int run(){int total=0,phase=0;auto start=chrono::steady_clock::now();while(bfs()){it=head;int z=0;while((z=dfs(s,INF))>0){total+=z;}fprintf(stderr,"phase %d flow %d seconds %.2f\n",++phase,total,chrono::duration<double>(chrono::steady_clock::now()-start).count());fflush(stderr);}return total;}
 void verify(int value){assert(!bfs());vector<i64> bal(n,0);i64 cut=0;for(int k=0;k<(int)e.size();k+=2){auto a=e[k],b=e[k+1];int u=b.to,v=a.to;assert(a.cap>=0&&b.cap>=0);int c=a.cap+b.cap;assert(c>0);bal[u]-=b.cap;bal[v]+=b.cap;if(lev[u]>=0&&lev[v]<0){assert(a.cap==0);cut+=c;}}for(int u=0;u<n;u++)assert(bal[u]==(u==s?-value:u==t?value:0));assert(cut==value);fprintf(stderr,"verified residual conservation and cut %lld\n",(long long)cut);}
};
int main(int argc,char**argv){R=argc>1?atoi(argv[1]):9;N=3*R+1;assert(R>=1&&R<=10&&N<32);for(int i=0;i<=N;i++){C[i][0]=1;for(int j=1;j<=min(i,R);j++)C[i][j]=(i?C[i-1][j-1]+C[i-1][j]:0);}V=C[N][R];vector<u32> masks;vector<uint8_t> good(V);masks.reserve(V);for(u32 m=(1u<<R)-1;m<(1u<<N);m=nextmask(m)){assert(rankmask(m)==(int)masks.size());good[masks.size()]=allowed(m);masks.push_back(m);}assert((int)masks.size()==V);A=accumulate(good.begin(),good.end(),0);INF=A+1;assert(A==(i64)V*R/(R+1));
 vector<u64> keys;keys.reserve(A);size_t sh=0;for(int i=0;i<V;i++)if(good[i]){u32 m=masks[i];u32 f=fpartner(m),g=gpartner(m);int a=rankmask(f)+1,b=g?rankmask(g)+1:0;if(a&&!good[a-1])a=0;if(b&&!good[b-1])b=0;if(a>b)swap(a,b);if(b){keys.push_back((u64(u32(a))<<32)|u32(b));}
   u32 movable=m&~(m>>1)&((1u<<(N-1))-1);while(movable){int p=__builtin_ctz(movable);movable&=movable-1;int j=__builtin_popcount(m&((1u<<(p+1))-1));int v=i+C[p][j-1];assert(v>i&&v<V&&masks[v]==(m^(3u<<p)));sh+=good[v];}}
 sort(keys.begin(),keys.end());struct Group{int a,b,count;};vector<Group> groups;for(size_t i=0,j;i<keys.size();i=j){for(j=i+1;j<keys.size()&&keys[j]==keys[i];j++);int a=int(keys[i]>>32)-1,b=int(keys[i]&0xffffffffu)-1;groups.push_back({a,b,int(j-i)});}size_t doubleGroups=0;for(auto g:groups)if(g.a>=0&&g.a!=g.b)doubleGroups++;
 cout<<"rank "<<R<<" V "<<V<<" A "<<A<<" U "<<V-C[N-2][R]<<" source nonempty "<<keys.size()<<" groups "<<groups.size()<<" double groups "<<doubleGroups<<" shift arcs "<<sh<<endl;
 vector<u64>().swap(keys);if(argc>2&&string(argv[2])=="stats")return 0;
 int nodes=V+doubleGroups+2,s=nodes-2,t=nodes-1;size_t narcs=A+sh+groups.size()+2*doubleGroups;cout<<"nodes "<<nodes<<" residual arcs "<<2*narcs<<endl;Flow F(nodes,s,t,2*narcs);
 for(int i=0;i<V;i++)if(good[i]){u32 m=masks[i];F.add(i,t,1);u32 movable=m&~(m>>1)&((1u<<(N-1))-1);while(movable){int p=__builtin_ctz(movable);movable&=movable-1;int j=__builtin_popcount(m&((1u<<(p+1))-1));int v=i+C[p][j-1];if(good[v])F.add(i,v,INF);}}
 int gn=V;for(auto g:groups){if(g.a<0||g.a==g.b)F.add(s,g.b,g.count);else{F.add(s,gn,g.count);F.add(gn,g.a,INF);F.add(gn,g.b,INF);++gn;}}assert(gn==s&&F.e.size()==2*narcs);
 vector<Group>().swap(groups);vector<u32>().swap(masks);vector<uint8_t>().swap(good);
 int flow=F.run();F.verify(flow);
 i64 cuts[3]={};i64 cutstar[3]={};for(u32 m=(1u<<R)-1;m<(1u<<N);m=nextmask(m))if(allowed(m)){int i=rankmask(m);bool q=F.lev[i]>=0;u32 f=fpartner(m),g=gpartner(m);bool p=(!allowed(f)||F.lev[rankmask(f)]>=0)&&(!g||!allowed(g)||F.lev[rankmask(g)]>=0);int x=1+int(p)-int(q);cuts[x]++;if(m&3)cutstar[x]++;}assert(cuts[0]+cuts[1]+cuts[2]==A&&cuts[1]+2*cuts[2]==2LL*A-flow);for(int x=0;x<3;x++)cout<<"half-unit "<<x<<" count "<<cuts[x]<<" star "<<cutstar[x]<<endl;
 i64 U=V-C[N-2][R];cout<<"EXACT flow "<<flow<<" pair-only scaled optimum2 "<<2LL*A-flow<<" target2 "<<2*U<<" gap2 "<<2LL*A-flow-2*U<<" capped scaled optimum6 "<<4LL*A-flow<<" target6 "<<6*U<<" gap6 "<<4LL*A-flow-6*U<<endl;
}
