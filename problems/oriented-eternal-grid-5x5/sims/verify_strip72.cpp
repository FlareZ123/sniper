// Independent certificate verifier: directly merges two topological orders.
// Does not use subset-transform, canonicalization, or antichain pruning.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <string>
#include <vector>
using namespace std;
#ifndef WIDTH
#define WIDTH 5
#endif
constexpr int W=WIDTH, T=1<<(W-1), INF=127;
constexpr int states(int w){int n=1,p=1;for(int k=1;k<=w;k++){p*=w+1-k;n+=p;}return n;}
constexpr int S=states(W), K=(S+63)/64;
using P=array<int,S>;
struct Order{vector<int> list;array<int,W> pos;};
vector<Order> O;map<vector<int>,int> lookup;
void enumerate(vector<int>&a,int mask){Order z;z.list=a;z.pos.fill(-1);for(int i=0;i<(int)a.size();i++)z.pos[a[i]]=i;lookup[a]=O.size();O.push_back(z);for(int v=0;v<W;v++)if(!(mask>>v&1)){a.push_back(v);enumerate(a,mask|1<<v);a.pop_back();}}
bool valid(const Order&q,int t){for(int i=0;i<W-1;i++){int a=q.pos[i],b=q.pos[i+1];if(a>=0&&b>=0&&((a<b)!=bool(t>>i&1)))return false;}return true;}
// Greedy Kahn topological sort of two chains joined by directed matching edges.
bool mergeable(const Order&a,const Order&b,int h){int i=0,j=0,m=a.list.size(),n=b.list.size();while(i<m||j<n){if(i<m){int u=a.list[i],k=b.pos[u];if((h>>u&1)||k<0||k<j){++i;continue;}}if(j<n){int v=b.list[j],k=a.pos[v];if(!(h>>v&1)||k<0||k<i){++j;continue;}}return false;}return true;}
using Bits=array<uint64_t,K>;
array<array<Bits,S>,1<<W> C;
array<array<bool,S>,T> allowed;
array<array<int,S>,4> remap;
int pattern(int t,int sym){int y=0;for(int i=0;i<W-1;i++){int b=t>>i&1,j=i;if(sym&1){j=W-2-i;b^=1;}if(sym&2)b^=1;y|=b<<j;}return y;}
void prep(){vector<int>a;enumerate(a,0);assert(O.size()==S);for(int t=0;t<T;t++)for(int i=0;i<S;i++)allowed[t][i]=valid(O[i],t);for(int s=0;s<4;s++)for(int i=0;i<S;i++){auto a=O[i].list;if(s&1)for(int &v:a)v=W-1-v;if(s&2)reverse(a.begin(),a.end());remap[s][i]=lookup.at(a);}for(int h=0;h<1<<W;h++)for(int j=0;j<S;j++)for(int i=0;i<S;i++)if(mergeable(O[i],O[j],h))C[h][j][i/64]|=1ull<<(i%64);}
using Fam=array<vector<P>,T>;
bool dominates(const P&a,const P&b){for(int i=0;i<S;i++)if(a[i]<b[i])return false;return true;}
bool covered(const Fam&f,int t,const P&p){for(const auto&q:f[t])if(dominates(q,p))return true;return false;}
Fam expand(const Fam&f){Fam g;for(int t=0;t<T;t++)for(const auto&p:f[t])for(int sym=0;sym<4;sym++){P q;for(int i=0;i<S;i++)q[remap[sym][i]]=p[i];g[pattern(t,sym)].push_back(q);}return g;}
P step(const P&p,int h,int delta){int lo=*min_element(p.begin(),p.end()),hi=lo;for(int x:p)if(x<INF)hi=max(hi,x);assert(lo>-INF&&hi<INF);vector<Bits> B(hi-lo+1);for(int i=0;i<S;i++)if(p[i]<INF)B[p[i]-lo][i/64]|=1ull<<(i%64);P q;for(int j=0;j<S;j++){int z;for(z=0;z<(int)B.size();z++){bool hit=false;for(int k=0;k<K;k++)if(B[z][k]&C[h][j][k]){hit=true;break;}if(hit)break;}assert(z<(int)B.size());q[j]=lo+z+W-(int)O[j].list.size()-delta;}return q;}
int main(int argc,char**argv){assert(argc==2);ifstream f(argv[1]);assert(f);int w,num,den,clamp,s;f>>w>>num>>den>>clamp>>s;assert(w==W&&s==S&&num>0&&den>0);prep();vector<Fam> F(1);int end=0,base=0;string tok;while(f>>tok){if(tok=="PASS"){f>>end>>base;break;}int n=stoi(tok),z;f>>z;assert(n==(int)F.size()&&z>0);Fam g;for(int k=0;k<z;k++){int t;string v;f>>t>>v;assert(0<=t&&t<T&&v.size()==S);P p;for(int i=0;i<S;i++){p[i]=v[i]=='X'?INF:v[i]-'F';assert((p[i]<INF)==allowed[t][i]);assert(p[i]==INF||p[i]>=clamp);}assert(*min_element(p.begin(),p.end())<=0);g[t].push_back(p);}F.push_back(g);}
assert(end==(int)F.size()-1&&end-base==den&&base>=1);assert(!(f>>tok));Fam next=expand(F[1]);for(int t=0;t<T;t++){P p;for(int i=0;i<S;i++)p[i]=allowed[t][i]?W-(int)O[i].list.size()-num/den:INF;assert(covered(next,t,p));}
uint64_t tests=0;for(int n=1;n<end;n++){next=expand(F[n+1]);int delta=num*(n+1)/den-num*n/den;uint64_t count=0;for(int t=0;t<T;t++)for(const P&p:F[n][t])for(int h=0;h<1<<W;h++){P tmp=step(p,h,delta);for(int u=0;u<T;u++){P q=tmp;for(int i=0;i<S;i++)if(!allowed[u][i])q[i]=INF;assert(covered(next,u,q));++count;}}tests+=count;cerr<<"PASS transition "<<n<<" -> "<<n+1<<": "<<count<<" candidates\n";}
next=expand(F[base]);for(int t=0;t<T;t++)for(const P&p:F[end][t])assert(covered(next,t,p));cerr<<"PASS periodic closure "<<end<<" -> "<<base<<"; "<<tests<<" transitions, all minima <= 0\n";}
