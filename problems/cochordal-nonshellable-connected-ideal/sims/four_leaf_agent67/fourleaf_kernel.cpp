// Exact marked four-leaf unicyclic kernel, geometry supplied by normalized cycle data.
// Root neighborhoods have size 1..3 and cover every leaf and every bare vertex.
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
#include <fstream>
#include <string>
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
using M=__uint128_t;
struct Hash128{size_t operator()(M x)const{return uint64_t(x)^(uint64_t(x>>64)*0x9e3779b97f4a7c15ull);}};
static int pop128(M x){return __builtin_popcountll(uint64_t(x))+__builtin_popcountll(uint64_t(x>>64));}
static int low128(M x){return uint64_t(x)?__builtin_ctzll(uint64_t(x)):64+__builtin_ctzll(uint64_t(x>>64));}
static array<M,8192> edgecache;
static array<U,78> edgeends;
static void initcache(){for(int b=1;b<13;b++)for(int a=0;a<b;a++)edgeends[b*(b-1)/2+a]=(1u<<a)|(1u<<b);for(U f=0;f<8192;f++)for(int b=1;b<13;b++)if(f>>b&1)for(int a=0;a<b;a++)if(f>>a&1)edgecache[f]|=M(1)<<(b*(b-1)/2+a);}


static int bits(U x){return __builtin_popcount(x);}
static int low(U x){return __builtin_ctz(x);}
static M edgebit(int a,int b){if(a>b)swap(a,b);return M(1)<<(b*(b-1)/2+a);}
static M edges(U f){return edgecache[f];}
static U endpoints(M es){U v=0;for(int b=1;b<13;b++)for(int a=0;a<b;a++)if(es&edgebit(a,b))v|=(1u<<a)|(1u<<b);return v;}
static bool connected(U vs,M es){if(!vs)return false;U seen=1u<<low(vs),old=0;while(old!=seen){old=seen;for(int b=1;b<13;b++)for(int a=0;a<b;a++)if(es&edgebit(a,b))if((seen>>a&1)||(seen>>b&1))seen|=(1u<<a)|(1u<<b);}return seen==vs;}

struct Stats{uint64_t families=0,empty=0,shell=0,disconnected=0,link=0,rank=0,dfs=0,dfs_nodes=0;};
static Stats total;
static uint64_t digest=1469598103934665603ull;
static void mix(uint64_t x){for(int i=0;i<8;i++){digest^=uint8_t(x>>(8*i));digest*=1099511628211ull;}}

static bool legal(U f,U oldv,M olde,bool first){if(first)return true;M common=edges(f)&olde;if(!common)return false;if(common&(common-1))return true;return ((f&oldv)&~edgeends[low128(common)])==0;}
// Separate final checker: literal facet-pair shelling criterion, without using
// the incremental vertex/edge legal() predicate used to find the order.
static bool verify(const vector<U>& f,const vector<int>& order){if(order.size()!=f.size())return false;M seen=0;for(int k=0;k<(int)order.size();k++){int i=order[k];if(i<0||i>=(int)f.size()||(seen>>i&1))return false;seen|=M(1)<<i;if(!k)continue;vector<U> ridges;for(int h=0;h<k;h++){U intersection=f[i]&f[order[h]];if(bits(intersection)==2)ridges.push_back(intersection);}if(ridges.empty())return false;for(int h=0;h<k;h++){U intersection=f[i]&f[order[h]];bool covered=false;for(U ridge:ridges)if((intersection&ridge)==intersection){covered=true;break;}if(!covered)return false;}}return true;}

static bool greedy(const vector<U>& f,vector<int>& out){int n=f.size();for(int start=0;start<n;start++){out={start};M used=M(1)<<start;U v=f[start];M e=edges(v);while((int)out.size()<n){bool found=false;for(int j=0;j<n;j++)if(!(used>>j&1)&&legal(f[j],v,e,false)){used|=M(1)<<j;out.push_back(j);v|=f[j];e|=edges(f[j]);found=true;break;}if(!found)break;}if((int)out.size()==n)return verify(f,out);}return false;}

// Exact rational rank by fraction-free Bareiss elimination, with checked
// arithmetic. Non-tree edge rows suffice for H1 after choosing a spanning tree.
static int rational_rank(vector<vector<long long>> a){int h=a.size(),w=h?a[0].size():0,k=0;long long prev=1;for(int c=0;c<w&&k<h;c++){int p=k;while(p<h&&!a[p][c])p++;if(p==h)continue;if(p!=k)swap(a[p],a[k]);long long pivot=a[k][c];for(int i=k+1;i<h;i++){for(int j=c+1;j<w;j++){__int128 num=(__int128)a[i][j]*pivot-(__int128)a[i][c]*a[k][j];assert(num%prev==0);num/=prev;assert(num>=numeric_limits<long long>::min()&&num<=numeric_limits<long long>::max());a[i][j]=(long long)num;}a[i][c]=0;}prev=pivot;k++;}return k;}

// 0 means rationally CM; otherwise a rigorous characteristic-independent
// obstruction to CM over any field: disconnected support/link or H1 over Q.
static int noncm(const vector<U>& f){U v=0;M e=0;for(U t:f){v|=t;e|=edges(t);}if(!connected(v,e))return 1;for(int x=0;x<13;x++)if(v>>x&1){U lv=0;M le=0;for(U t:f)if(t>>x&1){U z=t&~(1u<<x);lv|=z;le|=edges(z);}if(!connected(lv,le))return 2;}int target=pop128(e)-bits(v)+1;if((int)f.size()<target)return 3;array<int,13> parent; iota(parent.begin(),parent.end(),0);function<int(int)> root=[&](int a){return parent[a]==a?a:parent[a]=root(parent[a]);};vector<pair<int,int>> cyc;for(int b=1;b<13;b++)for(int a=0;a<b;a++)if(e&edgebit(a,b)){int ra=root(a),rb=root(b);if(ra!=rb)parent[ra]=rb;else cyc.push_back({a,b});}assert((int)cyc.size()==target);vector<vector<long long>> mat(target,vector<long long>(f.size()));for(int j=0;j<(int)f.size();j++){vector<int>a;for(int x=0;x<13;x++)if(f[j]>>x&1)a.push_back(x);assert(a.size()==3);for(int i=0;i<target;i++){auto [u,w]=cyc[i];if(u==a[0]&&w==a[1])mat[i][j]=1;if(u==a[0]&&w==a[2])mat[i][j]=-1;if(u==a[1]&&w==a[2])mat[i][j]=1;}}return rational_rank(mat)<target?3:0;}

static bool complete_shell(const vector<U>& f,vector<int>& out,Stats& st){int n=f.size();M all=(M(1)<<n)-1;unordered_set<M,Hash128> failed;out.clear();function<bool(M,U,M)> rec=[&](M used,U v,M e){st.dfs_nodes++;if(st.dfs_nodes>1000000){cerr<<"UNRESOLVED_DFS_BUDGET\n";exit(3);}if(used==all)return true;if(failed.count(used))return false;for(int j=0;j<n;j++)if(!(used>>j&1)&&legal(f[j],v,e,!used)){out.push_back(j);if(rec(used|(M(1)<<j),v|f[j],e|edges(f[j])))return true;out.pop_back();}failed.insert(used);return false;};return rec(0,0,0)&&verify(f,out);}


struct Clause{U cover;M removed;};
static void geom(int gid,int bare,int n,const vector<U>& base){
 int k=4+bare;U all=(1u<<k)-1;vector<Clause> cs;
 for(U q=1;q<(1u<<(n+1));q++)if(bits(q)<=3&&bits(q&all)>=k-6){M rm=0;for(int z=0;z<(int)base.size();z++)if((q&base[z])==q)rm|=M(1)<<z;cs.push_back({q&all,rm});}
 vector<vector<int>> sup(1u<<k);for(int i=0;i<(int)cs.size();i++){U s=cs[i].cover;while(true){sup[s].push_back(i);if(!s)break;s=(s-1)&cs[i].cover;}}
 unordered_set<M,Hash128> fam;
 for(int i=0;i<(int)cs.size();i++)for(int j=i;j<(int)cs.size();j++){U miss=all&~(cs[i].cover|cs[j].cover);if(bits(miss)>3)continue;for(int z:sup[miss])if(z>=j)fam.insert(cs[i].removed|cs[j].removed|cs[z].removed);}
 vector<M> ordered(fam.begin(),fam.end());sort(ordered.begin(),ordered.end());Stats st;
 for(M rm:ordered){st.families++;vector<U> f;for(int i=0;i<(int)base.size();i++)if(!(rm>>i&1))f.push_back(base[i]);mix(gid);mix(uint64_t(rm));mix(uint64_t(rm>>64));if(f.empty()){st.empty++;mix(0);continue;}vector<int> order;if(greedy(f,order)){st.shell++;mix(1);for(int i:order)mix(f[i]);continue;}int why=noncm(f);if(why){if(why==1)st.disconnected++;else if(why==2)st.link++;else st.rank++;mix(why+1);continue;}st.dfs++;if(complete_shell(f,order,st)){st.shell++;mix(1);for(int i:order)mix(f[i]);continue;}cerr<<"UNSHELLABLE_RATIONAL_CM geom="<<gid<<" b="<<bare<<" n="<<n<<" removedlo="<<uint64_t(rm)<<" removedhi="<<uint64_t(rm>>64)<<" facets=";for(U f:f)cerr<<f<<",";cerr<<"\n";exit(2);}
 cout<<"geometry="<<gid<<" bare="<<bare<<" n="<<n<<" base="<<base.size()<<" clauses="<<cs.size()<<" families="<<st.families<<" empty="<<st.empty<<" shell="<<st.shell<<" disconnected="<<st.disconnected<<" link="<<st.link<<" rank="<<st.rank<<" dfs="<<st.dfs<<" dfs_nodes="<<st.dfs_nodes<<"\n"<<flush;
 total.families+=st.families;total.empty+=st.empty;total.shell+=st.shell;total.disconnected+=st.disconnected;total.link+=st.link;total.rank+=st.rank;total.dfs+=st.dfs;total.dfs_nodes+=st.dfs_nodes;
}
int main(int argc,char**argv){assert(argc==2);initcache();ifstream in(argv[1]);assert(in);int count;in>>count;for(int gid=0;gid<count;gid++){int b,n,nf;in>>b>>n>>nf;assert(n<=13&&nf<=100);vector<U> base(nf);for(U&f:base)in>>f;assert(in);geom(gid,b,n,base);}cout<<"PASS geometries="<<count<<" families="<<total.families<<" empty="<<total.empty<<" shell="<<total.shell<<" disconnected="<<total.disconnected<<" link="<<total.link<<" rank="<<total.rank<<" dfs="<<total.dfs<<" dfs_nodes="<<total.dfs_nodes<<" fnv1a64="<<hex<<digest<<dec<<"\n";}
