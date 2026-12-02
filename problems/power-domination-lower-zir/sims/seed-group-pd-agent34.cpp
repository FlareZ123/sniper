// Exhaustive small-instance diagnostics for seed-group power domination.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <utility>
#include <vector>
using namespace std;
using Mask=uint64_t;
Mask bit(int i){return Mask(1)<<i;}
int pc(Mask x){return __builtin_popcountll(x);}
int first(Mask x){return __builtin_ctzll(x);}
struct Test {
 int k,h,n;vector<int> g;vector<Mask> K,A,N;
 Test(vector<int> g,vector<pair<int,int>> E):k(g.size()),h(*max_element(g.begin(),g.end())+1),n(5*k+h),g(g),K(k),A(h),N(n){
  assert(n<=63);for(int i=0;i<k;i++){A[g[i]]|=bit(i);add(i,k+i);add(k+i,2*k+i);add(k+i,5*k+g[i]);add(2*k+i,3*k+i);add(2*k+i,4*k+i);}
  for(auto [i,j]:E){add(i,j);K[i]|=bit(j);K[j]|=bit(i);}
 }
 void add(int i,int j){N[i]|=bit(j);N[j]|=bit(i);}
 Mask close(Mask B)const{for(;;){Mask old=B;for(int i=0;i<n;i++)if(B&bit(i)){Mask W=N[i]&~B;if(pc(W)==1)B|=W;}if(B==old)return B;}}
 Mask hood(Mask S)const{Mask H=S;for(int i=0;i<n;i++)if(S&bit(i))H|=N[i];return H;}
 bool zir(Mask S)const{for(Mask T=S;T;T&=T-1){int i=first(T);if(close(S^bit(i))&bit(i))return false;}return true;}
 bool maximal()const{Mask S=bit(k)-1;assert(zir(S));for(int i=k;i<n;i++)if(zir(S|bit(i)))return false;return true;}
 bool criterion()const{for(Mask a:A){int good=0;for(Mask t=a;t;t&=t-1){int i=first(t);bool witness=false;for(Mask u=K[i]&~a;u;u&=u-1)if((K[first(u)]&a)==bit(i))witness=true;good+=witness;}if(good<2)return false;}return true;}
 Mask gc(Mask X)const{for(;;){Mask old=X;Mask B=0;for(int a=0;a<h;a++)if(X&bit(a))B|=A[a];for(Mask T=B;T;T&=T-1){Mask W=K[first(T)]&~B;if(pc(W)==1)X|=bit(g[first(W)]);}if(X==old)return X;}}
 Mask init(int i)const{Mask X=bit(g[i]);for(Mask T=K[i];T;T&=T-1)X|=bit(g[first(T)]);return X;}
 int optimum(bool maximal)const{
  Mask D=(bit(k)-1)<<(2*k),B=hood(D),all=bit(n)-1,allg=bit(h)-1;
  int opt=k+1;for(Mask S=0;S<bit(k);S++){Mask X=0;for(Mask t=S;t;t&=t-1)X|=init(first(t));X=gc(X);Mask L=close(hood(D|S));Mask expect=B;for(int a=0;a<h;a++)if(X&bit(a))expect|=A[a]|bit(5*k+a);assert(L==expect);if(X==allg)opt=min(opt,pc(S));}
  assert(opt<=h);if(maximal)assert(opt<=h/2 && opt<=k/4);
  // Every non-seed extra choice is subsumed by a seed in the same group.
  for(int v=k;v<n;v++)if(!(D&bit(v))){int i=v<5*k?v%k:first(A[v-5*k]);assert((close(hood(D|bit(v)))&~close(hood(D|bit(i))))==0);}
  // For k divisible by four, equality iff all groups have size two and
  // the quotient of the external perfect matching is disjoint doubled edges.
  if(maximal&&k%4==0){bool eq=h*2==k;for(int i=0;i<k;i++)eq&=pc(K[i]&~A[g[i]])==1;for(int a=0;a<h;a++){Mask partner=0;for(Mask t=A[a];t;t&=t-1)for(Mask u=K[first(t)]&~A[a];u;u&=u-1)partner|=bit(g[first(u)]);eq&=pc(partner)==1;}assert(eq==(opt==k/4));}
  return opt;
 }
};
void partitions(int k,vector<int>& g,int h,vector<vector<int>>& out){if((int)g.size()==k){out.push_back(g);return;}for(int a=0;a<=h;a++){g.push_back(a);partitions(k,g,max(h,a+1),out);g.pop_back();}}
int main(){uint64_t tests=0,valid=0,eq=0;for(int k=1;k<=5;k++){vector<vector<int>> ps;vector<int> g;partitions(k,g,0,ps);vector<pair<int,int>> es;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)es.push_back({i,j});for(auto& part:ps)for(Mask m=0;m<bit(es.size());m++){vector<pair<int,int>> E;for(int i=0;i<(int)es.size();i++)if(m&bit(i))E.push_back(es[i]);Test T(part,E);bool z=T.criterion();assert(z==T.maximal());int o=T.optimum(z);++tests;valid+=z;eq+=z&&k%4==0&&o==k/4;}cout<<"through k="<<k<<" instances="<<tests<<" maximal="<<valid<<" exact_equality="<<eq<<endl;}
 mt19937_64 rng(341206);for(int it=0;it<3000;it++){int k=6+rng()%5;int h=1+rng()%(k/2);vector<int> g(k);iota(g.begin(),g.end(),0);for(int i=0;i<k;i++)g[i]%=h;shuffle(g.begin(),g.end(),rng);vector<pair<int,int>> E;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)if(rng()%5<2)E.push_back({i,j});Test T(g,E);bool z=T.criterion();assert(z==T.maximal());int o=T.optimum(z);++tests;valid+=z;eq+=z&&k%4==0&&o==k/4;}
 cout<<"PASS instances="<<tests<<" maximal="<<valid<<" exact_equality="<<eq<<endl;
}
