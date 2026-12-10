// Exact necessary-condition search. Reproduce: g++ -std=c++20 -O3 extended_actions71.cpp -o actions
// ./actions A6 D4 A5 C4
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
struct Ty {string name; vector<int> e; int d,r,c;};
vector<Ty>T; vector<int> gids; vector<int> hids; int N;
using E=array<int,100>;
uint64_t raw=0, gcount=0, surviving=0;
vector<int> g,h;
void add(string name, vector<int> e){sort(e.begin(),e.end()); int d=0; for(int x:e)d+=2*x+1;int c=1;while(c*(c+1)/2<d)++c;T.push_back({name,e,d,int(e.size()),c});}
void types(){for(int r=1;r<=60;r++){vector<int>a,b,d;for(int j=1;j<=r;j++){a.push_back(j);b.push_back(2*j-1);if(j<r)d.push_back(2*j-1);}d.push_back(r-1);add("A"+to_string(r),a);if(r>=2)add("B"+to_string(r),b);if(r>=3)add("C"+to_string(r),b);if(r>=4)add("D"+to_string(r),d);}add("G2",{1,5});add("F4",{1,5,7,11});add("E6",{1,4,5,7,8,11});add("E7",{1,5,7,9,11,13,17});add("E8",{1,7,11,13,17,19,23,29});}
int minrep(int j){auto &a=T[j];if(a.name=="G2")return 7;if(a.name=="F4")return 26;if(a.name=="E6")return 27;if(a.name=="E7")return 56;if(a.name=="E8")return 248;switch(a.name[0]){case 'A':return a.r+1;case 'B':return a.r==2?4:2*a.r+1;case 'C':case 'D':return 2*a.r;}abort();}
int defrep(int j){auto &a=T[j];switch(a.name[0]){case 'A':return a.r+1;case 'B':return 2*a.r+1;case 'C':case 'D':return 2*a.r;}return 1000000;}
int minreal(int j){auto&a=T[j];int r=a.r;char t=a.name[0];if(a.name=="G2")return 7;if(a.name=="F4")return 26;if(a.name=="E6")return 54;if(a.name=="E7")return 112;if(a.name=="E8")return 248;if(t=='A')return r==1?3:r==3?6:2*(r+1);if(t=='B')return 2*r+1;if(t=='C')return 4*r;if(t=='D')return 2*r;abort();}
int minsymp(int j){auto&a=T[j];int r=a.r;char t=a.name[0];if(a.name=="G2")return 14;if(a.name=="F4")return 52;if(a.name=="E6")return 54;if(a.name=="E7")return 56;if(a.name=="E8")return 496;if(t=='A')return r==1?2:2*(r+1);if(t=='B')return r==2?4:4*r+2;if(t=='C')return 2*r;if(t=='D')return 4*r;abort();}
bool allowed(int i,int j){auto&a=T[i];auto&b=T[j];char t=a.name[0];return b.d<=a.d-a.c && b.r<=a.r && minrep(j)<=defrep(i) && ((t!='B'&&t!='D')||minreal(j)<=defrep(i)) && (t!='C'||minsymp(j)<=defrep(i));}
void sharpen(){for(int i=0;i<int(T.size());i++){auto &a=T[i];char t=a.name[0];if(t!='A'&&t!='B'&&t!='C'&&t!='D')continue;if(a.d>48*49/2)continue;int R=a.r,V=defrep(i);vector<vector<int>> dp(R+1,vector<int>(V+1,-1000000));dp[0][0]=0;for(int j=0;j<int(T.size());j++)if(allowed(i,j)){auto &b=T[j];int m=minrep(j);for(int r=b.r;r<=R;r++)for(int v=m;v<=V;v++)dp[r][v]=max(dp[r][v],dp[r-b.r][v-m]+b.d);}int best=0;for(auto&row:dp)for(int x:row)best=max(best,x);a.c=max(a.c,a.d-best);}}
bool exp_in(int i,int e){return binary_search(T[i].e.begin(),T[i].e.end(),e);}
bool has_exp_support(int j){for(int e:T[j].e)if(none_of(g.begin(),g.end(),[&](int i){return allowed(i,j)&&exp_in(i,e);}))return false;return true;}
bool feasible(){if(h.empty())return g.size()==1;int m=h.size();if(m>=32)abort();uint32_t all=(1u<<m)-1; vector<vector<uint32_t>> opts;vector<int> maxcov;
 for(int i:g){uint32_t possible=0;for(int j=0;j<m;j++)if(allowed(i,h[j]))possible|=1u<<j;if(!possible)return false;vector<uint32_t> v;int maxc=0;for(uint32_t s=possible;s;s=(s-1)&possible){int d=0,r=0,mr=0;for(uint32_t p=s;p;p&=p-1){int j=countr_zero(p);d+=T[h[j]].d;r+=T[h[j]].r;mr+=minrep(h[j]);}if(d<=T[i].d-T[i].c&&r<=T[i].r&&mr<=defrep(i)){v.push_back(s);maxc=max(maxc,popcount(s));}}if(v.empty())return false; vector<uint32_t> maximal;for(auto a:v){bool dom=false;for(auto b:v)if(a!=b&&(a&b)==a){dom=true;break;}if(!dom)maximal.push_back(a);}opts.push_back(move(maximal));maxcov.push_back(maxc);}
 if(accumulate(maxcov.begin(),maxcov.end(),0)<int(g.size()+h.size()-1))return false;
 sort(opts.begin(),opts.end(),[](auto&a,auto&b){return a.size()<b.size();});vector<uint32_t> suffix(opts.size()+1,0);for(int i=int(opts.size())-1;i>=0;i--){suffix[i]=suffix[i+1];for(auto s:opts[i])suffix[i]|=s;}
 function<bool(int,uint32_t,vector<uint32_t>)> dfs=[&](int i,uint32_t cov,vector<uint32_t> cs){if((cov|suffix[i])!=all)return false;if(i==int(opts.size()))return cov==all&&cs.size()==1;for(auto s:opts[i]){uint32_t a=s;vector<uint32_t> ns;for(auto b:cs)if(a&b)a|=b;else ns.push_back(b);ns.push_back(a);if(dfs(i+1,cov|s,move(ns)))return true;}return false;};return dfs(0,0,{});}
void output(){++surviving;for(int i:g)cout<<T[i].name<<' ';cout<<"/ ";for(int i:h)cout<<T[i].name<<' ';cout<<endl;}
void hs(E&rem,int st,const vector<int>&avail){int top=0;for(int e=99;e>=1;e--)if(rem[e]){top=e;break;}if(!top){++raw;if(feasible())output();return;}for(int p=st;p<int(avail.size());p++){int j=avail[p];if(T[j].e.back()!=top)continue;bool ok=true;for(int e:T[j].e){if(--rem[e]<0)ok=false;}if(ok){h.push_back(j);hs(rem,p,avail);h.pop_back();}for(int e:T[j].e)++rem[e];}}
void gs(E&exps,const E&target,int budget,int st){++gcount;bool ok=true;E rem{};for(int e=1;e<100;e++){rem[e]=exps[e]-target[e];if(rem[e]<0)ok=false;}if(ok){vector<int>avail;for(int j:hids)if(has_exp_support(j))avail.push_back(j);hs(rem,0,avail);}for(int p=st;p<int(gids.size());p++){int j=gids[p];if(T[j].c>budget)continue;g.push_back(j);for(int e:T[j].e)++exps[e];gs(exps,target,budget-T[j].c,p);for(int e:T[j].e)--exps[e];g.pop_back();}}
int main(int argc,char**argv){types();sharpen();for(int k=1;k<argc;k++){int t=-1;for(int i=0;i<int(T.size());i++)if(T[i].name==argv[k])t=i;assert(t>=0);N=T[t].d;assert(N<=48);gids.clear();hids.clear();for(int i=0;i<int(T.size());i++)if(T[i].c<=N){hids.push_back(i);if(T[i].name!="A1")gids.push_back(i);}sort(hids.begin(),hids.end(),[](int a,int b){auto&x=T[a];auto&y=T[b];return make_tuple(x.e.back(),x.r,x.name)>make_tuple(y.e.back(),y.r,y.name);});sort(gids.begin(),gids.end(),[](int a,int b){return T[a].name<T[b].name;});raw=gcount=surviving=0;E exps{},target{};for(int e:T[t].e)++target[e];cout<<"TARGET "<<argv[k]<<' '<<N<<endl;gs(exps,target,N,0);cout<<"G lists "<<gcount<<" candidate H "<<raw<<" surviving "<<surviving<<endl;}}
