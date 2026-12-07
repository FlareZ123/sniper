#include <algorithm>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
using namespace std; using U=uint64_t;
int n=36,s=6; U full=(1ULL<<36)-1; U shifts[64]; int mx[64]; U witness[64];
long long tested=0,tilers=0,comps=0; int best=-100000;
U rot(U x,int d){return d?((x<<d)|(x>>(n-d)))&full:x;}
void update(U r){++comps;for(int u=0;u<n;u++){U a=rot(r,u);int h=0;for(int k=1;k<=n;k++){h+=(a>>(k-1))&1;if(h>mx[k]){mx[k]=h;witness[k]=a;}}}}
void dfs(U cover,U r){if(cover==full){update(r);return;}int bestcnt=100;U cand=0,uncovered=full^cover;while(uncovered){int p=countr_zero(uncovered);uncovered&=uncovered-1;U options=0;for(int i=0;i<n;i++)if((shifts[i]>>p&1)&&!(shifts[i]&cover))options|=1ULL<<i;int t=popcount(options);if(t<bestcnt){bestcnt=t;cand=options;if(t<=1)break;}}while(cand){int i=countr_zero(cand);cand&=cand-1;dfs(cover|shifts[i],r|1ULL<<i);}}
void print(U x){for(int i=0;i<n;i++)if(x>>i&1)cout<<i<<",";}
void check(U l){for(int i=1;i<n;i++)if(rot(l,i)<l)return;
 ++tested;for(int i=0;i<n;i++)shifts[i]=rot(l,i);for(int k=0;k<=n;k++){mx[k]=0;witness[k]=0;}long long prev=comps;dfs(l,1);if(comps==prev)return;++tilers;
 for(int u=0;u<n;u++){U L=rot(l,u);for(int k=1;k<=n;k++){int t=0;for(int i=0;i<k;i++)if(L>>i&1)t+=mx[k-i];if(t-k>best){best=t-k;cerr<<"best "<<best<<" k="<<k<<" tested="<<tested<<" tilers="<<tilers<<"\n";}if(t>k){cout<<"COUNTER n="<<n<<" s="<<s<<" k="<<k<<" T="<<t<<" L=";print(L);cout<<"\n";for(int i=0;i<n;i++)if(L>>i&1){cout<<"row "<<i<<":";print(witness[max(0,k-i)]?witness[max(0,k-i)]:witness[n]);cout<<"\n";}exit(1);}}}}
void choose(int i,int rem,U l){if(!rem){check(l);return;}for(;i<=n-rem;i++)choose(i+1,rem-1,l|(1ULL<<i));}
int main(int argc,char**argv){if(argc>1)n=atoi(argv[1]);if(argc>2)s=atoi(argv[2]);if(n<1||n>=64||s<1||s>n||n%s){cerr<<"require 1<=n<64 and s divides n\n";return 2;}full=(1ULL<<n)-1;choose(1,s-1,1);cout<<"PASS n="<<n<<" s="<<s<<" representatives="<<tested<<" tilers="<<tilers<<" complements normalized="<<comps<<" best="<<best<<"\n";}
