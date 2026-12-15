#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <functional>
#include <map>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using U=__uint128_t; using V=std::array<uint8_t,7>;
struct Hash { size_t operator()(U x) const {uint64_t a=x,b=x>>64;return a^(b*0x9e3779b97f4a7c15ULL);}};
int pc(U u){return __builtin_popcountll(u)+__builtin_popcountll(u>>64);} int ctz(U u){uint64_t a=u;return a?__builtin_ctzll(a):64+__builtin_ctzll((uint64_t)(u>>64));}
constexpr int P=37;
U bit(int x){return U(1)<<(x-1);}
U mask(V a,int type=1){int sum[128]={};U m=0;for(int x=1;x<128;x++){int v=sum[x&(x-1)]+a[__builtin_ctz(x)];if(v>=P)v-=P;sum[x]=v;if(v<=type)m|=bit(x);}return m;}
int inv[P];
struct Span{std::array<V,7> a{};int r=0;
 bool has(int x) const {int v[7];for(int j=0;j<7;j++)v[j]=(x>>j)&1;for(int j=0;j<7;j++)if(v[j]){if(!a[j][j])return false;int k=v[j];for(int l=j;l<7;l++)v[l]=(v[l]+P*P-k*a[j][l])%P;}return true;}
 void add(int x){int v[7];for(int j=0;j<7;j++)v[j]=(x>>j)&1;for(int j=0;j<7;j++)if(v[j]){if(!a[j][j]){int k=inv[v[j]];for(int l=j;l<7;l++)a[j][l]=v[l]*k%P;r++;return;}int k=v[j];for(int l=j;l<7;l++)v[l]=(v[l]+P*P-k*a[j][l])%P;}}
};
int rank(U s){Span a;while(s){a.add(ctz(s)+1);s&=s-1;}return a.r;}
std::vector<U> simple;
void gen(){std::unordered_set<U,Hash> seen;V a{};std::function<void(int)> f=[&](int i){if(i==7){if(std::all_of(a.begin(),a.end(),[](int j){return j==0;}))return;U m=mask(a,0);if(pc(m)>=3)seen.insert(m);return;}for(int j=-1;j<=1;j++){a[i]=(j+P)%P;f(i+1);}};f(0);simple.assign(seen.begin(),seen.end());}
struct Form{V a;U m;};std::vector<Form> all;
void loadforms(){std::ifstream f("hard7.txt");while(f){V a{};int j=0,x;for(;j<7&&f>>x;j++)a[j]=x;if(j!=7)break;do{all.push_back({a,mask(a)});}while(std::next_permutation(a.begin(),a.end()));}}
std::vector<std::array<int,128>> perms;
void genperms(){std::array<int,7> p{0,1,2,3,4,5,6};do{std::array<int,128> m{};for(int x=1;x<128;x++)for(int j=0;j<7;j++)if(x>>j&1)m[x]|=1<<p[j];perms.push_back(m);}while(std::next_permutation(p.begin(),p.end()));}
U permute(U t,const std::array<int,128>& p){U s=0;for(;t;t&=t-1)s|=bit(p[ctz(t)+1]);return s;}
std::vector<U> orbits(std::unordered_set<U,Hash>& masks){std::vector<U> out;while(!masks.empty()){U t=*masks.begin(),best=t;for(auto& p:perms){U u=permute(t,p);masks.erase(u);best=std::min(best,u);}out.push_back(best);}std::sort(out.begin(),out.end(),[](U a,U b){return pc(a)!=pc(b)?pc(a)>pc(b):a<b;});return out;}
// Any rank-k subspace in the projected seven-dimensional row space
// pulls back to dimension <=k+1 in the original hard rank-eight context.
constexpr int cap[7]={1,2,3,5,6,8,11};
struct C{U h;int cap;};
std::vector<C> constraints(U t,int depth){std::unordered_set<U,Hash> hs;for(U h:simple){U q=h&t;if(pc(q)>=3)hs.insert(q);}std::vector<V> f;f.push_back(V{});for(int i=0;i<7;i++){V a{};a[i]=1;f.push_back(a);}for(auto& x:all)if((x.m&t)==t)f.push_back(x.a);assert(f.size()==12);for(int i=0;i<(int)f.size();i++)for(int j=0;j<i;j++){V a;for(int k=0;k<7;k++)a[k]=(f[i][k]+P-f[j][k])%P;U h=mask(a,0)&t;if(pc(h)>=3)hs.insert(h);}
 std::vector<U> planes(hs.begin(),hs.end());std::unordered_map<U,int,Hash> mp;
 auto add=[&](U h){int r=rank(h);if(r<7&&pc(h)>=cap[r])mp.emplace(h,cap[r]);};for(U h:planes)add(h);
 if(depth>=2){std::unordered_set<U,Hash> pairs;for(int i=0;i<(int)planes.size();i++)for(int j=0;j<i;j++){U h=planes[i]&planes[j];if(pc(h)>=6)pairs.insert(h);}for(U h:pairs)add(h);
 if(depth>=3){std::unordered_set<U,Hash> trip;for(U a:pairs)for(U b:planes){U h=a&b;if(h!=a&&pc(h)>=5)trip.insert(h);}for(U h:trip)add(h);}}
 // Keep maximal masks with the same cap.
 std::vector<C> v;for(auto [h,c]:mp)v.push_back({h,c});std::sort(v.begin(),v.end(),[](C a,C b){return pc(a.h)-a.cap!=pc(b.h)-b.cap?pc(a.h)-a.cap>pc(b.h)-b.cap:pc(a.h)>pc(b.h);});std::vector<C> out;for(auto a:v){bool dom=false;for(auto b:out)if(b.cap<=a.cap&&(a.h&b.h)==a.h){dom=true;break;}if(!dom)out.push_back(a);}return out;}
struct Result{uint64_t nodes=0,legal=0,bad=0;U witness=0;int extra=-1;};
Result solve(U t,const std::vector<C>& cs){Result out;std::array<std::vector<int>,128> inc;for(int k=0;k<(int)cs.size();k++)for(U s=cs[k].h;s;s&=s-1)inc[ctz(s)+1].push_back(k);std::vector<int> cnt(cs.size());
 std::function<bool(U,U,int)> dfs=[&](U rem,U chosen,int need){out.nodes++;if(need==0){out.legal++;U sat=0;bool zero=false;for(int i=0;i<(int)cs.size();i++)if(cnt[i]==cs[i].cap){sat|=cs[i].h;zero=true;}if(!zero||(chosen&~sat)){out.bad++;out.witness=chosen;out.extra=!zero?0:ctz(chosen&~sat)+1;return true;}return false;}if(pc(rem)<need)return false;
 int minslack=pc(rem)-need+1;U pivot=rem;for(int i=0;i<(int)cs.size();i++){int lim=cs[i].cap-cnt[i];U in=rem&cs[i].h;int possible=pc(rem&~cs[i].h)+std::min(pc(in),lim);if(possible<need)return false;if(in&&pc(in)>lim&&possible-need<minslack){minslack=possible-need;pivot=in;}}
 int x=0,score=-1;for(U s=pivot;s;s&=s-1){int i=ctz(s)+1;if((int)inc[i].size()>score){score=inc[i].size();x=i;}}assert(x>0);rem&=~bit(x);U allowed=rem;bool ok=true;for(int i:inc[x]){cnt[i]++;if(cnt[i]>cs[i].cap)ok=false;if(cnt[i]==cs[i].cap)allowed&=~cs[i].h;}bool yes=ok&&dfs(allowed,chosen|bit(x),need-1);for(int i:inc[x])cnt[i]--;if(yes)return true;return dfs(rem,chosen,need);};dfs(t,0,18);return out;}
void print(U t){for(;t;t&=t-1)std::cout<<ctz(t)+1<<",";}

struct Context {
 U t;std::vector<uint16_t> rows;std::array<int,11> color{};std::array<std::array<int,11>,11> overlap{};std::vector<int> key;
};
int eval(V a,int x){int s=0;for(int j=0;j<7;j++)if(x>>j&1)s+=a[j];return s%P;}
Context context(U t){Context c;c.t=t;std::vector<V> f;for(int j=0;j<7;j++){V a{};a[j]=1;f.push_back(a);}for(auto& x:all)if((x.m&t)==t)f.push_back(x.a);assert(f.size()==11);for(U q=t;q;q&=q-1){int x=ctz(q)+1;uint16_t row=0;for(int j=0;j<11;j++){int z=eval(f[j],x);assert(z==0||z==1);row|=z<<j;}c.rows.push_back(row);for(int i=0;i<11;i++)if(row>>i&1)for(int j=0;j<11;j++)if(row>>j&1)c.overlap[i][j]++;}
 for(int j=0;j<11;j++)c.color[j]=c.overlap[j][j];
 // Canonical color refinement on weighted complete column graph.
 for(int it=0;it<12;it++){std::array<std::vector<int>,11> sig;for(int i=0;i<11;i++){sig[i].push_back(c.color[i]);std::vector<int> z;for(int j=0;j<11;j++)z.push_back(c.color[j]*128+c.overlap[i][j]);std::sort(z.begin(),z.end());sig[i].insert(sig[i].end(),z.begin(),z.end());}auto ord=sig;std::sort(ord.begin(),ord.end());std::array<int,11> next;for(int i=0;i<11;i++)next[i]=std::lower_bound(ord.begin(),ord.end(),sig[i])-ord.begin();if(next==c.color){c.key.push_back(c.rows.size());for(auto& v:ord)c.key.insert(c.key.end(),v.begin(),v.end());break;}c.color=next;assert(it!=11);}
 std::vector<int> weights;for(auto row:c.rows)weights.push_back(__builtin_popcount(row));std::sort(weights.begin(),weights.end());c.key.insert(c.key.end(),weights.begin(),weights.end());return c;}
uint64_t isoNodes=0;
bool iso(const Context& a,const Context& b){std::array<int,11> p,q;p.fill(-1);q.fill(-1);std::vector<int> sa,sb;
 std::function<bool(int)> dfs=[&](int k){isoNodes++;if(k==11)return true;int x=-1;std::vector<int> best;for(int i=0;i<11;i++)if(p[i]<0){std::vector<int> opts;for(int j=0;j<11;j++)if(q[j]<0&&a.color[i]==b.color[j]&&a.overlap[i][i]==b.overlap[j][j]){bool ok=true;for(int z=0;z<11;z++)if(p[z]>=0&&a.overlap[i][z]!=b.overlap[j][p[z]]){ok=false;break;}if(ok)opts.push_back(j);}if(opts.empty())return false;if(x<0||opts.size()<best.size()){x=i;best=std::move(opts);}}
 for(int y:best){p[x]=y;q[y]=x;sa.push_back(x);sb.push_back(y);std::vector<uint16_t> aa,bb;for(auto r:a.rows){uint16_t t=0;for(int i=0;i<=k;i++)t|=((r>>sa[i])&1)<<i;aa.push_back(t);}for(auto r:b.rows){uint16_t t=0;for(int i=0;i<=k;i++)t|=((r>>sb[i])&1)<<i;bb.push_back(t);}std::sort(aa.begin(),aa.end());std::sort(bb.begin(),bb.end());bool yes=aa==bb&&dfs(k+1);sa.pop_back();sb.pop_back();p[x]=-1;q[y]=-1;if(yes)return true;}return false;};return dfs(0);}
std::vector<U> group(const std::vector<U>& orb){std::map<std::vector<int>,std::vector<Context>> buckets;std::vector<U> rep;int n=0;for(U t:orb){auto c=context(t);auto& v=buckets[c.key];bool same=false;for(auto& a:v)if(iso(a,c)){same=true;break;}if(!same){rep.push_back(t);v.push_back(std::move(c));}if(++n%1000==0)std::cout<<"group progress "<<n<<" reps "<<rep.size()<<" iso nodes "<<isoNodes<<std::endl;}std::cout<<"isomorphism classes "<<rep.size()<<" iso nodes "<<isoNodes<<std::endl;return rep;}
int main(int argc,char**argv){int depth=argc>1?std::stoi(argv[1]):2;for(int i=1;i<P;i++)for(int j=1;j<P;j++)if(i*j%P==1)inv[i]=j;gen();loadforms();genperms();std::ifstream f("four7.txt");assert(f);uint64_t hi,lo;std::unordered_set<U,Hash> ts;while(f>>hi>>lo)ts.insert((U(hi)<<64)|lo);std::cout<<"raw masks "<<ts.size()<<std::endl;auto orb=orbits(ts);std::map<int,int> sizes;for(U t:orb)sizes[pc(t)]++;std::cout<<"orbits "<<orb.size()<<" sizes";for(auto [k,v]:sizes)std::cout<<" "<<k<<":"<<v;std::cout<<std::endl;orb=group(orb); std::ofstream repfile("cap7_reps.txt");for(U t:orb)repfile<<(uint64_t)(t>>64)<<" "<<(uint64_t)t<<"\n";repfile.close();std::ofstream rem("cap7_survivors.txt");uint64_t total=0,legal=0,bad=0;int n=0;for(U t:orb){auto c=constraints(t,depth);auto r=solve(t,c);total+=r.nodes;legal+=r.legal;bad+=r.bad;if(r.bad){rem<<(uint64_t)(t>>64)<<" "<<(uint64_t)t<<"\n";if(bad<=5){std::cout<<"survivor T ";print(t);std::cout<<" S ";print(r.witness);std::cout<<" extra "<<r.extra<<std::endl;}}if(++n%10==0||r.bad)std::cout<<"progress "<<n<<" size "<<pc(t)<<" constraints "<<c.size()<<" nodes "<<total<<" legal "<<legal<<" bad "<<bad<<std::endl;}
 std::cout<<"TOTAL orbits "<<orb.size()<<" nodes "<<total<<" legal "<<legal<<" bad "<<bad<<std::endl;
}
