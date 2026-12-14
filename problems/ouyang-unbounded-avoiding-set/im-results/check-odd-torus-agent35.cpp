// Author-level exact certificate: sparse low-slack odd-torus search.
// The two tables are the A28 certificate; all 4096 inequalities are rechecked.
// A cap hit always returns UNKNOWN, never UNSAT.
#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <unordered_map>
#include <vector>
// Exact A28 potential tables, decoded from source blob19427720b06f226b08eec88d6a9f3b42bf2e0ea9.
static const int rowpot[256]={-28,-20,-52,-60,0,0,-28,0,-28,-20,-26,-34,-4,-13,-19,0,0,0,-52,-52,0,0,-5,0,0,0,-26,-26,0,0,0,0,96,98,-4,0,50,52,-4,0,99,101,-2,2,50,52,0,0,106,106,14,0,62,48,10,10,109,109,16,2,62,48,8,8,-38,-46,-76,-91,-19,-18,-38,0,-38,-40,-74,-89,-36,-35,-41,0,-8,-8,-76,-76,0,0,0,0,-2,-2,-74,-74,-17,0,0,0,118,126,-4,0,12,64,0,3,118,126,-4,0,34,86,-1,11,126,126,0,0,20,12,10,8,126,126,0,0,42,34,18,16,-28,-20,-36,-44,0,0,-19,0,-28,-20,-36,-44,0,0,-19,0,0,0,-36,-36,0,0,0,0,0,0,-36,-36,0,0,0,0,100,102,-4,0,52,54,-2,2,116,118,-2,2,52,54,0,0,110,110,14,0,64,50,12,12,126,126,16,2,64,50,8,8,-38,-40,-76,-91,-19,-18,-38,0,-36,-38,-74,-89,-14,-13,-41,0,-2,-2,-76,-76,0,17,0,0,0,0,-74,-74,5,22,0,0,126,134,-4,0,9,61,0,0,118,126,-4,0,23,76,0,8,134,134,0,0,0,0,0,0,126,126,0,0,14,14,10,8};
static const int colpot[512]={-10,-36,0,0,-10,-10,0,0,0,-40,-22,-22,0,-38,-22,-24,0,0,38,34,2,0,56,52,0,0,12,26,0,0,34,34,-10,-20,0,0,-10,-20,0,0,0,-66,-46,-46,0,-64,-46,-50,0,0,111,107,98,46,133,121,0,0,0,0,0,0,0,0,0,0,0,6,0,0,10,0,-20,0,0,0,-17,0,0,0,0,0,38,34,2,0,56,52,-10,0,20,34,-10,4,42,42,0,0,0,0,0,0,0,0,-18,-2,0,0,-2,0,0,0,8,0,0,0,0,0,12,0,0,0,0,0,-8,0,0,0,0,-26,0,0,0,0,0,0,0,-18,0,0,0,-16,0,-2,6,4,126,122,72,70,126,124,0,0,0,0,0,0,0,0,0,-16,0,0,0,-16,0,0,0,-20,0,0,0,-18,0,-4,0,0,130,126,130,78,165,153,0,0,0,0,0,0,6,8,-8,-16,0,8,-8,0,0,0,-20,0,0,0,-17,0,0,0,24,22,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-8,0,0,0,-8,0,0,0,-16,0,0,0,0,0,0,0,8,0,0,0,0,0,35,23,0,0,0,0,-8,0,16,18,-10,-36,0,0,-10,-10,0,0,0,-56,-38,-38,0,-54,-38,-40,0,0,36,32,0,0,54,50,0,0,3,17,0,0,25,25,-10,-20,0,0,-10,-20,0,0,0,-56,-36,-36,0,-54,-36,-40,0,0,97,93,76,24,93,85,0,0,0,0,0,0,0,0,8,0,0,8,0,0,8,0,-20,0,0,0,-17,0,0,0,0,0,36,32,0,0,54,50,-12,0,18,32,-12,2,40,40,0,0,0,0,0,0,19,0,-18,-2,0,0,-2,0,0,0,8,0,0,0,0,0,0,0,0,0,0,0,-8,0,0,0,0,-32,0,0,0,-6,0,0,0,-18,0,0,0,-16,0,-2,6,4,126,122,72,70,126,122,0,0,0,0,0,0,0,0,-2,-18,0,0,-2,-18,0,0,0,-20,0,0,0,-18,0,-4,8,0,138,134,118,65,143,135,8,8,0,0,0,0,1,3,-16,-24,0,8,-16,0,8,0,-20,0,0,0,-17,0,0,0,10,8,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-8,0,0,0,-8,0,0,0,-16,0,0,0,0,0,0,0,18,10,4,0,0,0,18,10,8,8,0,0,0,0,6,8};
static int slack28[4096];

using namespace std;
struct Edge{int to,cost;};
int width=7,budget=18;uint64_t cap=100000000,nodes=0;
bool abort_generation=false;
int stepcost[512][8];
unordered_map<uint64_t,int> ids;
vector<uint64_t> keys;
vector<vector<Edge>> adj;
vector<vector<int>> rev;
uint64_t edges=0;
int identify(uint64_t key){auto it=ids.find(key);if(it!=ids.end())return it->second;
 int i=keys.size();ids[key]=i;keys.push_back(key);adj.emplace_back();rev.emplace_back();return i;}
void insertedge(uint64_t a,uint64_t b,uint64_t c,int cost){
 int from=identify((a<<width)|b),to=identify((b<<width)|c);
 adj[from].push_back({to,cost});rev[to].push_back(from);edges++;
}
void generate(int initial,int state,int length,int cost,uint64_t a,uint64_t b,uint64_t c){
 if(abort_generation)return;
 if(++nodes>cap){abort_generation=true;return;}
 if(length==width){
   int total=cost,last=state;
   for(int j=0;j<3;j++){int d=(initial>>(3*j))&7;total+=stepcost[last][d];last=(last>>3)|(d<<6);}
   if(total<=budget)insertedge(a,b,c,total);
   return;
 }
 for(int d=0;d<8;d++){
  int ncost=cost+stepcost[state][d];if(ncost>budget)continue;
  generate(initial,(state>>3)|(d<<6),length+1,ncost,
           a|((uint64_t(d)&1)<<length),b|((uint64_t(d>>1)&1)<<length),c|((uint64_t(d>>2)&1)<<length));
  if(abort_generation)return;
 }
}
int main(int argc,char**argv){
 if(argc>1)width=atoi(argv[1]);if(argc>2)cap=strtoull(argv[2],nullptr,10);
 if(width<3||width>30)return 2;
 auto started=chrono::steady_clock::now();
 for(int z=0;z<4096;z++){
  auto b=[z](int i){return (z>>i)&1;};
  int reward=b(5)+!(b(5)||b(9)||b(6))
    +(b(5)&&(!(b(9)||b(6))||!(b(1)||b(2))||!(b(4)||b(8))));
  int c0=0,c1=0;for(int i=0;i<3;i++){c0|=((z>>(4*i))&7)<<(3*i);c1|=((z>>(4*i+1))&7)<<(3*i);}
  slack28[z]=162-144*reward+rowpot[z&255]-rowpot[(z>>4)&255]+colpot[c0]-colpot[c1];
  if(slack28[z]<0){cerr<<"LOCAL CERTIFICATE FAIL patch="<<z<<endl;return 2;}
 }
 cout<<"LOCAL inequalities=4096 status=PASS"<<endl;
 // Literal ten-occupancy witnesses in C9 and C3 x C3, same encoded sets.
 const int A[5]={0,2,5,6,8},D[5]={0,1,3,4,7};
 for(int mode=0;mode<2;mode++){
  int da[9]={},dd[9]={},edges9=0;
  for(int a:A)for(int d:D){
   int difference=mode?((a%3-d%3+3)%3+3*((a/3-d/3+3)%3)):(a-d+9)%9;
   if(difference==0||difference==1||difference==3){
    edges9++;if(++da[a]>1||++dd[d]>1){cerr<<"BASE9 WITNESS FAIL"<<endl;return 2;}
   }
  }
  if(edges9!=5){cerr<<"BASE9 EDGE COUNT FAIL"<<endl;return 2;}
 }
 cout<<"BASE9 witnesses=2 cross_pairs=50 occupancy_each=10 status=PASS"<<endl;
 for(int st=0;st<512;st++)for(int d=0;d<8;d++){
  int z=0;for(int j=0;j<4;j++){int q=j<3?(st>>(3*j))&7:d;
    for(int i=0;i<3;i++)z|=((q>>i)&1)<<(4*i+j);}
  stepcost[st][d]=slack28[z];
 }
 for(int initial=0;initial<512&&!abort_generation;initial++){
  uint64_t a=0,b=0,c=0;
  for(int j=0;j<3;j++){int d=(initial>>(3*j))&7;a|=(d&1)<<j;b|=((d>>1)&1)<<j;c|=((d>>2)&1)<<j;}
  generate(initial,initial,3,0,a,b,c);
 }
 cout<<"GEN width="<<width<<" complete="<<!abort_generation<<" nodes="<<nodes<<" states="<<keys.size()<<" edges="<<edges
     <<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-started).count()<<endl;
 if(abort_generation){cout<<"RESULT UNKNOWN generation_cap"<<endl;return 3;}
 // Remove every edge outside a strongly connected component: a closed walk
 // never uses such an edge. Kosaraju with explicit stacks avoids recursion.
 int n=keys.size();vector<char>seen(n);vector<int>order;
 for(int r=0;r<n;r++)if(!seen[r]){
  seen[r]=1;vector<pair<int,int>>todo{{r,0}};
  while(!todo.empty()){int v=todo.back().first,j=todo.back().second;
   if(j==(int)adj[v].size()){order.push_back(v);todo.pop_back();continue;}
   todo.back().second++;int w=adj[v][j].to;if(!seen[w]){seen[w]=1;todo.push_back({w,0});}
  }
 }
 vector<int>component(n,-1),size;int comp=0;
 for(auto it=order.rbegin();it!=order.rend();it++)if(component[*it]<0){
  vector<int>todo{*it};component[*it]=comp;int count=0;
  while(!todo.empty()){int v=todo.back();todo.pop_back();count++;for(int w:rev[v])if(component[w]<0){component[w]=comp;todo.push_back(w);}}
  size.push_back(count);comp++;
 }
 uint64_t retained=0;vector<int>origins;
 for(int v=0;v<n;v++){
  vector<Edge>keep;for(auto e:adj[v])if(component[e.to]==component[v])keep.push_back(e);
  adj[v].swap(keep);retained+=adj[v].size();if(!adj[v].empty())origins.push_back(v);
 }
 cout<<"SCC components="<<comp<<" maximum="<<(size.empty()?0:*max_element(size.begin(),size.end()))<<" cyclic_states="<<origins.size()<<" retained_edges="<<retained<<endl;
 // Exact minimum-cost DP at each start, at exact length width. Cost is
 // nonnegative, so costs above budget are discarded without loss.
 uint64_t examined=0;vector<int>val(n,1000),nextval(n,1000),touched,nexttouched;
 for(int origin:origins){
  touched={origin};val[origin]=0;
  for(int length=1;length<=width;length++){
   nexttouched.clear();
   for(int v:touched){for(auto e:adj[v]){
    if(++examined>cap){cout<<"DP UNKNOWN transitions="<<examined<<endl;return 3;}
    int cost=val[v]+e.cost;if(cost>budget)continue;
    if(cost<nextval[e.to]){if(nextval[e.to]==1000)nexttouched.push_back(e.to);nextval[e.to]=cost;}
   }}
   for(int v:touched)val[v]=1000;
   val.swap(nextval);touched.swap(nexttouched);
   if(touched.empty())break;
  }
  if(val[origin]<=budget){cout<<"DP SAT origin="<<keys[origin]<<" cost="<<val[origin]<<" transitions="<<examined<<endl;return 1;}
  for(int v:touched)val[v]=1000;
 }
 cout<<"DP UNSAT transitions="<<examined<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-started).count()<<endl;
 return 0;
}
