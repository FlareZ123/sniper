#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <map>
#include <climits>
#include <vector>
using namespace std;
using u32=uint32_t;using u64=uint64_t;using i64=int64_t;
int C[32][11],N,R,V,Q,K; i64 D,INF; vector<int>w;
struct Option{int p,b,c,db,dc,z;};
vector<Option> options;vector<int>L,mul,start;vector<u32>bits;int M;
vector<vector<pair<int,i64>>> W1,W2;
vector<vector<int>> decoded; // mixed-radix occupancy code
vector<vector<vector<vector<int>>>> forb; // block, local excluded mask, previous count, local count

static inline int rankmask(u32 m){int z=0,j=1;while(m){int p=__builtin_ctz(m);m&=m-1;z+=C[p][j++];}return z;}
static inline bool allowed(u32 m){int j=1;while(m){int p=__builtin_ctz(m);m&=m-1;if(3*j>p+1)return true;++j;}return false;}
static inline u32 nextmask(u32 x){u32 u=x&-x,v=x+u;return v+(((v^x)/u)>>2);}
static inline u32 fpartner(u32 m){u32 c=((1u<<N)-1)^m,f=0;for(int j=0;j<R;j++){c&=c-1;u32 b=c&-c;f|=b;c&=c-1;}return f;}
static inline u32 gpartner(u32 m){int p=N-2*R,h=R;u32 g=0;for(int t=N-1;t>=0;t--){p+=((m>>t)&1u)?1:-1;if(p<0)return 0;if(p<h){assert(h-p==1);g|=1u<<t;h=p;}}assert(h==0&&__builtin_popcount(g)==R);return g;}
struct Edge{int to,next; i64 cap;};
struct Flow{
 int n,s,t;vector<int> head,lev,it,q;vector<Edge> e;
 Flow(int n_,int s_,int t_,size_t reserve):n(n_),s(s_),t(t_),head(n,-1),lev(n),it(n),q(n){e.reserve(reserve);}
 void add(int u,int v,i64 c){assert(u>=0&&u<n&&v>=0&&v<n&&c>0);int j=e.size();assert(j>=0&&j<INT32_MAX-2);e.push_back({v,head[u],c});head[u]=j;e.push_back({u,head[v],0});head[v]=j+1;}
 bool bfs(){fill(lev.begin(),lev.end(),-1);int l=0,r=0;q[r++]=s;lev[s]=0;while(l<r){int u=q[l++];if(lev[t]>=0&&lev[u]>=lev[t])continue;for(int k=head[u];k>=0;k=e[k].next){int v=e[k].to;if(e[k].cap&&lev[v]<0){lev[v]=lev[u]+1;q[r++]=v;}}}return lev[t]>=0;}
 i64 dfs(int u,i64 lim){if(u==t)return lim;i64 tot=0;for(int &k=it[u];k>=0&&tot<lim;k=e[k].next){auto &a=e[k];if(a.cap&&lev[a.to]==lev[u]+1){i64 z=dfs(a.to,min(lim-tot,a.cap));if(z){a.cap-=z;e[k^1].cap+=z;tot+=z;if(tot==lim)break;}}}if(tot==0)lev[u]=-1;return tot;}
 i64 run(){i64 total=0;int phase=0;auto start=chrono::steady_clock::now();while(bfs()){it=head;i64 z=0;while((z=dfs(s,INF))>0){total+=z;}fprintf(stderr,"phase %d flow %lld seconds %.2f\n",++phase,(long long)total,chrono::duration<double>(chrono::steady_clock::now()-start).count());fflush(stderr);}return total;}
 void verify(i64 value){assert(!bfs());vector<i64> bal(n,0);i64 cut=0;for(int k=0;k<(int)e.size();k+=2){auto a=e[k],b=e[k+1];int u=b.to,v=a.to;assert(a.cap>=0&&b.cap>=0);i64 c=a.cap+b.cap;assert(c>0);bal[u]-=b.cap;bal[v]+=b.cap;if(lev[u]>=0&&lev[v]<0){assert(a.cap==0);cut+=c;}}for(int u=0;u<n;u++)assert(bal[u]==(u==s?-value:u==t?value:0));assert(cut==value);fprintf(stderr,"verified residual conservation and cut %lld\n",(long long)cut);}
};
static inline int profile(u32 a){int z=0;for(int j=0;j<Q;j++)z+=mul[j]*__builtin_popcount(a&bits[j]);return z;}
void setup_profiles(int argc,char**argv){Q=argc-2;assert(Q>=1&&Q<=20);M=1;int p=2;for(int i=2;i<argc;i++){int l=atoi(argv[i]);assert(l>0&&l<=10);L.push_back(l);mul.push_back(M);assert(M<=100000000/(l+1));M*=l+1;start.push_back(p);bits.push_back(((1u<<l)-1)<<p);p+=l;}assert(p==N);decoded.resize(M,vector<int>(Q));for(int a=0;a<M;a++){int v=a;for(int j=0;j<Q;j++){decoded[a][j]=v%(L[j]+1);v/=L[j]+1;}}
 forb.resize(Q);for(int j=0;j<Q;j++){int l=L[j];forb[j].resize(1<<l,vector<vector<int>>(R+1,vector<int>(l+1)));for(int b=0;b<(1<<l);b++){int avail=((1<<l)-1)^b;for(int m=avail;;m=(m-1)&avail){int k=__builtin_popcount((unsigned)m);for(int p=0;p<=R;p++)if(p+k<=R&&3*p<=start[j]){int z=p;bool ok=true;for(int i=0;i<l;i++){z+=(m>>i)&1;if(3*z>start[j]+i+1){ok=false;break;}}if(ok)forb[j][b][p][k]++;}if(m==0)break;}}}}
int disjoint_allowed(u32 B,int p){int tot=1,bad=1,pre=0;for(int j=0;j<Q;j++){int b=(B>>start[j])&((1u<<L[j])-1),k=decoded[p][j],a=L[j]-__builtin_popcount((unsigned)b);assert(k<=a);tot*=C[a][k];bad*=forb[j][b][pre][k];pre+=k;}assert(pre==R&&tot>=bad);return tot-bad;}
struct GroupItem{u64 key;int prof;};
struct Group{int a,b; i64 cap;};
int main(int argc,char**argv){assert(argc>=3);R=atoi(argv[1]);N=3*R+1;assert(R>=2&&R<=10);assert(cin>>K&&K>0&&K<=1000000);for(int i=0;i<=N;i++){C[i][0]=1;for(int j=1;j<=min(i,R);j++)C[i][j]=(i?C[i-1][j-1]+C[i-1][j]:0);}V=C[N][R];setup_profiles(argc,argv);int P=M;w.assign(P,0);W1.resize(P);W2.resize(P);D=1;
 int mopt;assert(cin>>mopt&&mopt>=0);for(int i=0;i<mopt;i++){int p,b,c,z;assert(cin>>p>>b>>c>>z);assert(p>=0&&p<P&&b>=0&&b<P&&c>=0&&c<P&&z>=0&&z<=K);int db=1,dc=1,pp=0,bb=0,cc=0;for(int j=0;j<Q;j++){int a=L[j]-decoded[p][j],v=decoded[b][j],u=decoded[c][j];assert(a>=0&&v+u<=a);db*=C[a][v];dc*=C[a][u];pp+=decoded[p][j];bb+=v;cc+=u;}assert(pp==R&&bb==R-1&&cc==R-1&&db>0&&dc>0);assert(D<=INT64_MAX/db&&D<=INT64_MAX/dc);D=lcm(D,i64(db));D=lcm(D,i64(dc));options.push_back({p,b,c,db,dc,z});w[p]+=z;assert(w[p]<=K);}
 for(auto x:options){if(x.z){W1[x.b].push_back({x.p,(D/x.db)*x.z});W2[x.c].push_back({x.p,(D/x.dc)*x.z});}}
 for(auto* W:{&W1,&W2})for(auto &a:*W){sort(a.begin(),a.end());size_t k=0;for(size_t i=0,j;i<a.size();i=j){i64 z=0;for(j=i;j<a.size()&&a[j].first==a[i].first;j++)z+=a[j].second;a[k++]={a[i].first,z};}a.resize(k);}
 int U=V-C[N-2][R];assert(D<=INT64_MAX/(4LL*K*U));INF=(i64)K*D*U+1;
 vector<int> ids(V,-1);vector<u32> star;star.reserve(U);int O=0;vector<int>outsideProf(P);i64 mw=0;
 for(u32 m=(1u<<R)-1;m<(1u<<N);m=nextmask(m)){if(m&3){ids[rankmask(m)]=star.size();star.push_back(m);}else if(allowed(m)){O++;outsideProf[profile(m)]++;mw+=w[profile(m)];}}
 assert((int)star.size()==U);assert(O==(i64)V*R/(R+1)-U);assert(mw<=(i64)O*K);
 i64 demand=D*((i64)K*O+mw);if(demand>=INF){cout<<"RESOURCE DEFICIT "<<demand<<" capacity "<<INF-1<<endl;return 0;}
 auto targets=[&](u32 m){u32 f=fpartner(m),g=gpartner(m);assert(f&3);int a=(g&3)?ids[rankmask(g)]:-1,b=ids[rankmask(f)];assert(b>=0);if(a>b)swap(a,b);return pair<int,int>(a,b);};
 vector<GroupItem> items;items.reserve(O);for(u32 m=(1u<<R)-1;m<(1u<<N);m=nextmask(m))if(!(m&3)&&allowed(m)){auto[a,b]=targets(m);items.push_back({(u64(u32(a+1))<<32)|u32(b+1),profile(m)});}assert((int)items.size()==O);
 sort(items.begin(),items.end(),[](auto a,auto b){return a.key<b.key;});vector<Group> groups;for(size_t i=0,j;i<items.size();i=j){i64 cap=0;for(j=i;j<items.size()&&items[j].key==items[i].key;j++)cap+=(i64)(K-w[items[j].prof])*D;int a=int(items[i].key>>32)-1,b=int(items[i].key&0xffffffffu)-1;if(cap)groups.push_back({a,b,cap});}vector<GroupItem>().swap(items);
 vector<i64> loads(U);i64 mtotal=0;size_t sh=0;for(int i=0;i<U;i++){u32 m=star[i];if((m&3)==1){i64 z1=0,z2=0;int b=profile(m);for(auto [p,w]:W1[b])z1+=w*disjoint_allowed(m^1u,p);for(auto [p,w]:W2[b])z2+=w*disjoint_allowed(m^1u,p);loads[i]=z1;int j=ids[rankmask(m^3u)];assert(j>=0&&j>i);loads[j]=z2;mtotal+=z1+z2;}
 u32 movable=m&~(m>>1)&((1u<<(N-1))-1);while(movable){int p=__builtin_ctz(movable);movable&=movable-1;u32 v=m^(3u<<p);if(v&3){int j=ids[rankmask(v)];assert(j>i);sh++;}}}
 assert(mtotal==2*D*mw);size_t dg=0,ml=0;for(auto g:groups)if(g.a>=0&&g.a!=g.b)dg++;for(i64 x:loads)if(x)ml++;
 int nodes=U+dg+2,s=nodes-2,t=nodes-1;size_t narcs=U+sh+groups.size()+2*dg+ml;cout<<"rank "<<R<<" Q "<<Q<<" K "<<K<<" U "<<U<<" O "<<O<<" D "<<D<<" demand "<<demand<<" Mload "<<mtotal<<" groups "<<groups.size()<<" nodes "<<nodes<<" residual arcs "<<2*narcs<<endl;
 Flow F(nodes,s,t,2*narcs);for(int i=0;i<U;i++){u32 m=star[i];F.add(i,t,D*K);if(loads[i])F.add(s,i,loads[i]);u32 movable=m&~(m>>1)&((1u<<(N-1))-1);while(movable){int p=__builtin_ctz(movable);movable&=movable-1;u32 v=m^(3u<<p);if(v&3)F.add(i,ids[rankmask(v)],INF);}}
 int gn=U;for(auto g:groups){if(g.a<0||g.a==g.b)F.add(s,g.b,g.cap);else{F.add(s,gn,g.cap);F.add(gn,g.a,INF);F.add(gn,g.b,INF);++gn;}}assert(gn==s&&F.e.size()==2*narcs);vector<Group>().swap(groups);vector<i64>().swap(loads);
 i64 flow=F.run();F.verify(flow);cout<<"EXACT flow "<<flow<<" demand "<<demand<<" deficit "<<demand-flow<<endl;
 if(flow==demand){cout<<"CERTIFIED FULL LP OPTIMUM "<<U<<endl;return 0;}
 // Full cut evidence for current options and all requested new options. A
 // later-closed set Y of stars; X outside whose both maximal star partners lie in Y.
 vector<i64> XP(P);i64 yn=0,xn=0;for(int i=0;i<U;i++)if(F.lev[i]>=0)yn++;
 for(u32 m=(1u<<R)-1;m<(1u<<N);m=nextmask(m))if(!(m&3)&&allowed(m)){auto[a,b]=targets(m);if(F.lev[b]>=0&&(a<0||F.lev[a]>=0)){XP[profile(m)]++;xn++;}}
 // Keep exact cut mask so a separate evaluator can assess new columns.
 vector<u32> cut;cut.reserve(yn);for(int i=0;i<U;i++)if(F.lev[i]>=0)cut.push_back(star[i]);assert((i64)cut.size()==yn);
 vector<vector<pair<int,i64>>> c1(P),c2(P);for(auto x:options){c1[x.b].push_back({x.p,0});c2[x.c].push_back({x.p,0});}for(auto* C:{&c1,&c2})for(auto&a:*C){sort(a.begin(),a.end());a.erase(unique(a.begin(),a.end()),a.end());}
 for(u32 m:cut)if((m&3)==1||(m&3)==2){auto &C=(m&3)==1?c1:c2;for(auto &[p,v]:C[profile(m)])v+=disjoint_allowed(m&~3u,p);}
 auto cnt=[&](auto &C,int b,int p){auto i=lower_bound(C[b].begin(),C[b].end(),pair<int,i64>(p,0));assert(i!=C[b].end()&&i->first==p);return i->second;};
 i64 rhs=D*(yn-xn),lhs=0;for(auto x:options){i64 a=(D/x.db)*cnt(c1,x.b,x.p)+(D/x.dc)*cnt(c2,x.c,x.p)-D*XP[x.p];lhs+=a*x.z;}assert(lhs-rhs*K==demand-flow);cout<<"CUT "<<yn<<" "<<xn<<" rhs "<<rhs<<" lhs "<<lhs<<endl;
 cout<<"XP";for(auto a:XP)cout<<" "<<a;cout<<endl;for(int i=0;i<P;i++){for(auto[p,a]:c1[i])if(a)cout<<"C1 "<<i<<" "<<p<<" "<<a<<"\n";for(auto[p,a]:c2[i])if(a)cout<<"C2 "<<i<<" "<<p<<" "<<a<<"\n";}cout<<"RHS "<<yn-xn<<endl;
 if(const char* out=getenv("CUT_FILE")){FILE*f=fopen(out,"wb");assert(f);assert(fwrite(cut.data(),sizeof(u32),cut.size(),f)==cut.size());fclose(f);}
}
