// Exact profile enumeration and pruning for a convex subcubic core.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <numeric>
#include <set>
#include <tuple>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint64_t;
constexpr int MAXN=64;
struct State{array<uint8_t,MAXN> f{},w{};Mask active=0,zeros=0;};
struct Move{int dst;int delta;Mask down;};
struct Node{vector<pair<int,int>> child;int state=-1;};
int n,m,D,gg,ee; vector<vector<int>> adj,dist;vector<int>P;vector<State>S;vector<Node>trie(1);vector<int>ord;
int weights[MAXN];uint64_t calls=0;
void enumerate(int i,bool zero){
 ++calls;
 if(i==m){
  if(!zero)return;
  State s;for(int v=0;v<n;++v){int best=100,k=-1,ties=0;for(int j=0;j<m;++j)if(weights[j]<D){int e=weights[j]+dist[P[j]][v];if(e<best){best=e;k=j;ties=1;}else if(e==best)++ties;}if(ties!=1)return;s.f[v]=best;s.w[v]=k;}
  for(int j=0;j<m;++j)if(weights[j]<D){s.active|=Mask(1)<<j;if(weights[j]==0)s.zeros|=Mask(1)<<j;}
  S.push_back(s);return;
 }
 // An unresolved tie of assigned winners must be beaten by a future port.
 if(i>=2){for(int v=0;v<n;++v){int best=100,c=0;for(int j=0;j<i;++j)if(weights[j]<D){int f=weights[j]+dist[P[j]][v];if(f<best){best=f;c=1;}else if(f==best)++c;}if(c<2)continue;bool ok=false;for(int j=i;j<m&&!ok;++j){int lo=0,hi=D-1;for(int k=0;k<i;++k)if(weights[k]<D){lo=max(lo,weights[k]-dist[P[j]][P[k]]+1);hi=min(hi,weights[k]+dist[P[j]][P[k]]-1);}if(lo<=hi&&lo+dist[P[j]][v]<best)ok=true;}if(!ok)return;}}
 for(int t=0;t<D;++t){bool ok=true;for(int j=0;j<i;++j)if(weights[j]<D&&abs(t-weights[j])>=dist[P[j]][P[i]]){ok=false;break;}if(ok){weights[i]=t;enumerate(i+1,zero||t==0);}}
 weights[i]=D;enumerate(i+1,zero);
}
void insert_state(int i){int u=0;for(int v:ord){int k=(int(S[i].f[v])<<6)|S[i].w[v];int w=-1;for(auto [a,b]:trie[u].child)if(a==k){w=b;break;}if(w<0){w=trie.size();trie[u].child.push_back({k,w});trie.emplace_back();}u=w;}assert(trie[u].state<0);trie[u].state=i;}
uint64_t visits=0;
void gen_moves(int u,int i,int delta,const State&s,Mask mask,vector<Move>&out){++visits;if(i==n){assert(trie[u].state>=0);out.push_back({trie[u].state,delta,mask});return;}int v=ord[i];for(auto [k,w]:trie[u].child){int f=k>>6,a=k&63,dd=delta+f-s.f[v];if(abs(dd)>1||(dd&&a!=s.w[v]))continue;gen_moves(w,i+1,delta,s,mask|(dd==-1?(Mask(1)<<v):0),out);}}
void all_path_lengths(int u,int v,int dep,Mask used,Mask&out){if(u==v){out|=Mask(1)<<dep;return;}if(dep>=max(gg,ee)-2)return;for(int w:adj[u])if(!(used>>w&1))all_path_lengths(w,v,dep+1,used|(Mask(1)<<w),out);}
int main(int argc,char**argv){gg=argc>1?atoi(argv[1]):7;ee=argc>2?atoi(argv[2]):12;cin>>n;assert(n>0&&n<64);adj.resize(n);int a,b;while(cin>>a>>b){adj[a].push_back(b);adj[b].push_back(a);}dist.assign(n,vector<int>(n,999));D=0;
 for(int x=0;x<n;++x){vector<int>q={x},c(n);dist[x][x]=0;c[x]=1;for(int i=0;i<(int)q.size();++i){int u=q[i];for(int v:adj[u]){if(dist[x][v]==999){dist[x][v]=dist[x][u]+1;q.push_back(v);}if(dist[x][v]==dist[x][u]+1)c[v]+=c[u];}}assert(q.size()==n);for(int y=0;y<n;++y){assert(c[y]==1);D=max(D,dist[x][y]);}if(adj[x].size()==2)P.push_back(x);else assert(adj[x].size()==3);}
 m=P.size();cerr<<"core "<<n<<" ports "<<m<<" diameter "<<D<<" g "<<gg<<" ev "<<ee<<"\n";
 enumerate(0,false);int N=S.size();cerr<<"states "<<N<<" enumcalls "<<calls<<"\n";
 if(N>500000){cerr<<"TOO MANY STATES\n";return 3;}
 // Most discriminating coordinates first: number of (distance,winner) symbols.
 vector<pair<int,int>> ranks;for(int v=0;v<n;++v){set<int> keys;for(auto&s:S)keys.insert((int(s.f[v])<<6)|s.w[v]);ranks.push_back({-(int)keys.size(),v});}sort(ranks.begin(),ranks.end());for(auto [k,v]:ranks)ord.push_back(v);
 for(int i=0;i<N;++i)insert_state(i);cerr<<"trie "<<trie.size()<<"\n";
 vector<vector<Move>> M(N);long long nmoves=0;for(int i=0;i<N;++i){for(int delta=-1;delta<=1;++delta)gen_moves(0,0,delta,S[i],0,M[i]);nmoves+=M[i].size();if(i%10000==0)cerr<<"moves at "<<i<<" "<<nmoves<<" visits "<<visits<<"\n";}
 cerr<<"moves "<<nmoves<<" visits "<<visits<<"\n";
 vector<vector<Mask>> PL(m,vector<Mask>(m));for(int i=0;i<m;++i)for(int j=i+1;j<m;++j){all_path_lengths(P[i],P[j],0,Mask(1)<<P[i],PL[i][j]);PL[j][i]=PL[i][j];}
 vector<char> live(N,1),bd(N),gate(N);vector<Mask>B(N);int gates=0,nbd=0;
 for(int i=0;i<N;++i){auto&s=S[i];gate[i]=__builtin_popcountll(s.active)==1;gates+=gate[i];if(__builtin_popcountll(s.zeros)!=1)continue;int j=__builtin_ctzll(s.zeros);bool ok=true;for(int k=0;k<m;++k)if(k!=j&&(s.active>>k&1)){int L=s.f[P[k]]+2; // at an active port f=w
   if(L<=dist[P[j]][P[k]]){ok=false;break;}for(int t=1;t<max(gg,ee);++t)if(PL[j][k]>>t&1){if(L+t<gg||((L+t)%2==0&&L+t<ee)){ok=false;break;}}if(!ok)break;}
  if(ok){bd[i]=1;++nbd;for(int v=0;v<n;++v)if(s.w[v]==j)B[i]|=Mask(1)<<v;}}
 // First use the inexpensive height-independent relaxation.
 Mask full=(Mask(1)<<n)-1;int ns=N;cerr<<"trace "<<ns<<","<<nbd<<"\n";
 while(true){vector<char> newl(N),newb(N);int nl=0,nb=0;for(int i=0;i<N;++i){if(!live[i])continue;if(gate[i]){newl[i]=newb[i]=1;++nl;++nb;continue;}
   if(bd[i]){unordered_set<Mask> ms;Mask R=full^B[i];for(auto t:M[i])if(live[t.dst]&&(t.delta==1||(t.delta==0&&bd[t.dst]))&&(t.down&R)==t.down)ms.insert(t.down);for(Mask s:ms)if(ms.count(R^s)){newb[i]=1;break;}}
   if(newb[i])newl[i]=1;else{unordered_set<Mask> ms;for(auto t:M[i])if(live[t.dst]&&!(t.dst==i&&t.delta==-1))ms.insert(t.down);for(Mask s:ms){for(Mask t:ms)if(!(s&t)&&ms.count(full^(s|t))){newl[i]=1;break;}if(newl[i])break;}}
   nl+=newl[i];nb+=newb[i];}
  cerr<<"trace "<<nl<<","<<nb<<"\n";if(newl==live&&newb==bd)break;for(int i=0;i<N;++i){assert(!newl[i]||live[i]);assert(!newb[i]||bd[i]);}live.swap(newl);bd.swap(newb);ns=nl;nbd=nb;}
 Mask active=0;int left=0;for(int i=0;i<N;++i)if(live[i]&&!gate[i]){++left;active|=S[i].active;}
 cerr<<"nongates "<<left<<" isolated "<<(m-__builtin_popcountll(active))<<" ports "<<m<<"\n";
 if(active!=((Mask(1)<<m)-1)){cout<<"EXCLUDED\n";return 0;}
 // Layered reciprocal pruning. Height K is the merged tail, h >= K.
 int K=argc>3?atoi(argv[3]):(ee+1)/2;
 struct Arc{int u,v,delta,rev=-1;Mask down;bool live=true;};
 struct LV{int s,h;Mask R;vector<int> arcs;bool live=true;};
 vector<LV> V;vector<vector<int>> idx(N,vector<int>(K+1,-1));
 auto allowed_length=[&](int a,int b,int L){if(L<=dist[P[a]][P[b]])return false;for(int t=1;t<max(gg,ee);++t)if(PL[a][b]>>t&1){if(L+t<gg||((L+t)%2==0&&L+t<ee))return false;}return true;};
 vector<vector<Mask>> components;
 for(int i=0;i<N;++i)if(live[i])for(int h=1;h<=K;++h)if(h!=1||bd[i]){
  vector<int> par(m);iota(par.begin(),par.end(),0);auto find=[&](auto&&self,int a)->int{return par[a]==a?a:par[a]=self(self,par[a]);};
  bool ok=true;auto &s=S[i];
  if(h<K)for(int a=0;a<m;++a)if(s.active>>a&1)for(int b=a+1;b<m;++b)if(s.active>>b&1){int L=2*h+s.f[P[a]]+s.f[P[b]];if(!allowed_length(a,b,L))par[find(find,a)]=find(find,b);}
  vector<Mask> cm(m);for(int a=0;a<m;++a)if(s.active>>a&1)cm[find(find,a)]|=Mask(1)<<P[a];
  if(h==1)for(Mask c:cm)if((c&B[i])&&(c&~B[i]))ok=false;
  if(!ok)continue;idx[i][h]=V.size();V.push_back({i,h,h==1?full^B[i]:full,{}});components.push_back(cm);
 }
 vector<Arc>A;
 for(int u=0;u<(int)V.size();++u){auto &v=V[u];for(auto t:M[v.s]){if(!live[t.dst])continue;vector<int> hs;
   if(v.h<K){int k=v.h+t.delta;if(k>=1&&k<=K)hs.push_back(k);}else{hs.push_back(K);if(t.delta==-1)hs.push_back(K-1);}
   for(int h:hs){int j=idx[t.dst][h];if(j<0)continue; // h1 to h1: only distinct portals, and an external path of length 3.
    if(v.h==1&&h==1){int a=__builtin_ctzll(S[v.s].zeros),b=__builtin_ctzll(S[t.dst].zeros);if(a==b||!allowed_length(a,b,3))continue;}
    if((t.down&v.R)!=t.down)continue;
    bool ok=true;for(Mask c:components[u])if((t.down&c)&&(c&~t.down)){ok=false;break;}if(!ok)continue;
    int a=A.size();A.push_back({u,j,t.delta,-1,t.down,true});V[u].arcs.push_back(a);
   }
  }}
 // Reverse arcs may have been filtered at the opposite endpoint. Binary search sorted key lists.
 vector<tuple<int,int,int,int>> keys;keys.reserve(A.size());for(int i=0;i<(int)A.size();++i)keys.push_back({A[i].u,A[i].v,A[i].delta,i});sort(keys.begin(),keys.end());
 for(auto &a:A){auto it=lower_bound(keys.begin(),keys.end(),tuple<int,int,int,int>{a.v,a.u,-a.delta,-1});if(it==keys.end()||get<0>(*it)!=a.v||get<1>(*it)!=a.u||get<2>(*it)!=-a.delta)a.live=false;else a.rev=get<3>(*it);}
 cerr<<"layer K "<<K<<" states "<<V.size()<<" arcs "<<A.size()<<"\n";
 int round=0;
 while(true){int changed=0,vs=0,es=0;vector<char> support(A.size());vector<char> vst(V.size());
   for(int u=0;u<(int)V.size();++u){auto&v=V[u];if(!v.live)continue;unordered_set<Mask> ms,ok;
    for(int e:v.arcs)if(A[e].live&&A[e].rev>=0&&A[A[e].rev].live&&V[A[e].v].live)ms.insert(A[e].down);
    if(v.h==1){for(Mask a:ms)if(ms.count(v.R^a))ok.insert(a);}
    else{for(Mask a:ms)for(Mask b:ms)if(!(a&b)&&ms.count(v.R^(a|b))){ok.insert(a);ok.insert(b);ok.insert(v.R^(a|b));}}
    if(ok.empty())continue;vst[u]=1;
    for(int e:v.arcs)if(A[e].live&&A[e].rev>=0&&A[A[e].rev].live&&V[A[e].v].live&&ok.count(A[e].down))support[e]=1;
   }
   // Each actual exterior vertex is reached by an ascending shortest path from the boundary.
   vector<int>q;vector<char>reach(V.size());for(int u=0;u<(int)V.size();++u)if(vst[u]&&V[u].h==1){reach[u]=1;q.push_back(u);}
   for(size_t j=0;j<q.size();++j){int u=q[j];for(int e:V[u].arcs)if(support[e]&&support[A[e].rev]&&A[e].delta==1&&vst[A[e].v]&&!reach[A[e].v]){reach[A[e].v]=1;q.push_back(A[e].v);}}
   for(int u=0;u<(int)V.size();++u)if(V[u].live){if(!vst[u]||!reach[u]){V[u].live=false;++changed;}else ++vs;}
   for(int e=0;e<(int)A.size();++e)if(A[e].live){if(!support[e]||!support[A[e].rev]||!V[A[e].u].live||!V[A[e].v].live){A[e].live=false;++changed;}else ++es;}
   cerr<<"layer round "<<round++<<" "<<vs<<","<<es<<" changes "<<changed<<"\n";
   if(!changed)break;
 }
 active=0;left=0;vector<int> cnt(K+1),nong(K+1);for(auto&v:V)if(v.live){++cnt[v.h];if(!gate[v.s]){active|=S[v.s].active;++nong[v.h];++left;}}
 cerr<<"layer counts ";for(int h=1;h<=K;++h)cerr<<cnt[h]<<"/"<<nong[h]<<" ";cerr<<"\n";
 cerr<<"layer nongates "<<left<<" isolated "<<(m-__builtin_popcountll(active))<<" ports "<<m<<"\n";
 if(active!=((Mask(1)<<m)-1)){cout<<"EXCLUDED\n";return 0;}
 // The only residual core in the g=7/9, evmin=12 runs is the uniform
 // length-three subdivision of K4. Certify the sector types and arcs.
 vector<int> mate(m,-1),branch(m,-1);bool uniform=(n==16&&m==12&&D==5);
 if(uniform)for(int a=0;a<m;++a){int p=P[a];for(int v:adj[p]){if(adj[v].size()==3)branch[a]=v;else{auto it=find(P.begin(),P.end(),v);if(it!=P.end())mate[a]=it-P.begin();}}if(mate[a]<0||branch[a]<0)uniform=false;}
 set<pair<int,int>> links;vector<int> opposite(m,-1);
 if(uniform){for(int a=0;a<m;++a){int b=mate[a];if(mate[b]!=a||branch[a]==branch[b]){uniform=false;break;}links.insert(minmax(branch[a],branch[b]));for(int c=0;c<m;++c){int d=mate[c];if(branch[c]!=branch[a]&&branch[c]!=branch[b]&&branch[d]!=branch[a]&&branch[d]!=branch[b]){opposite[a]=c;break;}}if(opposite[a]<0){uniform=false;break;}}if(links.size()!=6)uniform=false;}
 if(!uniform){cout<<"UNRESOLVED_OTHER_CORE\n";return 0;}
 vector<int> kind(N),port(N,-1); // 1=gate, 2=B_p, 3=C_e, 0=other.
 for(int i=0;i<N;++i){auto&s=S[i];if(gate[i]){kind[i]=1;port[i]=__builtin_ctzll(s.active);assert(*max_element(s.f.begin(),s.f.begin()+n)==5);continue;}
  for(int a=0;a<m;++a){int b=mate[a],c=opposite[a],d=mate[c];Mask A=(Mask(1)<<a)|(Mask(1)<<c)|(Mask(1)<<d);if(s.active==A&&s.zeros==(Mask(1)<<a)&&s.f[P[c]]==4&&s.f[P[d]]==4){kind[i]=2;port[i]=a;assert(*max_element(s.f.begin(),s.f.begin()+n)==4);}
   A|=Mask(1)<<b;if(s.active==A&&s.zeros==((Mask(1)<<a)|(Mask(1)<<b))&&s.f[P[c]]==2&&s.f[P[d]]==2){kind[i]=3;port[i]=min(a,b);}}
 }
 int gateslive=0,blive=0;
 for(int u=0;u<(int)V.size();++u)if(V[u].live){auto&v=V[u];int a=port[v.s],k=kind[v.s];if(v.h==1)assert(k==1);if(k!=1&&k!=2)continue;if(k==1)++gateslive;else ++blive;
   bool hasparent=v.h==1,hasC=false;Mask Gmask=0;for(int e:v.arcs)if(A[e].live){auto&t=A[e];int j=V[t.v].s,b=port[j],l=kind[j];if(k==1){assert((l==1&&b==a)||(l==2&&b==a&&t.delta==1));if(t.delta==-1){assert(l==1&&t.down==full);hasparent=true;}else assert(t.down==0);}
    else{if(l==1){assert(b==a&&t.delta==-1);hasparent=true;Gmask=t.down;assert(t.down!=full&&(t.down>>(P[a])&1));}else if(l==2){assert(b==a);if(t.delta==-1){assert(t.down==full);hasparent=true;}else assert(t.down==0);}else{assert(l==3&&b==min(a,mate[a])&&t.delta==1&&t.down!=0&&!(t.down>>P[a]&1));hasC=true;}}
   }assert(hasparent);if(k==2&&Gmask!=0)assert(hasC);
 }
 cerr<<"uniform K4 sector arc certificate "<<gateslive<<" gate layer states "<<blive<<" B layer states\n";
 cout<<"UNIFORM_K4_SECTORS\n";
}
