// Exact necessary-condition enumeration for simple group manifolds.
// g++ -std=c++20 -O3 actions85.cpp -o actions85
// ./actions85 A6 A7 B5 C5
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <set>
#include <tuple>
#include <string>
#include <vector>
using namespace std;
constexpr int MAXE=512;
struct Ty {string name; vector<int> e; int d,r,c,minrep,defrep; bool symp;};
vector<Ty>T; vector<int> gids,hids; int N, R; int targetid;
using E=array<int,MAXE>;
uint64_t raw=0,gcount=0,surviving=0, optcount=0, dfsnodes=0;
vector<int> g,h;
void add(string name, vector<int> e,int minrep,int defrep,bool symp=false){sort(e.begin(),e.end());int d=0;for(int x:e)d+=2*x+1;int c=1;while(c*(c+1)/2<d)++c;T.push_back({name,e,d,int(e.size()),c,minrep,defrep,symp});}
void types(int maxdim){
 // The general isometry bound c(c+1)/2>=dim G and c<=N imply
 // rank <=N (all classical dimension formulas are >=r(r+2)).
 for(int r=1;r<=maxdim;r++){vector<int>a,b,d;for(int j=1;j<=r;j++){a.push_back(j);b.push_back(2*j-1);if(j<r)d.push_back(2*j-1);}d.push_back(r-1);add("A"+to_string(r),a,r+1,r+1,r==1);if(r>=2)add("B"+to_string(r),b,r==2?4:2*r+1,r==2?4:2*r+1,r==2);if(r>=3)add("C"+to_string(r),b,2*r,2*r,true);if(r>=4)add("D"+to_string(r),d,2*r,2*r);}
 add("G2",{1,5},7,0);add("F4",{1,5,7,11},26,0);add("E6",{1,4,5,7,8,11},27,0);add("E7",{1,5,7,9,11,13,17},56,0);add("E8",{1,7,11,13,17,19,23,29},248,0);
 T.erase(remove_if(T.begin(),T.end(),[&](const Ty&a){return a.c>maxdim;}),T.end());
}
// DP over rank and sum of minimum complex representation dimensions. The
// defining representation of a classical ambient factor is faithful on Lie
// algebra; on each irreducible tensor component, product of nontrivial
// factor dimensions >= their sum.  Exceptional ambients use rank alone.
// Bound dimensions of proper semisimple projected stabilizers from above.
void strengthen_costs(){
 for(auto &a:T){int cap=a.defrep?a.defrep:0;
   // Bitset of attainable total dimensions at most dim(G)-initial_c.
   int D=a.d-a.c; if(D<=0)continue;int words=(D+64)/64;
   vector<vector<vector<uint64_t>>> dp(a.r+1,vector<vector<uint64_t>>(cap+1,vector<uint64_t>(words)));
   dp[0][0][0]=1;
   for(int r=0;r<=a.r;r++)for(int s=0;s<=cap;s++){
     bool any=false;for(auto u:dp[r][s])any|=u!=0;if(!any)continue;
     for(const auto&b:T){int rr=r+b.r,ss=s+(cap?b.minrep:0);if(rr>a.r||ss>cap||b.d>D)continue;
       int q=b.d/64,t=b.d%64;
       for(int i=0;i<words-q;i++){uint64_t z=dp[r][s][i];if(!z)continue;dp[rr][ss][i+q]|=z<<t;if(t&&i+q+1<words)dp[rr][ss][i+q+1]|=z>>(64-t);}
     }
   }
   int best=0;for(int r=0;r<=a.r;r++)for(int s=0;s<=cap;s++)for(int d=D;d>best;--d)if((dp[r][s][d/64]>>(d%64))&1){best=d;break;}
   a.c=max(a.c,a.d-best);
 }
}
bool allowed(int i,int j){auto&a=T[i];auto&b=T[j];return b.d<=a.d-a.c&&b.r<=a.r&&(!a.defrep||b.minrep<=a.defrep);}
bool exp_in(int i,int e){return binary_search(T[i].e.begin(),T[i].e.end(),e);}
bool has_exp_support(int j){for(int e:T[j].e)if(none_of(g.begin(),g.end(),[&](int i){return allowed(i,j)&&exp_in(i,e);}))return false;return true;}
// Each supported H occurrence needs a distinct G occurrence in each rational
// homotopy degree. An overapproximation of possible nonzero matrix entries is
// sufficient: a full-rank matrix necessarily contains a nonzero maximal minor.
bool matching(const vector<uint64_t>&edges,int right){vector<int>owner(right,-1);function<bool(int,uint64_t&)>aug=[&](int x,uint64_t&seen){for(uint64_t a=edges[x]&~seen;a;a&=a-1){int y=countr_zero(a);if(seen&(1ull<<y))continue;seen|=1ull<<y;if(owner[y]<0||aug(owner[y],seen)){owner[y]=x;return true;}}return false;};for(int x=0;x<(int)edges.size();x++){uint64_t seen=0;if(!aug(x,seen))return false;}return true;}
E target{};
vector<int> degrees,targetDegrees;
// Necessary local coverage: every occurrence of an exponent not available
// in the global target cokernel must be covered by projected H occurrences.
// This relaxed local search permits arbitrary repeated simple H types.
bool localCoverage(int i){
 const auto&a=T[i]; E need{}; vector<int> required; for(int e:a.e)++need[e];for(int e=1;e<MAXE;e++){need[e]=max(0,need[e]-target[e]);if(need[e])required.push_back(e);}
 vector<int> avail; for(int j=0;j<(int)T.size();j++)if(allowed(i,j))avail.push_back(j);
 function<bool(int,int,int)>dfs=[&](int dim,int rank,int cap){
   int e=0;for(int k:required)if(need[k]>0)e=k;if(!e)return true;
   for(int j:avail){auto&b=T[j];if(b.d>dim||b.r>rank||(a.defrep&&b.minrep>cap)||!exp_in(j,e))continue;
    for(int k:b.e)--need[k]; if(dfs(dim-b.d,rank-b.r,cap-b.minrep))return true; for(int k:b.e)++need[k];}
   return false;
 };
 return dfs(a.d-a.c,a.r,a.defrep);
}
struct Opt{uint64_t s;vector<pair<int,int>> deficit;};
bool feasible(){
 if(h.empty())return g.size()==1;
 const int m=h.size(),n=g.size();assert(m<63&&n<63);
 uint64_t all=(1ull<<m)-1;
 // A1 and C-type counts are balanced by pi4 and pi5 torsion for SU(N>=4)
 // and Spin(2N+1>=7); differ by 1 for Sp(N>=2). Other targets skip.
 int symG=0,symH=0;for(int i:g)symG+=T[i].symp;for(int j:h)symH+=T[j].symp;
 bool torsionTest=(T[targetid].name[0]=='A'&&T[targetid].r>=3)||(T[targetid].name[0]=='B'&&T[targetid].r>=3)||T[targetid].symp;
 if(torsionTest&&symG-symH!=(T[targetid].symp?1:0))return false;
 vector<vector<Opt>> opts(n);vector<uint64_t> possible(n);vector<int> maxcov(n);
 for(int ii=0;ii<n;ii++){int i=g[ii];uint64_t poss=0;for(int j=0;j<m;j++)if(allowed(i,h[j]))poss|=1ull<<j;if(!poss)return false;possible[ii]=poss;
   vector<uint64_t> good;
   // Enumerate all permitted supports. At this stage m<=target rank-1.
   for(uint64_t s=poss;s;s=(s-1)&poss){int d=0,r=0,mr=0;E count{};for(uint64_t p=s;p;p&=p-1){int j=countr_zero(p);d+=T[h[j]].d;r+=T[h[j]].r;mr+=T[h[j]].minrep;for(int e:T[h[j]].e)++count[e];}
     if(d>T[i].d-T[i].c||r>T[i].r||(T[i].defrep&&mr>T[i].defrep))continue;
     bool ok=true;vector<pair<int,int>> deficit;
     for(int k=0;k<(int)T[i].e.size();){int e=T[i].e[k],u=k;while(k<(int)T[i].e.size()&&T[i].e[k]==e)++k;int b=max(0,k-u-count[e]);if(b>target[e]){ok=false;break;}if(b)deficit.push_back({e,b});}
     if(!ok)continue;
     assert(!deficit.empty());
     good.push_back(s);opts[ii].push_back({s,move(deficit)});
   }
   if(good.empty())return false;
   vector<Opt> maximal;for(auto &a:opts[ii]){bool dom=false;for(auto b:good)if(a.s!=b&&(a.s&b)==a.s){dom=true;break;}if(!dom){maxcov[ii]=max(maxcov[ii],popcount(a.s));maximal.push_back(move(a));}}
   opts[ii]=move(maximal);optcount+=opts[ii].size();
 }
 if(accumulate(maxcov.begin(),maxcov.end(),0)<n+m-1)return false;
 // Per-degree rational Hall matching; first use union of all permitted supports.
 auto allMatch=[&](const vector<uint64_t>&support){
   for(int e:degrees){vector<int> gs,hs;for(int i=0;i<n;i++)for(int f:T[g[i]].e)if(f==e)gs.push_back(i);for(int j=0;j<m;j++)for(int f:T[h[j]].e)if(f==e)hs.push_back(j);if(hs.empty())continue;assert(gs.size()<63);vector<uint64_t> ed;for(int j:hs){uint64_t s=0;for(int q=0;q<(int)gs.size();q++)if(support[gs[q]]&(1ull<<j))s|=1ull<<q;ed.push_back(s);}if(!matching(ed,gs.size()))return false;}
   if(torsionTest){vector<int>gs,hs;for(int i=0;i<n;i++)if(T[g[i]].symp)gs.push_back(i);for(int j=0;j<m;j++)if(T[h[j]].symp)hs.push_back(j);vector<uint64_t>ed;for(int j:hs){uint64_t s=0;for(int q=0;q<(int)gs.size();q++)if(support[gs[q]]&(1ull<<j))s|=1ull<<q;ed.push_back(s);}if(!matching(ed,gs.size()))return false;}
   return true;};
 vector<uint64_t> united(n);for(int i=0;i<n;i++)for(auto&a:opts[i])united[i]|=a.s;
 if(!allMatch(united))return false;
 vector<int> order(n);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int i,int j){return opts[i].size()<opts[j].size();});
 vector<uint64_t> suffix(n+1);for(int k=n-1;k>=0;k--)suffix[k]=suffix[k+1]|united[order[k]];
 E deficits{};vector<uint64_t> chosen=united;
 function<bool(int,uint64_t,vector<uint64_t>)> dfs=[&](int k,uint64_t cov,vector<uint64_t> cs){++dfsnodes;if((cov|suffix[k])!=all)return false;if(k==n)return cov==all&&cs.size()==1&&allMatch(chosen);
  int i=order[k];for(auto&a:opts[i]){bool ok=true;for(auto[e,v]:a.deficit)if(deficits[e]+v>target[e]){ok=false;break;}if(!ok)continue;for(auto[e,v]:a.deficit)deficits[e]+=v;chosen[i]=a.s;uint64_t u=a.s;vector<uint64_t> ns;for(auto b:cs)if(u&b)u|=b;else ns.push_back(b);ns.push_back(u);if(dfs(k+1,cov|a.s,move(ns)))return true;for(auto[e,v]:a.deficit)deficits[e]-=v;}chosen[i]=united[i];return false;};
 return dfs(0,0,{});
}
void output(){++surviving;for(int i:g)cout<<T[i].name<<' ';cout<<"/ ";for(int i:h)cout<<T[i].name<<' ';cout<<endl;}
void hs(E&rem,int st,const vector<int>&avail){int top=0;for(int e=MAXE-1;e>=1;e--)if(rem[e]){top=e;break;}if(!top){++raw;if(feasible())output();return;}for(int p=st;p<(int)avail.size();p++){int j=avail[p];if(T[j].e.back()!=top)continue;bool ok=true;for(int e:T[j].e){if(--rem[e]<0)ok=false;}if(ok){h.push_back(j);hs(rem,p,avail);h.pop_back();}for(int e:T[j].e)++rem[e];}}
void gs(E&exps,int budget,int st){++gcount;bool ok=true;for(int e:targetDegrees)if(exps[e]<target[e]){ok=false;break;}if(ok){E rem{};for(int e=1;e<MAXE;e++)rem[e]=exps[e]-target[e];vector<int>avail;for(int j:hids)if(has_exp_support(j))avail.push_back(j);degrees.clear();for(int e=1;e<MAXE;e++)if(rem[e])degrees.push_back(e);hs(rem,0,avail);}if((int)g.size()>=R)return;
 for(int p=st;p<(int)gids.size();p++){int j=gids[p];if(T[j].c>budget)continue;g.push_back(j);for(int e:T[j].e)++exps[e];gs(exps,budget-T[j].c,p);for(int e:T[j].e)--exps[e];g.pop_back();}}
int main(int argc,char**argv){int maxdim=0;for(int k=1;k<argc;k++){string s=argv[k];int r=stoi(s.substr(1));int d=s[0]=='A'?r*(r+2):s[0]=='D'?r*(2*r-1):s[0]=='B'||s[0]=='C'?r*(2*r+1):s=="G2"?14:s=="F4"?52:s=="E6"?78:s=="E7"?133:248;maxdim=max(maxdim,d);}assert(maxdim<=200);types(maxdim);strengthen_costs();for(int k=1;k<argc;k++){int t=-1;for(int i=0;i<(int)T.size();i++)if(T[i].name==argv[k])t=i;assert(t>=0);targetid=t;N=T[t].d;R=T[t].r;gids.clear();hids.clear();target.fill(0);targetDegrees.clear();for(int e:T[t].e)++target[e];for(int e=1;e<MAXE;e++)if(target[e])targetDegrees.push_back(e);for(int i=0;i<(int)T.size();i++)if(T[i].c<=N && T[i].name!="A1" && localCoverage(i))gids.push_back(i);
 hids.clear();for(int i=0;i<(int)T.size();i++)hids.push_back(i);
 sort(hids.begin(),hids.end(),[](int a,int b){auto&x=T[a];auto&y=T[b];return make_tuple(x.e.back(),x.r,x.name)>make_tuple(y.e.back(),y.r,y.name);});sort(gids.begin(),gids.end(),[](int a,int b){return T[a].name<T[b].name;});raw=gcount=surviving=optcount=dfsnodes=0;E exps{};target.fill(0);for(int e:T[t].e)++target[e];cout<<"TARGET "<<argv[k]<<' '<<N<<" rank "<<R<<" ambient types "<<gids.size()<<endl;gs(exps,N,0);cout<<"G lists "<<gcount<<" candidate H "<<raw<<" surviving "<<surviving<<" max-options "<<optcount<<" support nodes "<<dfsnodes<<endl;}}
