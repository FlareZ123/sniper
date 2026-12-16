// Exact finite certificate for reciprocal nonoptimality in small B_h sets.
// Compile with g++ -O3 -std=c++17, without -DNDEBUG. Boost is header-only.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using I=int64_t;
using A=vector<I>;
struct Rat {
 cpp_int n,d;
 Rat(cpp_int a=0,cpp_int b=1):n(a),d(b){assert(b>0);}
 Rat operator+(const Rat& b)const{return Rat(n*b.d+b.n*d,d*b.d);}
 Rat operator-(const Rat& b)const{return Rat(n*b.d-b.n*d,d*b.d);}
 bool operator>(const Rat& b)const{return n*b.d>b.n*d;}
};
vector<A> sums(const A&a,int h){
 assert(!a.empty()&&a[0]==0&&is_sorted(a.begin(),a.end())&&adjacent_find(a.begin(),a.end())==a.end());
 vector<A> s(h+1);s[0]={0};
 for(auto x:a)for(int k=1;k<=h;k++)for(auto z:s[k-1])s[k].push_back(z+x);
 for(int k=0;k<=h;k++){
  sort(s[k].begin(),s[k].end());
  assert(adjacent_find(s[k].begin(),s[k].end())==s[k].end());
 }
 return s;
}
void greedy(const A&g,int h){
 assert(g[0]==0&&g[1]==1);
 for(size_t k=2;k<g.size();k++){
  A a(g.begin(),g.begin()+k);auto s=sums(a,h);
  I lo=a.back()+1,hi=g[k];assert(hi>=lo);
  vector<uint8_t> bad(hi-lo+1,0);
  for(int q=1;q<=h;q++){
   if(q*lo>h*a.back())break;
   for(I v:s[h-q]){
    auto beg=lower_bound(s[h].begin(),s[h].end(),v+q*lo);
    auto end=upper_bound(beg,s[h].end(),v+q*hi);
    for(auto p=beg;p!=end;++p){I t=*p-v;if(t%q==0)bad[t/q-lo]=1;}
   }
  }
  assert(!bad.back());assert(find(bad.begin(),bad.end()-1,0)==bad.end()-1);
 }
 sums(g,h);
}
cpp_int ipow(I x,int p){cpp_int r=1;while(p--)r*=x;return r;}
Rat sum(const A&a){Rat r;for(I x:a)r=r+Rat(1,x+1);return r;}
struct Case {int h;I C,N,gap;A g,a;};
I fact(int x){I z=1;for(int i=1;i<=x;i++)z*=i;return z;}
I choose(int n,int k){if(k<0||k>n||n<0)return 0;I z=1;for(int i=1;i<=k;i++)z=z*(n-i+1)/i;return z;}
void count_bound(int h,I C){
 A coef;
 if(h==4)coef={1,2,7,6,4};
 if(h==5)coef={1,3,13,21,22,12};
 if(h==6)coef={1,3,22,39,85,66,36};
 if(h==8)coef={1,4,50,136,593,964,1660,1200,576};
 if(h==9)coef={1,5,70,250,1273,2965,6480,8300,6576,2880};
 int p=h/2,t=h-p;I den=fact(p)*fact(t);assert(C==h*den);
 assert(coef.size()==size_t(h+1)&&coef[0]==1);
 for(I x:coef)assert(x>=0);
 for(int k=0;k<=h;k++){
  cpp_int D=0,v=0;
  for(int i=0;i<=p;i++)for(int j=0;j<=t;j++)D+=cpp_int(choose(k,i))*choose(k-i,j)*choose(p,i)*choose(t,j);
  for(I x:coef)v=v*k+x;
  assert(v==D*den);
 }
}
int main(){
 vector<Case> tests={
 {4,16,142,5,
 {0,1,5,21,55,153,368,856,1424,2603,4967,8194,13663,22432,28169,47688,65545,96615,146248,202507,266267,364834,450308,585328,773000,986339,1162748,1472659,1993180,2275962,3012656,3552307,4590959,5404183,6601787,7893270,9340877,11297829,12746195,16203697,18609961,20210669,25981276},
 {0,1,5,21,55,153,368,856,1424,2603,4967,8686,11849,20258,27626,43142,67213,97838,138918,198177,252728,345173,464811,609684,777120,1012470,1284376,1662212,2140203,2451276,3205182,3752304,4499208}},
 {5,60,50,10,
 {0,1,6,31,108,366,926,2286,5733,12905,27316,44676,94545,147031,257637,435387,643320,1107715,1760092,2563547,3744446,5582657},
 {0,1,6,31,108,366,926,2286,5758,12198,21096,45087,76254,136822,237033,408409,705743,1007487,1662305,2470792,3692374}},
 {6,216,34,30,
 {0,1,7,43,154,668,2214,6876,16864,41970,94710,202027,429733,889207,1549511,3238700,5053317,8502061},
 {0,1,7,43,154,672,2222,5454,14918,40327,91790,202581,427128}},
 {8,4608,22,1,
 {0,1,9,73,333,1822,8043,28296,102042,338447,1054824,2569353,6237718,15947108},
 {0,1,9,73,333,1828,7866,28172,95141,299791,945231,2297408}},
 {9,25920,22,1,
 {0,1,10,91,500,3119,13818,59174,211135,742330,2464208,7616100,19241477,56562573},
 {0,1,10,91,500,3119,14039,50831,213948,714173,2268076}}
 };
 for(const auto&t:tests){
  count_bound(t.h,t.C);greedy(t.g,t.h);sums(t.a,t.h);
  assert(t.N>=I(t.g.size()));
  Rat U=sum(t.g)+Rat(t.N-t.g.size(),t.g.back()+1)+Rat(t.C,(t.h-1)*ipow(t.N-1,t.h-1));
  Rat L=sum(t.a);assert(L-U>Rat(t.gap,1000000));
  cout<<"PASS h="<<t.h<<" greedy="<<t.g.size()<<" alternative="<<t.a.size()<<" strict gap > "<<t.gap<<"/1000000\n"<<flush;
 }
}
