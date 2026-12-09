#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
constexpr int q=17;
int inv[17];
int md(int a){a%=17;return a<0?a+17:a;}
struct P{int degree,cost;array<int,12> c;};
vector<P> profiles;
using Ids=vector<vector<int>>;
vector<int> z,w,light;
set<vector<int>> costs[4];
long long visits[12]{};
int t;
long long nodes=0;
int eval(const vector<int>&p,int x){int a=0;for(int i=(int)p.size()-1;i>=0;--i)a=md(a*x+p[i]);return a;}
Ids filter(const Ids &ids,int d,const vector<int>&poly){Ids out;for(int i=0;i<(int)ids.size();++i){int v=md(w[light[i]]*eval(poly,z[light[i]]));vector<int> a;for(auto id:ids[i])if(profiles[id].c[d]==v)a.push_back(id);if(a.empty())return {};out.push_back(move(a));}return out;}
// Returns all possible coefficient vectors in the light positions from degree < k.
void extend(const Ids&ids,int d,const function<void(const Ids&)>&next){
 int k=t-d, l=ids.size();assert(k<=l);
 vector<vector<int>> poss(l);vector<int> ord(l);iota(ord.begin(),ord.end(),0);
 for(int i=0;i<l;++i){array<bool,17>seen{};for(auto id:ids[i])seen[profiles[id].c[d]]=true;for(int c=0;c<17;++c)if(seen[c])poss[i].push_back(c);}
 sort(ord.begin(),ord.end(),[&](int i,int j){return poss[i].size()<poss[j].size();});ord.resize(k);
 vector<vector<int>> A(l,vector<int>(k));
 for(int i=0;i<l;++i)for(int j=0;j<k;++j){int a=1;for(int h=0;h<k;++h)if(h!=j)a=md(a*(z[light[i]]-z[light[ord[h]]])*inv[md(z[light[ord[j]]]-z[light[ord[h]]])]);A[i][j]=md(a*w[light[i]]*inv[w[light[ord[j]]]]);}
 vector<int> choice(k);
 function<void(int)> rec=[&](int j){if(j<k){for(int c:poss[ord[j]]){choice[j]=c;rec(j+1);}return;}++visits[d];Ids out;for(int i=0;i<l;++i){int val=0;for(int j=0;j<k;++j)val+=A[i][j]*choice[j];val=md(val);vector<int>a;for(auto id:ids[i])if(profiles[id].c[d]==val)a.push_back(id);if(a.empty())return;out.push_back(move(a));}next(out);};rec(0);
}
void finish(const Ids&ids,int type){vector<int> v;for(auto &a:ids){int cost=profiles[a[0]].cost;for(int id:a)assert(profiles[id].cost==cost);v.push_back(cost);}costs[type].insert(v);}
void rec(const Ids&ids,int d,int type){if(ids.empty())return;bool unique=true;for(auto&a:ids)for(int i:a)if(profiles[i].cost!=profiles[a[0]].cost)unique=false;if(unique){finish(ids,type);return;}assert(d>=1);extend(ids,d,[&](const Ids&o){rec(o,d-1,type);});}
vector<vector<int>> orbits(int n){set<uint32_t> seen;vector<vector<int>>out;for(uint32_t m=0;m<(1u<<17);++m)if(__builtin_popcount(m)==n&&!seen.count(m)){vector<int>a;for(int i=0;i<17;++i)if(m>>i&1)a.push_back(i);out.push_back(a);for(int b=0;b<17;++b)for(int c=1;c<17;++c){uint32_t x=0;for(int i:a)x|=1u<<md(c*i+b);seen.insert(x);}}return out;}
// Enumerate nonnegative direction multiplicities, with an optional collinear
// light coordinate omitted.  Its collision cost is at least 6 (degree 11)
// or 8 (degree <=10).  Other light coordinates have exact pair sums.
vector<vector<int>> nonzeroVecs;
int feasibleCases=0, weightedCases=0, maxNonzero=0;
bool pairFeasible(int budget,int omit, vector<int>&witness){
 int l=light.size();vector<int> sums(l), coeff(nonzeroVecs.size());
 bool success=false;function<void(int,int)> dfs=[&](int i,int left){if(success)return;
  if(i==(int)nonzeroVecs.size()){int cc=0;for(int j=0;j<l;++j)if(j!=omit){int d=sums[j]-136;if(d<0||d%17)return;cc+=d/17;}if(cc<=budget){success=true;witness=coeff;}return;}
  int added=0;for(int m=0;m<=left;++m){bool ok=true;for(int j=0;j<l;++j)if(j!=omit&&sums[j]>136+17*budget)ok=false;
    if(!ok)break;coeff[i]=m;dfs(i+1,left-m);if(success)return;for(int j=0;j<l;++j)sums[j]+=nonzeroVecs[i][j];++added;}
  for(int j=0;j<l;++j)sums[j]-=nonzeroVecs[i][j]*added; // last tried m
 };dfs(0,18);return success;
}
void solve(int ts,vector<int> zz,vector<int> ll,bool /*show*/){
 t=ts;z=zz;light=ll;w.assign(t,1);for(int i=0;i<t;++i){int x=1;for(int j=0;j<t;++j)if(i!=j)x=md(x*(z[i]-z[j]));w[i]=inv[x];}
 for(auto&c:costs)c.clear();Ids initial(light.size());for(auto&a:initial)for(int i=0;i<(int)profiles.size();++i)if(profiles[i].degree<=t-1)a.push_back(i);
 // Top degree 11, nonzero constant Q11 normalized to 1; Q10 eliminated by an affine shift in s.
 if(t==12){auto a=filter(initial,11,{1});if(!a.empty()){a=filter(a,10,{0});rec(a,9,3);}}
 // Q11=0.
 auto a=filter(initial,11,{0});
 // Top degree 10, Q10 constant at t=11, affine at t=12. Scale to 1 or 3 (square classes).
 if(t>=11)for(int c:{1,3}){
  auto b=filter(a,10,{c});if(!b.empty()){
    if(t==11){b=filter(b,9,{0});rec(b,8,2);}else for(int r=0;r<17;++r){auto f=filter(b,9,{0,0,r});rec(f,8,2);}
  }
  if(t==12)for(int root=0;root<17;++root){auto b=filter(a,10,{md(-c*root),c});if(b.empty())continue;for(int rem=0;rem<17;++rem){auto f=filter(b,9,{rem});rec(f,8,2);}}
 }
 // No degree 10, so degree 9 vanishes at all light positions and globally.
 a=filter(a,10,{0});a=filter(a,9,{0});rec(a,8,1);
 set<vector<int>> vset;for(auto&c:costs)for(auto&v:c)if(accumulate(v.begin(),v.end(),0)>0)vset.insert(v);nonzeroVecs.assign(vset.begin(),vset.end());maxNonzero=max(maxNonzero,(int)nonzeroVecs.size());
 vector<int>wit;bool unweighted=pairFeasible(0,-1,wit), weighted=unweighted;int omit=-1;
 if(t>=11){weighted=pairFeasible(8,-1,wit);if(!weighted)for(int j=0;j<(int)light.size();++j)if(pairFeasible(t==12?2:0,j,wit)){weighted=true;omit=j;break;}}
 if(t<=10 && unweighted)for(auto &v:nonzeroVecs){assert(v[0]==8 || v[0]==36);for(int x:v)assert(x==v[0]);}
 if(unweighted)++feasibleCases;if(weighted)++weightedCases;
 if(weighted){cout<<"t "<<t<<" z";for(int x:z)cout<<' '<<x;cout<<" light";for(int x:light)cout<<' '<<x;cout<<" vectors "<<nonzeroVecs.size()<<" unweighted "<<unweighted<<" omit "<<omit<<" coeff";for(int x:wit)cout<<' '<<x;cout<<'\n';for(auto&v:nonzeroVecs){cout<<"  ";for(int x:v)cout<<x<<' ';cout<<'\n';}}
 ++nodes;
}
int main(int argc,char**argv){for(int i=1;i<17;++i)for(int j=1;j<17;++j)if(i*j%17==1)inv[i]=j;ifstream f("profiles20447.txt");P p;while(f>>p.degree>>p.cost){p.c.fill(0);for(int d=1;d<=11;++d)f>>p.c[d];int x;for(int i=0;i<17;++i)f>>x;profiles.push_back(p);}int ts=argc>1?atoi(argv[1]):12;auto sets=orbits(ts);cerr<<"supports "<<sets.size()<<"\n";int k=argc>2?atoi(argv[2]):0;for(auto &z:sets){int n=ts;vector<int>l;for(int i=0;i<n;++i)l.push_back(i);if(k==0)solve(ts,z,l,true);else if(k==1)for(int i=0;i<n;++i){auto ll=l;ll.erase(ll.begin()+i);solve(ts,z,ll,false);}else if(k==2)for(int i=0;i<n;++i)for(int j=i+1;j<n;++j){auto ll=l;ll.erase(ll.begin()+j);ll.erase(ll.begin()+i);solve(ts,z,ll,false);}else if(k==3)for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)for(int h=j+1;h<n;++h){auto ll=l;ll.erase(ll.begin()+h);ll.erase(ll.begin()+j);ll.erase(ll.begin()+i);solve(ts,z,ll,false);}}
 if(ts==12&&k==0){assert(nodes==25&&weightedCases==0);}
 if(ts==11&&k==1){assert(nodes==539&&weightedCases==0);}
 if(ts==10&&k==1){assert(nodes==750&&feasibleCases==0);}
 if(ts==10&&k==2){assert(nodes==3375&&feasibleCases==2);}
 if(ts==9&&k==1){assert(nodes==855&&feasibleCases==1);}
 if(ts==9&&k==2){assert(nodes==3420&&feasibleCases==9);}
 if(ts==9&&k==3){assert(nodes==7980&&feasibleCases==35);}
 cerr<<"nodes "<<nodes<<" unweighted feasible "<<feasibleCases<<" weighted feasible "<<weightedCases<<" max vectors "<<maxNonzero<<" visits ";for(int d=7;d<=11;++d)cerr<<d<<':'<<visits[d]<<' ';cerr<<'\n';}
