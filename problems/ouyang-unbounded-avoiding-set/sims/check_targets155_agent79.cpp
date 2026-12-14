// Exact, standalone target coverage for the order-155 mass-five relation.
#include <array>
#include <algorithm>
#include <bitset>
#include <cassert>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
constexpr int N=155;
using S6=array<int,6>;
const vector<S6> REFS={{0,1,3,9,56,90},{0,1,3,12,50,140},{0,1,3,14,39,113},{0,1,3,26,69,76},{0,1,3,30,104,122},{0,1,3,33,54,98},{0,1,3,35,47,105},{0,1,3,44,126,133},{0,1,3,45,119,144},{0,1,3,57,72,95},{0,1,3,73,99,138},{0,1,5,75,96,132}};
int mod(int x){x%=N;return x<0?x+N:x;}
bool packing(const S6& S){
 bitset<N> seen;seen.set(0);
 auto put=[&](int x){x=mod(x);if(seen[x])return false;seen.set(x);return true;};
 for(int i=0;i<6;i++)for(int j=0;j<6;j++)if(i!=j)if(!put(S[i]-S[j]))return false;
 for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)for(int k=0;k<6;k++)if(k!=i&&k!=j)for(int l=k+1;l<6;l++)if(l!=i&&l!=j)if(!put(S[i]+S[j]-S[k]-S[l]))return false;
 assert(seen.count()==121);return true;
}
int main(){
 map<S6,int> cls;
 for(int c=0;c<(int)REFS.size();c++){
  assert(packing(REFS[c]));
  for(int u=1;u<N;u++)if(gcd(u,N)==1)for(int t=0;t<N;t++){
   S6 T;for(int i=0;i<6;i++)T[i]=mod(u*REFS[c][i]+t);sort(T.begin(),T.end());
   auto [it,ok]=cls.emplace(T,c);assert(ok||it->second==c);
  }
 }
 array<int,12> count{};long long assignments=0;
 // Normalize c=0 and f=gcd(f,N). t=a+b-d-e is the unique half of f.
 for(int f:{1,5,31}){int t=mod(78*f);assert(mod(2*t)==f);
 for(int a=1;a<N;a++)if(a!=f)for(int b=a+1;b<N;b++)if(b!=f)
 for(int d=1;d<N;d++)if(d!=f&&d!=a&&d!=b){
  int e=mod(a+b-d-t);if(e<=d||e==f||e==a||e==b)continue;
  S6 S={a,b,0,d,e,f};assert(mod(2*a+2*b-2*d-2*e-f)==0);assignments++;
  if(!packing(S))continue;
  sort(S.begin(),S.end());auto it=cls.find(S);assert(it!=cls.end());count[it->second]++;
 }}
 const array<int,12> expected={8,12,6,8,2,2,8,4,8,14,4,18};assert(count==expected);
 cout<<"PASS: "<<assignments<<" normalized disjoint assignments tested; 94 survivors, twelve affine orbits:";for(int x:count)cout<<" "<<x;cout<<"\n";
}
