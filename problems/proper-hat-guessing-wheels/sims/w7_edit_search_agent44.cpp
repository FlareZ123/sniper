// Agent 44, exact paired-world constraint system for proper W7, q=8.
// Compile with C++17 and assertions enabled. A110's seed rows are credited below.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <random>
#include <string>
#include <vector>
using namespace std;
using A=array<int,7>;
// Source: sims/w7_eight_near_agent110.py, blob 6c15327ba51c726bfc974d15f5cd0545899f3853.
const string seed[7]={"6666636666765455472526677233664723444472346646234","6666742666364375257526665622634374453437436665652","6656325644544166561557612121637333374777456666343","6766632716771161166117117711611161177777356166642","7455354645631174527116161111616111177277726366636","4322333511531141124115115311411241153222224322333","5555444511113141111413363331212223221233313422232"};
struct Clause {array<uint16_t,14> l; uint16_t sat=0; uint16_t weight=1; int pos=-1;};
struct Search{
 vector<Clause> C; vector<vector<uint32_t>> occ;
 vector<int> sol,best,unsat; vector<int64_t> makes,breaks; vector<int> last;
 vector<int> sub; int rep[8],repidx[8],nr,nv; mt19937_64 rng; int bestscore; uint64_t step=0;
 Search(int mask,uint64_t rs):rng(rs){
  for(int s=0;s<8;s++)if(mask>>s&1)sub.push_back(s);
  assert(mask&1); for(int a:sub)for(int b:sub)assert(mask>>(a^b)&1);
  nr=0; for(int h=0;h<8;h++){rep[h]=h; for(int s:sub)rep[h]=min(rep[h],h^s); if(rep[h]==h)repidx[h]=nr++;}
  nv=nr*343;sol.resize(nv);last.resize(nv);occ.resize(nv*8);makes.resize(nv*8);breaks.resize(nv*8);
  for(int v=0;v<nv;v++)sol[v]=seed[(v%343)/49][v%49]-'0';
 }
 int lit(int h,int i,int a,int b,int c) const {return 8*(343*repidx[rep[h]]+49*i+7*((a^h)-1)+(b^h)-1)+(c^h);}
 bool canonical(int h,int k,const A&w){
  for(int s:sub){int a=min(h^s,k^s),b=max(h^s,k^s);if(a<h ||(a==h&&b<k))return false;if(a==h&&b==k){for(int i=0;i<7;i++){int x=w[i]^s;if(x<w[i])return false;if(x>w[i])break;}}}return true;
 }
 void add(int h,int k,const A&w){if(!canonical(h,k,w))return; Clause z;for(int i=0;i<7;i++){z.l[2*i]=lit(h,i,w[(i+6)%7],w[(i+1)%7],w[i]);z.l[2*i+1]=lit(k,i,w[(i+6)%7],w[(i+1)%7],w[i]);}C.push_back(z);}
 void build(int hubmask=255){assert(hubmask==255||sub.size()==1);A w;for(int h=0;h<8;h++)for(int k=h+1;k<8;k++){
  if(!(hubmask>>h&1)||!(hubmask>>k&1))continue;
  bool skip=false;for(int s:sub){int a=min(h^s,k^s),b=max(h^s,k^s);if(a<h||(a==h&&b<k))skip=true;}if(skip)continue;
  auto go=[&](auto&&self,int i)->void{if(i==7){if(w[6]!=w[0])add(h,k,w);return;}for(int c=0;c<8;c++)if(c!=h&&c!=k&&(i==0||w[i-1]!=c)){w[i]=c;self(self,i+1);}};go(go,0);
 }if(hubmask==255)assert(C.size()*sub.size()==2187360);else{unsigned k=__builtin_popcount((unsigned)hubmask);assert(C.size()==k*(k-1)/2*78120u);}for(uint32_t j=0;j<C.size();j++)for(int i=0;i<14;i++)occ[C[j].l[i]].push_back(j*16+i);reset();best=sol;bestscore=unsat.size();cerr<<"clauses "<<C.size()<<" vars "<<nv<<" initial "<<bestscore<<" literal "<<bestscore*sub.size()<<"\n";}
 void unadd(int j){auto &c=C[j];assert(c.pos==-1);c.pos=unsat.size();unsat.push_back(j);for(auto l:c.l)makes[l]+=c.weight;}
 void unremove(int j){auto &c=C[j];assert(c.pos>=0);int p=c.pos,back=unsat.back();unsat[p]=back;C[back].pos=p;unsat.pop_back();c.pos=-1;for(auto l:c.l)makes[l]-=c.weight;}
 void reset(){fill(makes.begin(),makes.end(),0);fill(breaks.begin(),breaks.end(),0);unsat.clear();for(int j=0;j<(int)C.size();j++){auto &c=C[j];c.sat=0;c.pos=-1;c.weight=1;for(int i=0;i<14;i++){auto l=c.l[i];if(sol[l/8]==l%8)c.sat|=1u<<i;}if(!c.sat)unadd(j);else if((c.sat&(c.sat-1))==0)breaks[c.l[__builtin_ctz(c.sat)]]++;}fill(last.begin(),last.end(),-1000000000);}
 void changebit(uint32_t x,bool set){int j=x>>4,i=x&15;auto &c=C[j];if(c.sat==0)unremove(j);else if((c.sat&(c.sat-1))==0)breaks[c.l[__builtin_ctz(c.sat)]]-=c.weight;
  if(set)c.sat|=1u<<i;else c.sat&=~(1u<<i);
  if(c.sat==0)unadd(j);else if((c.sat&(c.sat-1))==0)breaks[c.l[__builtin_ctz(c.sat)]]+=c.weight;
 }
 void move(int l){int v=l/8,old=v*8+sol[v];if(old==l)return;for(uint32_t x:occ[old])changebit(x,false);for(uint32_t x:occ[l])changebit(x,true);sol[v]=l%8;last[v]=step;}
 void bump(){for(int j:unsat){auto &c=C[j];if(c.weight>=60000)continue;c.weight++;for(auto l:c.l)makes[l]++;}}
 void smooth(int rounds){for(int t=0;t<rounds;t++){auto &c=C[rng()%C.size()];if(c.weight<=1)continue;c.weight--;if(c.sat==0)for(auto l:c.l)makes[l]--;else if((c.sat&(c.sat-1))==0)breaks[c.l[__builtin_ctz(c.sat)]]--;}}
 void save(const string&p){ofstream f(p);f<<"subgroup";for(int s:sub)f<<" "<<s;f<<"\nscore "<<bestscore<<"\n";for(int h=0;h<8;h++)if(rep[h]==h){f<<"hub representative "<<h<<"\n";for(int i=0;i<7;i++){for(int x=0;x<49;x++)f<<best[343*repidx[h]+49*i+x];f<<"\n";}}}
 void load(const string&p){ifstream f(p);string line;getline(f,line);getline(f,line);for(int h=0;h<8;h++)if(rep[h]==h){getline(f,line);for(int i=0;i<7;i++){getline(f,line);assert(line.size()==49);for(int x=0;x<49;x++)sol[343*repidx[h]+49*i+x]=line[x]-'0';}}reset();best=sol;bestscore=unsat.size();}
 int64_t delta(int l)const{return breaks[(l/8)*8+sol[l/8]]-makes[l];}
 void run(int seconds,const string&p,int restart,int noise,int policy){auto start=chrono::steady_clock::now();uint64_t lastbest=0;save(p);for(step=1; ;step++){
  if(step%1000==0){auto sec=chrono::duration_cast<chrono::seconds>(chrono::steady_clock::now()-start).count();if(sec>=seconds)break;if(step%10000==0)cerr<<"step "<<step<<" time "<<sec<<" unsat "<<unsat.size()<<" best "<<bestscore<<"\n";}
  if(unsat.empty())break;
  if(restart>0&&step-lastbest>uint64_t(restart)){sol=best;reset();lastbest=step;}
  int j=unsat[rng()%unsat.size()];int pick=-1;int64_t cost=INT64_MAX;int ties=0;
  for(int l:C[j].l){if((int64_t)step-last[l/8]<=3 && unsat.size()>1)continue;int64_t d=delta(l);if(d<cost){cost=d;pick=l;ties=1;}else if(d==cost&&rng()%++ties==0)pick=l;}
  if(pick<0){pick=C[j].l[rng()%14];cost=delta(pick);}
  if(cost>=0){bump();if(rng()%100<10)smooth(500);
   if(policy==1){cost=INT64_MAX;ties=0;for(int l:C[j].l){int64_t d=delta(l);if(d<cost){cost=d;pick=l;ties=1;}else if(d==cost&&rng()%++ties==0)pick=l;}}
  }
  if(noise>0&&rng()%1000<(unsigned)noise)pick=C[j].l[rng()%14];
  move(pick);
  if((int)unsat.size()<bestscore){bestscore=unsat.size();best=sol;lastbest=step;cerr<<"BEST "<<bestscore<<" literal "<<bestscore*sub.size()<<" step "<<step<<"\n";save(p);if(bestscore==0)break;}
 }cerr<<"DONE "<<step<<" best "<<bestscore<<" literal "<<bestscore*sub.size()<<"\n";}
};
int main(int argc,char**argv){if(argc<5){cerr<<"usage: search subgroup_bitmask seed seconds output [restart] [noise_per_mille] [policy] [load]\n";return 2;}Search s(stoi(argv[1]),stoull(argv[2]));s.build();if(argc>8)s.load(argv[8]);s.run(stoi(argv[3]),argv[4],argc>5?stoi(argv[5]):50000,argc>6?stoi(argv[6]):10,argc>7?stoi(argv[7]):1);return 0;}
