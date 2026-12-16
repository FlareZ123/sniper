// Exact orbit-quotient weighted set cover for odd-prime automorphisms of M5.
// Build: g++ -O3 -std=c++17 odd_prime_symmetry_agent42.cpp -o symmetry
// Run: for c in 7 5 333 33 3; do ./symmetry "$c" 30000000 || exit; done
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using U=__uint128_t;
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int first(U x){uint64_t a=(uint64_t)x;return a?__builtin_ctzll(a):64+__builtin_ctzll((uint64_t)(x>>64));}
U bit(int i){return U(1)<<i;}
struct Search{
 int n; vector<int>w;vector<U> row,col;U full;uint64_t nodes=0;vector<int>chosen,answer; int mode=0;chrono::steady_clock::time_point start; long long maxnodes;
 int weight(U b) {int s=0;while(b){int i=first(b);b&=b-1;s+=w[i];}return s;}
 bool dfs(U left,U avail,int budget){
  ++nodes;if(nodes>maxnodes)throw 1;
  if(!left){answer=chosen;return true;}if(budget<=0)return false;
  if(weight(left)>6*budget)return false;
  // discard too-expensive or useless choices, and gather maximum weighted gain per cost
  U a=avail;int maxg[8]={};while(a){int j=first(a);a&=a-1;U p=col[j]&left;if(w[j]>budget||!p)avail&=~bit(j);else maxg[w[j]]=max(maxg[w[j]],weight(p));}
  // unbounded knapsack relaxation: even pretending cover sets have disjoint gains
  int cap[50]={};for(int b=1;b<=budget;++b){cap[b]=cap[b-1];for(int c=1;c<=7&&c<=b;++c)cap[b]=max(cap[b],cap[b-c]+maxg[c]);}if(cap[budget]<weight(left))return false;
  // select most constrained uncovered row, greedily build a feasible integral dual
  int best=-1,nb=100;vector<pair<int,int>> rr;U l=left;
  while(l){int i=first(l);l&=l-1;int d=pc(row[i]&avail);if(!d)return false;if(d<nb||(d==nb&&w[i]>w[best])){nb=d;best=i;}rr.push_back({d,i});}
  if(nb>1){
   sort(rr.begin(),rr.end(),[&](auto x,auto y){if(x.first!=y.first)return x.first<y.first;return w[x.second]>w[y.second];});
   // scale by 12, for denser dual. All exact integers; allow nonnegative weights on uncovered rows.
   for(int pass=0;pass<2;++pass){int residual[128];for(int j=0;j<n;++j)residual[j]=12*w[j];int total=0;
    if(pass==1)reverse(rr.begin(),rr.end());
    for(auto [d,i]:rr){U b=row[i]&avail;int t=1000;while(b){int j=first(b);b&=b-1;t=min(t,residual[j]);}if(t){total+=t;if(total>12*budget)return false;b=row[i]&avail;while(b){int j=first(b);b&=b-1;residual[j]-=t;}}}
   }
  }
  vector<pair<int,int>> cand;U q=row[best]&avail;while(q){int j=first(q);q&=q-1;cand.push_back({-weight(col[j]&left)*420/w[j],j});}sort(cand.begin(),cand.end());
  for(auto [g,j]:cand){avail&=~bit(j);chosen.push_back(j);if(dfs(left&~col[j],avail,budget-w[j]))return true;chosen.pop_back();}
  return false;
 }
 Search(vector<vector<int>> orbit,vector<int> masks){n=orbit.size();assert(n<=128);w.resize(n);row.resize(n);col.resize(n);int own[252];for(int i=0;i<n;++i){w[i]=orbit[i].size();for(int j:orbit[i])own[j]=i;}
 for(int i=0;i<252;++i)for(int j=0;j<252;++j)if(i==j||(i/126!=j/126&&!(masks[i%126]&masks[j%126]))){col[own[j]]|=bit(own[i]);row[own[i]]|=bit(own[j]);}full=n==128?~U(0):(bit(n)-1);
 }
};
int main(int argc,char**argv){string spec=argc>1?argv[1]:"333";long long cap=argc>2?stoll(argv[2]):1000000000;vector<int>p(9),v; iota(p.begin(),p.end(),0);int off=0;for(char c:spec){int k=c-'0';for(int j=0;j<k;++j)p[off+j]=off+(j+1)%k;off+=k;}for(int x=0;x<512;++x)if(__builtin_popcount(x)==4)v.push_back(x);int idx[512]={};for(int i=0;i<126;++i)idx[v[i]]=i;vector<vector<int>> O;bool used[252]={};for(int i=0;i<252;++i)if(!used[i]){vector<int>o;int j=i;while(!used[j]){used[j]=true;o.push_back(j);int y=0;for(int z=0;z<9;++z)if(v[j%126]>>z&1)y|=1<<p[z];j=126*(j/126)+idx[y];}O.push_back(o);}Search s(O,v);s.maxnodes=cap;cout<<"cycle="<<spec<<" quotient="<<s.n<<flush;try{bool b=s.dfs(s.full,s.full,49);cout<<" feasible="<<b<<" nodes="<<s.nodes<<'\n';if(b){for(int j:s.answer)for(int x:O[j])cout<<(x/126)<<":"<<v[x%126]<<" ";cout<<'\n';}}catch(int){cout<<" UNKNOWN nodes="<<s.nodes<<'\n';return 2;}}
