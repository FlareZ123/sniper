#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;using U=__uint128_t;
int n,s;U full;U shifts[128],opts[128],conf[128];vector<int>L;int span[128];U witness[128];
long long tested=0,periodic=0,primepass=0,tilers=0,comps=0,nodes=0;
int first(U x){auto lo=(uint64_t)x;return lo?__builtin_ctzll(lo):64+__builtin_ctzll((uint64_t)(x>>64));}
int pop(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
U bit(int x){return (U)1<<x;}
U rot(U x,int d){return d?((x<<d)|(x>>(n-d)))&full:x;}
void print(U x){while(x){int i=first(x);x^=bit(i);cout<<i<<",";}}
void update(U r){++comps;int a[256],m=0;U t=r;while(t){int i=first(t);t^=bit(i);a[m++]=i;}for(int i=0;i<m;i++)a[i+m]=a[i]+n;for(int h=1;h<=m;h++)for(int i=0;i<m;i++){int v=a[i+h-1]-a[i]+1;if(v<span[h]){span[h]=v;witness[h]=rot(r,(n-a[i])%n);}}}
void dfs(U cover,U r,U avail){++nodes;if(cover==full){update(r);return;}int best=1000;U cand=0,uncovered=full^cover;while(uncovered){int p=first(uncovered);uncovered^=bit(p);U o=opts[p]&avail;int t=pop(o);if(t<best){best=t;cand=o;if(t<=1)break;}}while(cand){int i=first(cand);cand^=bit(i);dfs(cover|shifts[i],r|bit(i),avail&~conf[i]);}}
bool primepower(int p){if(s%p)return true;for(int d=p;d<=n&&n%d==0;d*=p){int c[128]={0};for(int l:L)c[l%d]++;bool good=true;for(int i=0;i<d/p;i++)for(int j=1;j<p;j++)if(c[i]!=c[i+j*d/p])good=false;if(good)return true;if(d>n/p)break;}return false;}
void check(U l){for(int i=1;i<n;i++)if(rot(l,i)<l)return; ++tested;for(int i=1;i<n;i++)if(rot(l,i)==l){++periodic;return;}
 int a=s;for(int p=2;p<=a;p++)if(a%p==0){if(!primepower(p))return;while(a%p==0)a/=p;}++primepass;
 U d=0;for(int i:L)for(int j:L)d|=bit((i-j+n)%n);for(int i=0;i<n;i++){shifts[i]=rot(l,i);conf[i]=rot(d,i);opts[i]=0;}
 for(int i=0;i<n;i++){U x=shifts[i];while(x){int j=first(x);x^=bit(j);opts[j]|=bit(i);}}
 for(int h=1;h<=n/s;h++)span[h]=n+1;long long prev=comps;dfs(l,1,full&~conf[0]);if(comps==prev)return;++tilers;
 for(int u=0;u<n;u++){
  U x=rot(l,u);vector<int> sums;while(x){int i=first(x);x^=bit(i);for(int h=1;h<=n/s;h++)sums.push_back(i+span[h]-1);}sort(sums.begin(),sums.end());for(int j=0;j<n;j++)if(sums[j]<j){int k=sums[j]+1;cout<<"COUNTER n="<<n<<" s="<<s<<" k="<<k<<" count="<<upper_bound(sums.begin(),sums.end(),sums[j])-sums.begin()<<" L=";print(rot(l,u));cout<<"\n";U t=rot(l,u);while(t){int i=first(t);t^=bit(i);int h=n/s;while(h&&span[h]>k-i)h--;cout<<"row "<<i<<":";print(witness[h?h:1]);cout<<"\n";}exit(1);}
 }
}
void choose(int i,int rem,U l){if(!rem){check(l);return;}for(;i<=n-rem;i++){L.push_back(i);choose(i+1,rem-1,l|bit(i));L.pop_back();}}
int main(int argc,char**argv){if(argc!=3)return 2;n=atoi(argv[1]);s=atoi(argv[2]);if(n<1||n>=128||s<1||s>n||n%s)return 2;full=bit(n)-1;L={0};choose(1,s-1,1);cout<<"PASS aperiodic n="<<n<<" s="<<s<<" representatives="<<tested<<" periodic="<<periodic<<" primepass="<<primepass<<" tilers="<<tilers<<" normalizedcomps="<<comps<<" nodes="<<nodes<<"\n";}
