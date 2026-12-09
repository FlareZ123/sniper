// Exact all-power normality certificates for all square-free ideals in five
// old variables and their intersections with (x*z,y), over any field.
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
V minimize(V a){sort(a.begin(),a.end());a.erase(unique(a.begin(),a.end()),a.end());V out;for(int x:a){bool minimal=true;for(int y:a)if(x!=y&&(x&y)==y){minimal=false;break;}if(minimal)out.push_back(x);}return out;}
V attach(const V& G){V J;for(int g:G){J.push_back(g|3);J.push_back(g|32);}return minimize(J);}
void report(const char* label,const Stats& s){cout<<label<<" ideals="<<s.ideals<<" grids="<<s.grids<<" capacities="<<s.capacities<<" maximal_failures="<<s.maximal_failures<<" denominators=";for(int i=1;i<=6;i++)cout<<i<<":"<<s.cert[i]<<" ";cout<<endl;assert(accumulate(s.cert.begin(),s.cert.end(),0LL)==s.maximal_failures);}
int main(){Stats I,J;V G;
 // Direct enumeration of every antichain of subsets of {0,...,4}.
 // No symmetry quotient.  Includes empty antichain and {empty set}.
 function<void(int)> visit=[&](int start){check(G,5,I);check(attach(G),6,J);
  for(int g=start;g<32;g++){bool compatible=true;for(int x:G)if((x&g)==x||(x&g)==g){compatible=false;break;}if(!compatible)continue;G.push_back(g);visit(g+1);G.pop_back();}
 };visit(0);
 assert(I.ideals==7581&&J.ideals==7581);report("I",I);report("J",J);cout<<"ALL FIVE-OLD-VARIABLE CASES CERTIFIED"<<endl;
}
