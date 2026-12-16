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
int inv[17];int md(int a){a%=17;return a<0?a+17:a;}
struct P{int h,degree,cost,coll;array<int,10> c;array<int,17> a;};vector<P> profiles[18];
using Ids=vector<vector<int>>;vector<int> z,w,light,hh;int t;
long long nodes[10]{},leaves=0,casecnt=0;
void rec(const Ids&ids,int d){
 if(d<=0||t-d>=(int)ids.size()){
  ++leaves;return;
 }
 int k=t-d,l=ids.size();vector<vector<int>> poss(l);vector<int> ord(l);iota(ord.begin(),ord.end(),0);
 for(int i=0;i<l;++i){array<bool,17>seen{};for(auto id:ids[i])seen[profiles[hh[light[i]]][id].c[d]]=true;for(int c=0;c<17;++c)if(seen[c])poss[i].push_back(c);}
 sort(ord.begin(),ord.end(),[&](int i,int j){return poss[i].size()<poss[j].size();});ord.resize(k);
 vector<vector<int>> A(l,vector<int>(k));for(int i=0;i<l;++i)for(int j=0;j<k;++j){int a=1;for(int h=0;h<k;++h)if(h!=j)a=md(a*(z[light[i]]-z[light[ord[h]]])*inv[md(z[light[ord[j]]]-z[light[ord[h]]])]);A[i][j]=md(a*w[light[i]]*inv[w[light[ord[j]]]]);}
 vector<int> choice(k);function<void(int)> f=[&](int j){if(j<k){for(int c:poss[ord[j]]){choice[j]=c;f(j+1);}return;}++nodes[d];Ids out;for(int i=0;i<l;++i){int val=0;for(int j=0;j<k;++j)val+=A[i][j]*choice[j];val=md(val);vector<int>a;for(auto id:ids[i])if(profiles[hh[light[i]]][id].c[d]==val)a.push_back(id);if(a.empty())return;out.push_back(move(a));}rec(out,d-1);};f(0);
}
// z: all rich levels; hh: catalogue selector per level.  Omit a heavy
// slice if present. In signed mode normalize Q9=1, Q8=0 before recursion.
void solve(int heavy,bool signed9){
 w.assign(t,1);light.clear();for(int i=0;i<t;i++){int x=1;for(int j=0;j<t;j++)if(i!=j)x=md(x*(z[i]-z[j]));w[i]=inv[x];if(i!=heavy)light.push_back(i);}
 Ids ids(light.size());for(int i=0;i<(int)light.size();i++)for(int j=0;j<(int)profiles[hh[light[i]]].size();j++){
  auto &p=profiles[hh[light[i]]][j];
  if(p.degree<=t-1 && (!signed9 || (p.c[9]==w[light[i]] && p.c[8]==0)))ids[i].push_back(j);
 }
 ++casecnt;for(auto&a:ids)if(a.empty())return;
 rec(ids,signed9?7:t-1);
}
vector<vector<int>> orbits(int n){set<uint32_t> seen;vector<vector<int>>out;for(uint32_t m=0;m<(1u<<17);++m)if(__builtin_popcount(m)==n&&!seen.count(m)){vector<int>a;for(int i=0;i<17;++i)if(m>>i&1)a.push_back(i);out.push_back(a);for(int b=0;b<17;++b)for(int c=1;c<17;++c){uint32_t x=0;for(int i:a)x|=1u<<md(c*i+b);seen.insert(x);}}return out;}
int main(int argc,char**argv){
 assert(argc==3);for(int i=1;i<17;++i)for(int j=1;j<17;++j)if(i*j%17==1)inv[i]=j;
 ifstream f(argv[1]);P p;while(f>>p.h>>p.degree>>p.cost>>p.coll){p.c.fill(0);for(int d=1;d<=9;++d)f>>p.c[d];for(int&x:p.a)f>>x;profiles[p.h].push_back(p);}
 string mode=argv[2];
 if(mode=="signed9"){
  t=10;hh.assign(t,17);for(auto zz:orbits(t)){z=zz;solve(-1,true);}
  assert(casecnt==75&&leaves==0);
 }else{
  t=stoi(mode);assert(t==9||t==10);array<bool,17>sq{};for(int x=0;x<17;x++)sq[x*x%17]=true;
  for(int hv=0;hv<5;hv++){
   int H[17];for(int x=0;x<17;x++)H[x]=hv==0?x:md((hv<=2?1:3)*(x*x-(hv%2?1:3)));uint32_t nonsq=0;for(int x=0;x<17;x++)if(!sq[H[x]])nonsq|=1u<<x;
   for(uint32_t m=0;m<(1u<<17);m++)if(__builtin_popcount(m)==t&&(m&nonsq)==nonsq){z.clear();hh.clear();for(int x=0;x<17;x++)if(m>>x&1){z.push_back(x);hh.push_back(H[x]);}if(t==10)solve(-1,false);else for(int heavy=0;heavy<t;heavy++)solve(heavy,false);}
  }
  assert(casecnt==(t==9?657:236)&&leaves==0);
 }
 cerr<<mode<<" cases "<<casecnt<<" leaves "<<leaves<<" nodes";for(int d=1;d<=9;d++)cerr<<' '<<d<<':'<<nodes[d];cerr<<'\n';
}
