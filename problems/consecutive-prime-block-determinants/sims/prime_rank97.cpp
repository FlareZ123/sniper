// Independent exact Lehmer prime count. All divisions are integer floors.
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using U=uint64_t;using W=__uint128_t;
constexpr unsigned N=3000000, A=100, B=100000;
std::vector<unsigned> primes,pi(N+1);std::vector<std::vector<unsigned>> ph(A,std::vector<unsigned>(B));std::unordered_map<U,U> memo;
U root(U x,unsigned k){U a=U(powl((long double)x,1.0L/k));auto power=[&](U y){W z=1;for(unsigned i=0;i<k;++i)z*=y;return z;};while(power(a+1)<=x)++a;while(power(a)>x)--a;return a;}
void init(){std::vector<bool> good(N+1,true);good[0]=good[1]=false;for(unsigned i=2;i<=N;++i){if(good[i]){primes.push_back(i);if(U(i)*i<=N)for(unsigned j=i*i;j<=N;j+=i)good[j]=false;}pi[i]=primes.size();}for(unsigned x=0;x<B;++x)ph[0][x]=x;for(unsigned s=1;s<A;++s)for(unsigned x=0;x<B;++x)ph[s][x]=ph[s-1][x]-ph[s-1][x/primes[s-1]];}
U phi(U x,U s){if(s==0)return x;if(x<B&&s<A)return ph[s][x];if(x<primes[s-1])return 1;return phi(x,s-1)-phi(x/primes[s-1],s-1);}
U lehmer(U x){if(x<=N)return pi[x];auto it=memo.find(x);if(it!=memo.end())return it->second;U a=lehmer(root(x,4)),b=lehmer(root(x,2)),c=lehmer(root(x,3));assert(b<=primes.size());U v=phi(x,a)+(b+a-2)*(b-a+1)/2;for(U i=a;i<b;++i){U w=x/primes[i];v-=lehmer(w);if(i<c){U lim=lehmer(root(w,2));for(U j=i;j<lim;++j)v-=lehmer(w/primes[j])-j;}}return memo[x]=v;}
int main(int argc,char**argv){init();assert(lehmer(100000000)==5761455);assert(lehmer(1000000000)==50847534);for(int i=1;i<argc;++i){U x=std::stoull(argv[i]);assert(x<=U(N)*N);std::cout<<x<<" "<<lehmer(x)<<" "<<lehmer(x-1)<<"\n";}}
