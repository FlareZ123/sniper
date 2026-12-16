// Agent11: missing odd-field class; adapted from general_cubic_sieve.cpp, blob a5a0d365a2c6854cdbfc0ee0053a2423fa08468d.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using u64=uint64_t;using u128=__uint128_t;
const u64 S=1ull<<20;
vector<int> spf,primes,L;
vector<u64> LP{1};
void init(int limit){spf.assign(limit+1,0);for(int i=2;i<=limit;i++){if(!spf[i]){spf[i]=i;primes.push_back(i);if(i%6==1 && LP.back()<=1ull<<51){L.push_back(i);LP.push_back(LP.back()*i);}}for(int p:primes){u64 x=(u64)p*i;if(x>(u64)limit||p>spf[i])break;spf[x]=p;}}}
vector<u64> factors(int n){vector<u64> a;while(n>1){int p=spf[n];a.push_back(p);while(n%p==0)n/=p;}return a;}
vector<u64> Qupper(u64 x){vector<u64>b;for(size_t i=0;i<L.size();i++){if(LP[i+1]>x)break;b.push_back(L[i]);}return b;}
vector<u64> Qactual(u64 x){vector<u64>b;for(int p:primes){if(p%6!=1)continue;if((u64)p*p>x)break;if(x%p==0){b.push_back(p);while(x%p==0)x/=p;}}if(x>1)b.push_back(x);return b;}
bool sieve(u64 q,const vector<u64>&a,const vector<u64>&b){int m=a.size(),n=b.size();u64 C=6,N=q-1;assert(m+n<=20);vector<u64>h(m+1),g(n+1);for(int i=0;i<m;i++)h[i+1]=h[i]+(S+a[i]-1)/a[i];for(int i=0;i<n;i++)g[i+1]=g[i]+(S+b[i]-1)/b[i];for(int k=0;k<=m;k++)for(int j=0;j<=n;j++){u64 tail=h[m]-h[k]+g[n]-g[j];if(tail>=S)continue;u64 D=S-tail;int r=m+n-k-j;u64 W=1ull<<(k+j);u64 num=W*(2*D+max(r-1,0)*S)-D; // safe conservative also r=0
 if((u128)N*N*D*D > (u128)C*C*q*num*num)return true;}return false;}
int main(int argc,char**argv){int limit=argc>1?stoi(argv[1]):(1<<25)-1;init(limit);int count=0,pass0=0,pass1=0;vector<pair<int,int>> fails;for(int p:primes){for(u64 q=p;q<=(u64)limit;q*=p){if(q%4!=3)continue;count++;auto a=factors(q-1);u64 Q=q*q+q+1;if(Q%3==0)Q/=3;auto b=Qupper(Q);if(sieve(q,a,b)){pass0++;continue;}b=Qactual(Q);if(sieve(q,a,b)){pass1++;continue;}fails.push_back({(int)q,p});}}sort(fails.begin(),fails.end());cerr<<"count "<<count<<" upper "<<pass0<<" exact "<<pass1<<" fails "<<fails.size()<<" max "<<fails.back().first<<"\n";for(auto [q,p]:fails)cout<<q<<" "<<p<<"\n";}
