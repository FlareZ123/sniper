#define main solver_main
#include "search.cpp"
#undef main
#include <map>
#include <string>
#include <unordered_set>
// SmallModel implementation without its standalone main.
// Exact clique search on connected branch sets of size at most cap.
struct SmallModel {
 const G&g;int k,cap,n;vector<U> masks,boundary;vector<vector<U>> adj;vector<int> stack,answer;int words;uint64_t nodes=0;bool timed=false;chrono::steady_clock::time_point end;
 SmallModel(const G&g,int k,int cap,int ms):g(g),k(k),cap(cap),n(g.n),end(chrono::steady_clock::now()+chrono::milliseconds(ms)){}
 U nb(U s)const{U r=0;for(;s;s&=s-1)r|=g.a[first(s)];return r;}
 bool conn(U s)const{U r=s&-s,t=r;while(t){U q=nb(t)&s&~r;if(!q)break;r|=q;t=q;}return r==s;}
 void generate(){for(U s=1;s<bit(n);s++){if(pc(s)>cap)continue;U b=nb(s)&~s;if(pc(b)<k-1||!conn(s))continue;masks.push_back(s);boundary.push_back(b);}
  vector<int> p(masks.size());iota(p.begin(),p.end(),0);sort(p.begin(),p.end(),[&](int i,int j){int a=pc(masks[i]),b=pc(masks[j]);return a!=b?a<b:pc(boundary[i])>pc(boundary[j]);});
  vector<U> m,b;for(int i:p){m.push_back(masks[i]);b.push_back(boundary[i]);}masks.swap(m);boundary.swap(b);
  words=(masks.size()+63)/64;adj.assign(masks.size(),vector<U>(words));
  for(int i=0;i<(int)masks.size();i++)for(int j=0;j<i;j++)if(!(masks[i]&masks[j])&&(boundary[i]&masks[j])){adj[i][j/64]|=bit(j%64);adj[j][i/64]|=bit(i%64);}
 }
 bool any(const vector<U>&p){for(U x:p)if(x)return true;return false;}
 int firstbit(const vector<U>&p){for(int i=0;i<words;i++)if(p[i])return 64*i+first(p[i]);return -1;}
 void clear(vector<U>&p,int i){p[i/64]&=~bit(i%64);}
 // Greedy proper coloring yields a valid clique bound. Store vertices in
 // nondecreasing color order, then branch in reverse order.
 void color(const vector<U>&p,vector<int>&order,vector<int>&color){auto rem=p;int c=0;while(any(rem)){c++;auto avail=rem;while(any(avail)){int v=firstbit(avail);order.push_back(v);color.push_back(c);clear(rem,v);clear(avail,v);for(int i=0;i<words;i++)avail[i]&=~adj[v][i];}}}
 bool rec(vector<U>p,int left){if(left==0){answer=stack;return true;}if((++nodes&8191)==0&&chrono::steady_clock::now()>end){timed=true;return false;}
  vector<int> order,col;color(p,order,col);for(int i=(int)order.size()-1;i>=0;i--){if(col[i]<left)return false;int v=order[i];vector<U> q(words);for(int j=0;j<words;j++)q[j]=p[j]&adj[v][j];stack.push_back(v);if(rec(move(q),left-1))return true;stack.pop_back();if(timed)return false;clear(p,v);}return false;
 }
 int run(){generate();if((int)masks.size()<k)return 0;vector<U>p(words,~U(0));if(masks.size()%64)p.back()=bit(masks.size()%64)-1;bool ok=rec(move(p),k);if(!ok)return timed?-1:0;U used=0;assert((int)answer.size()==k);for(int i:answer){assert(!(used&masks[i])&&conn(masks[i]));used|=masks[i];}for(int i:answer)for(int j:answer)if(i<j)assert(nb(masks[i])&masks[j]);return 1;}
};
// Exact canonical key for a binary incidence matrix under independent row
// and column permutations. Refine both shores by neighbor-color counts,
// then permute one shore within invariant color classes; sort the other.
static vector<int> refine(const vector<U>& nbr,const vector<int>&c,const vector<int>&d){
 int q=d.empty()?0:*max_element(d.begin(),d.end())+1;
 vector<vector<int>> sig(nbr.size(),vector<int>(q+1));
 for(size_t i=0;i<nbr.size();i++){sig[i][0]=c[i];for(U s=nbr[i];s;s&=s-1)sig[i][1+d[first(s)]]++;}
 vector<vector<int>> sorted=sig;sort(sorted.begin(),sorted.end());sorted.erase(unique(sorted.begin(),sorted.end()),sorted.end());
 vector<int> ans;for(auto&v:sig)ans.push_back(lower_bound(sorted.begin(),sorted.end(),v)-sorted.begin());return ans;
}
static vector<vector<int>> classes(const vector<int>&c){vector<vector<int>>v;for(int i=0;i<(int)c.size();i++){if((int)v.size()<=c[i])v.resize(c[i]+1);v[c[i]].push_back(i);}return v;}
static uint64_t perms(const vector<vector<int>>&c){uint64_t t=1;for(auto&v:c)for(uint64_t j=2;j<=v.size();j++)t*=j;return t;}
static string canonical(const vector<U>&row,const vector<U>&col){
 vector<int> r(row.size()),c(col.size());
 while(true){auto rr=refine(row,r,c),cc=refine(col,c,r);if(rr==r&&cc==c)break;r=move(rr);c=move(cc);}
 auto rg=classes(r),cg=classes(c);bool transpose=perms(cg)<perms(rg);
 auto groups=transpose?cg:rg;auto &nbr=transpose?col:row;int n=transpose?row.size():col.size();
 vector<int> order;vector<U> v(n);string best;
 auto rec=[&](auto&&self,int g)->void{
  if(g==(int)groups.size()){
   fill(v.begin(),v.end(),0);
   for(int i=0;i<(int)order.size();i++)for(U s=nbr[order[i]];s;s&=s-1)v[first(s)]|=bit(i);
   sort(v.begin(),v.end());string key;key.push_back(transpose?'C':'R');
   for(U x:v){key.push_back(char(x&255));key.push_back(char((x>>8)&255));}
   if(best.empty()||key<best)best=move(key);return;
  }
  auto p=groups[g];do{order.insert(order.end(),p.begin(),p.end());self(self,g+1);order.resize(order.size()-p.size());}while(next_permutation(p.begin(),p.end()));
 };
 rec(rec,0);return best;
}
// A witness of h=k must have no K_(k+1) minor, and every nonedge fold
// must have one. Positive original or negative fold is an exclusion.
struct Census {
 int a,b,d,kmax,ms,missingmin; vector<U>rows,cols,options;vector<unordered_set<string>>seen;
 uint64_t visited=0,full=0,fast[20]{},small[20]{},exact[20]{},foldfail[20]{},pending[20]{};
 Census(int a,int b,int d,int kmax,int ms,int missingmin):a(a),b(b),d(d),kmax(kmax),ms(ms),missingmin(missingmin),cols(b),seen(a+1){for(U x=1;x<bit(b);x++)if(pc(x)>=missingmin&&pc(x)<=b-d)options.push_back(x);}
 bool comparable(U x,U y){return (x&y)==x||(x&y)==y;}
 bool can_row(U x){for(int j=0;j<b;j++)if(x&bit(j))for(int i=0;i<j;i++)if(cols[i]==cols[j]&&!(x&bit(i)))return false;return true;}
 bool quick(const G&g,int target){
  vector<pair<int,int>>edges;for(int i=0;i<g.n;i++)for(U s=g.a[i]&~(bit(i+1)-1);s;s&=s-1)edges.emplace_back(i,first(s));if(edges.size()>63)return false;
  vector<U>adj(edges.size());for(int i=0;i<(int)edges.size();i++)for(int j=0;j<i;j++){
   auto[u,v]=edges[i];auto[x,y]=edges[j];if(u!=x&&u!=y&&v!=x&&v!=y&&((g.a[u]&(bit(x)|bit(y)))||(g.a[v]&(bit(x)|bit(y))))){adj[i]|=bit(j);adj[j]|=bit(i);}
  }
  vector<int> chosen;auto go=[&](auto&&self,U cand,int left)->bool{if(left==0)return true;while(pc(cand)>=left){int i=first(cand);cand&=cand-1;chosen.push_back(i);if(self(self,cand&adj[i],left-1))return true;chosen.pop_back();}return false;};
  if(!go(go,bit(edges.size())-1,target))return false;
  U used=0;assert((int)chosen.size()==target);for(int i:chosen){auto[u,v]=edges[i];assert(g.a[u]&bit(v));U m=bit(u)|bit(v);assert(!(used&m));used|=m;}
  for(int i:chosen)for(int j:chosen)if(i<j){auto[u,v]=edges[i];auto[x,y]=edges[j];assert((g.a[u]&(bit(x)|bit(y)))||(g.a[v]&(bit(x)|bit(y))));}return true;
 }
 // All queries here are bipartite (original or a same-shore fold).
 // Singleton bags require degree >=t-1, and all singleton vertices
 // form a clique. Thus their maximum possible count is <=2, and can
 // be tightened by checking adjacency of eligible vertices.
 int cap(const G&g,int t){U eligible=0;for(int i=0;i<g.n;i++)if(pc(g.a[i])>=t-1)eligible|=bit(i);int s=eligible?1:0;for(U e=eligible;e;e&=e-1)if(g.a[first(e)]&eligible){s=2;break;}return g.n-2*(t-1)+s;}
 int exact_query(const G&g,int t){int c=cap(g,t);if(c<1)return 0;SmallModel m(g,t,c,ms);return m.run();}
 int small_query(const G&g,int t,int c){int bound=cap(g,t);if(bound<1)return 0;SmallModel m(g,t,min(c,bound),ms);return m.run();}
 void report(int k,string msg){cout<<"k="<<k<<" "<<msg<<" rows";for(U x:rows)cout<<" "<<x;cout<<endl;}
 bool exclude(const G&g,int k){int t=k+1;
  if(quick(g,t)){fast[k]++;return true;}
  if(small_query(g,t,3)==1){small[k]++;return true;}
  // Try the same-shore pair having the largest common neighborhood first.
  vector<pair<int,int>>pairs;for(int i=0;i<a+b;i++)for(int j=i+1;j<a+b;j++)if((i<a)==(j<a))pairs.emplace_back(i,j);
  sort(pairs.begin(),pairs.end(),[&](auto p,auto q){auto score=[&](auto z){auto[i,j]=z;return 100*pc(g.a[i]&g.a[j])+pc(g.a[i])+pc(g.a[j]);};return score(p)>score(q);});
  // One exact negative fold is enough. Try first pair before expensive
  // original negative search, then fall back to all remaining folds.
  if(!pairs.empty()){auto[i,j]=pairs[0];G f=g.fold(i,j);if(exact_query(f,t)==0){foldfail[k]++;return true;}}
  if(exact_query(g,t)==1){exact[k]++;return true;}
  for(size_t p=1;p<pairs.size();p++){auto[i,j]=pairs[p];G f=g.fold(i,j);if(exact_query(f,t)==0){foldfail[k]++;return true;}}
  pending[k]++;report(k,"UNRESOLVED (not a positive witness)");return false;
 }
 void check(){for(int i=0;i<b;i++){if(pc(cols[i])<missingmin||pc(cols[i])>a-d)return;for(int j=0;j<i;j++)if(comparable(cols[i],cols[j]))return;}
  full++;if(!ms)return;
  G g(a+b);for(int i=0;i<a;i++)for(int j=0;j<b;j++)if(!(rows[i]&bit(j)))g.edge(i,a+j);
  for(int k=5;k<=kmax;k++)exclude(g,k);
 }
 void rec(){visited++;int r=rows.size();if(!seen[r].insert(canonical(rows,cols)).second)return;if(r==a){check();return;}
  if(visited%1000000==0)cerr<<"progress "<<visited<<" full="<<full<<" pending5="<<pending[5]<<" pending6="<<pending[6]<<endl;
  for(U x:options){bool ok=true;for(U y:rows)if(comparable(x,y)){ok=false;break;}if(!ok||!can_row(x))continue;
   for(int j=0;j<b;j++)if((x&bit(j))&&pc(cols[j])>=a-d){ok=false;break;}if(!ok)continue;
   rows.push_back(x);for(int j=0;j<b;j++)if(x&bit(j))cols[j]|=bit(r);
   for(int i=0;i<b&&ok;i++)if(pc(cols[i])==a-d)for(int j=0;j<b;j++)if(i!=j&&(cols[i]&cols[j])==cols[i]){ok=false;break;}
   for(int i=0;i<b&&ok;i++)if(pc(cols[i])+a-r-1<missingmin)ok=false;
   if(ok)rec();for(int j=0;j<b;j++)cols[j]&=~bit(r);rows.pop_back();
  }
 }
};
int main(int argc,char**argv){int a=atoi(argv[1]),b=atoi(argv[2]),d=atoi(argv[3]),k=atoi(argv[4]),ms=argc>5?atoi(argv[5]):5000,mm=argc>6?atoi(argv[6]):2;Census e(a,b,d,k,ms,mm);e.rec();cerr<<"a="<<a<<" b="<<b<<" d="<<d<<" missingmin="<<mm<<" visited="<<e.visited<<" full="<<e.full<<endl;for(int i=5;i<=k;i++)cerr<<"k="<<i<<" quick="<<e.fast[i]<<" small="<<e.small[i]<<" exact="<<e.exact[i]<<" negativefold="<<e.foldfail[i]<<" pending="<<e.pending[i]<<endl;cerr<<"states";for(auto&s:e.seen)cerr<<" "<<s.size();cerr<<endl;return 0;}
