// Independent K12 three diameter-two factor decomposition exclusion.
// Enumerate sparse factors, deduplicate by exact isomorphism, then split complements.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
constexpr int N=12;
using Graph=array<int,N>;
int pc(int x){return __builtin_popcount((unsigned)x);}
int first(int x){return __builtin_ctz((unsigned)x);}
void add(Graph &g,int x,int y){g[x]|=1<<y;g[y]|=1<<x;}
void rem(Graph &g,int x,int y){g[x]^=1<<y;g[y]^=1<<x;}
long long masks_count=0,patterns=0,leaves=0,diam2=0,iso_count=0,nodes=0;
array<long long,23> hist{},classhist{};
map<vector<int>,vector<Graph>> catalog;
array<int,N> labels(const Graph&g){array<int,N> l{};for(int v=0;v<N;v++){l[v]=pc(g[v]);for(int a=g[v];a;a&=a-1)l[v]+=1<<(3*(pc(g[first(a)])-2));}return l;}
bool iso_search(const Graph&a,const Graph&b,const array<int,N>&la,const array<int,N>&lb,array<int,N>&mapa,int used){if(used==(1<<N)-1)return true;int v=-1,choices=0,score=N+1;for(int i=0;i<N;i++)if(mapa[i]<0){int cand=0;for(int j=0;j<N;j++)if(!(used>>j&1)&&la[i]==lb[j]){bool ok=true;for(int k=0;k<N;k++)if(mapa[k]>=0&&((a[i]>>k&1)!=(b[j]>>mapa[k]&1))){ok=false;break;}if(ok)cand|=1<<j;}int cnt=pc(cand);if(!cnt)return false;if(cnt<score){v=i;choices=cand;score=cnt;if(cnt==1)break;}}for(int c=choices;c;c&=c-1){int j=first(c);mapa[v]=j;if(iso_search(a,b,la,lb,mapa,used|(1<<j)))return true;mapa[v]=-1;}return false;}
bool isomorphic(const Graph&a,const Graph&b){auto la=labels(a),lb=labels(b);array<int,N> m;m.fill(-1);return iso_search(a,b,la,lb,m,0);}
void record(const Graph&g,int e){++leaves;for(int v=0;v<N;v++){int s=g[v]|(1<<v);for(int a=g[v];a;a&=a-1)s|=g[first(a)];if(s!=(1<<N)-1)return;}++diam2;++hist[e];auto l=labels(g);vector<int> key(l.begin(),l.end());sort(key.begin(),key.end());auto &bucket=catalog[key];for(auto &h:bucket)if(isomorphic(g,h))return;bucket.push_back(g);++iso_count;++classhist[e];}
// All edges within B={4,...,11} assigned in increasing smaller endpoint order.
void extend(Graph&g,int v,int e){++nodes;if(e>22)return;if(v==N){if(e>=20)record(g,e);return;}int deficit=0,capacity=0;for(int w=v;w<N;w++){int d=pc(g[w]);if(d>5||d+(N-v-1)<3)return;deficit+=max(0,3-d);capacity+=5-d;}if(2*e+deficit>44||2*e+capacity<40)return;
 int available=0;for(int w=v+1;w<N;w++)if(pc(g[w])<5)available|=1<<w;int d=pc(g[v]);int lo=max(0,3-d),hi=min(5-d,22-e);if(pc(available)<lo)return;for(int s=available;;s=(s-1)&available){int k=pc(s);if(k>=lo&&k<=hi){for(int c=s;c;c&=c-1)add(g,v,first(c));extend(g,v+1,e+k);for(int c=s;c;c&=c-1)rem(g,v,first(c));}if(!s)break;}}
array<int,8> ms;
void masks(int pos,int lower){if(pos<8){for(int m=lower;m<=7;m++){ms[pos]=m;masks(pos+1,m);}return;}++masks_count;for(int a=0;a<8;a++){Graph g{};for(int i=1;i<=3;i++)add(g,0,i);int e=3;int k=0;for(int i=1;i<=3;i++)for(int j=i+1;j<=3;j++,k++)if(a>>k&1){add(g,i,j);e++;}for(int i=0;i<8;i++)for(int j=0;j<3;j++)if(ms[i]>>j&1){add(g,4+i,1+j);e++;}bool ok=true;for(int i=1;i<=3;i++)if(pc(g[i])<3||pc(g[i])>5)ok=false;if(!ok)continue;int deficit=0;for(int i=4;i<N;i++)deficit+=max(0,3-pc(g[i]));if(2*e+deficit>44)continue;++patterns;extend(g,4,e);}}
struct Option{int a,b;};
struct Solver{Graph g;int E=0;int idx[N][N];vector<pair<int,int>> ends;vector<vector<Option>> constraints[2];int lo[N],hi[N];long long visits=0;Solver(Graph h):g(h){for(int i=0;i<N;i++)for(int j=0;j<N;j++)idx[i][j]=-1;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)if(!(g[i]>>j&1)){idx[i][j]=idx[j][i]=E++;ends.push_back({i,j});}for(int i=0;i<N;i++){int d=N-1-pc(g[i]);lo[i]=max(3,d-5);hi[i]=min(5,d-3);}for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)for(int c=0;c<2;c++){vector<Option> ops;if(idx[i][j]>=0)ops.push_back({idx[i][j],-1});for(int k=0;k<N;k++)if(idx[i][k]>=0&&idx[j][k]>=0)ops.push_back({idx[i][k],idx[j][k]});constraints[c].push_back(ops);}}
 bool search(uint64_t fixed,uint64_t ones){++visits;uint64_t all=(1ULL<<E)-1;int score[64];while(true){uint64_t old=fixed;fill(score,score+64,0);auto set=[&](int i,int c){uint64_t b=1ULL<<i;if(fixed&b)return !!(ones&b)==c;fixed|=b;if(c)ones|=b;return true;};for(int v=0;v<N;v++){int d=0;uint64_t free=0;for(int j=0;j<N;j++){int i=idx[v][j];if(i<0)continue;uint64_t b=1ULL<<i;if(!(fixed&b))free|=b;else if(ones&b)d++;}int f=__builtin_popcountll(free);if(d>hi[v]||d+f<lo[v])return false;if(d==hi[v]||d+f==lo[v]){int c=d==hi[v]?0:1;while(free){int i=__builtin_ctzll(free);free&=free-1;if(!set(i,c))return false;}}}
 for(int c=0;c<2;c++)for(auto &ops:constraints[c]){bool satisfied=false;int count=0;Option last{};uint64_t implicated=0;uint64_t bad=fixed&(c?~ones:ones);for(auto o:ops){uint64_t mask=(1ULL<<o.a)|(o.b<0?0:1ULL<<o.b);if(mask&bad)continue;if((mask&fixed)==mask){satisfied=true;break;}count++;last=o;implicated|=mask&~fixed;}if(satisfied)continue;if(!count)return false;if(count==1){if(!set(last.a,c)|| (last.b>=0&&!set(last.b,c)))return false;}else while(implicated){int i=__builtin_ctzll(implicated);implicated&=implicated-1;score[i]+=100/(count*count);}}
 if(fixed==old){if(fixed==all)return true;break;}}
 int v=-1;for(int i=0;i<E;i++)if(!(fixed>>i&1)&&(v<0||score[i]>score[v]))v=i;assert(v>=0);uint64_t b=1ULL<<v;return search(fixed|b,ones)||search(fixed|b,ones|b);}
 bool solve(){assert(E>0&&E<64);return search(1,0);} // swap remaining two colors
};
int main(){masks(0,1);cout<<"mask_multisets="<<masks_count<<" viable_patterns="<<patterns<<" row_nodes="<<nodes<<" degree_edge_leaves="<<leaves<<" diameter2_labelled="<<diam2<<" isomorphism_classes="<<iso_count<<endl;for(int e=20;e<=22;e++)cout<<"edges="<<e<<" labelled="<<hist[e]<<" classes="<<classhist[e]<<endl;long long vis=0;int num=0;for(auto &[key,bucket]:catalog)for(auto &g:bucket){Solver s(g);bool yes=s.solve();vis+=s.visits;cout<<"class "<<++num<<" visits="<<s.visits<<" feasible="<<yes<<endl;if(yes)return 1;}cout<<"PASS no-high, visits="<<vis<<endl;return 0;}
