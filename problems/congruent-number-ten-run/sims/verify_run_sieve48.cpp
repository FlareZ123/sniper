// Exact modular theta convolution. 2013265921 = 15*2^27+1, root 31.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;
using u32=uint32_t;using u64=uint64_t;
constexpr u32 P=2013265921,R=31;
u32 mul(u32 a,u32 b){return u64(a)*b%P;}
u32 powmod(u32 a,u32 n){u32 r=1;while(n){if(n&1)r=mul(r,a);a=mul(a,a);n>>=1;}return r;}
u32 add(u32 a,u32 b){u32 s=a+b;return s>=P?s-P:s;}
u32 sub(u32 a,u32 b){return a>=b?a-b:a+P-b;}
void ntt(vector<u32>& a,bool inv,const vector<u32>& roots){size_t n=a.size();
 for(size_t i=1,j=0;i<n;++i){size_t b=n>>1;while(j&b){j^=b;b>>=1;}j^=b;if(i<j)swap(a[i],a[j]);}
 for(size_t len=2;len<=n;len*=2){size_t h=len/2;for(size_t i=0;i<n;i+=len)for(size_t j=0;j<h;++j){u32 u=a[i+j],v=mul(a[i+j+h],roots[h+j]);a[i+j]=add(u,v);a[i+j+h]=sub(u,v);}}
 if(inv){reverse(a.begin()+1,a.end());u32 ni=powmod(n,P-2);for(auto& x:a)x=mul(x,ni);}}
void series(vector<u32>& a,int c,int N){fill(a.begin(),a.end(),0);a[0]=1;for(int64_t j=1;c*j*j<=N;++j)a[c*j*j]=2;}
int sf(int n){for(int p=2;p*p<=n;++p)while(n%(p*p)==0)n/=p*p;return n;}
int main(int argc,char**argv){int N=argc>1?stoi(argv[1]):8783204;size_t L=1;while(L<=3ULL*N)L*=2;assert(L<=(1ULL<<27));
 // Trial division verifies the modulus prime; factors P-1 are 2,3,5.
 for(u32 d=2;u64(d)*d<=P;++d)assert(P%d);
 for(u32 p:{2,3,5})assert(powmod(R,(P-1)/p)!=1);
 assert(powmod(R,P-1)==1);
 vector<u32> roots(L),a(L),b(L),c(L);for(size_t len=2;len<=L;len*=2){size_t h=len/2;u32 w=powmod(R,(P-1)/len);roots[h]=1;for(size_t j=1;j<h;++j)roots[h+j]=mul(roots[h+j-1],w);}
 series(a,1,N);series(b,8,N);b[0]=sub(b[0],2);for(int64_t j=1;32*j*j<=N;++j)b[32*j*j]=sub(b[32*j*j],4);
 ntt(a,false,roots);cerr<<"theta1\n";ntt(b,false,roots);cerr<<"theta8-2theta32\n";for(size_t i=0;i<L;++i)a[i]=mul(a[i],b[i]);
 series(c,2,N);ntt(c,false,roots);for(size_t i=0;i<L;++i)c[i]=mul(c[i],a[i]);ntt(c,true,roots);cerr<<"odd done\n";
 vector<uint8_t> ok(N+1);for(int n=1;n<=N;n+=2)ok[n]=c[n]==0;
 series(c,4,N);ntt(c,false,roots);for(size_t i=0;i<L;++i)c[i]=mul(c[i],a[i]);ntt(c,true,roots);cerr<<"even done\n";for(int n=2;n<=N;n+=2)ok[n]=c[n/2]==0;
 // Copy squarefree-part result into every square multiple in increasing order.
 // p need only range over primes; each stride is traversed in increasing n.
 vector<bool> prime(N+1,true);prime[0]=prime[1]=false;for(int p=2;p*p<=N;++p)if(prime[p]){for(int j=p*p;j<=N;j+=p)prime[j]=false;for(int n=p*p;n<=N;n+=p*p)ok[n]=ok[n/(p*p)];}
 // All windows up to the claimed first isolated run of each length.
 const int starts[]={0,34,1154,5,28,20,133,884,7995,16146,8783194,957317,7789,20308,129875,113099,5460};
 for(int k=1;k<=16;k++){assert(starts[k]+k<=N);size_t count=0;for(int n=1;n<=starts[k];n++){bool yes=true;for(int i=0;i<k;i++)yes&=ok[n+i];if(yes){++count;cout<<k<<" "<<n<<" "<<(n>1&&ok[n-1]?sf(n-1):0)<<" "<<(ok[n+k]?sf(n+k):0)<<"\n";}}cerr<<"length "<<k<<" candidate windows "<<count<<"\n";}
}
