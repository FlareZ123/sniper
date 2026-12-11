// Exhaustive diagnostic: five-generator 3-packed clutter and halving witness.
// Rows are nonempty membership masks of the 5 generators; gens 0 and 1
// are disjoint. Duplicate incidence rows can be contracted, and every
// proper minor can be represented by its surviving generator set T and
// an arbitrary subset of the available projected rows.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint32_t;
constexpr int FULL=31;
struct Test {
 int t;
 std::vector<U> del, pairs;
 std::vector<std::vector<U>> bad3;
};
std::vector<int> masks;
U bits_for(int need, int forbidden=0, int notall=0) {
 U r=0; for(int i=0;i<(int)masks.size();++i) if((masks[i]&need)==need && !(masks[i]&forbidden) && (!notall || (masks[i]&notall)!=notall)) r|=U(1)<<i; return r;
}
std::vector<int> subset_of_size(int T,int k){std::vector<int> v; for(int s=T;s;s=(s-1)&T) if(__builtin_popcount((unsigned)s)==k)v.push_back(s);return v;}
void maximal_compatible(int T,std::vector<int> &r,std::vector<int> p,std::vector<int> x,std::vector<std::vector<int>>& out){
 if(p.empty()&&x.empty()){out.push_back(r);return;}
 // Bron-Kerbosch; no pivot needed for 30 vertices.
 while(!p.empty()){
  int a=p.back();p.pop_back();std::vector<int> pn,xn;
  for(int b:p)if((a|b)!=T)pn.push_back(b);
  for(int b:x)if((a|b)!=T)xn.push_back(b);
  r.push_back(a);maximal_compatible(T,r,pn,xn,out);r.pop_back();x.push_back(a);
 }
}
int main(){
 for(int s=1;s<=FULL;s++)if((s&3)!=3)masks.push_back(s);
 assert(masks.size()==23);
 std::vector<U> noTriple;
 for(int i=0;i<5;i++)for(int j=i;j<5;j++)for(int k=j;k<5;k++){
  U bad=0;
  for(int h=0;h<(int)masks.size();h++){
   int s=masks[h],count=((s>>i)&1)+((s>>j)&1)+((s>>k)&1),a=(__builtin_popcount((unsigned)s)+1)/2;
   if(count>a)bad|=U(1)<<h;
  }
  assert(bad);noTriple.push_back(bad);
 }
 std::sort(noTriple.begin(),noTriple.end());noTriple.erase(std::unique(noTriple.begin(),noTriple.end()),noTriple.end());
 std::vector<Test> tests;
 for(int T=1;T<=FULL;T++){
  int m=__builtin_popcount((unsigned)T);if(m<2)continue;
  Test z;z.t=T;
  for(int j=0;j<5;j++)if(!(T&(1<<j)))z.del.push_back(bits_for(1<<j,T));
  for(int p:subset_of_size(T,2))z.pairs.push_back(bits_for(p,0,T));
  if(m>=3){
   std::vector<int> p,r;std::vector<std::vector<int>> cliques;
   for(int s=(T-1)&T;s;s=(s-1)&T)p.push_back(s);
   maximal_compatible(T,r,p,{},cliques);
   for(auto &cl:cliques){
    U permitted=0;
    for(int h=0;h<(int)masks.size();h++)if(std::find(cl.begin(),cl.end(),masks[h]&T)!=cl.end())permitted|=U(1)<<h;
    std::vector<U> conditions;
    for(int i=0;i<5;i++)if(T&(1<<i))conditions.push_back(permitted & bits_for(1<<i));
    for(int q:subset_of_size(T,3)){
     U hit=0;for(int p:subset_of_size(q,2))hit|=bits_for(p);
     conditions.push_back(permitted & hit);
    }
    if(std::find(conditions.begin(),conditions.end(),0)==conditions.end())z.bad3.push_back(std::move(conditions));
   }
  }
  tests.push_back(std::move(z));
 }
 std::sort(tests.begin(),tests.end(),[](auto &a,auto &b){return __builtin_popcount((unsigned)a.t)<__builtin_popcount((unsigned)b.t);});
 U N=U(1)<<masks.size();uint64_t gap=0,antichain=0,pass2=0,pass3=0;
 auto all_hit=[](U R,const std::vector<U>& v){for(U b:v)if(!(R&b))return false;return true;};
 for(U R=0;R<N;R++){
  if(!all_hit(R,noTriple))continue;gap++;
  bool good=true;
  for(int i=0;i<5&&good;i++)for(int j=0;j<5;j++)if(i!=j&&!(R&bits_for(1<<i,1<<j))){good=false;break;}
  if(!good)continue;antichain++;
  for(auto &z:tests)if(all_hit(R,z.del)&&all_hit(R,z.pairs)){good=false;break;}
  if(!good)continue;pass2++;
  for(auto &z:tests){if(!all_hit(R,z.del))continue;for(auto &cs:z.bad3)if(all_hit(R,cs)){good=false;break;}if(!good)break;}
  if(!good)continue;pass3++;std::cout<<"SURVIVOR";for(int h=0;h<(int)masks.size();h++)if(R&(U(1)<<h))std::cout<<' '<<masks[h];std::cout<<'\n';
 }
 std::cout<<"rows="<<masks.size()<<" tested="<<N<<" gap="<<gap<<" antichain="<<antichain<<" pass2="<<pass2<<" pass3="<<pass3<<'\n';
}
