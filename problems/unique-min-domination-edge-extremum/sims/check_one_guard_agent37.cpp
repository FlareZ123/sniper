// Independent finite diagnostics for the one-left-guard extremal theorem.
// g++ -O3 -std=c++17 -Wall -Wextra -pedantic check_one_guard.cpp -o check
// Enumerate private rectangles obeying the elementary two-guard exchange tests,
// then common columns and guard edges, restricted to putative violations.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint32_t;
int pc(Mask x){return __builtin_popcount(x);}
struct Rect{int g,miss; vector<Mask> col; Mask clean;};
vector<Rect> rects(int p,int q){
  vector<Rect> out; Mask all=(1u<<p)-1;
  for(Mask raw=0; raw<(1u<<(p*q)); ++raw){
    vector<Mask> C(q);vector<int> row(p);Mask support=0; bool empty=false;
    for(int j=0;j<q;++j){ C[j]=(raw>>(j*p))&all;support|=C[j];empty|=!C[j];for(int i=0;i<p;++i)row[i]+=int((C[j]>>i)&1); }
    if(empty&&support!=all)continue;
    bool isolated=false;for(auto c:C)if(pc(c)==1&&row[__builtin_ctz(c)]==1)isolated=true;
    if(isolated)continue;
    for(int g=0;g<=1;++g){if(g&&(empty||support!=all))continue;out.push_back({g,pc(raw),C,all^support});}
  }
  return out;
}
struct Search{
 int b,p,s,qtot,k,n;vector<int> q;vector<vector<Rect>> opts;vector<const Rect*> chosen;vector<int> B;vector<Mask> M;Mask all;long long partial=0,local=0,nonunique=0;
 Search(int p_,vector<int> q_,vector<int> B_):b(q_.size()),p(p_),s(B_.size()),qtot(0),k(b+1),q(q_),B(B_),all((1u<<p)-1){for(int j:q){qtot+=j;opts.push_back(rects(p,j));} n=1+b+p+qtot+s;chosen.resize(b);M.resize(s);assert(n<32);}
 // Direct size-k dominance search: any smaller dominating set extends to a different size-k set.
 bool other_dom(){
   vector<Mask> N(n);for(int i=0;i<n;++i)N[i]=1u<<i;
   auto edge=[&](int a,int c){N[a]|=1u<<c;N[c]|=1u<<a;};
   for(int i=0;i<p;++i)edge(0,1+b+i);
   int z=1+b+p;
   for(int j=0;j<b;++j){auto&r=*chosen[j];if(r.g)edge(0,1+j);for(auto c:r.col){edge(z,1+j);for(int i=0;i<p;++i)if(!(c>>i&1))edge(z,1+b+i);++z;}}
   for(int h=0;h<s;++h){for(int j=0;j<b;++j)if(B[h]>>j&1)edge(z,1+j);for(int i=0;i<p;++i)if(!(M[h]>>i&1))edge(z,1+b+i);++z;}
   Mask D=(1u<<k)-1,goal=(1u<<n)-1;
   // Enumerate all k-subsets, skipping the original guards.
   for(Mask S=D;S<=goal;){if(S!=D){Mask cov=0,t=S;while(t){int i=__builtin_ctz(t);cov|=N[i];t&=t-1;}if(cov==goal)return true;}
      Mask low=S&(-S),r=S+low;if(r>goal||!r)break;S=r|(((r^S)>>2)/low);
   }return false;
 }
 void common(int h,int budget,const vector<int>&T,int g){
   if(h==s){++partial;
     // Same-side double replacement: each clean pair needs two distinct blockers.
     for(int i=0;i<p;++i){for(int a=0;a<b;++a)for(int c=a+1;c<b;++c){int pair=(1<<a)|(1<<c);if(T[i]&pair)continue;bool viable=false;int count=0;for(int z=0;z<s;++z){if((B[z]&pair)==pair)viable=true;if(B[z]==pair&&(M[z]>>i&1))++count;}if(viable&&count<2)return;}}
     ++local;if(!other_dom()){cerr<<"COUNTEREXAMPLE p="<<p<<" b="<<b<<" s="<<s<<"\n";abort();}++nonunique;return;
   }
   for(Mask m=0;m<=all;++m){int w=pc(m);if(w>budget)continue;if(!w&&g)continue;
     // Opposite-side guard replacement with this common column and a row.
     if(!w){bool bad=false;for(int i=0;i<p;++i)if((T[i]&B[h])!=B[h])bad=true;if(bad)continue;}
     if(w==1&&((T[__builtin_ctz(m)]&B[h])!=B[h]))continue;
     M[h]=m;common(h+1,budget-w,T,g);
   }
 }
 void private_rec(int j,int budget,int g){
   if(j==b){vector<int>T(p);for(int a=0;a<b;++a)for(int i=0;i<p;++i)if(!(chosen[a]->clean>>i&1))T[i]|=1<<a;common(0,budget,T,g);return;}
   // Every remaining rectangle costs at least its column count (p >= q_j).
   int lb=0;for(int a=j+1;a<b;++a)lb+=q[a];
   for(const auto&r:opts[j]){int cost=r.miss-r.g;if(cost>budget-lb)continue;chosen[j]=&r;private_rec(j+1,budget-cost,g+r.g);}
 }
 void run(){int cap=qtot-1;for(int x:B)cap+=pc(x);private_rec(0,cap,0);cout<<"p="<<p<<" b="<<b<<" q=";for(int x:q)cout<<x<<",";cout<<" B=";for(int x:B)cout<<x<<",";cout<<" potential="<<partial<<" pairfiltered="<<local<<" nonunique="<<nonunique<<" PASS\n";}
};
int main(){
 // Symmetry under permutations of y_j and common columns; representatives of guard-pair types.
 Search(3,{2,2,2},{3}).run();Search(3,{2,2,2},{7}).run();
 Search(3,{2,2,2,2},{3}).run();Search(3,{2,2,2,2},{7}).run();Search(3,{2,2,2,2},{15}).run();
 Search(4,{2,2,2},{3}).run();Search(4,{2,2,2},{7}).run();
 Search(4,{2,2,2},{3,3}).run();Search(4,{2,2,2},{3,5}).run();Search(4,{2,2,2},{3,7}).run();Search(4,{2,2,2},{7,7}).run();
 Search(4,{3,2,2},{3}).run();Search(4,{3,2,2},{6}).run();Search(4,{3,2,2},{7}).run();
}
