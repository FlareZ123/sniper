#define WEIGHTED_FAST_LIBRARY
#include "weighted_fast.cpp"
struct Domain{int w=INF;Sig s{};};
array<Domain,32> D;
void deficitInit(int K){init();for(auto&t:T){auto f=[&](Sig s){for(int&x:s)if(x<INF)x=13*x-t.w;return s;};t.s=f(t.s);t.worst=f(t.worst);for(auto&s:t.oriented)s=f(s);}for(int b=1;b<32;b++){D[b].s.fill(-INF);for(int i=0;i<5;i++)if(b>>i&1){D[b].w=min(D[b].w,T[i].w);for(int j=0;j<14;j++)D[b].s[j]=max(D[b].s[j],T[i].worst[j]);}}
 candidates.resize(13*K+1);for(int w=0;w<=13*K;w++){vector<Sig>v;for(auto&t:T)if(t.w<=w)for(auto&a:t.oriented){if(any_of(v.begin(),v.end(),[&](auto&b){return dom(b,a);}))continue;v.erase(remove_if(v.begin(),v.end(),[&](auto&b){return dom(a,b);}),v.end());v.push_back(a);}candidates[w]=move(v);}}
int split(int b){if(b==31)return 3;if(b==28)return 12;int c=b&-b;assert(c!=b);return c;}

// A sufficient subset of exact quotient configurations: start from an ordinary
// skeleton forest, activate additional cotree edges as leaves of split children.
// This preserves the exterior partition and acyclicity by construction.
template<size_t K>struct Structured{
 using R=array<uint8_t,K>;
 struct V{int v;array<array<uint8_t,3>,3> st;};
 struct Comp{bool cycle;vector<V> vs;};
 struct Forest{R base;vector<Comp> comps;int score;};
 struct E{int u,p,v,q;};
 array<vector<Forest>,14> forests;
 array<vector<R>,14> lib;
 array<array<size_t,8>,14> last{};
 array<array<size_t,8>,14> lastForest{};
 array<int,14> pos{},posForest{};
 uint64_t rowTests=0,forestTests=0,added=0;
 vector<E> inner;
 array<pair<int,int>,3> ext;
 Structured(const vector<Edge>&edges){array<vector<int>,K+1> adj;for(auto[u,v]:edges){adj[u].push_back(v);adj[v].push_back(u);}for(auto&v:adj){assert(v.size()==3);sort(v.begin(),v.end());}auto port=[&](int u,int v){return int(find(adj[u].begin(),adj[u].end(),v)-adj[u].begin());};for(auto[u,v]:edges)if(u&&v)inner.push_back({u-1,port(u,v),v-1,port(v,u)});
  for(int i=0;i<3;i++)ext[i]={adj[0][i]-1,port(adj[0][i],0)};
  auto cfg=configs<K>(edges,true);size_t total=0;for(int a=0;a<14;a++){for(auto&st:cfg[a]){Forest f{};for(size_t j=0;j<K;j++)f.base[j]=st[j];f.score=0;for(int i:st)for(auto&t:T)f.score+=t.worst[i];build(f);forests[a].push_back(move(f));}sort(forests[a].begin(),forests[a].end(),[](auto&x,auto&y){return tie(x.score,x.base)<tie(y.score,y.base);});for(size_t i=0;i<min(size_t(64),forests[a].size());i++)lib[a].push_back(forests[a][i].base);assert(!lib[a].empty());total+=forests[a].size();}cerr<<"structured ordinary forests "<<total<<endl;
 }
 void build(Forest&f){array<vector<pair<int,int>>,K> adj;for(auto&e:inner){bool used=S[f.base[e.u]].mask>>e.p&1;assert(used==(bool)(S[f.base[e.v]].mask>>e.q&1));if(!used){adj[e.u].push_back({e.v,e.p});adj[e.v].push_back({e.u,e.q});}}
  array<bool,K> seen{};auto one=[&](int start,bool cycle){Comp c{cycle,{}};int prev=-1,v=start;while(true){seen[v]=true;int nxt=-1,rp=-1,lp=-1;for(auto[u,p]:adj[v])if(u==prev)lp=p;else if(!seen[u]||(cycle&&u==start&&c.vs.size()>1)){nxt=u;rp=p;break;}if(cycle&&v==start){assert(adj[v].size()==2);auto a=adj[v][0],b=adj[v][1];nxt=a.first;rp=a.second;lp=b.second;}else{for(auto[u,p]:adj[v])if(u==prev)lp=p;}
    V x{};x.v=v;int bm=S[f.base[v]].mask;for(int l=0;l<3;l++)for(int r=0;r<3;r++){if((lp<0&&l)||(rp<0&&r)){x.st[l][r]=255;continue;}int main=bm;vector<int> split;if(l==1)main|=1<<lp;else if(l==2)split.push_back(1<<lp);if(r==1)split.push_back(1<<rp);else if(r==2)main|=1<<rp;int mask=main;for(int b:split)mask|=b;split.push_back(main);x.st[l][r]=index(mask,split);}c.vs.push_back(x);if(nxt<0||nxt==start)break;prev=v;v=nxt;}f.comps.push_back(move(c));};
  for(size_t v=0;v<K;v++){if(!seen[v]&&adj[v].size()<=1)one(v,false);}
  for(size_t v=0;v<K;v++){if(!seen[v])one(v,true);}
  for(bool b:seen)assert(b);
 }
 bool valid(int a,const R&row)const{
  array<array<int,3>,K> loc{};array<int,3*K> ds{};int m=0;
  for(size_t i=0;i<K;i++){if(row[i]>=14)return false;for(int x:S[row[i]].blocks){ds[m]=m;for(int j=0;j<3;j++)if(x>>j&1)loc[i][j]=m;m++;}}
  auto root=[&](int x){while(ds[x]!=x)x=ds[x];return x;};
  for(auto&e:inner){bool u=S[row[e.u]].mask>>e.p&1,v=S[row[e.v]].mask>>e.q&1;if(u!=v)return false;if(u){int x=root(loc[e.u][e.p]),y=root(loc[e.v][e.q]);if(x==y)return false;ds[x]=y;}}
  array<int,3*K> part{};for(int i=0;i<3;i++){auto[u,p]=ext[i];bool active=S[row[u]].mask>>p&1;if(active!=bool(S[a].mask>>i&1))return false;if(active)part[root(loc[u][p])]|=1<<i;}
  vector<int> blocks;for(int i=0;i<m;i++)if(root(i)==i){if(!part[i])return false;blocks.push_back(part[i]);}sort(blocks.begin(),blocks.end());return blocks==S[a].blocks;
 }
 int rowCost(const R&row,const array<const Sig*,K>&s)const{int c=0;for(size_t j=0;j<K;j++){int x=(*s[j])[row[j]];if(x>=INF)return INF;c+=x;}return c;}
 int optimize(const Forest&f,const array<const Sig*,K>&s,R&row){int total=0;for(auto&c:f.comps){int m=c.vs.size(),best=INF;array<int,K> bestE{};for(int start=0;start<(c.cycle?3:1);start++){array<int,3> dp{INF,INF,INF};dp[start]=0;array<array<uint8_t,3>,K> back{};for(int j=0;j<m;j++){array<int,3> next{INF,INF,INF};auto&v=c.vs[j];for(int l=0;l<3;l++)if(dp[l]<INF)for(int r=0;r<3;r++){int st=v.st[l][r];if(st==255)continue;int x=(*s[v.v])[st];if(x>=INF)continue;int z=dp[l]+x;if(z<next[r]){next[r]=z;back[j][r]=l;}}dp=next;}if(dp[start]<best){best=dp[start];int r=start;for(int j=m-1;j>=0;j--){int l=back[j][r];bestE[j]=c.vs[j].st[l][r];r=l;}assert(r==start);}}
   if(best>=INF){return INF;}
   total+=best;for(int j=0;j<m;j++)row[c.vs[j].v]=bestE[j];}assert(total==rowCost(row,s));return total;}
 bool check(const array<const Sig*,K>&s,int w,bool full,int rowLimit=64,int forestLimit=8){const auto&cand=candidates[w];unsigned live=(1u<<cand.size())-1;const array<int,14> order={9,0,1,4,2,5,7,10,11,12,3,6,8,13};
  for(int a:order){int threshold=INF;for(unsigned b=live;b;b&=b-1){int k=__builtin_ctz(b);threshold=min(threshold,cand[k][a]);}if(threshold>=INF)continue;int best=INF;size_t where=0;auto trial=[&](size_t j){rowTests++;int c=rowCost(lib[a][j],s);if(c<best){best=c;where=j;}};for(auto j:last[a]){trial(j);if(best<=threshold)break;}if(best>threshold){for(size_t j=0;j<lib[a].size()&&(full||j<size_t(rowLimit));j++){trial(j);if(best<=threshold)break;}}
   if(best>threshold){R bestR{};bool newRow=false;size_t fi=0;auto tryForest=[&](size_t j){R row{};forestTests++;int z=optimize(forests[a][j],s,row);if(z<best){best=z;bestR=row;newRow=true;fi=j;}};for(size_t j:lastForest[a]){tryForest(j);if(best<=threshold)break;}if(best>threshold){for(size_t j=0;j<forests[a].size()&&(full||j<size_t(forestLimit));j++){tryForest(j);if(best<=threshold)break;}}
    if(newRow){assert(valid(a,bestR));where=lib[a].size();lib[a].push_back(bestR);added++;lastForest[a][posForest[a]++%8]=fi;}}
   if(best<=threshold){last[a][pos[a]++%8]=where;continue;}for(unsigned b=live;b;b&=b-1){int k=__builtin_ctz(b);if(cand[k][a]<best)live&=~(1u<<k);}if(!live)return false;
  }return true;
 }
};
template<size_t K>void structuredCover(const vector<Edge>&edges){T.clear();deficitInit(K);Structured<K> e(edges);array<const Sig*,K>s{};array<int,K>b{};b.fill(31);s.fill(&D[31].s);uint64_t nodes=0,covered=0,leaves=0,expanded=0,actual=0,bad=0,passes=0;function<void(int)>rec=[&](int w){nodes++;int k=-1,mx=1;uint64_t count=1;for(size_t i=0;i<K;i++){int q=__builtin_popcount(b[i]);count*=q;if(q>mx){k=i;mx=q;}}if(e.check(s,w,false)){covered+=count;passes++;return;}if(k<0){leaves++;if(e.check(s,w,true)){covered++;return;}expanded++;function<void(int)>sub=[&](int j){if(j==int(K)){actual++;if(!e.check(s,w,true)){if(bad<10){cout<<"STRUCTURED BAD w "<<w<<" ids ";for(int x:b)cout<<__builtin_ctz(x)<<",";cout<<endl;}bad++;}return;}int id=__builtin_ctz(b[j]);for(auto&a:T[id].oriented){s[j]=&a;sub(j+1);}s[j]=&D[b[j]].s;};sub(0);covered++;return;}int old=b[k],part=split(old);for(int u:{part,old^part}){b[k]=u;s[k]=&D[u].s;rec(w-D[old].w+D[u].w);}b[k]=old;s[k]=&D[old].s;};rec(0);uint64_t total=1;for(size_t i=0;i<K;i++)total*=5;assert(covered==total);cout<<"STRUCTURED K "<<K<<" nodes "<<nodes<<" certified "<<covered<<" passes "<<passes<<" full "<<leaves<<" expanded "<<expanded<<" actual "<<actual<<" bad "<<bad<<" rows "<<e.rowTests<<" forests "<<e.forestTests<<" added "<<e.added<<endl;}
int main(int argc,char**argv){int choice=argc>1?atoi(argv[1]):0;if(choice==0)structuredCover<3>(k4());else if(choice==1)structuredCover<5>(k33());else if(choice==2)structuredCover<7>(cube());else if(choice==3)structuredCover<7>(wagner());else if(choice==4)structuredCover<9>(petersen());else if(choice==5){int n;while(cin>>n){vector<Edge>e(3*n/2);for(auto&[u,v]:e)cin>>u>>v;if(n==4)structuredCover<3>(e);else if(n==6)structuredCover<5>(e);else if(n==8)structuredCover<7>(e);else if(n==10)structuredCover<9>(e);else if(n==12)structuredCover<11>(e);else if(n==14)structuredCover<13>(e);else assert(false);}}else assert(false);}
