#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint32_t;
int pc(U x){return __builtin_popcount(x);}
int first(U x){return __builtin_ctz(x);}
int main(){
  uint64_t all=0, unique=0, equality=0, large=0;
  for(int a=2;a<=5;a++)for(int b=2;b<=a;b++)for(int c=0;a+b+c<=7;c++){
    int n=2+a+b+c; U full=(1u<<n)-1;
    U A=((1u<<a)-1)<<2, B=((1u<<b)-1)<<(2+a), C=full&~(3u|A|B);
    vector<pair<int,int>> free_edges={{0,1}};
    for(int i=2;i<n;i++)for(int j=i+1;j<n;j++)free_edges.emplace_back(i,j);
    uint64_t total=1ull<<free_edges.size(), good=0;
    for(uint64_t mask=0;mask<total;mask++){
      U h[10]={B,A};
      for(int i=2;i<n;i++)if((A>>i)&1)h[i]|=2u;else if((B>>i)&1)h[i]|=1u;
      for(size_t t=0;t<free_edges.size();t++)if((mask>>t)&1){auto [i,j]=free_edges[t];h[i]|=1u<<j;h[j]|=1u<<i;}
      ++all;
      bool ok=true;
      for(int i=0;i<n;i++)if(h[i]==0||pc(h[i])==n-1){ok=false;break;}
      if(!ok)continue;
      for(int i=0;i<n&&ok;i++)for(int j=i+1;j<n;j++)if((i||j!=1)&&!(h[i]&h[j])){ok=false;break;}
      if(!ok)continue;
      ++unique;++good;
      int m=0,s=0,l=0,ma=0,mb=0,e=mask&1;
      for(int i=2;i<n;i++)if((A>>i)&1){m+=pc(h[i]&B);ma+=pc(h[i]&A);}else if((B>>i)&1){mb+=pc(h[i]&B);}else{s+=pc(h[i]&(A|B))-2;l+=pc(h[i]&C);}
      ma/=2;mb/=2;l/=2;
      auto trees=[&](U X){int t=0;while(X){U comp=1u<<first(X),old=0;while(comp!=old){old=comp;for(U y=comp;y;y&=y-1)comp|=h[first(y)]&X;}int deg=0;for(U y=comp;y;y&=y-1)deg+=pc(h[first(y)]&comp);assert(deg>=2*(pc(comp)-1));t+=(deg==2*(pc(comp)-1));X&=~comp;}return t;};
      int ta=trees(A),tb=trees(B),budget=m+s+l+e;
      assert(budget>=3&&budget>=1+ta+tb);
      if(budget==3&&ma==a-1&&mb==b-1){++equality;assert(b==2);if(a>=4){++large;assert(e==1&&m==2&&s==0&&l==0);int center=-1;for(int i=2;i<2+a;i++)if(pc(h[i]&B)==2)center=i;assert(center>=0);assert((h[center]&A)==(A&~(1u<<center)));}}
    }
    cout<<"a="<<a<<" b="<<b<<" c="<<c<<" unique="<<good<<" tested="<<total<<"\n";
  }
  cout<<"PASS tested="<<all<<" unique="<<unique<<" local_equal="<<equality<<" large_equal="<<large<<"\n";
}
