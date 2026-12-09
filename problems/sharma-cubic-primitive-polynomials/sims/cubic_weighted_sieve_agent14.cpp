// Exact finite sieve with complete coverage of the odd admissible field orders below the split/nonsplit cutoffs.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std; using u64=uint64_t;using u128=__uint128_t;
const u64 S=1ull<<24;
vector<int> spf,primes,L; vector<u64> LP{1};
void init(int limit){spf.assign(limit+1,0);for(int i=2;i<=limit;i++){if(!spf[i]){spf[i]=i;primes.push_back(i);if(i%6==1 && LP.back()<=1ull<<50){L.push_back(i);LP.push_back(LP.back()*i);}}for(int p:primes){u64 x=(u64)p*i;if(x>(u64)limit||p>spf[i])break;spf[x]=p;}}}
vector<u64> factors(int n){vector<u64>a;while(n>1){int p=spf[n];a.push_back(p);while(n%p==0)n/=p;}return a;}
vector<u64> Qupper(u64 x,bool split){vector<u64>b;if(split)b.push_back(3);for(size_t i=0;i<L.size();i++){if(LP[i+1]>x)break;b.push_back(L[i]);}return b;}
vector<u64> Qactual(u64 x,bool split){vector<u64>b;if(split)b.push_back(3);for(int p:primes){if(p%6!=1)continue;if((u64)p*p>x)break;if(x%p==0){b.push_back(p);while(x%p==0)x/=p;}}if(x>1)b.push_back(x);return b;}
bool sieve(u64 q,const vector<u64>&a,const vector<u64>&b,bool weighted){int m=a.size(),n=b.size();bool split=q%3==1;u64 N=split?q-1:q+1;assert(m+n<=20);vector<u64>h(m+1),g(n+1);for(int i=0;i<m;i++)h[i+1]=h[i]+(S+a[i]-1)/a[i];for(int i=0;i<n;i++)g[i+1]=g[i]+(S+b[i]-1)/b[i];for(int k=0;k<=m;k++)for(int j=0;j<=n;j++){
 u64 hb=h[m]-h[k],hg=g[n]-g[j],tail=hb+hg;if(tail>=S)continue;u64 D=S-tail,rb=m-k,rg=n-j,W=1ull<<(k+j),G=1ull<<j;
 u64 U,V;if(weighted){U=(6*W-2*G-4)*D+(rb*S-hb)*6*W+(rg*S-hg)*(6*W-2*G);V=2*split*((G-1)*D+(rg*S-hg)*G);}else{U=6*((W-1)*D+((rb+rg)*S-hb-hg)*W);V=0;}
 if(N*D>V && (u128)(N*D-V)*(N*D-V)>(u128)q*U*U)return true;
 }return false;}
int main(int argc,char**argv){int limit=argc>1?stoi(argv[1]):(1<<23)-1;bool weighted=argc>2?stoi(argv[2]):1;assert(limit<1<<23);init(limit);int count=0,pass0=0,pass1=0,powers=0,powerfails=0;vector<pair<int,int>> fails;for(int p:primes){if(p==2||p==3)continue;for(u64 q=p;q<=(u64)limit;q*=p){if(q%4!=1 || (q%3==2&&q>=1ull<<21))continue;count++;powers+=q!=(u64)p;bool split=q%3==1;auto a=factors(q-1);if(split)a.erase(find(a.begin(),a.end(),3));u64 Q=q*q+q+1;if(split)Q/=3;auto b=Qupper(Q,split);if(sieve(q,a,b,weighted)){pass0++;continue;}b=Qactual(Q,split);if(sieve(q,a,b,weighted)){pass1++;continue;}fails.push_back({(int)q,p});powerfails+=q!=(u64)p;}}sort(fails.begin(),fails.end());cerr<<"count "<<count<<" properpowers "<<powers<<" upper "<<pass0<<" exact "<<pass1<<" fails "<<fails.size()<<" properfail "<<powerfails<<" max "<<(fails.empty()?0:fails.back().first)<<"\n";for(auto [q,p]:fails)cout<<q<<" "<<p<<"\n";}
