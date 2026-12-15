#include "binary_syndrome35.hpp"
#include <functional>
#include <iostream>
#include <random>
using namespace syn35;
int main(){
 std::mt19937 gen(351216);
 for(int t=0;t<400;++t){
   constexpr int B=73;Basis<B> b;std::vector<V<B>> src;
   for(int i=0;i<60;++i){
     V<B> v;for(int p=0;p<B;++p)if(gen()%5==0)v.flip(p);
     src.push_back(v);b.insert(v);
   }
   for(int i=0;i<B;++i){
     auto u=b.dual(i);
     for(int p:b.birth)assert(u.dot(b.b[p])==(p==i));
   }
   V<B> target;for(auto v:src)if(gen()%2)target^=v;
   auto r=b.reduce(target);assert(r.first<0);
   V<B> v;for(int p:r.second)v^=b.b[p];assert((v^target).top()<0);
   for(int p=0;p<B;++p)if(b.b[p].top()<0){
     auto u=b.dual(p);for(auto v:src)assert(!u.dot(v));
   }
 }
 for(int t=0;t<2000;++t){
   int k=1+gen()%5,S=1<<k,n=1+gen()%6,target=gen()%S;
   Cost cap=gen()%20;std::vector<Group> g(n);
   for(auto& v:g){int m=1+gen()%5;while(m--)v.emplace_back(gen()%S,gen()%9);}
   Cost best=inf;std::vector<std::vector<Cost>> forced(n);
   for(int d=0;d<n;++d)forced[d].assign(g[d].size(),inf);
   std::vector<int> choice(n);
   std::function<void(int,int,Cost)> go=[&](int d,int m,Cost c){
     if(c>cap)return;
     if(d==n){if(m==target){best=std::min(best,c);for(int j=0;j<n;++j)
       forced[j][choice[j]]=std::min(forced[j][choice[j]],c);}return;}
     for(int j=0;j<(int)g[d].size();++j){choice[d]=j;go(d+1,m^g[d][j].first,c+g[d][j].second);}
   };go(0,0,0);
   auto ans=solve(g,k,target,cap);assert(ans.best==best);
   if(best!=inf)for(int d=0;d<n;++d)for(int j=0;j<(int)g[d].size();++j){
     auto [m,c]=g[d][j];assert(plus(c,ans.outside[d][m],cap)==forced[d][j]);
   }
 }
 std::cout<<"PASS 400 affine basis and 2000 exhaustive min-plus comparisons\n";
}
