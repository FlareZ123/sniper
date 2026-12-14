// Complete support-only enumeration for k=5,6. All operations exact.
#include <array>
#include <algorithm>
#include <iostream>
#include <vector>
#include <set>
#include <cstdint>
#include <cstdlib>
using namespace std;
using G=array<unsigned,12>;
bool cyclic(const G&g,unsigned s){while(s){unsigned t=s;for(unsigned i=0;i<12;i++)if((s>>i&1)&&!(g[i]&s)){t^=1u<<i;break;}if(s==t)return true;s=t;}return false;}
bool allcyc(const G&g,int n,int k){for(unsigned s=1;s<(1u<<n);s++)if(__builtin_popcount(s)==k&&!cyclic(g,s))return false;return true;}
uint64_t canon(const G&g,int n){vector<int>p(n);for(int i=0;i<n;i++)p[i]=i;uint64_t best=-1ull;do{uint64_t x=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){x=x*3+((g[p[i]]>>p[j]&1)?1:(g[p[j]]>>p[i]&1)?2:0);}best=min(best,x);}while(next_permutation(p.begin(),p.end()));return best;}
G decode(uint64_t x,int n){G g{};for(int i=n-2;i>=0;i--)for(int j=n-1;j>i;j--){auto a=x%3;x/=3;if(a==1)g[i]|=1u<<j;if(a==2)g[j]|=1u<<i;}return g;}
bool tri(const G&g,int n){for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(g[i]>>j&1)for(int k=0;k<n;k++)if((g[j]>>k&1)&&(g[k]>>i&1))return true;return false;}
void print(const G&g,int n){for(int i=0;i<n;i++){for(int j=0;j<n;j++)cout<<(g[i]>>j&1);cout<<"\n";}}
int main(int argc,char**argv){
 int k=argc>1?atoi(argv[1]):5,limit=argc>2?atoi(argv[2]):k+3;
 if(k<4||k>6||limit<k||limit>9)return 1;
 set<uint64_t>S;int p3=1;for(int i=0;i<k*(k-1)/2;i++)p3*=3;
 for(int x=0;x<p3;x++){auto g=decode(x,k);if(!tri(g,k)&&allcyc(g,k,k))S.insert(canon(g,k));}
 cout<<"n="<<k<<" types="<<S.size()<<endl;
 for(int n=k+1;n<=limit;n++){
  set<uint64_t>T;long long passed=0;
  for(auto code:S){auto g=decode(code,n-1);int b=1;for(int i=0;i<n-1;i++)b*=3;
   for(int z=0;z<b;z++){auto h=g;int a=z;for(int i=0;i<n-1;i++){int v=a%3;a/=3;if(v==1)h[i]|=1u<<(n-1);if(v==2)h[n-1]|=1u<<i;}if(tri(h,n)||!allcyc(h,n,k))continue;passed++;T.insert(canon(h,n));}
  }
  S.swap(T);cout<<"n="<<n<<" types="<<S.size()<<" labeled_extensions="<<passed<<endl;if(S.empty())break;
  if(S.size()<=15)for(auto x:S){cout<<"code="<<x<<"\n";print(decode(x,n),n);cout<<endl;}
 }
}
