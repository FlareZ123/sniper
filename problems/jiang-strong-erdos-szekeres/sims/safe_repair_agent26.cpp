#include <bits/stdc++.h>
using namespace std;
using Mask=uint16_t;
using Key=vector<Mask>;
struct Hash { size_t operator()(const Key& v)const {size_t h=0x9e3779b9;for(auto x:v)h=(h^(x+0x9e3779b9+(h<<6)+(h>>2)));return h;} };
// Exact canonical incidence key: first invariantly color edge labels, then
// minimize over all permutations within equally colored cells.
Key canon(int r, const Key& a){
 vector<vector<int>> inc(r);for(int j=0;j<(int)a.size();j++)for(int i=0;i<r;i++)if(a[j]>>i&1)inc[i].push_back(j);
 vector<int> col(r,0);
 for(;;){
  vector<vector<int>> vs(a.size());for(int j=0;j<(int)a.size();j++){for(int i=0;i<r;i++)if(a[j]>>i&1)vs[j].push_back(col[i]+1);sort(vs[j].begin(),vs[j].end());}
  vector<vector<int>> sig(r);
  for(int i=0;i<r;i++){vector<vector<int>> t;for(int j:inc[i])t.push_back(vs[j]);sort(t.begin(),t.end());sig[i].push_back(col[i]+1);for(auto& u:t){sig[i].push_back(0);sig[i].insert(sig[i].end(),u.begin(),u.end());}}
  auto ss=sig;sort(ss.begin(),ss.end());ss.erase(unique(ss.begin(),ss.end()),ss.end());vector<int> nc(r);for(int i=0;i<r;i++)nc[i]=lower_bound(ss.begin(),ss.end(),sig[i])-ss.begin();
  if(nc==col)break;
  col=nc;
 }
 int c=*max_element(col.begin(),col.end())+1;vector<vector<int>> groups(c);for(int i=0;i<r;i++)groups[col[i]].push_back(i);
 // Swapping genuine twin labels leaves the incidence multiset unchanged.
 // Such labels need not be permuted in opposite order.
 vector<vector<bool>> twins(r,vector<bool>(r,false));for(int i=0;i<r;i++)for(int j=i+1;j<r;j++)if(col[i]==col[j]){Key b=a;for(auto& m:b)if(((m>>i)^(m>>j))&1)m^=(1u<<i)|(1u<<j);sort(b.begin(),b.end());twins[i][j]=(b==a);}
 vector<int> p(r);Key best;vector<bool> used(r,false);
 function<void(int,int,int)> go=[&](int ci,int off,int k){
   if(ci==c){Key b;for(Mask m:a){Mask z=0;for(int i=0;i<r;i++)if(m>>i&1)z|=1u<<p[i];b.push_back(z);}sort(b.begin(),b.end());if(best.empty()||b<best)best=move(b);return;}
   if(k==(int)groups[ci].size()){go(ci+1,off+k,0);return;}
   for(int i:groups[ci])if(!used[i]){bool skip=false;for(int j:groups[ci])if(j<i&&!used[j]&&twins[j][i]){skip=true;break;}if(skip)continue;used[i]=true;p[i]=off+k;go(ci,off,k+1);used[i]=false;}
 };
 go(0,0,0);return best;
}
vector<Key> extend(const vector<Key>& cur,int r){
 unordered_set<Key,Hash> next;
 for(const auto& a:cur){int n=a.size();vector<int> chosen;
  function<void(int,Mask)> go=[&](int start,Mask occupied){
    Key b=a;for(int i:chosen)b[i]|=1u<<r;for(int t=chosen.size();t<3;t++)b.push_back(1u<<r);sort(b.begin(),b.end());next.insert(canon(r+1,b));
    if(chosen.size()==3)return;
    for(int i=start;i<n;i++)if(!(a[i]&occupied)&&(i==start||a[i]!=a[i-1])){chosen.push_back(i);go(i+1,occupied|a[i]);chosen.pop_back();}
  };go(0,0);
 }
 vector<Key> out(next.begin(),next.end());sort(out.begin(),out.end());return out;
}
using U=uint32_t;
using E=array<int,3>;
int r; vector<int> cs;
uint64_t total=0,st=0,ord=0,bad=0,nearid=0;map<int,uint64_t> hist;
vector<E> es;int n;array<U,36> adj{};array<vector<int>,36> edgesAt;
vector<int> edorder;

vector<pair<int,int>> selected;
bool star(int i,U c,U l){
 if(i==r)return true;
 const auto &e=es[edorder[i]];
 for(int x:e)if(!(l>>x&1))for(int y:e)if(x!=y&&!((c|l)>>y&1)){selected.push_back({x,y});if(star(i+1,c|(1u<<x),l|(1u<<y)))return true;selected.pop_back();}
 return false;
}
array<int,36> rank1{},rank2{};array<U,36> preds{};vector<int> order2;
bool sec(U rem){
 if(!rem)return true;
 U options=rem;
 while(options){
  int v=__builtin_ctz(options);options&=options-1;
  if(preds[v]&rem)continue;
  U rest=rem^(1u<<v);rank2[v]=order2.size();bool ok=true;
  for(int ei:edgesAt[v]){
   auto e=es[ei];U mask=(1u<<e[0])|(1u<<e[1])|(1u<<e[2]);
   if(mask&rest)continue;
   int rev=0;for(int a=0;a<3;a++)for(int b=a+1;b<3;b++)rev+=((rank1[e[a]]<rank1[e[b]])!=(rank2[e[a]]<rank2[e[b]]));
   if(rev==0||rev==3){ok=false;break;}
  }
  if(!ok)continue;
  order2.push_back(v);
  if(sec(rest))return true;
  order2.pop_back();
 }
 return false;
}
void verifyOrders(const vector<int>& o,const vector<int>& p){
 assert((int)o.size()==n && (int)p.size()==n);
 U a=0,b=0;for(int i=0;i<n;i++){assert(o[i]>=0&&o[i]<n&&p[i]>=0&&p[i]<n);a|=1u<<o[i];b|=1u<<p[i];rank1[o[i]]=i;rank2[p[i]]=i;}
 assert(a==(1u<<n)-1&&b==a);
 for(int x=0;x<n;x++)for(int y=x+1;y<n;y++)if((rank1[x]<rank1[y])!=(rank2[x]<rank2[y]))assert(adj[x]>>y&1);
 for(auto e:es){int inv=0;for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)inv+=((rank1[e[i]]<rank1[e[j]])!=(rank2[e[i]]<rank2[e[j]]));assert(inv==1||inv==2);}
}
void verifyStar(){
 vector<vector<int>> leaves(n);U used=0;
 for(auto [x,y]:selected){leaves[x].push_back(y);used|=1u<<y;}
 vector<int> o,p;
 for(int x=0;x<n;x++)if(!(used>>x&1)){
  o.push_back(x);for(int y:leaves[x]){o.push_back(y);p.push_back(y);}p.push_back(x);
 }
 verifyOrders(o,p);
}
bool first(const vector<int>& o){
 for(int i=0;i<n;i++)rank1[o[i]]=i;
 U pre=0;
 for(int i=0;i<n;i++){int v=o[i];preds[v]=pre&~adj[v];pre|=1u<<v;}
 order2.clear();
 if(!sec((1u<<n)-1))return false;
 verifyOrders(o,order2);
 return true;
}
void build(){
 es.assign(r,{});array<int,12> counts{};
 n=cs.size();
 for(int v=0;v<(int)cs.size();v++)for(int i=0;i<r;i++)if(cs[v]>>i&1)es[i][counts[i]++]=v;
 for(int i=0;i<r;i++)while(counts[i]<3)es[i][counts[i]++]=n++;
}
void visit(){
 total++;build();
 array<int,36> deg{};for(auto e:es)for(int v:e)deg[v]++;
 edorder.resize(r);iota(edorder.begin(),edorder.end(),0);
 sort(edorder.begin(),edorder.end(),[&](int a,int b){int x=0,y=0;for(int v:es[a])x+=deg[v];for(int v:es[b])y+=deg[v];return x>y;});
 adj.fill(0);for(int i=0;i<n;i++)edgesAt[i].clear();
 for(int i=0;i<r;i++)for(int x:es[i]){edgesAt[x].push_back(i);for(int y:es[i])if(x!=y)adj[x]|=1u<<y;}
 selected.clear();if(star(0,0,0)){verifyStar();st++;return;}
 vector<int> o(n);iota(o.begin(),o.end(),0);
 if(first(o)){ord++;return;}
 for(int i=0;i<n-1;i++){swap(o[i],o[i+1]);if(first(o)){ord++;nearid++;return;}swap(o[i],o[i+1]);}
 // Broader first-order search: two adjacent swaps, then all transpositions.
 for(int i=0;i<n-1;i++){swap(o[i],o[i+1]);for(int j=0;j<n-1;j++){swap(o[j],o[j+1]);if(first(o)){ord++;hist[2]++;return;}swap(o[j],o[j+1]);}swap(o[i],o[i+1]);}
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){swap(o[i],o[j]);if(first(o)){ord++;hist[3]++;return;}swap(o[i],o[j]);}
 mt19937 rng(2607);for(int trial=0;trial<10000;trial++){shuffle(o.begin(),o.end(),rng);if(first(o)){ord++;hist[4]++;return;}}
 bad++;if(bad<=20){cerr<<"BAD "<<r<<" n="<<n<<" ";for(auto e:es)cerr<<"{"<<e[0]<<","<<e[1]<<","<<e[2]<<"}";cerr<<"\n";}
}

int main(int argc,char**argv){
 // Mode 1: generate all layers from scratch up to r. Mode 2: read a complete
 // or disjoint shard of a previous layer (r-1) and extend it once.
 assert(argc>=2);int maxr=atoi(argv[1]);assert(maxr>=1&&maxr<=10);
 vector<Key> cur={{1,1,1}};int start=1;
 if(argc>3){start=maxr-1;cur.clear();ifstream f(argv[3]);assert(f);string line;while(getline(f,line)){istringstream ss(line);Key a;int m;while(ss>>m)a.push_back(m);if(!a.empty())cur.push_back(a);}}
 cout<<start<<" "<<cur.size()<<endl;
 for(int k=start;k<maxr;k++){cur=extend(cur,k);cout<<k+1<<" "<<cur.size()<<endl;}
 if(argc>2){ofstream f(argv[2]);for(auto& a:cur){for(auto x:a)f<<x<<' ';f<<'\n';}}
 r=maxr;for(const auto& a:cur){cs.clear();for(int m:a)if(__builtin_popcount(m)>=2)cs.push_back(m);visit();}
 cout<<"r="<<r<<" patterns="<<total<<" star="<<st<<" orders="<<ord<<" adjSwap="<<nearid<<" twoSwaps="<<hist[2]<<" transposition="<<hist[3]<<" shuffle="<<hist[4]<<" bad="<<bad<<"\n";
 return bad!=0;
}
