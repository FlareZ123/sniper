// Exact all-power normality certificates for five-generator square-free ideals
// on six old variables and their marked-count auxiliary ideals K.
// This checker does not use a floating-point or LP solver.  It checks each
// failed integer capacity via an explicit nonnegative integer covering weight.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using V=vector<int>;
struct Stats { long long ideals=0, grids=0, capacities=0, maximal_failures=0; array<long long,7> cert{}; };
// Given a maximal failed capacity a at degree h, seek a covering vector u
// with all entries 0..den, G^T u>=den, and u.a<h*den.
// A successful vector is independently checked before use.
bool cover(const V& G,const V& a,int h,Stats& stats){
 int d=a.size(); V order(d);iota(order.begin(),order.end(),0);
 // Free coordinates may be assigned the full denominator: this only helps
 // coverage and costs zero. For paid coordinates enumerate 0..den.
 sort(order.begin(),order.end(),[&](int i,int j){return a[i]>a[j];});
 for(int den=1;den<=6;den++){
  V u(d);int budget=den*h-1;
  function<bool(int,int)> search=[&](int p,int left){
   if(p==d){for(int g:G){int s=0;for(int i=0;i<d;i++)if(g>>i&1)s+=u[i];if(s<den)return false;}return true;}
   int i=order[p];if(a[i]==0){u[i]=den;return search(p+1,left);}
   for(int c=0;c<=den && c*a[i]<=left;c++){u[i]=c;if(search(p+1,left-c*a[i]))return true;}return false;
  };
  if(search(0,budget)){
   int cost=0;for(int i=0;i<d;i++){assert(u[i]>=0);cost+=u[i]*a[i];}assert(cost<den*h);
   for(int g:G){int s=0;for(int i=0;i<d;i++)if(g>>i&1)s+=u[i];assert(s>=den);}
   stats.cert[den]++;return true;
  }
 }
 return false;
}
void check(const V& G,int d,Stats& stats){
 stats.ideals++;if(G.empty()||G[0]==0)return;
 int top=min(d-1,(int)G.size()-2);
 for(int h=2;h<=top;h++){
  int base=h+1;V stride(d,1);for(int i=1;i<d;i++)stride[i]=stride[i-1]*base;int N=base*stride.back();
  V shift;for(int g:G){int s=0;for(int i=0;i<d;i++)if(g>>i&1)s+=stride[i];shift.push_back(s);}
  vector<uint8_t> rank(N,0);
  // Exact maximum integral packing number, capped at h. Induction on ix:
  // subtract any fitting nonzero generator, which strictly decreases ix.
  for(int ix=0;ix<N;ix++){
   V a(d);int t=ix,positive=0;for(int i=0;i<d;i++){a[i]=t%base;t/=base;if(a[i])positive|=1<<i;}
   for(int j=0;j<(int)G.size();j++)if((G[j]&positive)==G[j]){rank[ix]=max(rank[ix],uint8_t(min(h,1+rank[ix-shift[j]])));if(rank[ix]==h)break;}
  }
  stats.grids++;stats.capacities+=N;
  for(int ix=0;ix<N;ix++)if(rank[ix]<h){
   V a(d);int t=ix;bool maximal=true;for(int i=0;i<d;i++){a[i]=t%base;t/=base;if(a[i]<h&&rank[ix+stride[i]]<h){maximal=false;break;}}
   if(!maximal)continue;
   stats.maximal_failures++;
   if(!cover(G,a,h,stats)){
    cerr<<"UNCERTIFIED d="<<d<<" h="<<h<<" G=";for(int g:G)cerr<<g<<",";cerr<<" a=";for(int x:a)cerr<<x<<",";cerr<<endl;exit(2);
   }
  }
 }
}
// Permutations preserving the distinguished unordered pair of variables.
vector<array<int,64>> perms(){vector<array<int,64>> ret;V a={2,3,4,5};do{for(int flip=0;flip<2;flip++){array<int,64> p{};V b={flip,1-flip,a[0],a[1],a[2],a[3]};for(int m=0;m<64;m++)for(int j=0;j<6;j++)if(m>>j&1)p[m]|=1<<b[j];ret.push_back(p);}}while(next_permutation(a.begin(),a.end()));return ret;}
void report(const char* label,const Stats& s){cout<<label<<" ideals="<<s.ideals<<" grids="<<s.grids<<" capacities="<<s.capacities<<" maximal_failures="<<s.maximal_failures<<" denominators=";for(int i=1;i<=6;i++)cout<<i<<":"<<s.cert[i]<<" ";cout<<endl;assert(accumulate(s.cert.begin(),s.cert.end(),0LL)==s.maximal_failures);}
// Check the explicitly exhibited root hole in each exceptional old ideal.
bool excluded_old(const V& G){
 V q;if(G==V{11,22,28,44,49})q={1,1,0,1,1};else if(G==V{19,28,38,41,48})q={1,1,1,1,0};else return false;
 assert(accumulate(q.begin(),q.end(),0)==4);
 for(int j=0;j<6;j++){int s=0;for(int i=0;i<5;i++)if(G[i]>>j&1)s+=q[i];assert(s<=2);}
 // Every pair, including repeated columns, exceeds the all-ones capacity.
 for(int g:G)for(int h:G)assert((g&h)!=0);return true;
}
int main(){Stats I,K;V G;auto P=perms();long long all=0,eligible=0,canonical=0,oldbad=0; int target=4; 
 function<void(int)> visit=[&](int start){if((int)G.size()==target){all++;int traces[4]={};for(int g:G)traces[g&3]++;if(traces[0]<2||traces[1]==0||traces[2]==0)return;eligible++;
  uint64_t bits=0;for(int g:G)bits|=uint64_t(1)<<g;for(auto& p:P){uint64_t b=0;for(int g:G)b|=uint64_t(1)<<p[g];if(b<bits)return;}canonical++;
  if(excluded_old(G)){oldbad++;return;}
  check(G,6,I);V Kcols;for(int g:G)Kcols.push_back(g|((g&3)?64:0));check(Kcols,7,K);return;}
  for(int g=start;g+(target-(int)G.size())<=64;g++){bool compatible=true;for(int x:G)if((x&g)==x||(x&g)==g){compatible=false;break;}if(!compatible)continue;G.push_back(g);visit(g+1);G.pop_back();}
 };visit(1);target=5;visit(1);
 assert(oldbad==2&&I.ideals+oldbad==canonical&&K.ideals==I.ideals);
 cout<<"all="<<all<<" eligible="<<eligible<<" canonical="<<canonical<<" explicit_old_holes="<<oldbad<<endl;report("I",I);report("K",K);cout<<"ALL FIVE-GENERATOR CASES CERTIFIED"<<endl;
}
