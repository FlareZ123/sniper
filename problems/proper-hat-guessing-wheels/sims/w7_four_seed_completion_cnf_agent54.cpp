// Exact completion CSP for W7 with four fixed seed-conjugate hub colours.
// Usage: g++ -O3 -std=c++17 this.cpp -o gen && ./gen <fixed-hub-bitmask> <output.cnf>
// SAT gives a complete W7, q=8 strategy in this restricted family.
// UNSAT excludes only the chosen four-seed-world family.
#include <algorithm>
#include <array>
#include <cassert>
#include <fstream>
#include <iostream>
#include <set>
#include <string>
#include <utility>
#include <vector>
using namespace std;
constexpr int Q=8,M=7;
const string seed[M]={
 "6666636666765455472526677233664723444472346646234",
 "6666742666364375257526665622634374453437436665652",
 "6656325644544166561557612121637333374777456666343",
 "6766632716771161166117117711611161177777356166642",
 "7455354645631174527116161111616111177277726366636",
 "4322333511531141124115115311411241153222224322333",
 "5555444511113141111413363331212223221233313422232"};
using Word=array<int,M>; using Clause=vector<int>;
int varid[Q][M][Q][Q][Q]{};
vector<int> groups[Q][M][Q][Q]; ofstream out; long long written=0;
void emit(const Clause& c){for(int x:c)out<<x<<' ';out<<"0\n";++written;}
int seedGuess(int i,int a,int b,int h){int aa=a^h,bb=b^h;return (seed[i][7*(aa-1)+(bb-1)]-'0')^h;}
bool seedMiss(const Word&w,int h){for(int i=0;i<M;i++)if(seedGuess(i,w[(i+M-1)%M],w[(i+1)%M],h)==w[i])return false;return true;}
void buildVars(const vector<int>&mut){int n=0;for(int h:mut)for(int i=0;i<M;i++)for(int a=0;a<Q;a++)if(a!=h)for(int b=0;b<Q;b++)if(b!=h){auto&g=groups[h][i][a][b];int s=seedGuess(i,a,b,h);varid[h][i][a][b][s]=++n;g.push_back(n);for(int x=0;x<Q;x++)if(x!=h&&x!=a&&x!=b&&x!=s){varid[h][i][a][b][x]=++n;g.push_back(n);}}assert(n==7056);}
void checkFixed(const vector<int>&fixed){Word w{};for(size_t p=0;p<fixed.size();p++)for(size_t q=p+1;q<fixed.size();q++){int h=fixed[p],k=fixed[q];vector<int>colors;for(int x=0;x<Q;x++)if(x!=h&&x!=k)colors.push_back(x);long long count=0,bad=0;auto rec=[&](auto&&self,int i)->void{if(i==M){if(w[0]==w[M-1])return;++count;if(seedMiss(w,h)&&seedMiss(w,k))++bad;return;}for(int x:colors)if(!i||x!=w[i-1]){w[i]=x;self(self,i+1);}};rec(rec,0);assert(count==78120&&bad==0);}}
vector<Clause> collectCross(const vector<int>&fixed,const vector<int>&mut){Word w{};vector<Clause>all;for(int u:mut){set<Clause>seen;for(int h:fixed){vector<int>colors;for(int x=0;x<Q;x++)if(x!=h&&x!=u)colors.push_back(x);long long count=0;auto rec=[&](auto&&self,int i)->void{if(i==M){if(w[0]==w[M-1])return;++count;if(!seedMiss(w,h))return;Clause c;c.reserve(M);for(int j=0;j<M;j++)c.push_back(varid[u][j][w[(j+M-1)%M]][w[(j+1)%M]][w[j]]);sort(c.begin(),c.end());c.erase(unique(c.begin(),c.end()),c.end());seen.insert(move(c));return;}for(int x:colors)if(!i||x!=w[i-1]){w[i]=x;self(self,i+1);}};rec(rec,0);assert(count==78120);}cerr<<"mutable hub "<<u<<": "<<seen.size()<<" cross clauses\n";for(const auto&c:seen)all.push_back(c);}return all;}
void addOneHot(const vector<int>&mut){for(int h:mut)for(int i=0;i<M;i++)for(int a=0;a<Q;a++)if(a!=h)for(int b=0;b<Q;b++)if(b!=h){const auto&g=groups[h][i][a][b];emit(g);for(size_t p=0;p<g.size();p++)for(size_t q=p+1;q<g.size();q++)emit({-g[p],-g[q]});}}
void addMutablePairs(const vector<int>&mut){Word w{};for(size_t p=0;p<mut.size();p++)for(size_t q=p+1;q<mut.size();q++){int h=mut[p],k=mut[q];vector<int>colors;for(int x=0;x<Q;x++)if(x!=h&&x!=k)colors.push_back(x);long long count=0;auto rec=[&](auto&&self,int i)->void{if(i==M){if(w[0]==w[M-1])return;Clause c;c.reserve(14);for(int j=0;j<M;j++){int a=w[(j+M-1)%M],b=w[(j+1)%M],x=w[j];c.push_back(varid[h][j][a][b][x]);c.push_back(varid[k][j][a][b][x]);}emit(c);++count;return;}for(int x:colors)if(!i||x!=w[i-1]){w[i]=x;self(self,i+1);}};rec(rec,0);assert(count==78120);}}
int main(int argc,char**argv){int mask=argc>1?stoi(argv[1]):15;string path=argc>2?argv[2]:"w7-fixed4.cnf";vector<int>fixed,mut;for(int x=0;x<Q;x++)((mask>>x)&1?fixed:mut).push_back(x);if(fixed.size()!=4||mut.size()!=4)return 2;for(int h:fixed)if((mask>>(h^4))&1)return 3;buildVars(mut);checkFixed(fixed);auto cross=collectCross(fixed,mut);long long expected=468720+(long long)cross.size()+16072;out.open(path);if(!out)return 4;out<<"p cnf 7056 "<<expected<<"\n";addOneHot(mut);for(const auto&c:cross)emit(c);addMutablePairs(mut);out.close();assert(written==expected);cerr<<"fixed:";for(int x:fixed)cerr<<' '<<x;cerr<<" mutable:";for(int x:mut)cerr<<' '<<x;cerr<<" variables=7056 clauses="<<written<<"\n";}