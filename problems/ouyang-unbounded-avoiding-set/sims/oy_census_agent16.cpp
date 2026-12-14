#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using A=array<int,6>;
int mod(int x,int n){x%=n;return x<0?x+n:x;}
bool packing(const A&s,int n){
 // Literal 0, all ordered pair differences, and all differences of disjoint unordered pairs.
 uint64_t bits[16]={1};
 auto add=[&](int v){v=mod(v,n);uint64_t mask=1ULL<<(v%64);auto &word=bits[v/64];if(word&mask)return false;word|=mask;return true;};
 for(int i=0;i<6;i++)for(int j=0;j<6;j++)if(i!=j&&!add(s[i]-s[j]))return false;
 for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)for(int k=0;k<6;k++)for(int l=k+1;l<6;l++)if(i!=k&&i!=l&&j!=k&&j!=l&&!add(s[i]+s[j]-s[k]-s[l]))return false;
 return true;
}
A canon(const A&s,int n){A best;best.fill(n);for(int u=1;u<n;u++)if(gcd(u,n)==1)for(int z:s){A t;for(int i=0;i<6;i++)t[i]=mod(u*(s[i]-z),n);sort(t.begin(),t.end());if(t<best)best=t;}return best;}
int main(int argc,char**argv){int lo=atoi(argv[1]),hi=atoi(argv[2]);for(int n=lo;n<=hi;n++){if(n>1024)return 2;long long cnt=0,pass=0;set<A> cs;for(int t=1;t<n;t++){int f=mod(2*t,n);if(f==0||gcd(f,n)!=f)continue;for(int a=1;a<n;a++)if(a!=f)for(int b=a+1;b<n;b++)if(b!=f)for(int d=1;d<n;d++)if(d!=f&&d!=a&&d!=b){int e=mod(a+b-d-t,n);if(e<=d||e==f||e==a||e==b)continue;A s={a,b,0,d,e,f};cnt++;if(packing(s,n)){pass++;cs.insert(canon(s,n));}}}cout<<n<<" "<<cnt<<" "<<pass<<" "<<cs.size()<<"\n";for(auto s:cs){cout<<"S "<<n;for(int x:s)cout<<" "<<x;cout<<"\n";}}}
