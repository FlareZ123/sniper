#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <array>
#include <algorithm>
using U=uint32_t; using C=uint64_t;
U mul(U a,U b,int n){ U c=0, mask=(1u<<n)-1; for(int i=0;i<n;++i){U r=(a>>(i*n))&mask, s=0; while(r){int j=__builtin_ctz(r);r&=r-1;s^=(b>>(j*n))&mask;}c|=s<<(i*n);}return c; }
int bound(int n,int d){int r=(n+d-1)/d,b=1<<30;for(int k=r;k<=n;++k)b=std::min(b,(k-r)*(k-r+1)/2+k*(((d-1)*(n-k)+d-1)/d));return b;}
int val(C a){assert(a);return __builtin_ctzll(a);}
int main(){for(int n=1;n<=4;++n){U I=0;for(int i=0;i<n;++i)I|=1u<<(i*n+i);std::vector<U> x2,x4;for(U x=0;x<(1u<<(n*n));++x){U y=mul(x,x,n);if(!y)x2.push_back(x^I);if(!mul(y,y,n))x4.push_back(x^I);}C e2=0,e3=0,mix=0,d8=0,q8=0;const size_t N=x2.size();std::vector<std::vector<C>> adj(N,std::vector<C>((N+63)/64));for(size_t i=0;i<N;++i)for(size_t j=0;j<N;++j)if(mul(x2[i],x2[j],n)==mul(x2[j],x2[i],n)){++e2;adj[i][j/64]|=1ull<<(j%64);}for(size_t i=0;i<N;++i)for(size_t j=0;j<N;++j)if((adj[i][j/64]>>(j%64))&1)for(size_t k=0;k<adj[i].size();++k)e3+=__builtin_popcountll(adj[i][k]&adj[j][k]);for(U x:x4){U xx=mul(x,x,n),xi=mul(xx,x,n);for(U y:x2){if(mul(x,y,n)==mul(y,x,n))++mix;if(mul(x,y,n)==mul(y,xi,n))++d8;}for(U y:x4)if(mul(y,y,n)==xx&&mul(x,y,n)==mul(y,xi,n))++q8;}
std::array<C,7> counts={x2.size(),x4.size(),e2,e3,mix,d8,q8};std::array<int,7> ds={2,4,4,8,8,8,8};std::array<const char*,7> names={"C2","C4","C2^2","C2^3","C4xC2","D8","Q8"};for(int i=0;i<7;++i){int b=bound(n,ds[i]);assert(val(counts[i])>=b);std::cout<<n<<" "<<names[i]<<" "<<counts[i]<<" "<<val(counts[i])<<" "<<b<<"\n";}}}
