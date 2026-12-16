#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using Mask=uint32_t;
int mod(int x){ x%=11; return x<0?x+11:x; }
int inv(int x){for(int y=1;y<11;y++)if(mod(x*y)==1)return y;assert(false);return 0;}
int pc(Mask x){return __builtin_popcount(x);}
using Triple=array<int,3>;
vector<Triple> triples, trans, affine;
Triple normal(Triple a,bool sc){Triple best={11,11,11};for(int d=1;d<=(sc?10:1);d++)for(int b=0;b<11;b++){Triple s;for(int j=0;j<3;j++)s[j]=mod(d*a[j]+b);sort(s.begin(),s.end());best=min(best,s);}return best;}
struct Case {
 vector<int> internal, outside; vector<vector<int>> profiles;
 array<array<int,11>,27> val{};
 array<array<Mask,11>,11> fibres{};
 uint64_t nodes=0, leaves=0, subsets=0, survivors=0;
 map<int,uint64_t> sizehist;
 set<Mask> done;
 int best=0;
 void grid(Triple A,Triple B,Triple C){
  int x=internal[0], y=internal[1],z=internal[2];
  int ia=inv(mod((x-y)*(x-z))),ib=inv(mod((y-x)*(y-z))),ic=inv(mod((z-x)*(z-y)));
  int i=0; fibres={};done.clear();
  for(int a:A)for(int b:B)for(int c:C){for(int t=0;t<11;t++){int v=mod(a*(t-y)*(t-z)*ia+b*(t-x)*(t-z)*ib+c*(t-x)*(t-y)*ic);val[i][t]=v;fibres[t][v]|=(1u<<i);}i++;}
  vector<int> rem(internal.begin()+3,internal.end()); dfs((1u<<27)-1,rem);
 }
 void dfs(Mask M,vector<int> rem){
  nodes++; if(pc(M)<5)return;
  int bestT=-1,bestU=28;
  for(int t:rem){array<int,11> counts;for(int j=0;j<11;j++)counts[j]=pc(M&fibres[t][j]);sort(counts.begin(),counts.end(),greater<int>());int u=counts[0]+counts[1]+counts[2];if(u<5)return;if(u<bestU){bestU=u;bestT=t;}}
  if(bestT<0 || bestU==pc(M)){ // best is minimum; all forms already satisfy the cap
   leaves++; for(Mask S=M;S;S=(S-1)&M)if(pc(S)>=5 && done.insert(S).second)process(S); return;
  }
  rem.erase(find(rem.begin(),rem.end(),bestT)); set<Mask> seen;
  for(auto a:triples){Mask m=M&(fibres[bestT][a[0]]|fibres[bestT][a[1]]|fibres[bestT][a[2]]);if(pc(m)>=5 && seen.insert(m).second)dfs(m,rem);}
 }
 bool assign(int k,int remain,vector<int>& weights,const vector<vector<int>>& groups,const vector<vector<int>>& inc,int cap){
  int n=weights.size();if(k==n)return remain==0;
  int hi=min(cap,remain-(n-k-1));
  for(int g:inc[k]){int used=0, future=0;for(int j:groups[g]){if(j<k)used+=weights[j];if(j>k)future++;}hi=min(hi,11-used-future);}
  int lo=max(1,remain-(n-k-1)*cap);
  for(int v=lo;v<=hi;v++){weights[k]=v;if(assign(k+1,remain-v,weights,groups,inc,cap))return true;}
  weights[k]=0;return false;
 }
 void process(Mask S){
  subsets++;sizehist[pc(S)]++;
  vector<int> idx; for(int i=0;i<27;i++)if(S>>i&1)idx.push_back(i);int m=idx.size();
  array<vector<vector<int>>,11> groups;array<int,11> levels{};
  for(int t=0;t<11;t++){for(int v=0;v<11;v++){vector<int> g;for(int j=0;j<m;j++)if(val[idx[j]][t]==v)g.push_back(j);if(!g.empty())groups[t].push_back(g);}levels[t]=groups[t].size();}
  for(int t:internal)if(levels[t]!=3)return;
  for(const auto& r:profiles){
   for(int ext=0;ext<(1<<outside.size());ext++){
    int cap=11;bool ok=true;vector<vector<int>> G;vector<vector<int>> inc(m);
    for(int t:internal)for(auto g:groups[t])G.push_back(g);
    for(int j=0;j<(int)outside.size();j++){
     int t=outside[j];if(ext>>j&1)cap=min(cap,r[j]);else {if(levels[t]!=r[j]){ok=false;break;}for(auto g:groups[t])G.push_back(g);}
    }
    if(!ok||cap*m<28)continue;
    for(int g=0;g<(int)G.size();g++)for(int j:G[g])inc[j].push_back(g);
    vector<int> weights(m);
    if(assign(0,28,weights,G,inc,cap)){
     survivors++; if(survivors<=10){cout<<"SURVIVOR m="<<m<<" ext="<<ext<<" r=";for(int q:r)cout<<q<<",";cout<<" vals/weights=";for(int j=0;j<m;j++)cout<<"("<<val[idx[j]][0]<<","<<val[idx[j]][1]<<","<<val[idx[j]][2]<<":"<<weights[j]<<")";cout<<"\n";}
    }
   }
  }
 }
 void run(vector<int> omit){outside=omit;for(int t=0;t<11;t++)if(find(omit.begin(),omit.end(),t)==omit.end())internal.push_back(t);
  if(omit.size()==1)profiles={{6}};else if(omit.size()==2)profiles={{4,5},{5,4}};else profiles={{4,4,4}};
  for(auto A:affine)for(auto B:trans)for(auto C:trans)grid(A,B,C);
  cout<<"omit=";for(int t:omit)cout<<t<<",";cout<<" grids="<<affine.size()*trans.size()*trans.size()<<" nodes="<<nodes<<" leaves="<<leaves<<" subsets="<<subsets<<" survivors="<<survivors<<" hist=";for(auto [k,v]:sizehist)cout<<k<<":"<<v<<",";cout<<"\n";
 }
};
int main(){for(int a=0;a<11;a++)for(int b=a+1;b<11;b++)for(int c=b+1;c<11;c++){Triple T={a,b,c};triples.push_back(T);if(normal(T,false)==T)trans.push_back(T);if(normal(T,true)==T)affine.push_back(T);}assert(trans.size()==15&&affine.size()==2);for(auto A:vector<vector<int>>{{0},{0,1},{0,1,2},{0,1,3}}){Case c;c.run(A);}}
