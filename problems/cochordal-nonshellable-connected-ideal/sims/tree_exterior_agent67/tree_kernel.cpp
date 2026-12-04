// Exact bounded kernel for common-good triangle bases with a tree exterior.
// C++17, no external libraries. Vertices 0..L-1 are leaves; L+i is an
// optional parent of leaf i, for 0<=i<p. A facet is a 3-element upper ideal.
// Enumerate every family obtained by forbidding at most three upper ideals.
// Every positive is checked by the literal pure triangle shelling criterion.
// Non-CM rejections use disconnected links or exact rational boundary rank.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <limits>
#include <numeric>
#include <set>
#include <unordered_set>
#include <vector>
#ifdef NDEBUG
#error "This exact certificate requires enabled arithmetic assertions."
#endif
using namespace std;
using U=uint32_t;
using M=uint64_t;

static int bits(U x){return __builtin_popcount(x);}
static int low(U x){return __builtin_ctz(x);}
static M edgebit(int a,int b){if(a>b)swap(a,b);return M(1)<<(b*(b-1)/2+a);}
static M edges(U f){M e=0;for(int a=0;a<10;a++)if(f>>a&1)for(int b=a+1;b<10;b++)if(f>>b&1)e|=edgebit(a,b);return e;}
static U endpoints(M es){U v=0;for(int b=1;b<10;b++)for(int a=0;a<b;a++)if(es&edgebit(a,b))v|=(1u<<a)|(1u<<b);return v;}
static bool connected(U vs,M es){if(!vs)return false;U seen=1u<<low(vs),old=0;while(old!=seen){old=seen;for(int b=1;b<10;b++)for(int a=0;a<b;a++)if(es&edgebit(a,b))if((seen>>a&1)||(seen>>b&1))seen|=(1u<<a)|(1u<<b);}return seen==vs;}

struct Stats{uint64_t families=0,empty=0,shell=0,disconnected=0,link=0,rank=0,dfs=0,dfs_nodes=0;};
static Stats total;
static uint64_t digest=1469598103934665603ull;
static void mix(uint64_t x){for(int i=0;i<8;i++){digest^=uint8_t(x>>(8*i));digest*=1099511628211ull;}}

static bool legal(U f,U oldv,M olde,bool first){if(first)return true;M common=edges(f)&olde;return common && ((f&oldv)&~endpoints(common))==0;}
// Separate final checker: literal facet-pair shelling criterion, without using
// the incremental vertex/edge legal() predicate used to find the order.
static bool verify(const vector<U>& f,const vector<int>& order){if(order.size()!=f.size())return false;M seen=0;for(int k=0;k<(int)order.size();k++){int i=order[k];if(i<0||i>=(int)f.size()||(seen>>i&1))return false;seen|=M(1)<<i;if(!k)continue;vector<U> ridges;for(int h=0;h<k;h++){U intersection=f[i]&f[order[h]];if(bits(intersection)==2)ridges.push_back(intersection);}if(ridges.empty())return false;for(int h=0;h<k;h++){U intersection=f[i]&f[order[h]];bool covered=false;for(U ridge:ridges)if((intersection&ridge)==intersection){covered=true;break;}if(!covered)return false;}}return true;}

static bool greedy(const vector<U>& f,vector<int>& out){int n=f.size();for(int start=0;start<n;start++){out={start};M used=M(1)<<start;U v=f[start];M e=edges(v);while((int)out.size()<n){bool found=false;for(int j=0;j<n;j++)if(!(used>>j&1)&&legal(f[j],v,e,false)){used|=M(1)<<j;out.push_back(j);v|=f[j];e|=edges(f[j]);found=true;break;}if(!found)break;}if((int)out.size()==n)return verify(f,out);}return false;}

// Exact rational rank by fraction-free Bareiss elimination, with checked
// arithmetic. Non-tree edge rows suffice for H1 after choosing a spanning tree.
static int rational_rank(vector<vector<long long>> a){int h=a.size(),w=h?a[0].size():0,k=0;long long prev=1;for(int c=0;c<w&&k<h;c++){int p=k;while(p<h&&!a[p][c])p++;if(p==h)continue;if(p!=k)swap(a[p],a[k]);long long pivot=a[k][c];for(int i=k+1;i<h;i++){for(int j=c+1;j<w;j++){__int128 num=(__int128)a[i][j]*pivot-(__int128)a[i][c]*a[k][j];assert(num%prev==0);num/=prev;assert(num>=numeric_limits<long long>::min()&&num<=numeric_limits<long long>::max());a[i][j]=(long long)num;}a[i][c]=0;}prev=pivot;k++;}return k;}

// 0 means rationally CM; otherwise a rigorous characteristic-independent
// obstruction to CM over any field: disconnected support/link or H1 over Q.
static int noncm(const vector<U>& f){U v=0;M e=0;for(U t:f){v|=t;e|=edges(t);}if(!connected(v,e))return 1;for(int x=0;x<10;x++)if(v>>x&1){U lv=0;M le=0;for(U t:f)if(t>>x&1){U z=t&~(1u<<x);lv|=z;le|=edges(z);}if(!connected(lv,le))return 2;}int target=__builtin_popcountll(e)-bits(v)+1;if((int)f.size()<target)return 3;array<int,10> parent; iota(parent.begin(),parent.end(),0);function<int(int)> root=[&](int a){return parent[a]==a?a:parent[a]=root(parent[a]);};vector<pair<int,int>> cyc;for(int b=1;b<10;b++)for(int a=0;a<b;a++)if(e&edgebit(a,b)){int ra=root(a),rb=root(b);if(ra!=rb)parent[ra]=rb;else cyc.push_back({a,b});}assert((int)cyc.size()==target);vector<vector<long long>> mat(target,vector<long long>(f.size()));for(int j=0;j<(int)f.size();j++){vector<int>a;for(int x=0;x<10;x++)if(f[j]>>x&1)a.push_back(x);assert(a.size()==3);for(int i=0;i<target;i++){auto [u,w]=cyc[i];if(u==a[0]&&w==a[1])mat[i][j]=1;if(u==a[0]&&w==a[2])mat[i][j]=-1;if(u==a[1]&&w==a[2])mat[i][j]=1;}}return rational_rank(mat)<target?3:0;}

static bool complete_shell(const vector<U>& f,vector<int>& out,Stats& st){int n=f.size();M all=(M(1)<<n)-1;unordered_set<M> failed;out.clear();function<bool(M,U,M)> rec=[&](M used,U v,M e){st.dfs_nodes++;if(used==all)return true;if(failed.count(used))return false;for(int j=0;j<n;j++)if(!(used>>j&1)&&legal(f[j],v,e,!used)){out.push_back(j);if(rec(used|(M(1)<<j),v|f[j],e|edges(f[j])))return true;out.pop_back();}failed.insert(used);return false;};return rec(0,0,0)&&verify(f,out);}

static void one(int L,int p){vector<U> base,forbid;for(int a=0;a<L;a++){forbid.push_back(1u<<a);for(int b=a+1;b<L;b++){forbid.push_back((1u<<a)|(1u<<b));for(int c=b+1;c<L;c++){U f=(1u<<a)|(1u<<b)|(1u<<c);base.push_back(f);forbid.push_back(f);}}}for(int i=0;i<p;i++){U pair=(1u<<i)|(1u<<(L+i));forbid.push_back(pair);for(int j=0;j<L;j++)if(j!=i){base.push_back(pair|(1u<<j));forbid.push_back(pair|(1u<<j));}}sort(base.begin(),base.end());sort(forbid.begin(),forbid.end());assert(base.size()<=30);vector<M> removed;for(U q:forbid){M s=0;for(int i=0;i<(int)base.size();i++)if((q&base[i])==q)s|=M(1)<<i;removed.push_back(s);}set<M> families;families.insert(0);for(int i=0;i<(int)removed.size();i++){families.insert(removed[i]);for(int j=i+1;j<(int)removed.size();j++){families.insert(removed[i]|removed[j]);for(int k=j+1;k<(int)removed.size();k++)families.insert(removed[i]|removed[j]|removed[k]);}}Stats st;for(M removedmask:families){st.families++;vector<U> f;for(int i=0;i<(int)base.size();i++)if(!(removedmask>>i&1))f.push_back(base[i]);mix(L);mix(p);mix(removedmask);if(f.empty()){st.empty++;mix(0);continue;}vector<int> order;if(greedy(f,order)){st.shell++;mix(1);for(int i:order)mix(f[i]);continue;}int why=noncm(f);if(why){if(why==1)st.disconnected++;else if(why==2)st.link++;else st.rank++;mix(why+1);continue;}st.dfs++;if(complete_shell(f,order,st)){st.shell++;mix(1);for(int i:order)mix(f[i]);continue;}cerr<<"UNSHELLABLE_RATIONAL_CM L="<<L<<" p="<<p<<" removed="<<removedmask<<" facets=";for(U x:f)cerr<<x<<",";cerr<<"\n";exit(2);}cout<<"L="<<L<<" p="<<p<<" families="<<st.families<<" empty="<<st.empty<<" shell="<<st.shell<<" disconnected="<<st.disconnected<<" link="<<st.link<<" rank="<<st.rank<<" dfs="<<st.dfs<<" dfs_nodes="<<st.dfs_nodes<<"\n";total.families+=st.families;total.empty+=st.empty;total.shell+=st.shell;total.disconnected+=st.disconnected;total.link+=st.link;total.rank+=st.rank;total.dfs+=st.dfs;total.dfs_nodes+=st.dfs_nodes;}

// For r=3, K has six vertices. These are all six unlabeled trees, classified
// by degree sequence; the degree-(3,2,2,1,1,1) sequence has arm lengths
// (3,1,1) or (2,2,1). Enumerating EVERY subfamily is a harmless overapproximation
// of the families obtainable from root-good constraints.
static void tree6(int which,const vector<pair<int,int>>& es){array<U,6> adj{};for(auto [a,b]:es){adj[a]|=1u<<b;adj[b]|=1u<<a;}auto con=[&](U s){U seen=1u<<low(s),old=0;while(old!=seen){old=seen;for(int a=0;a<6;a++)if(seen>>a&1)seen|=adj[a]&s;}return seen==s;};vector<U> base;for(U f=0;f<64;f++)if(bits(f)==3&&con(63u^f))base.push_back(f);assert(base.size()<=10);Stats st;for(M mask=0;mask<(M(1)<<base.size());mask++){st.families++;vector<U> f;for(int i=0;i<(int)base.size();i++)if(mask>>i&1)f.push_back(base[i]);mix(100+which);mix(mask);if(f.empty()){st.empty++;mix(0);continue;}vector<int> order;if(greedy(f,order)){st.shell++;mix(1);for(int i:order)mix(f[i]);continue;}int why=noncm(f);if(why){if(why==1)st.disconnected++;else if(why==2)st.link++;else st.rank++;mix(why+1);continue;}st.dfs++;if(complete_shell(f,order,st)){st.shell++;mix(1);for(int i:order)mix(f[i]);continue;}cerr<<"UNSHELLABLE_RATIONAL_CM tree6="<<which<<" mask="<<mask<<" facets=";for(U x:f)cerr<<x<<",";cerr<<"\n";exit(2);}cout<<"tree6="<<which<<" base="<<base.size()<<" families="<<st.families<<" empty="<<st.empty<<" shell="<<st.shell<<" disconnected="<<st.disconnected<<" link="<<st.link<<" rank="<<st.rank<<" dfs="<<st.dfs<<" dfs_nodes="<<st.dfs_nodes<<"\n";total.families+=st.families;total.empty+=st.empty;total.shell+=st.shell;total.disconnected+=st.disconnected;total.link+=st.link;total.rank+=st.rank;total.dfs+=st.dfs;total.dfs_nodes+=st.dfs_nodes;}

int main(){for(int L=1;L<=5;L++)for(int p=0;p<=L;p++)one(L,p);cout<<"FRINGE subtotal_families="<<total.families<<" shell="<<total.shell<<" noncm="<<total.disconnected+total.link+total.rank<<" empty="<<total.empty<<" fnv1a64="<<hex<<digest<<dec<<"\n";tree6(0,{{0,1},{0,2},{0,3},{0,4},{0,5}});tree6(1,{{0,1},{0,2},{0,3},{0,4},{4,5}});tree6(2,{{0,1},{0,2},{0,3},{1,4},{1,5}});tree6(3,{{0,1},{0,2},{0,3},{3,4},{4,5}});tree6(4,{{0,1},{0,2},{0,3},{2,4},{3,5}});tree6(5,{{0,1},{1,2},{2,3},{3,4},{4,5}});cout<<"PASS total_families="<<total.families<<" empty="<<total.empty<<" shell="<<total.shell<<" disconnected="<<total.disconnected<<" link="<<total.link<<" rank="<<total.rank<<" dfs="<<total.dfs<<" dfs_nodes="<<total.dfs_nodes<<" fnv1a64="<<hex<<digest<<dec<<"\n";}
