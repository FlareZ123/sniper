#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cmath>
#include <set>
#include <vector>
using namespace std;
struct Word{int b,l,r;vector<int> g;};
Word parse(int w){vector<int>g(1);int n=31-__builtin_clz((unsigned)w);for(int j=n-1;j>=0;--j)if((w>>j)&1)g.push_back(0);else ++g.back();assert(g.size()>=2);return {(int)g.size()-1,g.front(),g.back(),vector<int>(g.begin()+1,g.end()-1)};}
vector<int> primitive(vector<int> g){int n=g.size();for(int k=1;k<n;++k)if(n%k==0){bool good=true;for(int j=k;j<n;++j)if(g[j]!=g[j%k]){good=false;break;}if(good){g.resize(k);break;}}vector<int> best=g;for(int j=1;j<(int)g.size();++j){rotate(g.begin(),g.begin()+1,g.end());best=min(best,g);}return best;}
struct Edge{int s,i;};
struct Row{vector<int64_t> a;int64_t b=1;double v;};
struct Search{
 int n,f,ns,limit,visits;const double*x;vector<vector<Edge>> e;vector<int>used,support,path;vector<Row>rows;uint64_t visited=0;
 Search(const vector<Word>&W,int f_,const double*x_,const vector<int>&p,int limit_):n(W.size()),f(f_),ns(p.size()*6),limit(limit_),x(x_),e(ns),used(n),rows(ns){assert(ns<=48);for(auto&r:rows)r.a.resize(n-f);int L=p.size();for(int i=0;i<n;++i){if(i>=f&&x[i-f]<1e-8)continue;const auto&w=W[i];for(int h=0;h<L;++h){int r=p[h]-w.l;if(r<0||r>5)continue;bool ok=true;for(int j=1;j<w.b;++j)if(p[(h+j)%L]!=w.g[j-1]){ok=false;break;}if(ok)e[6*h+r].push_back({6*((h+w.b)%L)+w.r,i});}}
  // Restrict edges to directed cycles using exact bitset transitive closure.
  vector<uint64_t> reach(ns);for(int s=0;s<ns;++s){reach[s]=1ull<<s;for(auto a:e[s])reach[s]|=1ull<<a.s;}
  for(int j=0;j<ns;++j)for(int s=0;s<ns;++s)if(reach[s]>>j&1)reach[s]|=reach[j];
  for(int s=0;s<ns;++s){auto&v=e[s];v.erase(remove_if(v.begin(),v.end(),[&](Edge a){return !(reach[a.s]>>s&1);}),v.end());sort(v.begin(),v.end(),[&](Edge a,Edge b){return (a.i<f?1:x[a.i-f])>(b.i<f?1:x[b.i-f]);});}
 }
 void dfs(int root,int s,double cost){if(visits++>=limit)return;
  for(auto a:e[s]){if(visits>=limit)return;if(a.s<root|| (a.s!=root&&(visited>>a.s&1)))continue;bool fresh=a.i>=f&&!used[a.i];double c=cost+(fresh?1-x[a.i-f]:0);if(c>=1-1e-8)continue;if(fresh)support.push_back(a.i-f);++used[a.i];
   if(a.s==root){for(int v:path){rows[v].b+=int(support.size())-1;for(int i:support)++rows[v].a[i];}}
   else{visited|=1ull<<a.s;path.push_back(a.s);dfs(root,a.s,c);path.pop_back();visited^=1ull<<a.s;}
   --used[a.i];if(fresh)support.pop_back();
  }
 }
 void run(){visits=0;for(int r=0;r<ns&&visits<limit;++r)if(!e[r].empty()){visited=1ull<<r;path={r};dfs(r,r,0);}
  for(auto&r:rows){double v=-r.b;int64_t scale=max<int64_t>(1,abs(r.b));for(int i=0;i<n-f;++i){v+=r.a[i]*x[i];scale=max(scale,r.a[i]);}r.v=v/scale;}
 }
};
extern "C" int periodic_return(int n,int f,const int*words,const double*x,int limit,int maxpatterns,int maxrows,int64_t*out,int64_t*rhs,int*stat){vector<Word> W;for(int i=0;i<n;++i)W.push_back(parse(words[i]));vector<int>ids(n);for(int i=0;i<n;++i)ids[i]=i;auto val=[&](int i){return i<f?1.:x[i-f];};sort(ids.begin(),ids.end(),[&](int a,int b){return val(a)>val(b);});set<vector<int>> seen;vector<vector<int>> patterns;
 auto add=[&](vector<int>g){g=primitive(g);if(seen.insert(g).second)patterns.push_back(g);};
 for(int i:ids)if(val(i)>1e-8){vector<int>g{W[i].l+W[i].r};g.insert(g.end(),W[i].g.begin(),W[i].g.end());add(g);}
 // Singleton and pair repetition gap patterns, prioritized by fractional mass.
 for(int i:ids){if(val(i)<=1e-8||(int)patterns.size()>=maxpatterns)break;for(int j:ids){if(val(i)+val(j)<=1+1e-8||(int)patterns.size()>=maxpatterns)break;vector<int>g{W[j].r+W[i].l};g.insert(g.end(),W[i].g.begin(),W[i].g.end());g.push_back(W[i].r+W[j].l);g.insert(g.end(),W[j].g.begin(),W[j].g.end());add(g);}}
 vector<Row> hits;int visits=0;for(const auto&p:patterns){Search S(W,f,x,p,limit);S.run();visits+=S.visits;for(auto&r:S.rows)if(r.v>1e-7)hits.push_back(move(r));}
 sort(hits.begin(),hits.end(),[](auto&a,auto&b){return a.v>b.v;});int k=0;for(auto&r:hits){bool dup=false;for(int j=0;j<k;++j)if(rhs[j]==r.b&&equal(r.a.begin(),r.a.end(),out+j*(n-f))){dup=true;break;}if(dup)continue;rhs[k]=r.b;copy(r.a.begin(),r.a.end(),out+k*(n-f));if(++k>=maxrows)break;}
 stat[0]=patterns.size();stat[1]=visits;return k;
}
