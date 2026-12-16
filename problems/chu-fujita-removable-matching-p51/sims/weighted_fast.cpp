#define main nested_main
#include "nested_caps81.cpp"
#undef main
#include <numeric>
struct Type{int w;Sig s;Sig worst;vector<Sig> oriented;};
vector<Type>T;
void add(int w,Sig s){Sig a{};auto o=orient(s);for(auto&u:o)for(int i=0;i<14;i++)a[i]=max(a[i],u[i]);T.push_back({w,s,a,o});}
void init(){add(0,{0,0,0,1,0,0,1,0,1,0,0,0,0,2});add(1,O);add(8,{1,1,0,1,1,0,1,1,1,0,1,1,1,2});add(9,P);add(13,{1,1,1,2,2,1,2,1,2,0,1,1,1,3});}
int required(const Sig& t,const Sig& u){int q=0;for(int i=0;i<14;i++){if(t[i]>=INF)continue;if(u[i]>=INF)return INF;q=max(q,u[i]-t[i]);}return q;}
int budget(const Sig& u){int best=INF;for(auto&t:T)for(auto&s:t.oriented){int q=required(s,u);if(q<INF)best=min(best,t.w+13*q);}return best;}
vector<vector<Sig>> candidates;
void makeCandidates(int W){candidates.resize(W+1);for(int w=0;w<=W;w++){vector<Sig> v;for(auto&t:T)if(t.w<=w){int q=(w-t.w)/13;for(auto a:t.oriented){for(int&x:a)if(x<INF)x+=q;bool ok=true;for(auto&b:v)if(dom(b,a)){ok=false;break;}if(!ok)continue;v.erase(remove_if(v.begin(),v.end(),[&](auto&b){return dom(a,b);}),v.end());v.push_back(a);}}candidates[w]=move(v);}}
vector<Edge> cube(){vector<Edge>e;for(int i=0;i<8;i++)for(int j=0;j<3;j++)if(!(i>>j&1))e.emplace_back(i,i^(1<<j));return e;}
vector<Edge> wagner(){vector<Edge>e;for(int i=0;i<8;i++)e.emplace_back(i,(i+1)%8);for(int i=0;i<4;i++)e.emplace_back(i,i+4);return e;}
// All root-fixing automorphisms; enumerate permutations, no heuristic pruning.
template<size_t K>vector<array<int,K>> automorphisms(const vector<Edge>&edges){array<array<bool,K+1>,K+1> adj{};for(auto[u,v]:edges)adj[u][v]=adj[v][u]=true;array<int,K>p{};iota(p.begin(),p.end(),1);vector<array<int,K>>a;do{bool ok=true;for(size_t i=0;i<K&&ok;i++){if(adj[0][i+1]!=adj[0][p[i]]){ok=false;break;}for(size_t j=0;j<i;j++)if(adj[i+1][j+1]!=adj[p[i]][p[j]]){ok=false;break;}}if(ok){auto q=p;for(int&x:q)x--;a.push_back(q);}}while(next_permutation(p.begin(),p.end()));return a;}
// For symmetric pessimistic input costs, states with identical type-cost columns
// may be collapsed. The full exact orientation fallback retains all states.
template<size_t K>struct FastEval{
 using R=array<uint8_t,K>;
 vector<vector<R>> worst,exact;
 array<array<size_t,8>,14> lastWorst{},lastExact{};
 array<int,14> posWorst{},posExact{};
 uint64_t scans=0;
 FastEval(Configs<K> cfg){worst.resize(14);exact.resize(14);array<int,14> eq{},score{};for(int i=0;i<14;i++){eq[i]=i;for(int j=0;j<i;j++){bool same=true;for(auto&t:T)if(t.worst[i]!=t.worst[j])same=false;if(same){eq[i]=eq[j];break;}}for(auto&t:T)score[i]+=t.worst[i]>=INF?4:t.worst[i];}
  for(int a=0;a<14;a++){for(auto&row:cfg[a]){R p{},q{};for(size_t j=0;j<K;j++){p[j]=row[j];q[j]=eq[row[j]];}exact[a].push_back(p);worst[a].push_back(q);}auto cmp=[&](auto&u,auto&v){int x=0,y=0;for(size_t j=0;j<K;j++){x+=score[u[j]];y+=score[v[j]];}return x!=y?x<y:u<v;};sort(worst[a].begin(),worst[a].end());worst[a].erase(unique(worst[a].begin(),worst[a].end()),worst[a].end());sort(worst[a].begin(),worst[a].end(),cmp);sort(exact[a].begin(),exact[a].end(),cmp);}
 }
 int rowCost(const R&row,const array<const Sig*,K>&s)const{int c=0;for(size_t j=0;j<K;j++)c+=(*s[j])[row[j]];return c;}
 bool check(const array<const Sig*,K>&s,int w,bool pessimistic){const auto& cand=candidates[w];unsigned live=(1u<<cand.size())-1;auto&rows=pessimistic?worst:exact;auto&last=pessimistic?lastWorst:lastExact;auto&pos=pessimistic?posWorst:posExact;
  // Check all finite coordinate constraints. A witness below every remaining
  // threshold is sufficient; otherwise exhaust rows and delete failing candidates.
  const array<int,14> order={9,0,1,4,2,5,7,10,11,12,3,6,8,13};
  for(int i:order){int threshold=INF;for(unsigned b=live;b;b&=b-1){int k=__builtin_ctz(b);threshold=min(threshold,cand[k][i]);}if(threshold>=INF)continue;
   int best=INF;size_t where=0;for(size_t j:last[i]){int c=rowCost(rows[i][j],s);if(c<best){best=c;where=j;}if(best<=threshold)break;}
   if(best>threshold){for(size_t j=0;j<rows[i].size();j++){++scans;int c=rowCost(rows[i][j],s);if(c<best){best=c;where=j;}if(best<=threshold)break;}}
   if(best<=threshold){last[i][pos[i]++%8]=where;continue;}
   for(unsigned b=live;b;b&=b-1){int k=__builtin_ctz(b);if(cand[k][i]<best)live&=~(1u<<k);}if(!live)return false;
  }return true;
 }
 Sig eval(const array<const Sig*,K>&s){Sig u{};for(int i=0;i<14;i++){int b=INF;for(auto&row:exact[i])b=min(b,rowCost(row,s));u[i]=b;}return u;}
};
template<size_t K>void close(const vector<Edge>&edges,bool symmetry=true){auto cfg=configs<K>(edges);size_t cnt=0;for(auto&v:cfg)cnt+=v.size();cerr<<"K "<<K<<" configs "<<cnt<<endl;FastEval<K> e(move(cfg));size_t wc=0;for(auto&v:e.worst)wc+=v.size();auto aut=automorphisms<K>(edges);cerr<<"collapsed "<<wc<<" automorphisms "<<aut.size()<<endl;makeCandidates(13*K);array<const Sig*,K>s{};array<int,K> ids{};uint64_t tested=0,bad=0,expanded=0,actual=0,skipped=0;
 function<void(int,int)> go=[&](int k,int w){if(k==int(K)){if(symmetry){for(auto&p:aut){bool reject=false;for(size_t i=0;i<K;i++){if(ids[p[i]]<ids[i]){reject=true;break;}if(ids[p[i]]>ids[i])break;}if(reject){skipped++;return;}}}++tested;if(e.check(s,w,true))return;expanded++;function<void(int)>sub=[&](int q){if(q==int(K)){actual++;if(!e.check(s,w,false)){if(bad<10){auto v=e.eval(s);cout<<"BAD w "<<w<<" required "<<budget(v)<<" ids ";for(int i:ids)cout<<i<<",";cout<<" sig ";for(int i:v)cout<<i<<",";cout<<endl;}bad++;}return;}for(auto&a:T[ids[q]].oriented){s[q]=&a;sub(q+1);}s[q]=&T[ids[q]].worst;};sub(0);return;}for(size_t i=0;i<T.size();i++){ids[k]=i;s[k]=&T[i].worst;go(k+1,w+T[i].w);}};go(0,0);cout<<"CLOSURE K "<<K<<" configs "<<cnt<<" collapsed "<<wc<<" aut "<<aut.size()<<" tested "<<tested<<" skipped "<<skipped<<" expanded "<<expanded<<" actual "<<actual<<" bad "<<bad<<" scans "<<e.scans<<endl;}
#ifndef WEIGHTED_FAST_LIBRARY
int main(int argc,char**argv){init();int choice=argc>1?atoi(argv[1]):0;switch(choice){case 0:close<3>(k4());break;case 1:close<5>(k33());break;case 2:close<7>(cube());break;case 3:close<7>(wagner());break;case 4:close<9>(petersen());break;case 5:{int n;while(cin>>n){vector<Edge>e(3*n/2);for(auto&[u,v]:e)cin>>u>>v;if(n==4)close<3>(e);else if(n==6)close<5>(e);else if(n==8)close<7>(e);else if(n==10)close<9>(e);else assert(false);}break;}default:assert(false);}}
#endif
