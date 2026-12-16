#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using I=int64_t;
const I Q=8192;
const int LO[]={0,8192,12984,16384,19021,21176,22997,24576,25968,27213,28339,29368,30314,31189,32005,32768,33484,34160,34799,35405};
const int HI[]={0,8192,12985,16384,19022,21177,22998,24576,25969,27214,28340,29369,30315,31190,32006,32768,33485,34161,34800,35406};
struct Box {int l,u,k,v;};
vector<int> primes,pi;
I nodes=0,pruned=0,leaves=0,covered=0,total=0,threshold;
int N=1000000;
const int cuts[]={50000,10000,3000,1000};
I small_global[4];
I st[4],mass[4];
// all pairs 1 <= k <= n/2 in the rectangle; exact arithmetic count
I halfsum(I t){ if(t<=0)return 0; I a=t/2; return a*a + (t%2)*a; }
I area(Box b){int l=max(b.l,2*b.k),u=b.u; if(l>u)return 0; int t=min(u,2*b.v-1); I ans=0; if(l<=t) ans=halfsum(t)-halfsum(l-1)-(I)(b.k-1)*(t-l+1); int s=max(l,2*b.v); if(s<=u)ans+=(I)(u-s+1)*(b.v-b.k+1); return ans;}
bool norm(Box& b){b.l=max(b.l,2*b.k); b.v=min(b.v,b.u/2);return b.l<=b.u&&b.k<=b.v;}
// Independently derived bound on carries: k mod q > n mod q.
// min n-remainder is zero if n interval crosses a q-multiple; max k-remainder
// is q-1 if k interval crosses a q-multiple. Both formulas exact for integer intervals.
I large(Box b,int T){I s=0;int x=T+1;while(x<=b.u){int lq=b.l/x,uq=b.u/x,kq=b.k/x,vq=b.v/x,r=b.u;
for(int z:{b.l,b.u,b.k,b.v}){int q=z/x;if(q)r=min(r,z/q);}
// difference maxK-minN = A+B*p; require strictly positive.
I A=(kq==vq?b.v:-1)-(lq==uq?b.l:0);
I B=(kq==vq?-vq:1)+(lq==uq?lq:0);
int a=x,c=r;
if(B==0){if(A<=0)a=c+1;}else if(B>0){if(A+B*a<=0){int lo=a,hi=c+1;while(lo<hi){int m=lo+(hi-lo)/2;if(A+B*m>0)hi=m;else lo=m+1;}a=lo;}}
else if(A+B*c<=0){int lo=a-1,hi=c;while(lo<hi){int m=lo+(hi-lo+1)/2;if(A+B*m>0)lo=m;else hi=m-1;}c=lo;}
if(a<=c)s+=pi[c]-pi[a-1];
x=r+1;
}return s;}
I small(Box b,int T){I ans=0;for(int p:primes){if(p>T||p>b.u)break;int e=0;for(I q=p;q<=b.u;q*=p){I mn=b.l/q==b.u/q?b.l%q:0;I mx=b.k/q==b.v/q?b.v%q:q-1;if(mx>mn)++e;}assert(e<20);ans+=HI[e];}return ans;}
I score(int n,int k,bool upper){I s=0;for(int p:primes){if(p>n)break;int e=0;for(I q=p;q<=n;q*=p) e+=(k%q>n%q);s+=(upper?HI:LO)[e];}return s;}
void dfs(Box b){if(!norm(b))return;++nodes;I upper=0;for(int j=0;j<4;++j){int T=cuts[j];upper=Q*large(b,T)+(j==3?small(b,T):small_global[j]);if(upper<threshold){++pruned;++st[j];mass[j]+=area(b);covered+=area(b);return;}}
if(b.l==b.u&&b.k==b.v){++leaves;++covered;cout<<"LEAF "<<b.l<<' '<<b.k<<' '<<score(b.l,b.k,false)<<' '<<upper<<'\n';return;}
if(b.u-b.l>=2*(b.v-b.k)){int m=b.l+(b.u-b.l)/2;Box z=b;z.l=m+1;dfs(z);b.u=m;dfs(b);}else{int m=b.k+(b.v-b.k)/2;Box z=b;z.k=m+1;dfs(z);b.v=m;dfs(b);}}
int main(int argc,char**argv){int n=999973,k=499979,drop=8192;if(argc>1)N=atoi(argv[1]);if(argc>2)n=atoi(argv[2]);if(argc>3)k=atoi(argv[3]);if(argc>4)drop=atoi(argv[4]);assert(N<=1000000&&N>=2&&n<=N&&k>=1&&2*k<=n&&drop>=0);
vector<bool> sieve(N+1,true);pi.resize(N+1);sieve[0]=sieve[1]=false;for(int p=2;p<=N;p++){if(sieve[p]){primes.push_back(p);if((I)p*p<=N)for(int q=p*p;q<=N;q+=p)sieve[q]=false;}pi[p]=primes.size();}
for(int j=0;j<4;j++){for(int p:primes){if(p>cuts[j])break;int e=0;for(I q=p;q<=N;q*=p)++e;small_global[j]+=HI[e];}}
threshold=score(n,k,false)-drop;cout<<"THRESHOLD "<<threshold<<" incumbent "<<n<<' '<<k<<" drop "<<drop<<'\n';dfs({2,N,1,N/2});total=halfsum(N);assert(covered==total);cout<<"COMPLETE nodes="<<nodes<<" pruned="<<pruned<<" leaves="<<leaves<<" area="<<covered<<'\n';for(int j=0;j<4;j++)cout<<"STAGE "<<cuts[j]<<' '<<st[j]<<' '<<mass[j]<<'\n';}
