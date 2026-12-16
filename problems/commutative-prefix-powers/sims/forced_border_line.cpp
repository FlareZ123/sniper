#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std; using U=__uint128_t;
int n,s;U full;U rel[128],shifts[128],options[128],conf[128];vector<pair<int,int>>T;vector<int>P;
uint64_t representatives=0,normalized=0,holes=0,linebad=0,survivors=0,branches=0;
int pop(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int first(U x){auto lo=(uint64_t)x;return lo?__builtin_ctzll(lo):64+__builtin_ctzll((uint64_t)(x>>64));}
U bit(int i){return (U)1<<i;}
U rot(U x,int d){return d?((x<<d)|(x>>(n-d)))&full:x;}
int mod(int x){return (x%n+n)%n;}
bool canon(U x){for(int i=1;i<n;i++)if(rot(x,i)<x)return false;return true;}
void print(U x){while(x){int i=first(x);x^=bit(i);cout<<i<<",";}}
bool tileline(U cov,const vector<U>& shifts,set<U>& dead){
 if(cov==full)return true;
 if(dead.count(cov))return false;
 U remaining=full^cov;int best=1000;U opts=0;
 while(remaining){int x=first(remaining);remaining^=bit(x);U o=0;for(int j=0;j<n;j++)if((shifts[j]&bit(x))&&!(shifts[j]&cov))o|=bit(j);int c=pop(o);if(c<best){best=c;opts=o;if(c<=1)break;}}
 while(opts){int j=first(opts);opts^=bit(j);if(tileline(cov|shifts[j],shifts,dead))return true;}
 dead.insert(cov);return false;
}
void checkcover(U p,U q){
 if(!canon(q))return;++normalized;
 vector<U> covered(n),possible(n),pr(n),qr(n);
 for(int i=0;i<n;i++){pr[i]=rot(p,i);qr[i]=rot(q,i);}
 for(auto [i,j]:T){U a=pr[i],b=qr[j];while(a){int x=first(a);a^=bit(x);if(covered[x]&b){cerr<<"INTERNAL overlap\n";exit(2);}covered[x]|=b;}}
 possible=covered;
 for(int i=0;i<n;i++){
  U a=pr[i],y=0;while(a){int x=first(a);a^=bit(x);y|=covered[x];}
  U b=0;for(int j=0;j<n;j++)if(!(qr[j]&y))b|=qr[j];
  a=pr[i];while(a){int x=first(a);a^=bit(x);possible[x]|=b;}
 }
 for(int i=0;i<n;i++)if(possible[i]!=full){++holes;return;}
 set<U> deadQ,deadP;
 for(int x=0;x<n;x++)if(!tileline(covered[x],qr,deadQ)){++linebad;return;}
 for(int y=0;y<n;y++){U cov=0;for(int x=0;x<n;x++)if(covered[x]&bit(y))cov|=bit(x);if(!tileline(cov,pr,deadP)){++linebad;return;}}
 ++survivors;cout<<"SURVIVOR n="<<n<<" P=";print(p);cout<<" Q=";print(q);cout<<"\n";cout.flush();
}
void dfs(U p,U covered,U q,U avail){++branches;if(covered==full){checkcover(p,q);return;}U remain=full^covered;int best=1000;U opts=0;while(remain){int x=first(remain);remain^=bit(x);U o=options[x]&avail;int c=pop(o);if(c<best){best=c;opts=o;if(c<=1)break;}}
 while(opts){int j=first(opts);opts^=bit(j);dfs(p,covered|shifts[j],q|bit(j),avail&~conf[j]);}}
void check(U p,U f){if(!canon(p))return;++representatives;
 for(int j=0;j<n;j++){shifts[j]=rot(p,j);options[j]=0;}
 for(int j=0;j<n;j++){U a=shifts[j];while(a){int x=first(a);a^=bit(x);options[x]|=bit(j);}}
 U dp=0;for(int i:P)for(int j:P)dp|=bit(mod(i-j));
 f|=dp;for(int j=0;j<n;j++)conf[j]=rot(f,j);
 dfs(p,p,1,full&~conf[0]);
}
void choose(int i,int rem,U p,U f){if(!rem){check(p,f);return;}for(;i<=n-rem;i++){
 U g=f;for(int j:P){g|=rel[mod(i-j)];if(g&1)break;}if(g&1)continue;
 P.push_back(i);choose(i+1,rem-1,p|bit(i),g);P.pop_back();}}
int main(int argc,char**argv){if(argc!=4&&argc!=5){cerr<<"usage n s '00 02 ...' [transpose]\n";return 2;}n=atoi(argv[1]);s=atoi(argv[2]);if(n<1||n>=128||s<1||s>n||n%s)return 2;full=bit(n)-1;string a=argv[3];for(size_t i=0;i<a.size();){if(a[i]==' '){++i;continue;}int x=stoi(a.substr(i,1),nullptr,17),y=stoi(a.substr(i+1,1),nullptr,17);if(argc==5)swap(x,y);if(x>=n||y>=n)return 2;T.push_back({x,y});i+=2;}
 for(auto [x,y]:T)for(auto [z,w]:T)if(x!=z||y!=w){
#ifdef UNIT_GCD
 int a=gcd(mod(x-z),n),b=gcd(mod(y-w),n);U m=0;for(int e=0;e<n;e++)if(gcd(e,n)==b)m|=bit(e);for(int d=0;d<n;d++)if(gcd(d,n)==a)rel[d]|=m;
#else
 rel[mod(x-z)]|=bit(mod(y-w))|bit(mod(w-y));
#endif
 }
 P={0};choose(1,s-1,1,rel[0]);cout<<"DONE n="<<n<<" s="<<s<<" transpose="<<(argc==5)<<" representatives="<<representatives<<" borders="<<normalized<<" holes="<<holes<<" linebad="<<linebad<<" survivors="<<survivors<<" branches="<<branches<<"\n";
}
