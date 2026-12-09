#include <immintrin.h>
#include <array>
#include <vector>
#include <iostream>
#include <cstdint>
#include <cassert>
using namespace std;
constexpr int K=16,L=8,H=6561,N=44;
struct alignas(32) Half { int8_t a[32]{}; int8_t v[L]{}; };
struct Kernel {int q;vector<array<int,N>> a;};
int main(){int np;cin>>np;for(int z=0;z<np;z++){int id,n[N],piv[K],non[N-K],M[K][N-K];cin>>id;for(int&i:n)cin>>i;for(int&i:piv)cin>>i;for(int&i:non)cin>>i;for(auto&r:M)for(int&i:r)cin>>i;int nb;cin>>nb;vector<Kernel>bs(nb);for(auto&b:bs){int sz;cin>>b.q>>sz;b.a.resize(sz);for(auto&v:b.a)for(int&i:v)cin>>i;}vector<Half>A(H),B(H);for(int h=0;h<H;h++){int x=h;for(int k=0;k<L;k++){int s=x%3-1;x/=3;A[h].v[k]=B[h].v[k]=s;for(int i=0;i<N-K;i++){A[h].a[i]=(A[h].a[i]+s*M[k][i]+5)%5;B[h].a[i]=(B[h].a[i]+s*M[k+L][i]+5)%5;}}}long long raw=0,bal=0,sol=0;const __m256i two=_mm256_set1_epi8(2),three=_mm256_set1_epi8(3),seven=_mm256_set1_epi8(7),eight=_mm256_set1_epi8(8);for(int a=0;a<H;a++){auto aa=_mm256_load_si256((__m256i*)A[a].a);for(int b=0;b<H;b++){auto x=_mm256_add_epi8(aa,_mm256_load_si256((__m256i*)B[b].a));auto v=_mm256_or_si256(_mm256_or_si256(_mm256_cmpeq_epi8(x,two),_mm256_cmpeq_epi8(x,three)),_mm256_or_si256(_mm256_cmpeq_epi8(x,seven),_mm256_cmpeq_epi8(x,eight)));if(_mm256_movemask_epi8(v))continue;raw++;int w[N]{};for(int j=0;j<L;j++){w[piv[j]]=A[a].v[j];w[piv[L+j]]=B[b].v[j];}alignas(32) int8_t zz[32];_mm256_store_si256((__m256i*)zz,x);for(int j=0;j<N-K;j++){int t=zz[j]%5;w[non[j]]=t==4?-1:t;assert(w[non[j]]>=-1&&w[non[j]]<=1);}int wt=0,proj=0;for(int i=0;i<N;i++){wt+=n[i]*w[i];proj+=i*n[i]*w[i];}if(wt||proj%44)continue;int i=0;while(i<N&&!w[i])i++;if(i==N||w[i]<0)continue;bal++;bool ok=true;for(auto&k:bs){for(auto&v:k.a){int s=0;for(int i=0;i<N;i++)s+=v[i]*w[i];if(s%k.q){ok=false;break;}}if(!ok)break;}if(!ok)continue;sol++;cout<<id;for(int i:w)cout<<' '<<i;cout<<'\n';}}cerr<<id<<' '<<raw<<' '<<bal<<' '<<sol<<'\n'<<flush;} }
