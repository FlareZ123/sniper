// g++ -O3 -std=c++17 regular-diagonal-agent34.cpp -o check && ./check 5
// Independent literal primitive-prefix census, signed binomial continuation,
// and free-interior recurrence comparison. No numerical premise in proof.
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using I=__int128_t;
constexpr int K=5, M=12;
int k; vector<int>w; array<int,K> first{},last{};
long long packed=0;
array<I,M+1> actual{},poly{},allfree{};
I binom(int n,int r){I x=1;for(int j=0;j<r;j++)x=x*(n-j)/(j+1);return x;}
void count(){
  ++packed;int fs[K]={},cs[K]={};bool freeinterior=true;
  for(int i=0;i<int(w.size());i++){
    int b=w[i];bool c=false;
    for(int a=0;a<b;a++)if(first[a]<i&&i<last[a]){c=true;break;}
    if(c){++cs[b];if(first[b]<i&&i<last[b])freeinterior=false;}else ++fs[b];
  }
  for(int m=1;m<=M;m++){
    I a=1,p=1;
    for(int b=0;b<k;b++){
      if(!fs[b]){p=0;if(cs[b]!=m)a=0;}
      else{
        p*=binom(m-cs[b]-1,fs[b]-1);
        if(m<fs[b]+cs[b])a=0;else a*=binom(m-cs[b]-1,fs[b]-1);
      }
    }
    actual[m]+=a;poly[m]+=p;if(freeinterior)allfree[m]+=a;
  }
}
void dfs(int seen,int blocked,array<int,K>after){
  if(seen==((1<<k)-1))count();
  for(int b=0;b<k;b++){
    if((blocked>>b&1)||(!w.empty()&&w.back()==b))continue;
    int nb=blocked;auto na=after;
    for(int a=0;a<b;a++)if(seen>>a&1){if(na[a]>>b&1)nb|=1<<a;na[a]|=1<<b;}
    int of=first[b],ol=last[b];if(!(seen>>b&1))first[b]=w.size();last[b]=w.size();
    w.push_back(b);dfs(seen|1<<b,nb,na);w.pop_back();first[b]=of;last[b]=ol;
  }
}
I recurrence(int m,int n){
  vector<I>B(n+1);B[0]=1;
  for(int j=1;j<=n;j++){
    // Ordered blocks of sizes n_1,...,n_(m-1), with a labelled multinomial.
    auto f=[&](auto&&self,int block,int remaining,I weight)->void{
      if(block==m-1){if(!remaining)B[j]+=weight;return;}
      for(int q=0;q<=remaining;q++){
        I z=weight*binom(remaining,q)*B[q];
        if(block==0||block==m-2)z*=m*q+1;
        self(self,block+1,remaining-q,z);
      }
    };
    f(f,0,j-1,1);
  }
  return B[n];
}
void print(I a){if(a<0){cout<<'-';a=-a;}if(a>=10)print(a/10);cout<<int(a%10);}
int main(int argc,char**argv){
  int limit=argc>1?atoi(argv[1]):5;assert(1<=limit&&limit<=K);
  for(k=1;k<=limit;k++){
    packed=0;actual.fill(0);poly.fill(0);allfree.fill(0);dfs(0,0,{});
    cout<<"k="<<k<<" packed="<<packed<<"\n";
    for(int m=1;m<=M;m++){
      if(m>=k-1)assert(actual[m]==poly[m]);
      if(m>=3)assert(allfree[m]==recurrence(m,k));
      cout<<m<<" ";print(actual[m]);cout<<" ";print(poly[m]);cout<<" ";print(actual[m]-poly[m]);cout<<" ";print(allfree[m]);cout<<'\n';
    }
    if(k==4)assert(actual[2]==1023&&poly[2]==1025);
    if(k==5)assert(actual[3]==1047074&&poly[3]==1046926);
  }
  cout<<"PASS diagonal stability and free-interior recurrence\n";
}
