// Exact C++17 one-unit deficient-pair census, Agent16.
// g++ -O3 -std=c++17 one_unit_pairs_agent16.cpp -o pairs && ./pairs
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;using ll=long long;
bool in2(int n,int a,int b){
 int g=gcd(a,b);if(n%g)return false;n/=g;a/=g;b/=g;
 if(n>a*b-a-b)return true;if(a>b)swap(a,b);
 for(int y=0;y<a&&b*y<=n;y++)if((n-b*y)%a==0)return true;return false;
}
template<size_t R>bool reg(int C,array<int,R>w,const vector<vector<int>>&ds){
 for(int wi:w)for(int d:ds[wi]){
  int l=0,r=0;for(int u:w){l+=u%d==0;r+=(C-u)%d==0;}
  if(l>r)return false;
 }return true;
}
bool pos(int C,array<int,5>w){
 int T=0;for(int x:w)T+=C-2*x;T/=2;vector<ll> p(T+1);p[0]=1;
 for(int x:w)for(int i=x;i<=T;i++)p[i]+=p[i-x];
 for(int x:w){int b=C-x;for(int i=T;i>=b;i--)p[i]-=p[i-b];}
 for(int i=0;i<=T;i++)if(p[i]<0)return false;return true;
}
int main(){
 const int Cmax=1000;vector<vector<int>>ds(Cmax+1);
 for(int d=1;d<=Cmax;d++)for(int x=d;x<=Cmax;x+=d)ds[x].push_back(d);
 ll cnt=0,neg=0,c1=0,c2=0,uncovered=0;
 for(int C=5;C<=Cmax;C++)for(int c=1;2*c<C;c++){
  int L=C-c;
  for(int a:ds[L]){
   if(a<=1||2*a>=C)continue;
   for(int b:ds[L]){
    if(b<=a||2*b>=C||b%a==0||lcm(a,b)!=L)continue;
    int g=gcd(a,b);if(C%g==0)continue;
    for(int h=a+b+c;2*h<C;h+=g){
     if(in2(C-h,a,b))continue;
     int dmin=c==1?2:1,dmax=c==1?(C-1)/2:1;
     for(int d=dmin;d<=dmax;d++){
      if(c==1&&d%g==c%g&&!in2(C-d,a,b)&&d<h)continue;
      if(in2(C-d,a,b))continue;
      array<int,5>w={a,b,c,h,d};if(!reg(C,w,ds))continue;
      cnt++;neg+=!pos(C,w);c1+=c==1;c2+=c!=1;
      if(c==1){
       array<int,4>targets={C-h,C-a,C-b,C-d};bool match=false;
       for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(i!=j&&targets[i]%h==0&&targets[j]%d==0)match=true;
       bool outside=reg(C,array<int,2>{h,d},ds);
       if(!match&&!outside){uncovered++;cout<<"uncovered "<<C<<","<<a<<","<<b<<","<<h<<","<<d<<"\\n";}
      }
     }
    }
   }
  }
 }
 cout<<"C<=1000 pairs="<<cnt<<" neg="<<neg<<" unit_target="<<c1<<" nonunit_target="<<c2<<" unit_target_uncovered="<<uncovered<<"\\n";
 assert(cnt==2294&&neg==0&&c1==890&&c2==1404&&uncovered==6);
}
