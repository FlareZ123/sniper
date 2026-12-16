#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
constexpr int D=8,M=1<<D,W=M/64;
struct B {
 array<uint64_t,W> a{};
 bool operator==(const B&)const=default;
 bool operator<(const B&o)const{return a<o.a;}
 bool empty()const{for(auto x:a)if(x)return false;return true;}
 void set(int i){a[i>>6]|=1ULL<<(i&63);}
 void clear(int i){a[i>>6]&=~(1ULL<<(i&63));}
 bool has(int i)const{return (a[i>>6]>>(i&63))&1;}
 int first()const{for(int j=0;j<W;j++)if(a[j])return 64*j+__builtin_ctzll(a[j]);return -1;}
 B& operator|=(const B&o){for(int j=0;j<W;j++)a[j]|=o.a[j];return *this;}
 B& operator&=(const B&o){for(int j=0;j<W;j++)a[j]&=o.a[j];return *this;}
 bool intersects(const B&o)const{for(int j=0;j<W;j++)if(a[j]&o.a[j])return true;return false;}
};
B operator|(B a,const B&b){return a|=b;}
struct Hash { size_t operator()(const B&b)const {size_t h=0x9e3779b97f4a7c15ULL;for(auto x:b.a)h^=x+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;} };
using S=unordered_set<B,Hash>;using Graph=vector<vector<int>>;using Edge=pair<int,int>;
B sub[M],valid1[M],valid2[M],full;vector<int> subsets;map<int,vector<vector<int>>> splits;
vector<int> bits(const B&b){vector<int> v;for(int j=0;j<W;j++)for(uint64_t z=b.a[j];z;z&=z-1)v.push_back(64*j+__builtin_ctzll(z));return v;}
void add(Graph&g,int a,int b){g[a].push_back(b);g[b].push_back(a);}
void del(Graph&g,int a,int b){g[a].erase(find(g[a].begin(),g[a].end(),b));g[b].erase(find(g[b].begin(),g[b].end(),a));}
string rootcode(const Graph&g,int a,int p){vector<string>s;for(int b:g[a])if(b!=p)s.push_back(rootcode(g,b,a));sort(s.begin(),s.end());string z="(";for(auto&x:s)z+=x;return z+")";}
string code(const Graph&g){string z=rootcode(g,0,-1);for(int a=1;a<(int)g.size();a++)z=min(z,rootcode(g,a,-1));return z;}
int side(const Graph&g,const vector<int>&idx,int a,int p){int m=idx[a]<0?0:1<<idx[a];for(int b:g[a])if(b!=p)m|=side(g,idx,b,a);return m;}
void trees(){Graph star(4);for(int i=0;i<3;i++)add(star,i,3);vector<Graph> ts{star};for(int n=3;n<=2*D-3;n++){for(const auto&g:ts){vector<int> idx(g.size(),-1);int j=0;for(int a=0;a<(int)g.size();a++)if(g[a].size()==1)idx[a]=j++;assert(j==n);vector<int>cuts;for(int a=0;a<(int)g.size();a++)for(int b:g[a])if(a<b&&g[a].size()>1&&g[b].size()>1)cuts.push_back(side(g,idx,a,b));assert((int)cuts.size()==n-3);splits[n].push_back(cuts);}if(n==2*D-3)break;map<string,Graph>next;for(const auto&g:ts)for(int a=0;a<(int)g.size();a++)for(int b:g[a])if(a<b){Graph h=g;int i=h.size();h.resize(i+2);del(h,a,b);add(h,a,i);add(h,b,i);add(h,i,i+1);next.emplace(code(h),h);}ts.clear();for(auto&[s,g]:next)ts.push_back(g);}assert(splits[13].size()==66);}
B minimal(const B&s){B g=s;for(int i:bits(s))if(s.intersects(sub[i]))g.clear(i);return g;}
B allowed(const B&f){B g=full;for(int i:bits(f))g&=valid1[i];return g;}
int tau(B allowed,const vector<int>&q){for(int m:q)allowed&=valid2[m];int t=allowed.first();return t<0?D+1:__builtin_popcount(subsets[t]);}
vector<int> qrows(const vector<Edge>&edges,int c){vector<int>q;for(int s=1;s<(1<<(c-1));s++){int m=0;for(int z=0;z<D;z++)if(((s>>edges[z].first)&1)!=((s>>edges[z].second)&1))m|=1<<z;q.push_back(m);}return q;}
// All endpoint words, modulo independent label permutations inside each edge multiplicity.
// A loop group is controlled by its sole component, a cross group by its lower endpoint.
vector<array<int,D>> endpoint_words(const vector<Edge>&edges,int i){array<int,D> cnt{},pred{},p{};pred.fill(-1);int n=0;for(int j=0;j<D;j++){cnt[j]=(edges[j].first==i)+(edges[j].second==i);n+=cnt[j];if(j&&edges[j]==edges[j-1]&&edges[j].first==i)pred[j]=j-1;}
vector<array<int,D>> out;function<void(int,int)> rec=[&](int pos,int seen){if(pos==n){out.push_back(p);return;}for(int j=0;j<D;j++)if(cnt[j]&&((seen>>j&1)||pred[j]<0||(seen>>pred[j]&1))){cnt[j]--;p[j]|=1<<pos;rec(pos+1,seen|(1<<j));p[j]^=1<<pos;cnt[j]++;}};rec(0,0);return out;}
// A bridge split creates a coset of the global quotient cut space.
// This canonically groups all deficient cut rows sharing its excess-capacity variable.
struct GroupSystem {
 vector<int> q,shifts;array<int,M> rep{};array<B,M> allow{};array<bool,M> eligible{};B qal;
 GroupSystem(vector<int> qs):q(qs){shifts=q;shifts.push_back(0);qal=full;for(int x:q)qal&=valid2[x];for(int m=0;m<M;m++){int a=m;bool ok=true;B g=full;for(int sh:shifts){int x=m^sh;a=min(a,x);if(__builtin_popcount(x)<2)ok=false;g&=valid1[x];}rep[m]=a;eligible[a]=ok;allow[a]=g;}}
 B possible(const B&f)const{B g=qal;for(int x:bits(f))g&=allow[x];return g;}
 int tau(const B&f)const{int t=possible(f).first();return t<0?D+1:__builtin_popcount(subsets[t]);}
};
S local(const vector<Edge>&edges,int i,const GroupSystem&g){int n=0;for(int j=0;j<D;j++)n+=(edges[j].first==i)+(edges[j].second==i);assert(n>=3&&n<=2*D-3);S fs;auto words=endpoint_words(edges,i);for(const auto&cuts:splits[n])for(const auto&word:words){B f;for(int s:cuts){int loc=0;for(int z=0;z<D;z++)if(__builtin_parity(s&word[z]))loc|=1<<z;int r=g.rep[loc];if(g.eligible[r])f.set(r);}fs.insert(f);}return fs;}
struct Row{int mask,rhs,g;};
// Feasible dual with each direct column load <=den, each bridge excess column <=2den.
// Quotient rows have group -1 and RHS2; bridge rows RHS1.
bool dualrec(const vector<Row>&rs,int start,int remaining,int den,array<int,D>&load,array<int,M>&gl){if(remaining<=0)return true;int sum=0;for(int z:load)sum+=den-z;if(sum<remaining*3/2)return false; // every row uses >=2 direct loads per RHS1; quotient >=3 per RHS2
 for(int j=start;j<(int)rs.size();j++){auto r=rs[j];bool ok=true;if(r.g>=0&&gl[r.g]>=2*den)continue;for(int z=0;z<D;z++)if((r.mask>>z&1)&&load[z]>=den){ok=false;break;}if(!ok)continue;for(int z=0;z<D;z++)load[z]+=r.mask>>z&1;if(r.g>=0)gl[r.g]++;if(dualrec(rs,j,remaining-r.rhs,den,load,gl))return true;if(r.g>=0)gl[r.g]--;for(int z=0;z<D;z++)load[z]-=r.mask>>z&1;}return false;}
bool dual(const GroupSystem&g,const B&f,int den,int target){vector<Row>rs;for(int q:g.q)rs.push_back({q,2,-1});for(int x:bits(f))for(int sh:g.shifts)rs.push_back({x^sh,1,x});array<int,D>load{};array<int,M>gl{};return dualrec(rs,0,target,den,load,gl);}
struct Hard {
 const GroupSystem&g;int cutoff;S seen,fail;uint64_t minimal=0,half=0,third=0,quarter=0;int maxTau=0;B small;
 Hard(const GroupSystem&g_,int k):g(g_),cutoff(k){for(int i=0;i<M;i++)if(__builtin_popcount(subsets[i])<=k)small.set(i);small&=g.qal;}
 bool hard(const B&f){B g0=small;for(int x:bits(f)){g0&=g.allow[x];if(g0.empty())return true;}return g0.empty();}
 void check(const B&f){if(!seen.insert(f).second)return;bool min=true;for(int x:bits(f)){B a=f;a.clear(x);if(hard(a)){min=false;check(a);}}if(!min)return;minimal++;maxTau=max(maxTau,g.tau(f));if(dual(g,f,2,2*cutoff)){half++;return;}if(dual(g,f,3,3*cutoff-1)){third++;return;}if(dual(g,f,4,4*cutoff-1)){quarter++;return;}fail.insert(f);if(fail.size()<=10){cerr<<"FAIL k="<<cutoff<<" q=";for(int x:g.q)cerr<<x<<',';cerr<<" groups=";for(int x:bits(f))cerr<<x<<',';cerr<<" tau="<<g.tau(f)<<endl;}}
};
void combine(const vector<S>&fs,int i,B f,const GroupSystem&g,array<uint64_t,D+2>&hist,Hard* h3,Hard* h4){if(i==(int)fs.size()){int t=g.tau(f);hist[t]++;if(h3&&t>=4)h3->check(f);if(h4&&t>=5)h4->check(f);return;}for(const B&x:fs[i])combine(fs,i+1,f|x,g,hist,h3,h4);}
void cases(int c,vector<Edge>&edges,int start,int filter,int&idx){if(edges.size()<D){for(int a=start/c;a<c;a++)for(int b=a;b<c;b++){int j=a*c+b;if(j<start)continue;edges.push_back({a,b});cases(c,edges,j,filter,idx);edges.pop_back();}return;}auto q=qrows(edges,c);for(int x:q)if(__builtin_popcount(x)<3)return;vector<int>p(c);for(int i=0;i<c;i++)p[i]=i;do{vector<Edge>v;for(auto [a,b]:edges)v.push_back(minmax(p[a],p[b]));sort(v.begin(),v.end());if(v<edges)return;}while(next_permutation(p.begin(),p.end()));int my=idx++;if(filter>=0&&filter!=my)return;GroupSystem g(q);vector<S>fs;for(int i=0;i<c;i++)fs.push_back(local(edges,i,g));array<uint64_t,D+2>h{};Hard h3(g,3),h4(g,4);combine(fs,0,B{},g,h,c==2&&__builtin_popcount(q[0])>3?&h3:nullptr,c<=3?&h4:nullptr);
for(int t=0;t<c;t++)assert(h[t]==0);for(int t=6;t<=D+1;t++)assert(h[t]==0);
assert(h3.fail.empty()&&h4.fail.empty());assert(h3.half==h3.minimal);assert(h4.half+h4.third+h4.quarter==h4.minimal);
cout<<"case="<<my<<" c="<<c<<" edges=";for(auto[a,b]:edges)cout<<a<<b<<',';cout<<" local=";for(auto&x:fs)cout<<x.size()<<',';cout<<" hist=";for(auto x:h)cout<<x<<',';for(auto*p:{&h3,&h4})cout<<" k="<<p->cutoff<<" seen="<<p->seen.size()<<" minimal="<<p->minimal<<" half="<<p->half<<" third="<<p->third<<" quarter="<<p->quarter<<" fail="<<p->fail.size()<<" maxmin="<<p->maxTau;cout<<endl;}

int main(int argc,char**argv){for(int k=0;k<=D;k++)for(int s=0;s<M;s++)if(__builtin_popcount(s)==k)subsets.push_back(s);for(int m=0;m<M;m++){full.set(m);for(int a=0;a<M;a++){if((m&a)==a&&m!=a)sub[m].set(a);int cnt=__builtin_popcount(m&subsets[a]);if(cnt>=1)valid1[m].set(a);if(cnt>=2)valid2[m].set(a);}}trees();int lo=argc>1?stoi(argv[1]):2,hi=argc>2?stoi(argv[2]):5,filter=argc>3?stoi(argv[3]):-1;for(int c=lo;c<=hi;c++){int idx=0;vector<Edge>e;cases(c,e,0,filter,idx);}cout<<"PASS\n";}
