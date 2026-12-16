#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <stdexcept>
#include <vector>
#include <unordered_map>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using boost::multiprecision::cpp_int;
using Vec=array<int,6>; using Big=vector<cpp_int>;
struct Edge{uint32_t dst;int64_t wt;};
struct Table{vector<uint32_t> off;vector<Edge> edges;};
int w,N,m,B; vector<int> selected; vector<Vec> states; vector<uint32_t> layers; unordered_map<uint64_t,uint32_t> idx; vector<Table> Q,E;Table S; int fac[7]={1,1,2,6,24,120,720};
uint64_t code(const Vec &a){uint64_t z=0;for(int i=w-1;i>=0;i--)z=(z<<8)|a[i];return z;}
void add(Vec &a,int i,int lim){if(i==w){idx[code(a)]=states.size();states.push_back(a);return;}for(a[i]=0;a[i]<=lim;a[i]++)add(a,i+1,a[i]);}
int orbit(const Vec&a){int v=fac[w],run=1;for(int i=1;i<=w;i++){if(i<w&&a[i]==a[i-1])run++;else{v/=fac[run];run=1;}}return v;}
void transition(const Vec&a,Vec &b,int i,int r,int64_t wt,bool mult,map<uint32_t,int64_t>& out){if(!wt||r<0||r>w-i)return;if(i==w){if(r)throw logic_error("bad selection");Vec c=b;sort(c.begin(),c.begin()+w,greater<int>());out[idx.at(code(c))]+=wt;return;}b[i]=a[i];transition(a,b,i+1,r,wt,mult,out);if(r){if(!mult&&a[i])transition(a,b,i+1,r-1,wt*a[i],mult,out);b[i]=a[i]+1;transition(a,b,i+1,r-1,wt,mult,out);}}
Table build(int r,bool mult){Table t;for(uint32_t j=0;j<layers[B-1];j++){t.off.push_back(t.edges.size());map<uint32_t,int64_t> out;Vec b{};transition(states[j],b,0,r,1,mult,out);for(auto [k,v]:out){v*=orbit(states[j]);int d=orbit(states[k]);if(v%d)throw logic_error("orbit ratio");if(v)t.edges.push_back({k,v/d});}}t.off.push_back(t.edges.size());return t;}
Table schur(){Table t;vector<pair<Vec,int>> perms;Vec p{};for(int i=0;i<w;i++)p[i]=w-1-i;sort(p.begin(),p.begin()+w);do{int inv=0;for(int i=0;i<w;i++)for(int j=i+1;j<w;j++)inv+=p[i]<p[j];perms.push_back({p,inv%2?-1:1});}while(next_permutation(p.begin(),p.begin()+w));for(auto&lam:states){t.off.push_back(t.edges.size());map<uint32_t,int64_t> c;for(auto &[p,sign]:perms){Vec nu{};bool ok=true;for(int i=0;i<w;i++){nu[i]=lam[i]+w-1-i-p[i];if(nu[i]<0||nu[i]>B)ok=false;}if(!ok)continue;sort(nu.begin(),nu.begin()+w,greater<int>());c[idx.at(code(nu))]+=sign;}for(auto [i,x]:c)if(x)t.edges.push_back({i,x});}t.off.push_back(t.edges.size());return t;}
Big apply(const Table&t,const Big&f,int d){Big g(layers[d]);for(uint32_t i=0;i<f.size();i++)if(f[i]!=0){for(uint32_t j=t.off[i];j<t.off[i+1];j++){auto [k,v]=t.edges[j];if(k>=g.size())throw logic_error("degree bound");if(v==1)g[k]+=f[i];else g[k]+=f[i]*v;}}return g;}
vector<uint64_t> counts,slots;Vec profile{};vector<int> core;
void check(const Big&f,int n){for(uint32_t i=0;i<f.size();i++){cpp_int z=0;for(uint32_t j=S.off[i];j<S.off[i+1];j++){auto [k,v]=S.edges[j];if(k>=f.size()||f[k]==0)continue;if(v==1)z+=f[k];else if(v==-1)z-=f[k];else z+=f[k]*v;}if(z<0){cerr<<"FAIL core";for(int x:core)cerr<<" "<<x;cerr<<" profile";for(int r=2;r<=w;r++)cerr<<" "<<profile[r-2];cerr<<" partition";for(int j=0;j<w;j++)cerr<<" "<<states[i][j];cerr<<" value "<<z<<"\n";exit(2);}}counts[n]++;slots[n]+=f.size();}
void dfs(const Big&f,int n,int lo){check(f,n);if(n==N)return;for(int r=lo;r<=w;r++){profile[r-2]++;auto g=apply(Q[r],f,m+n+1);dfs(g,n+1,r);profile[r-2]--;}}
uint64_t choose(int a,int b){uint64_t z=1;for(int j=1;j<=b;j++)z=z*(a-j+1)/j;return z;}
void cores(int lo,int remaining){if(remaining){for(int c=lo;c<w;c++){core.push_back(c);cores(c,remaining-1);core.pop_back();}return;}if(!selected.empty()&&core!=selected)return;Big f(1);f[0]=1;for(int i=0;i<m;i++)f=apply(E[core[i]],f,i+1);counts.assign(N+1,0);slots=counts;auto start=chrono::steady_clock::now();dfs(f,0,2);uint64_t cp=0,cs=0;for(int n=0;n<=N;n++){if(counts[n]!=choose(n+w-2,w-2)||slots[n]!=counts[n]*layers[m+n])throw logic_error("coverage");cp+=counts[n];cs+=slots[n];}cout<<"PASS w "<<w<<" N "<<N<<" core";for(int c:core)cout<<" "<<c;cout<<" profiles "<<cp<<" slots "<<cs<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}
int main(int argc,char**argv){if(argc<4)throw runtime_error("usage W N M [CORE ENTRIES]");w=stoi(argv[1]);N=stoi(argv[2]);m=stoi(argv[3]);B=N+m;for(int i=4;i<argc;i++)selected.push_back(stoi(argv[i]));if(!selected.empty()&&(selected.size()!=size_t(m)||!is_sorted(selected.begin(),selected.end())||selected.front()<2||selected.back()>=w))throw runtime_error("invalid core");if(w<3||w>6||N<1||m<0||B>60)throw runtime_error("bounds");Vec a{};for(int b=0;b<=B;b++){a[0]=b;add(a,1,b);layers.push_back(states.size());if(layers.back()!=choose(b+w,w))throw logic_error("state coverage");}Q.resize(w+1);E.resize(w+1);for(int r=2;r<=w;r++){Q[r]=build(r,false);if(r<w)E[r]=build(r,true);}S=schur();cerr<<"states "<<states.size()<<" Schur entries "<<S.edges.size()<<"\n";cores(2,m);}
