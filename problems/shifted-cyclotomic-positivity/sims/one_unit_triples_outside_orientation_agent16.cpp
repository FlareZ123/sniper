// Exact targeted diagnostic for X=N, h|Y=M in one-unit minimal triples.
// g++ -O3 -std=c++17 one_unit_triples_outside_orientation_agent16.cpp -o check
// ./check 20000 > witnesses.csv
#include <algorithm>
#include <array>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using ll=long long;
bool in2(ll n,ll a,ll b){
  ll g=gcd(a,b); if(n%g)return false;
  n/=g;a/=g;b/=g;
  if(n>a*b-a-b)return true;
  if(a>b)swap(a,b);
  for(ll y=0;y<a&&b*y<=n;y++)if((n-b*y)%a==0)return true;
  return false;
}
bool in3(ll n,ll a,ll b,ll c){
  for(ll z=0;c*z<=n;z++)if(in2(n-c*z,a,b))return true;
  return false;
}
bool reg(int C,array<int,5>w,const vector<vector<int>>&ds){
  for(int wi:w)for(int d:ds[wi]){
    int l=0,r=0;
    for(int u:w){l+=u%d==0;r+=(C-u)%d==0;}
    if(l>r)return false;
  }
  return true;
}
int main(int argc,char**argv){
  int Cmax=argc>1?atoi(argv[1]):20000;
  vector<vector<int>>ds(Cmax+1);
  for(int d=1;d<=Cmax;d++)for(int x=d;x<=Cmax;x+=d)ds[x].push_back(d);
  ll candidates=0,gap=0,allreg=0,failed=0;
  for(int C=5;C<=Cmax;C++){
    int M=C-1;
    for(int h:ds[M]){
      if(h<=1||2*h>=C)continue;
      int N=C-h;
      for(int a:ds[N])if(a>1&&2*a<C&&(C-a)%h)
      for(int b:ds[N])if(b>=a&&2*b<C&&(C-b)%h&&in2(M,a,b))
      for(int c:ds[M])if(c>1&&2*c<C&&(C-c)%h){
        if(gcd(gcd(a,b),c)!=1)continue;
        if(!in2(M,a,c)||!in2(N,a,c)||!in2(M,b,c)||!in2(N,b,c))continue;
        candidates++;
        if(in3(C,a,b,c))continue;
        gap++;
        if(!reg(C,{1,h,a,b,c},ds))continue;
        allreg++;
        int g=gcd(a,b),J=lcm(h,c);
        bool covered=g>1&&gcd(J,g)==1&&M%J==0&&J<=M/g
                     &&(in2(C-a,c,h)||in2(C-b,c,h));
        failed+=!covered;
        cout<<C<<","<<h<<","<<a<<","<<b<<","<<c<<","<<covered<<"\n";
      }
    }
  }
  cerr<<"Cmax="<<Cmax<<" candidates="<<candidates<<" gaps="<<gap
      <<" regular="<<allreg<<" theorem_failures="<<failed<<"\n";
  return failed?1:0;
}
