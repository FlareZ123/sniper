#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using ll=long long;
ll C(int n,int k){if(k<0||k>n||n<0)return 0;ll r=1;for(int i=1;i<=k;i++)r=r*(n-i+1)/i;return r;}
int bit(int a,int b,int c){return 1<<(a<b?(b<c?0:(a<c?1:3)):(a<c?2:(b<c?4:5)));}
int mask(initializer_list<int> x){int m=0;for(int v:x)m|=1<<v;return m;}
int main(){const int N=10;ll comps=0,cells=0,perms=0;for(int n=0;n<=N;n++){
 array<array<ll,N+1>,64> support{};vector<int> p(n);iota(p.begin(),p.end(),1);
 do{perms++;int m=0;bool stop=false;for(int i=0;i<n&&!stop;i++)for(int j=i+1;j<n&&!stop;j++)for(int k=j+1;k<n;k++){m|=bit(p[i],p[j],p[k]);if(__builtin_popcount((unsigned)m)>3){stop=true;break;}}
 if(!stop){int k=0;for(int i=1;i<n;i++)k+=p[i-1]>p[i]+1;support[m][k]++;}
 }while(next_permutation(p.begin(),p.end()));
 for(int s=0;s<64;s++)if(__builtin_popcount((unsigned)s)<=3){array<ll,N+1> a{},b{};for(int r=s;;r=(r-1)&s){for(int k=0;k<=N;k++)a[k]+=support[r][k];if(!r)break;}
 if(n<3)b[0]=(n==2?2:1);else if(n==3){for(int i=0;i<6;i++)if(s>>i&1)b[i==3||i==4]++;}
 else{int k=__builtin_popcount((unsigned)s);if(k<=2){if(s==mask({0})||s==mask({5}))b[0]=1;else if(s==mask({0,1})||s==mask({0,2})||s==mask({0,5})||s==mask({1,5})||s==mask({2,5}))b[0]=2;else if(s==mask({0,3})||s==mask({0,4})||s==mask({3,5})||s==mask({4,5}))b[0]=b[1]=1;else if(n==4&&s==mask({1,2}))b[0]=1;else if(n==4&&s==mask({3,4}))b[1]=1;}
 else if(s==mask({0,1,2})){ll f=1,g=1;for(int i=2;i<=n;i++){ll h=f+g;f=g;g=h;}b[0]=g;}
 else if(s==mask({3,4,5})){for(int k=0;k<=n/2;k++){int l=n-2*k;if(!l){b[k-1]++;continue;}for(int j=1;j<=min(l,k+1);j++)b[k+j-1]+=C(k+1,j)*C(l-1,j-1);}}
 else if(s==mask({0,1,5})||s==mask({0,2,5})||s==mask({1,2,5}))b[0]=n;
 else if(s==mask({0,3,4})){b[0]=1;b[1]=n-1;}
 else if(s==mask({1,2,3})||s==mask({1,2,4})){b[0]=n==4;}
 else if(s==mask({1,3,4})||s==mask({2,3,4})){b[1]=n==4;}
 else{b[0]=2;b[1]=n-2;}}
 if(a!=b){cerr<<"mismatch n="<<n<<" s="<<s<<endl;return 1;}comps++;for(auto x:a)cells+=(x>0);
 }
}cout<<"permutations "<<perms<<", all-set histograms "<<comps<<", nonzero cells "<<cells<<endl;}
