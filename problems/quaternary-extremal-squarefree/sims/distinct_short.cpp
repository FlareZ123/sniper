#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <random>
#include <deque>
#include <string>
#include <vector>
#include <unordered_map>
using namespace std;
using u64=uint64_t;using Mask=array<uint32_t,4>;
struct Node {
  array<int,4> go{{-1,-1,-1,-1}};
  int fail=0;
  Mask out{},future{};
  u64 code=0;
  unsigned char len=0,k=0,bad=0,dead=0;
};
vector<Node> tr(1);int P=8;u64 halves=0,sqpatterns=0,witnesses=0;
int add(const vector<int>& a, bool bad, int gap=-1, int letter=-1){
  int u=0,k=0; array<int,4> mp{{-1,-1,-1,-1}};
  // The inserted symbol appears in the intact half, hence in a.
  array<int,4> whole{{-1,-1,-1,-1}};int all=0;for(int x:a)if(whole[x]<0)whole[x]=all++;
  for(int j=0;j<int(a.size());++j){
    if(gap>=0&&j>=gap){int bit=j-gap;int z=whole[letter];if(z<k)tr[u].future[z]|=1u<<bit;else for(int c=k;c<4;++c)tr[u].future[c]|=1u<<bit;}
    int x=a[j];if(mp[x]<0)mp[x]=k++;
    int y=mp[x];
    if(tr[u].go[y]<0){int v=tr.size();Node z;z.len=tr[u].len+1;z.k=k;z.code=tr[u].code*4+y;tr.push_back(z);tr[u].go[y]=v;}
    u=tr[u].go[y];
  }
  tr[u].bad|=bad;if(gap>=0){assert(mp[letter]>=0);tr[u].out[mp[letter]]|=1u<<(a.size()-gap);}
  return u;
}
bool sqfree(const vector<int>& a,int maxp){int n=a.size();for(int p=1;p<=maxp&&2*p<=n;++p){int run=0;for(int i=p;i<n;++i){run=(a[i]==a[i-p])?run+1:0;if(run>=p)return false;}}return true;}
bool suffixfree(const vector<int>& a){int n=a.size();for(int p=1;2*p<=n;++p){bool eq=true;for(int j=0;j<p;++j)if(a[n-1-j]!=a[n-1-j-p]){eq=false;break;}if(eq)return false;}return true;}
void gen(vector<int>& x,int k){int p=x.size();if(p){++halves;vector<int> xx=x;xx.insert(xx.end(),x.begin(),x.end());if(sqfree(xx,p-1)){++sqpatterns;add(xx,true);if(p>1)for(int r=0;r<2*p;++r){vector<int> a=xx;a.erase(a.begin()+r);if(!sqfree(a,p))continue;++witnesses;add(a,false,r,xx[r]);}}}if(p==P)return;for(int c=0;c<min(k+1,4);++c){x.push_back(c);if(suffixfree(x))gen(x,max(k,c+1));x.pop_back();}}
// Full bijection old-label -> normalized suffix-label.
array<int,4> perm(u64 code,int L,int K){array<int,4> mp{{-1,-1,-1,-1}};int k=0;for(int j=L-1;j>=0;--j){int x=(code>>(2*j))&3;if(mp[x]<0)mp[x]=k++;}assert(k==K);for(int x=0;x<4;++x)if(mp[x]<0)mp[x]=k++;return mp;}
void build(){assert(tr[0].go[0]>=0);for(int c=0;c<4;++c)tr[0].future[c]|=1;vector<int> q{0};for(size_t j=0;j<q.size();++j){int u=q[j],f=tr[u].fail;auto mp=perm(tr[u].code,tr[f].len,tr[f].k);if(u){for(int c=0;c<4;++c){tr[u].out[c]|=tr[f].out[mp[c]];tr[u].future[c]|=tr[f].future[mp[c]];}tr[u].dead=tr[u].bad||tr[f].dead;}for(int x=0;x<min(int(tr[u].k)+1,4);++x){int v=tr[u].go[x],fallback=u==0?0:tr[f].go[min(mp[x],int(tr[f].k))];if(v<0)tr[u].go[x]=fallback;else{tr[v].fail=fallback;q.push_back(v);}}}assert(q.size()==tr.size());}
struct Edge{int v,w;};
struct State{int u;Mask m;bool operator==(const State& b)const{return u==b.u&&m==b.m;}};
struct Hash{size_t operator()(const State& s)const{u64 h=s.u;for(auto a:s.m){h^=a+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);}return h;}};
struct Transition{int v;array<unsigned char,4> mp;};
vector<array<Transition,4>> trans;
vector<State> states;vector<array<Edge,4>> edges;vector<unsigned char> deg;
void graph(size_t cap){trans.resize(tr.size());for(int u=0;u<int(tr.size());++u)for(int c=0;c<4;++c){int v=tr[u].go[min(c,int(tr[u].k))];auto mp=perm(tr[u].code*4+c,tr[v].len,tr[v].k);trans[u][c].v=v;for(int x=0;x<4;++x)trans[u][c].mp[x]=mp[x];}
 unordered_map<State,int,Hash> seen; State root{0,{}};states.push_back(root);seen.emplace(root,0);for(size_t i=0;i<states.size();++i){State s=states[i];array<Edge,4> es{};unsigned char d=0;for(int c=0;c<4;++c){auto t=trans[s.u][c];int v=t.v;if(tr[v].dead)continue;State z{v,{}};for(int x=0;x<4;++x)z.m[t.mp[x]]=s.m[x]<<1;int w=0;for(int x=0;x<4;++x){w+=__builtin_popcount(tr[v].out[x]&~z.m[x]);z.m[x]=(z.m[x]|tr[v].out[x])&tr[v].future[x];}sort(z.m.begin()+tr[v].k,z.m.end());auto [it,newstate]=seen.emplace(z,states.size());if(newstate){states.push_back(z);if(states.size()>cap){cerr<<"CAP "<<states.size()<<" at "<<i<<endl;exit(2);}}es[d++]={it->second,w};}edges.push_back(es);deg.push_back(d);if(i%1000000==0&&i)cerr<<"states "<<states.size()<<" processed "<<i<<endl;}cout<<"states "<<states.size()<<endl;}
// Direct, deliberately independent insertion-count reference.
int direct(const vector<int>& a){int n=a.size(),tot=0;assert(sqfree(a,P));for(int b=0;b<=n;++b)for(int c=0;c<4;++c){if((b>0&&a[b-1]==c)||(b<n&&a[b]==c))continue;vector<int>x=a;x.insert(x.begin()+b,c);tot+=!sqfree(x,P);}return tot;}
int scan(const vector<int>& a){State s{0,{}};array<int,4> mp{{0,1,2,3}};int total=0;for(int a0:a){auto t=trans[s.u][mp[a0]];int v=t.v;assert(!tr[v].dead);State z{v,{}};for(int x=0;x<4;++x)z.m[t.mp[x]]=s.m[x]<<1;for(int x=0;x<4;++x){total+=__builtin_popcount(tr[v].out[x]&~z.m[x]);z.m[x]=(z.m[x]|tr[v].out[x])&tr[v].future[x];}for(int x=0;x<4;++x)mp[x]=t.mp[mp[x]];s=z;}return total;}
void exhaust(vector<int>&a,int k,int L,u64&count){assert(scan(a)==direct(a));++count;if((int)a.size()==L)return;for(int c=0;c<min(k+1,4);++c){a.push_back(c);if(sqfree(a,P))exhaust(a,max(k,c+1),L,count);a.pop_back();}}
void test(){vector<int>a;u64 count=0;exhaust(a,0,10,count);mt19937 rng(12345);int trials=0;for(int i=0;i<200;++i){a.clear();int n=10+rng()%80;for(int j=0;j<n;++j){vector<int> c{0,1,2,3};shuffle(c.begin(),c.end(),rng);bool ok=false;for(int x:c){a.push_back(x);if(sqfree(a,P)){ok=true;break;}a.pop_back();}if(!ok)break;}assert(scan(a)==direct(a));++trials;}cout<<"DIRECT regression "<<count<<" normalized prefixes, "<<trials<<" random locally square-free words\n";}
void horizon(int L){vector<int>a(states.size(),0),b(a.size());for(int l=1;l<=L;++l){int mx=0;for(size_t i=0;i<a.size();++i){int x=-1000000000;for(int j=0;j<deg[i];++j)x=max(x,edges[i][j].w+a[edges[i][j].v]);b[i]=x;mx=max(mx,x);}swap(a,b);cout<<"horizon "<<l<<" max "<<mx<<" root "<<a[0]<<" mean "<<double(mx)/l<<endl;if(P==12&&l<=80){int medium=l<25?0:2*(3*l/20);int high=l<51?0:2*(4*(l-17)/45);int veryhigh=l<79?0:2;assert(a[0]+medium+high+veryhigh<2*l+4);}}}
void potential(int p,int q){int N=states.size();vector<int>off(N+1),cnt(N),h(N),queued(N,1);int E=0;for(int u=0;u<N;++u)for(int j=0;j<deg[u];++j){++off[edges[u][j].v+1];++E;}partial_sum(off.begin(),off.end(),off.begin());vector<Edge>rev(E);cnt=off;for(int u=0;u<N;++u)for(int j=0;j<deg[u];++j){auto e=edges[u][j];rev[cnt[e.v]++]={u,e.w};}deque<int>qu;for(int u=0;u<N;++u)qu.push_back(u);u64 steps=0;int mx=0;while(!qu.empty()){int v=qu.front();qu.pop_front();queued[v]=0;++steps;for(int i=off[v];i<off[v+1];++i){auto e=rev[i];int u=e.v,x=h[v]+q*e.w-p;if(x>h[u]){h[u]=x;mx=max(mx,x);if(x>1000000){cout<<"potential aborted (large value; not a certificate)"<<endl;return;}if(!queued[u]){queued[u]=1;qu.push_back(u);}}}if(steps%10000000==0)cerr<<"potential steps "<<steps<<" queue "<<qu.size()<<" max "<<mx<<endl;}for(int u=0;u<N;++u)for(int j=0;j<deg[u];++j){auto e=edges[u][j];assert(q*e.w-p+h[e.v]<=h[u]);}cout<<"VERIFIED potential "<<p<<"/"<<q<<" root "<<h[0]<<" max "<<mx<<" min "<<*min_element(h.begin(),h.end())<<" steps "<<steps<<" edges "<<E<<endl;}
int main(int argc,char**argv){if(argc>1)P=atoi(argv[1]);int L=argc>2?atoi(argv[2]):100;size_t cap=argc>5?strtoull(argv[5],nullptr,10):10000000;assert(P>=1&&P<=15);vector<int>x;gen(x,0);cout<<"P "<<P<<" trie "<<tr.size()<<" halves "<<halves<<" square patterns "<<sqpatterns<<" witness patterns "<<witnesses<<endl;build();graph(cap);test();if(L>0)horizon(L);if(argc>4)potential(atoi(argv[3]),atoi(argv[4]));}
