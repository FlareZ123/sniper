// Adapted independently for dimension-five search by Agent67's mathematical subagent.
// Source: Agent30 dimension_four_trianglefree_agent30.cpp blob 1a89790ea2e0675a9b75a002274f6198aa5ab3f3.
// For dimension D, connected unlabeled K_(D-1)-free graphs of maximum degree D.
// No modular/twin exclusion. Compile with -DDIMENSION=5 or 6.
// Positive shellability requires a checked full facet order; greedy failure is unresolved.
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <random>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint32_t; using Code=__uint128_t;
#ifndef DIMENSION
#define DIMENSION 5
#endif
constexpr int DIM=DIMENSION;
static_assert(DIM==5 || DIM==6);
constexpr int MAXN=16, MAXF=2048;
struct Hash { size_t operator()(Code x)const {return (uint64_t)x ^ ((uint64_t)(x>>64)*0x9e3779b97f4a7c15ULL);} };
struct Graph { int n; array<Mask,MAXN> a{}; Mask all() const{return (1u<<n)-1;} };
int pop(Mask m){return __builtin_popcount(m);} int low(Mask m){return __builtin_ctz(m);}
Mask component(const Graph& g, Mask m){Mask s=m&-m,front=s; while(front){int v=low(front);front&=front-1;Mask z=g.a[v]&m&~s;s|=z;front|=z;}return s;}
bool connected(const Graph& g,Mask m){return m && component(g,m)==m;}
int maxcomp(const Graph& g,Mask m){int z=0;while(m){Mask c=component(g,m);z=max(z,pop(c));m^=c;}return z;}
Code encode(const Graph&g,const array<int,MAXN>& ord){Code z=0;for(int i=1;i<g.n;i++)for(int j=0;j<i;j++)z=(z<<1)|((g.a[ord[i]]>>ord[j])&1);return z;}
Graph decode(int n, Code z){Graph g{n};for(int i=n-1;i>=1;i--)for(int j=i-1;j>=0;j--){if(z&1){g.a[i]|=1u<<j;g.a[j]|=1u<<i;}z>>=1;}return g;}
using Colors=array<int,MAXN>;
int refine(const Graph&g,Colors& c,int k){for(;;){array<array<int,DIM+1>,MAXN> sig{};array<int,MAXN> ord{};for(int i=0;i<g.n;i++){ord[i]=i;sig[i].fill(-1);sig[i][0]=c[i];Mask a=g.a[i];int j=1;while(a){sig[i][j++]=c[low(a)];a&=a-1;}sort(sig[i].begin()+1,sig[i].end());}sort(ord.begin(),ord.begin()+g.n,[&](int a,int b){return sig[a]<sig[b];});int nk=0;for(int j=0;j<g.n;j++){if(j && sig[ord[j]]!=sig[ord[j-1]])nk++;c[ord[j]]=nk;}nk++;if(nk==k)return nk;k=nk;}}
Code canon_rec(const Graph&g,Colors c,int k){k=refine(g,c,k);if(k==g.n){array<int,MAXN> ord{};for(int v=0;v<g.n;v++)ord[c[v]]=v;return encode(g,ord);}array<int,MAXN> counts{};for(int v=0;v<g.n;v++)counts[c[v]]++;int pick=-1;for(int i=0;i<k;i++)if(counts[i]>1&&(pick<0||counts[i]<counts[pick]))pick=i;Code best=~Code(0);Mask seen=0;for(int v=0;v<g.n;v++)if(c[v]==pick){bool twin=false;for(Mask m=seen;m;m&=m-1){int u=low(m);if((g.a[u]&~(1u<<v))==(g.a[v]&~(1u<<u))){twin=true;break;}}if(twin)continue;seen|=1u<<v;auto cc=c;cc[v]=k;best=min(best,canon_rec(g,cc,k+1));}return best;}
Code canon(const Graph&g){Colors c{};return canon_rec(g,c,1);}
bool has_clique(const Graph&g,Mask s,int k){if(k==0)return true;if(pop(s)<k)return false;while(s){int v=low(s);s&=s-1;if(has_clique(g,s&g.a[v],k-1))return true;}return false;}
vector<Code> next_graphs(int n,const vector<Code>&old){unordered_set<Code,Hash> next;for(Code z:old){Graph g=decode(n-1,z);g.n=n;Mask eligible=0;for(int v=0;v<n-1;v++)if(pop(g.a[v])<DIM)eligible|=1u<<v;vector<Mask> subsets; auto extend=[&](auto&&self,Mask choices,Mask selected)->void{while(choices){Mask a=choices&-choices;choices^=a;int v=low(a);Mask t=selected|a;if(has_clique(g,selected&g.a[v],DIM-3))continue;subsets.push_back(t);if(pop(t)<DIM)self(self,choices,t);}};extend(extend,eligible,0);for(Mask s:subsets){g.a[n-1]=s;for(Mask m=s;m;m&=m-1)g.a[low(m)]|=1u<<(n-1);next.insert(canon(g));for(Mask m=s;m;m&=m-1)g.a[low(m)]^=1u<<(n-1);}}vector<Code> out(next.begin(),next.end());sort(out.begin(),out.end());return out;}
bool no_reducer(const Graph&g,int r){for(int v=0;v<g.n;v++)if(maxcomp(g,g.all()&~(g.a[v]|(1u<<v)))<r)return false;return true;}
bool no_simplicial(const Graph&g){for(int v=0;v<g.n;v++){bool ok=true;for(Mask m=g.a[v];m;m&=m-1){int u=low(m);if((g.a[v]&~(1u<<u))&~g.a[u]){ok=false;break;}}if(ok)return false;}return true;}
bool biconnected(const Graph&g){for(int v=0;v<g.n;v++)if(!connected(g,g.all()^(1u<<v)))return false;return true;}
vector<Mask> facets(const Graph&g){vector<Mask> f;for(Mask x=0;x<=g.all();x++)if(pop(x)==DIM+1&&connected(g,g.all()^x))f.push_back(x);return f;}
int rank2(const vector<Mask>& rows,const vector<Mask>& cols){assert(rows.size()<=MAXF);array<int,1<<MAXN> ix;
for(int i=0;i<(int)rows.size();i++)ix[rows[i]]=i;vector<bitset<MAXF>> basis(rows.size());int rank=0;for(Mask x:cols){bitset<MAXF> c;for(Mask m=x;m;m&=m-1)c.set(ix[x^(1u<<low(m))]);for(int i=rows.size()-1;i>=0;i--)if(c[i]){if(basis[i].none()){basis[i]=c;rank++;break;}c^=basis[i];}}return rank;}
int homology_obstruction(const vector<Mask>& f, Mask S, int n){int d=DIM-pop(S);array<vector<Mask>,DIM+1> fs;array<Mask,1<<MAXN> seen{};for(Mask F:f)if((F&S)==S){Mask T=F^S;for(Mask U=T;U;U=(U-1)&T)seen[U]=1;}for(Mask U=1;U<(1u<<n);U++)if(seen[U])fs[pop(U)-1].push_back(U);if(fs[0].empty())return 0;int prev=1;for(int i=0;i<d;i++){int next=rank2(fs[i],fs[i+1]);if((int)fs[i].size()-prev-next!=0)return i+1;prev=next;}return 0;}
bool cm2(const vector<Mask>& f,int n){if(f.empty())return true;for(Mask s=0;s<(1u<<n);s++)if(pop(s)<=DIM-1&&homology_obstruction(f,s,n))return false;return true;}
bool legal(Mask F,const vector<Mask>& prev){if(prev.empty())return true;Mask R=0;for(Mask A:prev)if(pop(F&~A)==1)R|=F&~A;if(!R)return false;for(Mask A:prev)if(!(R&~A))return false;return true;}
bool check_order(const vector<Mask>& order){vector<Mask> prev;for(Mask F:order){if(!legal(F,prev))return false;prev.push_back(F);}return true;}
vector<Mask> edge_order(vector<Mask> f,Mask seen=0){vector<Mask> out;while(!f.empty()){auto it=find_if(f.begin(),f.end(),[&](Mask F){return (!seen && out.empty())||(F&seen);});if(it==f.end())return {};Mask x=*it;out.push_back(x);seen|=x;f.erase(it);}return out;}
vector<Mask> clique_root_order(const Graph&g,const vector<Mask>&f,Mask roots){vector<pair<vector<int>,Mask>> keys;for(Mask F:f)if((F&roots)!=roots){Mask B=g.all()^F,S=0;vector<int> seq;while(S!=B){Mask ext=roots;for(Mask a=S;a;a&=a-1)ext|=g.a[low(a)];ext&=B&~S;assert(ext);int x=low(ext);S|=1u<<x;seq.push_back(x);}keys.push_back({seq,F});}sort(keys.begin(),keys.end());vector<Mask> out;for(auto& x:keys)out.push_back(x.second);assert(check_order(out));return out;}

bool core(const Graph&g,int r){
if(!no_reducer(g,r))return false;
for(Mask q=1;q<=g.all();q++)if(pop(q)<=DIM-2){bool cl=true;for(Mask m=q;m;m&=m-1){int v=low(m);if((q&~(1u<<v))&~g.a[v]){cl=false;break;}}if(cl&&!connected(g,g.all()^q))return false;}
return true;
}
// Greedy with retries; only explicit shell certificates are positive results.
bool greedy_extend(vector<Mask>&out,vector<Mask> f,mt19937 &rng,int tries){auto base=out;for(int it=0;it<tries;it++){out=base;auto rem=f;if(it)shuffle(rem.begin(),rem.end(),rng);while(!rem.empty()){int best=-1;for(int j=0;j<(int)rem.size();j++)if(legal(rem[j],out)){best=j;break;}if(best<0)break;out.push_back(rem[best]);rem.erase(rem.begin()+best);}if(rem.empty())return true;}out=base;return false;}
bool clique_shell5(const Graph&g,const vector<Mask>&f,vector<Mask>&out,mt19937&rng,int tries){
vector<Mask> qs;
for(Mask q=1;q<=g.all();q++)if(pop(q)>=2&&pop(q)<=DIM-2){bool cl=true;for(Mask m=q;m;m&=m-1){int v=low(m);if((q&~(1u<<v))&~g.a[v]){cl=false;break;}}if(cl)qs.push_back(q);}
sort(qs.begin(),qs.end(),[&](Mask a,Mask b){if(pop(a)!=pop(b))return pop(a)>pop(b);int x=0,y=0;for(Mask m=a;m;m&=m-1)x+=pop(g.a[low(m)]);for(Mask m=b;m;m&=m-1)y+=pop(g.a[low(m)]);return x>y;});
for(Mask roots:qs){vector<int> rv;for(Mask m=roots;m;m&=m-1)rv.push_back(low(m));array<vector<Mask>,1<<(DIM-2)> cls;
for(Mask F:f)if((F&roots)==roots){Mask x=F^roots;int bad=0;for(int j=0;j<(int)rv.size();j++){Mask e=g.a[rv[j]]&~roots;if((x&e)==e)bad|=1<<j;}cls[bad].push_back(F);}
out=clique_root_order(g,f,roots);bool ok=true;for(int cl=0;cl<(1<<rv.size())&&ok;cl++)ok=greedy_extend(out,cls[cl],rng,tries);
if(ok&&out.size()==f.size()&&check_order(out))return true;
}
return false;
}
void print_graph(ostream& o,const Graph&g){for(int i=0;i<g.n;i++)for(int j=0;j<i;j++)if(g.a[i]&(1u<<j))o<<j<<'-'<<i<<',';}
int main(int argc,char**argv){
int N=argc>1?stoi(argv[1]):DIM+4;assert(N>=2&&N<=10);vector<Code> old{0};
ofstream fail("unresolved.txt"),cert("shell-certificates.txt");mt19937 rng(67122026);
cout<<"dimension="<<DIM<<" facet_size="<<DIM+1<<" degree_cap="<<DIM<<" forbidden_clique="<<DIM-1<<endl;
cout<<"n connected no_reducer clique_atoms CM_or_shell clique_shell other_shell unresolved_CM nonCM"<<endl;
for(int n=2;n<=N;n++){
auto start=chrono::steady_clock::now();old=next_graphs(n,old);
uint64_t ns=0,na=0,cm=0,sh=0,other=0,un=0,ncm=0;
if(n>=DIM+4)for(Code z:old){Graph g=decode(n,z);int r=n-DIM-1;
if(!no_reducer(g,r))continue;ns++;if(!core(g,r))continue;na++;auto f=facets(g);if(f.empty())continue;vector<Mask> order;
if(clique_shell5(g,f,order,rng,1)){sh++;cm++;}
else if(!cm2(f,n)){ncm++;continue;}
else if(clique_shell5(g,f,order,rng,16)){sh++;cm++;}
else {order.clear();if(greedy_extend(order,f,rng,64)&&check_order(order)){other++;cm++;}
else {cm++;un++;fail<<n<<' ';print_graph(fail,g);fail<<'\n';fail.flush();continue;}}
cert<<n<<' ';print_graph(cert,g);cert<<' ';for(auto x:order)cert<<x<<',';cert<<'\n';
}
cout<<n<<' '<<old.size()<<' '<<ns<<' '<<na<<' '<<cm<<' '<<sh<<' '<<other<<' '<<un<<' '<<ncm<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
ofstream codes("graphs"+to_string(n)+".bin",ios::binary);for(Code z:old)codes.write((char*)&z,sizeof(z));
}
}

