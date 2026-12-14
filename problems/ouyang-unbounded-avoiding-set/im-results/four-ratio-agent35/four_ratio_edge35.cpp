// Agent35 separate endpoint-capacity variant: candidate edges respect known
// neighbors, and all 15 target subsets satisfy their required-edge capacities.
// Earlier executed variants and receipts remain unchanged.
// Extra sound cut: each actual middle b of a,b,3b-2a has r_b>=3delta,
// by Agent129 manuscript 939875e311b67ebb564ea6cad68a629366826b27.
// This source is separate from the completed 27..46 pilots.
// Agent35 bounded four-target efficiency search, adapted from A92's exact
// degree-sum solver blob 8ece70b08ae5ecfee4f6aa025ae689bf35a254f6.
// Purpose: cyclic Q27..73, exact violating total occupancy, all labels >=delta+1 edges,
// no order-three label pair. These are sound reductions for violating Q^2/delta>=729.
// Every UNKNOWN is retained; no node-limited run proves nonexistence.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <fstream>
#include <sstream>
#include <functional>
#include <string>
#include <vector>
using namespace std;using U=__uint128_t;
inline U bit(int i){return U(1)<<i;}inline int pop(U b){return __builtin_popcountll((uint64_t)b)+__builtin_popcountll((uint64_t)(b>>64));}inline int low(U b){return (uint64_t)b?__builtin_ctzll((uint64_t)b):64+__builtin_ctzll((uint64_t)(b>>64));}
struct State{U one[2],zero[2];};
int n,k,need,minrep,req[128],reqsum;U all,nb[2][128];vector<int>S;int addtab[128][128],negtab[128];
int sub(int a,int b){return addtab[a][negtab[b]];}long long nodes,lim=1000000000;bool aborted;State witness;auto start=chrono::steady_clock::now();
inline bool fix(State &z,int t,U one,U zero){if((one&z.zero[t])||(zero&z.one[t])||(one&zero))return false;z.one[t]|=one;z.zero[t]|=zero;return true;}
// all occupied neighbors are at most one; occupied and paired vertices force all other neighbors out.
bool prop(State&z){while(1){State old=z;for(int t=0;t<2;t++){
 U m=all&~z.zero[t];while(m){int i=low(m);m&=m-1;U p=z.one[t^1]&nb[t][i];if(p&&(p&(p-1))){if(!fix(z,t,0,bit(i)))return false;}else if(p&&(z.one[t]&bit(i))){if(!fix(z,t^1,0,nb[t][i]&~p))return false;}}
 }
 int ones=pop(z.one[0])+pop(z.one[1]);int zeros=pop(z.zero[0])+pop(z.zero[1]);if(ones>need||2*n-zeros<need||pop(z.one[0])>need/2||pop(z.zero[1])>n-(need-need/2))return false;
 if(ones==need){if(!fix(z,0,0,all&~z.one[0])||!fix(z,1,0,all&~z.one[1]))return false;}
 if(2*n-zeros==need){if(!fix(z,0,all&~z.zero[0],0)||!fix(z,1,all&~z.zero[1],0))return false;}
 if(pop(z.one[0])==need/2){if(!fix(z,0,0,all&~z.one[0]))return false;}
 // An actual edge cannot have another already occupied neighbor at either
 // endpoint.  For any label subset, its required edges use distinct vertices
 // on each side.  A union of available endpoints smaller than that total is
 // impossible; equality forces every endpoint in the union occupied.
 U avail[2][4]={{0,0,0,0},{0,0,0,0}};
 for(int v=0;v<k;v++){int s=S[v];U m=all&~z.zero[0];while(m){int i=low(m);m&=m-1;int j=sub(i,s);
  if(z.zero[1]&bit(j))continue;
  if((nb[0][i]&z.one[1]&~bit(j))||(nb[1][j]&z.one[0]&~bit(i)))continue;
  avail[0][v]|=bit(i);avail[1][v]|=bit(j);}}
 U unions[2][16]={{0},{0}};int required[16]={0};
 for(int mask=1;mask<(1<<k);mask++){int v=__builtin_ctz(mask),rest=mask&(mask-1);
  required[mask]=required[rest]+req[S[v]];
  for(int t=0;t<2;t++){unions[t][mask]=unions[t][rest]|avail[t][v];int count=pop(unions[t][mask]);
   if(count<required[mask])return false;
   if(count==required[mask]&&!fix(z,t,unions[t][mask],0))return false;}}
 if(z.one[0]==old.one[0]&&z.one[1]==old.one[1]&&z.zero[0]==old.zero[0]&&z.zero[1]==old.zero[1])return true;
 }}
struct Slot{U set;int side;bool active;};
// Free vertices adjacent to one fixed occupied vertex are in groups with at most one choice.
// A free-free edge conflicts if either endpoint has a fixed occupied neighbor.
// Disjoint complete bipartite slot conflicts give a valid upper bound.
int bound(const State&z,vector<Slot>&slots,int counts[2]){int ones=pop(z.one[0])+pop(z.one[1]);counts[0]=counts[1]=0;U free[2]={all&~(z.one[0]|z.zero[0]),all&~(z.one[1]|z.zero[1])};U active[2]={0,0};
 for(int t=0;t<2;t++){U m=z.one[t^1];while(m){int i=low(m);m&=m-1;U g=nb[t^1][i]&free[t];if(g){slots.push_back({g,t,true});active[t]|=g;counts[t]++;}}
 m=free[t]&~active[t];while(m){int i=low(m);m&=m-1;slots.push_back({bit(i),t,false});counts[t]++;}}
 int upper=ones+counts[0]+counts[1];if(upper<need)return upper;
 // Degree-sum necessary inequalities on the free induced graph. Each active
 // candidate has no further occupied free neighbors; an inactive has at most one.
 int edgecount=0;U mm=free[0];while(mm){int i=low(mm);mm&=mm-1;edgecount+=pop(nb[0][i]&free[1]);}
 int hist[2][2][6]={};for(const Slot&sl:slots){int d=6;U m=sl.set;while(m){int i=low(m);m&=m-1;d=min(d,pop(nb[sl.side][i]&free[sl.side^1]));}hist[sl.side][0][d]++;hist[sl.side][1][max(0,d-(sl.active?0:1))]++;}
 int pref[2][2][129]={};for(int t=0;t<2;t++)for(int j=0;j<2;j++){int q=0;for(int d=0;d<=5;d++)for(int h=0;h<hist[t][j][d];h++){pref[t][j][q+1]=pref[t][j][q]+d;q++;}}
 int rem=need-ones;bool feasible=false;int amin=max(0,rem-counts[1]),amax=min({counts[0],rem,need/2-pop(z.one[0])});for(int a=amin;a<=amax;a++){int b=rem-a;if(pref[0][1][a]+pref[1][0][b]<=edgecount&&pref[0][0][a]+pref[1][1][b]<=edgecount){feasible=true;break;}}if(!feasible)return need-1;
 // greedily pair slots with complete cross-conflict; any disjoint pairs yield upper bound.
 vector<U> common(slots.size());for(int i=0;i<counts[0];i++){U m=slots[i].set,cm=all;while(m){int a=low(m);m&=m-1;cm&=nb[0][a];}common[i]=cm;}
 vector<char>used(slots.size());for(int i=0;i<counts[0];i++)for(int j=counts[0];j<(int)slots.size();j++)if(!used[j]&&(slots[i].active||slots[j].active)&&!(slots[j].set&~common[i])){used[j]=1;upper--;break;}
 return upper;}
bool dfs(State z){if(++nodes>lim){aborted=true;return false;}if(!prop(z))return false;U free[2]={all&~(z.one[0]|z.zero[0]),all&~(z.one[1]|z.zero[1])};if(!free[0]&&!free[1]){if(pop(z.one[0])+pop(z.one[1])==need){witness=z;return true;}return false;}
 vector<Slot>slots;int counts[2];int upper=bound(z,slots,counts);if(upper<need)return false;
 // pick a constrained vertex, favor active candidates that exclude many free neighbors.
 int best=-1,side=-1,bscore=-1;for(int t=0;t<2;t++){U m=free[t];while(m){int i=low(m);m&=m-1;U near=nb[t][i];int o=pop(near&z.one[t^1]),f=pop(near&free[t^1]);int score=5*f+20*o+2*pop(near&z.zero[t^1]);if(o){int j=low(near&z.one[t^1]);score+=5*pop(nb[t^1][j]&free[t]);}if(score>bscore){bscore=score;best=i;side=t;}}}
 State p=z,q=z;p.one[side]|=bit(best);q.zero[side]|=bit(best);if(dfs(p))return true;if(aborted)return false;return dfs(q);}

struct Group {
 vector<int> factors, bases; int n;
 Group(vector<int> f):factors(move(f)),n(1){for(int d:factors){bases.push_back(n);n*=d;}for(int a=0;a<n;a++)for(int b=0;b<n;b++){int A=a,B=b,out=0,base=1;for(int z:factors){out+=((A%z+B%z)%z)*base;A/=z;B/=z;base*=z;}addtab[a][b]=out;if(!out)negtab[a]=b;}}
 int mul(int a,int d){int out=0;while(d){if(d&1)out=addtab[out][a];a=addtab[a][a];d>>=1;}return out;}
 bool central(const vector<int>&s){U seen=1;int k=s.size();for(int i=0;i<k;i++)for(int j=0;j<k;j++)if(i!=j){int x=sub(s[i],s[j]);U b=bit(x);if(seen&b)return false;seen|=b;}
  for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)for(int p=0;p<k;p++)if(p!=i&&p!=j)for(int q=p+1;q<k;q++)if(q!=i&&q!=j){int x=sub(addtab[s[i]][s[j]],addtab[s[p]][s[q]]);U b=bit(x);if(seen&b)return false;seen|=b;}return true;
 }
 void autorec(int at,vector<int>&imgs,vector<vector<int>>&autos){if(at==(int)factors.size()){vector<int>phi(n);U seen=0;for(int a=0;a<n;a++){int x=a,b=0;for(int j=0;j<(int)factors.size();j++){b=addtab[b][mul(imgs[j],x%factors[j])];x/=factors[j];}if(seen&bit(b))return;seen|=bit(b);phi[a]=b;}autos.push_back(move(phi));return;}
  for(int x=0;x<n;x++)if(mul(x,factors[at])==0){imgs.push_back(x);autorec(at+1,imgs,autos);imgs.pop_back();}}
 vector<vector<int>> automorphisms(){vector<vector<int>>a;vector<int>imgs;autorec(0,imgs,a);return a;}
};
uint64_t code(vector<int> v){sort(v.begin(),v.end());uint64_t z=0;for(int x:v)z=(z<<7)|x;return z;}
void enumgroups(int rem,int minf,vector<int>&parts,vector<vector<int>>&out){if(rem==1){out.push_back(parts);return;}for(int d=minf;d<=rem;d++)if(rem%d==0&&(parts.empty()||d%parts.back()==0)){parts.push_back(d);enumgroups(rem/d,d,parts,out);parts.pop_back();}}
string tag(const vector<int>&f){string s;for(int x:f){if(!s.empty())s+=",";s+=to_string(x);}return s;}
void census(int lo,int hi){for(int N=lo;N<=hi;N++){vector<vector<int>>groups;vector<int>parts;enumgroups(N,2,parts,groups);for(auto factors:groups){Group g(factors);uint64_t total=0,orbits=0;unordered_set<uint64_t>seen;vector<vector<int>>autos;for(int a=1;a<N;a++)for(int b=a+1;b<N;b++)for(int c=b+1;c<N;c++){if(!g.central({0,a,b,c}))continue;for(int d=c+1;d<N;d++){vector<int>s={0,a,b,c,d};if(!g.central(s))continue;total++;if(seen.count(code(s)))continue;if(autos.empty())autos=g.automorphisms();++orbits;for(auto &phi:autos)for(int u:s){vector<int>v;for(int x:s)v.push_back(phi[sub(x,u)]);seen.insert(code(v));}cout<<tag(factors);for(int x:s)cout<<" "<<x;cout<<"\n";}}assert(seen.size()==total);cerr<<tag(factors)<<" total="<<total<<" orbits="<<orbits<<" aut="<<autos.size()<<endl;}}}
int solve(vector<int>f,vector<int>s,long long cap){Group g(f);n=g.n;assert(n>=27&&n<=73&&s.size()==4&&s[0]==0&&g.central(s));S=s;all=bit(n)-1;need=n+n*n/729+1;k=4;minrep=n*n/729+2;
 for(int i=0;i<n;i++)req[i]=0;
 for(int t:S)req[t]=minrep;
 for(int a:S)for(int b:S)if(a!=b){int c=sub(g.mul(b,3),g.mul(a,2));
   if(c!=a&&c!=b&&find(S.begin(),S.end(),c)!=S.end())req[b]=max(req[b],3*(need-n));}
 reqsum=0;for(int t:S)reqsum+=req[t];
 lim=cap;nodes=0;aborted=false;start=chrono::steady_clock::now();for(int i=0;i<n;i++){nb[0][i]=nb[1][i]=0;for(int t:S){nb[0][i]|=bit(sub(i,t));nb[1][i]|=bit(addtab[i][t]);}}State z={{1,1},{0,0}};bool yes=(2*reqsum<=need)&&dfs(z);cout<<tag(f);for(int t:S)cout<<" "<<t;cout<<" result="<<(yes?"SAT":aborted?"UNKNOWN":"UNSAT")<<" nodes="<<nodes<<" required_edges="<<reqsum<<" secs="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;if(yes){assert(pop(witness.one[0])+pop(witness.one[1])==need);for(int t=0;t<2;t++)for(int i=0;i<n;i++)if(witness.one[t]&bit(i))assert(pop(nb[t][i]&witness.one[t^1])<=1);for(int t=0;t<2;t++){for(int i=0;i<n;i++)if(witness.one[t]&bit(i))cout<<i<<",";cout<<endl;}}return yes?1:aborted?3:0;}

int main(int argc,char**argv){
 if(argc==8&&string(argv[1])=="one"){
  int N=atoi(argv[2]);vector<int>s={atoi(argv[3]),atoi(argv[4]),atoi(argv[5]),atoi(argv[6])};
  return solve({N},s,atoll(argv[7]));
 }
 int lo=argc>1?atoi(argv[1]):27,hi=argc>2?atoi(argv[2]):73;
 long long cap=argc>3?atoll(argv[3]):2000000LL;
 assert(lo>=27&&hi<=73&&lo<=hi);
 long long ntotal=0,nunknown=0,ncases=0;
 for(int N=lo;N<=hi;N++){
  int delta=N*N/729+1;
  if(129*delta>13*N){cerr<<"DENSITY n="<<N<<" delta="<<delta<<" excluded=1\n";continue;}
  Group g({N});unordered_set<uint64_t>seen;auto aut=g.automorphisms();
  long long cases=0,skip3=0,ns=0,nun=0;
  vector<vector<int>> todo;
  for(int a=1;a<N;a++)for(int b=a+1;b<N;b++)for(int c=b+1;c<N;c++){
   vector<int>s={0,a,b,c};if(!g.central(s))continue;
   if(seen.count(code(s)))continue;
   for(auto &phi:aut)for(int u:s){vector<int>v;for(int x:s)v.push_back(phi[sub(x,u)]);seen.insert(code(v));}
   bool order3=false;for(int i=0;i<4;i++)for(int j=0;j<i;j++)if(g.mul(sub(s[i],s[j]),3)==0)order3=true;
   if(order3){skip3++;continue;}
   todo.push_back(s);
  }
  for(auto s:todo){
   int result=solve({N},s,cap);cases++;ns+=nodes;
   if(result==1){cerr<<"COUNTEREXAMPLE_FOUND n="<<N<<"\n";return 1;}
   if(result==3)nun++;
  }
  ncases+=cases;ntotal+=ns;nunknown+=nun;
  cerr<<"SUMMARY n="<<N<<" delta="<<delta<<" tested="<<cases<<" order3_excluded="<<skip3<<" nodes="<<ns<<" unknown="<<nun<<"\n";
 }
 cerr<<"TOTAL tested="<<ncases<<" nodes="<<ntotal<<" unknown="<<nunknown<<"\n";
 return nunknown?3:0;
}



