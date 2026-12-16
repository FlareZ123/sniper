// Exact independent graph generation and endpoint optimizer. C++17.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <tuple>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint64_t;
using Adj=vector<unsigned>;
const int K=9, A_CAP=K+1, SCALE=1<<(2*K+1);
int pc(unsigned x){return __builtin_popcount(x);}
int bit(unsigned x){return __builtin_ctz(x);}
Adj decode(int n,Mask m){Adj a(n);int b=0;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j,++b)if(m>>b&1){a[i]|=1u<<j;a[j]|=1u<<i;}return a;}
Mask encode(const Adj&a,const vector<int>&p){int n=a.size(),b=0;Mask m=0;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j,++b)if(a[p[i]]>>p[j]&1)m|=Mask(1)<<b;return m;}
Mask canonical(const Adj&a,bool rooted){
 int n=a.size();if(!n)return 0;vector<int> c(n,rooted?1:0);if(rooted)c[0]=0;
 while(true){
  vector<vector<int>> keys(n);int old=*max_element(c.begin(),c.end())+1;
  for(int i=0;i<n;++i){keys[i].resize(old+1);keys[i][0]=c[i];for(unsigned z=a[i];z;z&=z-1)++keys[i][1+c[bit(z)]];}
  vector<vector<int>> sk=keys;sort(sk.begin(),sk.end());sk.erase(unique(sk.begin(),sk.end()),sk.end());
  vector<int> d(n);for(int i=0;i<n;++i)d[i]=lower_bound(sk.begin(),sk.end(),keys[i])-sk.begin();
  c=d;if(int(sk.size())==old)break;
 }
 int nc=*max_element(c.begin(),c.end())+1;vector<unsigned> cells(nc);for(int i=0;i<n;++i)cells[c[i]]|=1u<<i;
 vector<int> p(n);Mask best=~Mask(0);
 auto rec=[&](auto&&self,int i,int k,unsigned rem)->void{
  if(i==n){best=min(best,encode(a,p));return;}
  if(!rem){++k;rem=cells[k];}
  unsigned seen=0;
  for(unsigned z=rem;z;z&=z-1){int u=bit(z);bool twin=false;for(unsigned y=seen;y;y&=y-1){int v=bit(y);if(((a[u]^a[v])&~((1u<<u)|(1u<<v)))==0){twin=true;break;}}
   if(twin)continue;
   seen|=1u<<u;p[i]=u;self(self,i+1,k,rem^(1u<<u));}
 };
 rec(rec,0,0,cells[0]);assert(best!=~Mask(0));return best;
}
Adj extend(Adj a,unsigned nbr){int n=a.size();a.push_back(nbr);for(unsigned z=nbr;z;z&=z-1)a[bit(z)]|=1u<<n;return a;}
unsigned reachable(const Adj&a,unsigned s,int r){unsigned reached=1u<<r,front=reached;while(front){int v=bit(front);front&=front-1;unsigned add=a[v]&s&~reached;reached|=add;front|=add;}return reached;}
// All paths from root; cap only stops an inadmissible rooted generation branch.
int rootpaths(const Adj&a,int r,vector<int>&p,int cap=1000000000){int total=0;auto dfs=[&](auto&&self,int v,unsigned used)->bool{for(unsigned z=a[v]&~used;z;z&=z-1){int w=bit(z);++p[w];if(++total>cap)return false;if(!self(self,w,used|(1u<<w)))return false;}return true;};dfs(dfs,r,1u<<r);return total;}
struct Stats{int W,N,Nroot,A,B;vector<int> pr;};
Stats stats(const Adj&a){int n=a.size();if(!n)return {0,0,0,0,0,{}};int ptotal=0,cyc=0,N=0,Nr=0;vector<int> pr(n);int P=rootpaths(a,0,pr);ptotal=P;for(int i=1;i<n;++i){vector<int> p(n);ptotal+=rootpaths(a,i,p);}
 for(int r=0;r<n;++r){unsigned allowed=((1u<<n)-1)^((1u<<r)-1);auto dfs=[&](auto&&self,int v,unsigned used,int d)->void{if(d>=2&&(a[v]>>r&1))++cyc;for(unsigned z=a[v]&allowed&~used;z;z&=z-1){int w=bit(z);self(self,w,used|(1u<<w),d+1);}};dfs(dfs,r,1u<<r,0);}
 assert(ptotal%2==0&&cyc%2==0);int W=(ptotal+cyc)/2;
 for(unsigned s=1;s<(1u<<n);++s)if(reachable(a,s,bit(s))==s){++N;Nr+=s&1;}
 int A=P-n+1,B=W-n*(n-1)/2-A;
 return {W,N,Nr,A,B,pr};
}
bool pendant_bridges(const Adj&a){int n=a.size();for(int i=0;i<n;++i)for(unsigned z=a[i]&~((1u<<(i+1))-1);z;z&=z-1){int j=bit(z);if(pc(a[i])<2||pc(a[j])<2)continue;Adj b=a;b[i]^=1u<<j;b[j]^=1u<<i;if(reachable(b,(1u<<n)-1,0)!=(1u<<n)-1)return false;}return true;}
struct Ext{int reward=-1;vector<Mask> masks;};
struct Root{int h,A,B,Nroot,Naway;Mask mask;};
struct Sol{int alpha=-1,beta=-1000000000;vector<tuple<int,int,Mask,Mask>> graphs;};
int main(int argc,char**argv){string dir=argc>1?argv[1]:".";vector<map<int,Ext>> ext(K+1);vector<Root> roots; vector<tuple<int,int,int,Mask>> small; // n,W,reward,mask; W<=47
 // Generate every unlabeled graph, by deleting/adding the last vertex.
 set<Mask> gs{0};const int expected[]={1,1,2,4,11,34,156,1044,12346,274668};
 for(int n=0;n<=K;++n){if(n){set<Mask> next;for(Mask m:gs){Adj a=decode(n-1,m);for(unsigned z=0;z<(1u<<(n-1));++z)next.insert(canonical(extend(a,z),false));}gs.swap(next);}assert(int(gs.size())==expected[n]);
  for(Mask m:gs){auto s=stats(decode(n,m));auto&d=ext[n][s.W];int rew=s.N-n;if(rew>d.reward){d.reward=rew;d.masks.clear();}if(rew==d.reward)d.masks.push_back(m);
   if(n>=2&&s.W<=47&&reachable(decode(n,m),(1u<<n)-1,0)==(1u<<n)-1&&pendant_bridges(decode(n,m)))small.emplace_back(n,s.W,rew,m);}
  cout<<"exterior n="<<n<<" graphs="<<gs.size()<<" distinct_costs="<<ext[n].size()<<" max_cost="<<ext[n].rbegin()->first<<endl;
 }
 // Small exterior catalogue: m=10 can only be a tree, because any
 // connected cyclic graph has W >= binom(m,2)+2m-2. Larger m impossible.
 Adj star(10);for(int i=1;i<10;++i){star[0]|=1u<<i;star[i]|=1;}
 small.emplace_back(10,45,511,canonical(star,false));
 sort(small.begin(),small.end());
 ofstream cf(dir+"/residual_small_components.tsv");cf<<"# n\tW\treward\tcanonical_unrooted_mask_hex\n";
 for(auto[n,w,r,m]:small)cf<<n<<'\t'<<w<<'\t'<<r<<'\t'<<hex<<m<<dec<<'\n';
 int dp[95][48];for(int l=0;l<=94;++l){dp[l][0]=0;for(int w=1;w<=47;++w){dp[l][w]=-1000000;for(auto[n,c,r,m]:small)if(n<=l&&c<=w&&dp[l-n][w-c]>=0)dp[l][w]=max(dp[l][w],r+dp[l-n][w-c]);}}
 for(int l=0;l<=9;++l)for(int w=0;w<=47;++w){auto it=ext[l].find(w);assert(dp[l][w]==(it==ext[l].end()?-1000000:it->second.reward));}
 for(int k=8;k<=16;++k)for(int w=0;w<3*k;++w)assert(dp[k][w]>=0);
 auto greedy_size=[](int w){int n=0;while(w){int t=1;while((t+1)*(t+2)/2<=w)++t;n+=t+1;w-=t*(t+1)/2;}return n;};
 for(int k=17;k<108;++k)for(int w=0;w<3*k;++w)assert(greedy_size(w)<=k);
 cout<<"small_components="<<small.size()<<" exact_DP_crosscheck=PASS k8..16_feasible=PASS k17..107_greedy_fit=PASS"<<endl;
 // A-connected rooted graphs are hereditary under nonroot noncut deletion.
 gs={0};
 for(int n=1;n<=A_CAP+1;++n){if(n>1){set<Mask> next;for(Mask m:gs){Adj a=decode(n-1,m);for(unsigned z=1;z<(1u<<(n-1));++z){Adj b=extend(a,z);vector<int> p(n);if(rootpaths(b,0,p,n-1+A_CAP)<=n-1+A_CAP)next.insert(canonical(b,true));}}gs.swap(next);}
  int valid=0;for(Mask m:gs){Adj a=decode(n,m);auto s=stats(a);assert(s.A>=0&&s.A<=A_CAP);bool ok=true;for(int i=1;i<n;++i)if(s.pr[i]<2)ok=false;if(!ok||!pendant_bridges(a))continue;assert(n-1<=s.A);roots.push_back({n-1,s.A,s.B,s.Nroot,s.N-s.Nroot,m});++valid;}
  cout<<"rooted n="<<n<<" bounded_A_graphs="<<gs.size()<<" valid_templates="<<valid<<endl;
 }
 // For each endpoint b, retain the exact lexicographic optimum for k<=K.
 // Graph code: (k,h,rooted H mask, exterior mask on exactly k vertices).
 for(int side=0;side<2;++side){map<int,Sol> table;for(int k=0;k<=K;++k){for(const auto&H:roots){if(H.A!=k+side)continue;int D=H.A*(1-k-H.h)+H.B+k*(k-1)/2;int alpha=H.Nroot*(SCALE>>(k+H.h));for(const auto&[w,R]:ext[k]){int b=side?-(D+w):D+w;if(b<0)continue;int beta=H.Naway-H.h-1+R.reward;auto&s=table[b];if(tie(alpha,beta)>tie(s.alpha,s.beta)){s.alpha=alpha;s.beta=beta;s.graphs.clear();}if(tie(alpha,beta)==tie(s.alpha,s.beta))for(Mask r:R.masks)s.graphs.emplace_back(k,H.h,H.mask,r);}}}
  string label=side?"upper":"lower";ofstream out(dir+"/residual_"+label+".tsv");out<<"# b\talpha_numerator_over_"<<SCALE<<"\tbeta\tall_equality_templates_(k,h,Hmask,Rmask)_hex_masks\n";
  int safe=0,prefix=0,last=-1,neq=0;bool gap=false;for(auto&[b,s]:table){if(s.alpha<=SCALE>>(K+1))continue;++safe;last=b;if(b==prefix&&!gap)++prefix;else gap=true;sort(s.graphs.begin(),s.graphs.end());s.graphs.erase(unique(s.graphs.begin(),s.graphs.end()),s.graphs.end());neq+=s.graphs.size();out<<b<<'\t'<<s.alpha<<'\t'<<s.beta<<'\t';for(size_t i=0;i<s.graphs.size();++i){auto[k,h,H,R]=s.graphs[i];if(i)out<<';';out<<k<<','<<h<<','<<hex<<H<<','<<R<<dec;}out<<'\n';}
  if(side){for(int b=84;b<=134;++b){int k=1;while(3*k*(k+1)/2-1<b)++k;assert(k==8||k==9);int delta=3*k*(k+1)/2-1-b;bool square=delta>=k-1;int w=delta-(square?k-1:0);int an=((1<<k)+(square?3:2))*(SCALE>>(2*k+1));int be=(square?3*(1<<(k-2))-1:(1<<k)-2)+dp[k][w];auto it=table.find(b);assert(it!=table.end()&&it->second.alpha==an&&it->second.beta==be);}}
  cout<<label<<" safe_endpoints="<<safe<<" contiguous_b=0.."<<prefix-1<<" max_b="<<last<<" equality_records="<<neq<<" scale="<<SCALE<<endl;
  if(side)cout<<"upper_closed_form_overlap_b84..134=PASS"<<endl;
 }
}
