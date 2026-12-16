#include <array>
#include <algorithm>
#include <cassert>
#include <bitset>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int P=17,T=14,MAXD=630;
int mod(int a){return (a%P+P)%P;}
int powm(int a,int e){int r=1;while(e--)r=mod(r*a);return r;}
int inv(int a){assert(mod(a));return powm(mod(a),15);}
using Bits=bitset<MAXD>;
using Doms=array<Bits,T>;
using Profile=array<int,T>;
struct Feature{int e,i,j;array<Bits,P> mask;};
vector<Feature> fs;int D;int times[T],Z[T];uint64_t nodes,leaves,profileTests,prunes;uint64_t stop=0;
// Exact polynomial profiles within current coordinate masks. Returns false if
// interpolation has more than budget anchor assignments (only skip this prune).
bool profiles(const Feature &f,const Doms &ds,vector<Profile> &out,int budget){
 array<unsigned,T> masks{};array<int,T> order{};int d=max(0,f.e-2);if(d>T)d=T;
 for(int t=0;t<T;t++){for(int v=0;v<P;v++)if((ds[t]&f.mask[v]).any())masks[t]|=1u<<v;assert(masks[t]);order[t]=t;}
 sort(order.begin(),order.end(),[&](int a,int b){return __builtin_popcount(masks[a])<__builtin_popcount(masks[b]);});
 int64_t n=1;for(int a=0;a<d;a++){n*=__builtin_popcount(masks[order[a]]);if(n>budget)return false;}
 int L[T][T]{};for(int t=0;t<T;t++)for(int a=0;a<d;a++){int u=order[a],v=Z[t]*inv(Z[u]);for(int b=0;b<d;b++)if(a!=b)v=mod(v*(times[t]-times[order[b]])*inv(times[u]-times[order[b]]));L[t][a]=mod(v);}
 int val[T]{};Profile p{};
 auto rec=[&](auto &&self,int a)->void{if(a<d){unsigned m=masks[order[a]];while(m){int v=__builtin_ctz(m);m&=m-1;val[a]=v;self(self,a+1);}return;}profileTests++;for(int t=0;t<T;t++){int s=0;for(int j=0;j<d;j++)s+=L[t][j]*val[j];p[t]=mod(s);if(!(masks[t]&(1u<<p[t])))return;}out.push_back(p);};rec(rec,0);return true;
}
void dfs(Doms ds){
 nodes++;if(stop&&nodes>stop)throw 1;
 // Choose a smallest domain branching; enforce polynomial support whenever affordable.
 bool again=true;vector<Profile> best;int bestF=-1,bestT=-1,bestN=MAXD+1;
 while(again){again=false;best.clear();bestF=-1;bestT=-1;bestN=MAXD+1;
 for(int t=0;t<T;t++){int n=ds[t].count();if(!n){prunes++;return;}if(n>1&&n<bestN){bestN=n;bestT=t;}}
 for(int fi=0;fi<(int)fs.size();fi++){
  auto &f=fs[fi];vector<Profile> ps;if(!profiles(f,ds,ps,100000))continue;
  if(ps.empty()){prunes++;return;}
  array<unsigned,T> m{};for(auto &p:ps)for(int t=0;t<T;t++)m[t]|=1u<<p[t];
  for(int t=0;t<T;t++){Bits b;unsigned x=m[t];while(x){int v=__builtin_ctz(x);x&=x-1;b|=f.mask[v];}Bits next=ds[t]&b;if(next!=ds[t]){again=true;ds[t]=next;}}
  if(ps.size()>1&&ps.size()<(size_t)bestN){bestN=ps.size();bestF=fi;best=move(ps);}
 }
 }
 if(bestN==MAXD+1){leaves++;return;}
 if(bestF>=0){for(auto &p:best){Doms next=ds;for(int t=0;t<T;t++)next[t]&=fs[bestF].mask[p[t]];dfs(next);}}
 else {for(int v=0;v<D;v++)if(ds[bestT][v]){Doms next=ds;next[bestT].reset();next[bestT].set(v);dfs(next);}}
}
int main(int argc,char**argv){int sel=argc>1?atoi(argv[1]):0;int bsel=argc>2?atoi(argv[2]):0;if(argc>3)stop=atoll(argv[3]);for(int k:{1,3,5,7}){if(sel&&k!=sel)continue;
 vector<vector<array<int,2>>> orbits;bool used[P][P]{};used[0][0]=true;for(int x=0;x<P;x++)for(int y=0;y<P;y++)if(!used[x][y]){vector<array<int,2>> o;for(int h=0;h<8;h++){int a=mod(x*powm(9,h)),b=mod(y*powm(9,k*h));assert(!used[a][b]);used[a][b]=true;o.push_back({a,b});}orbits.push_back(o);}assert(orbits.size()==36);
 vector<pair<int,int>> pairs;for(int a=0;a<36;a++)for(int b=a+1;b<36;b++){auto p=orbits[a][0];bool line=true;for(int h:{a,b})for(auto v:orbits[h])if(mod(p[0]*v[1]-p[1]*v[0]))line=false;if(!line)pairs.push_back({a,b});}D=pairs.size();fs.clear();
 auto add=[&](int e,int i,int j,auto eval){Feature f{};f.e=e;f.i=i;f.j=j;for(int d=0;d<D;d++){auto [a,b]=pairs[d];int s=mod(eval(orbits[a][0])+eval(orbits[b][0]));f.mask[s].set(d);}fs.push_back(f);};
 if(k==1){for(int a=0;a<=17;a++)add(8,a,-1,[&](auto v){return powm(a==17?v[1]:mod(v[0]+a*v[1]),8);});}
 else {for(int e=1;e<=15;e++)for(int j=0;j<=e;j++){int i=e-j;if((i+k*j)%8==0)add(e,i,j,[&](auto v){return mod(powm(v[0],i)*powm(v[1],j));});}}
 for(int b:{2,3,4}){if(bsel&&b!=bsel)continue;int t=0;for(int i=0;i<P;i++)if(i!=0&&i!=1&&i!=b){times[t]=i;Z[t]=mod(i*(i-1)*(i-b));t++;}assert(t==T);nodes=leaves=profileTests=prunes=0;Doms ds;for(auto &d:ds){d.reset();for(int i=0;i<D;i++)d.set(i);}try{dfs(ds);cout<<"DONE ";}catch(int){cout<<"CUTOFF ";}cout<<"k="<<k<<" b="<<b<<" pairs="<<D<<" features="<<fs.size()<<" nodes="<<nodes<<" profileTests="<<profileTests<<" prunes="<<prunes<<" leaves="<<leaves<<endl;}
 }}
