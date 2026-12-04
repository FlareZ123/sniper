// Exact enumeration of all bridgeless rooted simple connected graphs of excess <=20.
// g++ -O3 -std=c++17 rooted-minimum-cap20-agent15.cpp -o /tmp/rooted20 && /tmp/rooted20
#include <bits/stdc++.h>
using namespace std;
constexpr int CAP=20, M=12;
struct G{ int n=1,d=0,R=0,N=1; array<unsigned,M>a{}; array<int,M>root{}; };
int pc(unsigned x){return __builtin_popcount(x);}
bool con(const G&g,unsigned s){if(!s)return false;unsigned seen=s&-s,front=seen;while(front){unsigned b=front&-front;front^=b;unsigned add=g.a[__builtin_ctz(b)]&s&~seen;seen|=add;front|=add;}return seen==s;}
void countsets(G&g){g.N=0;g.root.fill(0);for(unsigned s=1;s<(1u<<g.n);++s)if(con(g,s)){++g.N;if(s&1)for(unsigned t=s;t;t&=t-1)++g.root[__builtin_ctz(t)];}g.R=g.root[0]-g.n;}
int dfs(const G&g,int st,int v,unsigned seen){int total=0;for(unsigned t=g.a[v];t;t&=t-1){int w=__builtin_ctz(t);if(w==st){if(pc(seen)>=3)++total;}else if(w>st&&!(seen&(1u<<w)))total+=dfs(g,st,w,seen|(1u<<w));}return total;}
int cycles(const G&g){int c=0;for(int i=0;i<g.n;++i)c+=dfs(g,i,i,1u<<i);assert(c%2==0);return c/2;}
string code(const G&g){string s=to_string(g.n)+":";for(int i=0;i<g.n;++i)for(int j=i+1;j<g.n;++j)s+=((g.a[i]>>j)&1)?'1':'0';return s;}
G frommask(int n,unsigned mask){G g;g.n=n;int k=0;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j,++k)if((mask>>k)&1){g.a[i]|=1u<<j;g.a[j]|=1u<<i;}return g;}
unsigned permute_mask(const G&g,const vector<int>&p){unsigned mask=0;int k=0;for(int i=0;i<g.n;++i)for(int j=i+1;j<g.n;++j,++k)if((g.a[p[i]]>>p[j])&1)mask|=1u<<k;return mask;}
vector<G> blocks(){vector<G> out;for(int n=3;(n-1)*(n-2)/2<=CAP;++n){int e=n*(n-1)/2;assert(e<32);vector<bool>seen(1u<<e);int kept=0;for(unsigned mask=0;mask<(1u<<e);++mask){if(seen[mask])continue;G g=frommask(n,mask);bool ok=true;for(int i=0;i<n;++i)if(pc(g.a[i])<2||!con(g,((1u<<n)-1)^(1u<<i))){ok=false;break;}if(!ok)continue;countsets(g);if(g.R>CAP)continue;g.d=cycles(g);out.push_back(g);++kept;vector<int>p(n);iota(p.begin(),p.end(),0);do{seen[permute_mask(g,p)]=true;}while(next_permutation(p.begin()+1,p.end()));}cerr<<"rooted blocks n="<<n<<" count="<<kept<<"\n";}return out;}
G graft(const G&g,const G&b,int v){G h=g;h.n=g.n+b.n-1;assert(h.n<=M);h.d+=b.d;int p[M];p[0]=v;for(int i=1;i<b.n;++i)p[i]=g.n+i-1;for(int i=0;i<b.n;++i)for(int j=i+1;j<b.n;++j)if((b.a[i]>>j)&1){h.a[p[i]]|=1u<<p[j];h.a[p[j]]|=1u<<p[i];}countsets(h);return h;}
int main(){auto bs=blocks();G one;one.root[0]=1;vector<G> states{one};unordered_set<string>seen{code(one)};map<int,int> r;map<int,vector<int>> opt;for(size_t i=0;i<states.size();++i){G g=states[i];if(!r.count(g.d)||g.R<r[g.d]){r[g.d]=g.R;opt[g.d].clear();}if(g.R==r[g.d])opt[g.d].push_back(i);for(int v=0;v<g.n;++v)for(const auto&b:bs){int R=g.R+b.R+(g.root[v]-1)*(b.root[0]-1);if(R>CAP)continue;G h=graft(g,b,v);assert(h.R==R);string s=code(h);if(seen.insert(s).second)states.push_back(h);}}cerr<<"total blocks="<<bs.size()<<" states="<<states.size()<<"\n";
assert(bs.size()==115&&states.size()==163);
for(auto [d,R]:r)cout<<"R "<<d<<" "<<R<<" "<<opt[d].size()<<"\n";
struct Ans{int s=INT_MAX,t=INT_MAX;vector<pair<int,int>> pairs;};map<int,Ans> ans;for(auto [d1,R1]:r)for(auto [d2,R2]:r)if(d1<=d2&&R1+R2<=CAP){int d=d1+d2,s=R1+R2;for(int i:opt[d1])for(int j:opt[d2]){if(d1==d2&&i>j)continue;auto&A=states[i];auto&B=states[j];int m=A.n+B.n;int t=A.N+B.N+A.root[0]*B.root[0]-m*(m+1)/2-m*s;auto&x=ans[d];if(make_pair(s,t)<make_pair(x.s,x.t)){x.s=s;x.t=t;x.pairs.clear();}if(make_pair(s,t)==make_pair(x.s,x.t))x.pairs.emplace_back(i,j);}}
assert(ans.size()==43);
for(auto&[d,x]:ans){cout<<"D "<<d<<" "<<x.s<<" "<<x.t<<" "<<x.pairs.size()<<"\n";for(auto [i,j]:x.pairs)cout<<"P "<<code(states[i])<<" "<<code(states[j])<<"\n";}}
