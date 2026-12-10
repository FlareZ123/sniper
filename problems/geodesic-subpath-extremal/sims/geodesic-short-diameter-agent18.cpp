// Exact integer relaxation for diameter at most four, following the Director's
// overlap-convolution argument with precomputed degree/triple caps.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;using I=int64_t;
I target(int n){I z=1;int k=n%3==0?(n-6)/3:n%3==1?(n-10)/3:(n-8)/3;assert(k>=0);for(int i=0;i<k;++i)z*=3;return n%3==0?(121*z+66*k-9)/4:n%3==1?(529*z+66*k+31)/4:(253*z+66*k+11)/4;}
constexpr int M=20;
struct Bound{
 int r,s,maxC;int d[M]{};int mid[M][M][M]{};int pp[M][M][M]{};int pm[M][M]{};int tri[M][M][M]{};
 unordered_map<I,int> profiles;I count=0;
 Bound(int a,int b):r(a),s(b),maxC(r*(r-1)/2*s){assert(r<M&&s<M);for(int a=1;a<=s;++a)for(int b=1;b<=s;++b){int lo=max(0,a+b-s),hi=min(a,b);for(int c=lo;c<=hi;++c)pm[a][b]=max(pm[a][b],pp[a][b][c]=c*(a+b-2*c+(a-c)*(b-c)));if(a+b<=s)for(int c=1;c<=s;++c)for(int u=1;u<=min(a,c);++u)for(int v=1;v<=min(b,c-u);++v)mid[a][b][c]=max(mid[a][b][c],u*v);}
 for(int a=1;a<=s;++a)for(int b=1;b<=s;++b)for(int c=1;c<=s;++c)tri[a][b][c]=max({mid[a][b][c],mid[a][c][b],mid[b][c][a]});}
 void eval(){++count;int E=0,L=0;for(int i=0;i<r;++i){E+=d[i];L+=d[i]*(d[i]-1)/2;}assert(L<10000&&maxC<10000);vector<int> dp(maxC+1,-1),nx(maxC+1,-1);dp[0]=0;int low=0,high=0,tc=0,pc=0;
  for(int i=0;i<r;++i)for(int j=i+1;j<r;++j){int a=d[i],b=d[j],lo=max(0,a+b-s),hi=min(a,b),q=0;pc+=pm[a][b];if(lo==0)for(int k=0;k<r;++k)if(k!=i&&k!=j)q+=mid[a][b][d[k]];
   fill(nx.begin()+low+lo,nx.begin()+high+hi+1,-1);for(int v=low;v<=high;++v)if(dp[v]>=0)for(int c=lo;c<=hi;++c)nx[v+c]=max(nx[v+c],dp[v]+pp[a][b][c]+(c==0?q:0));dp.swap(nx);low+=lo;high+=hi;
   for(int k=j+1;k<r;++k)tc+=tri[a][b][d[k]];
  }
  for(int C=low;C<=high;++C)if(dp[C]>=0){I key=I(E)*100000000+I(L)*10000+C;int z=min(dp[C],pc+tc);auto it=profiles.find(key);if(it==profiles.end())profiles.emplace(key,z);else it->second=max(it->second,z);}
 }
 void gen(int i,int lo){if(i==r){eval();return;}for(int v=lo;v<=s;++v){d[i]=v;gen(i+1,v);}}
};
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):15,hi=argc>2?atoi(argv[2]):lo;for(int n=lo;n<=hi;++n){I glob=0;int split=0;for(int r=1;r<=n/2;++r){Bound a(r,n-r),b(n-r,r);a.gen(0,1);b.gen(0,1);I v=0;for(auto [k,z]:a.profiles){int E=k/100000000,L=k/10000%10000,C=k%10000;auto it=b.profiles.find(I(E)*100000000+I(C)*10000+L);if(it==b.profiles.end())continue;v=max(v,I(n)+E+L+C+min(z,it->second));}if(v>glob){glob=v;split=r;}cout<<"n "<<n<<" split "<<r<<","<<n-r<<" profiles "<<a.count<<","<<b.count<<" U "<<v<<endl;}cout<<"n "<<n<<" D4 U "<<glob<<" L "<<target(n)<<" split "<<split<<","<<n-split<<(glob<target(n)?" EXCLUDED":" OPEN")<<endl;}}
