/* All labelled graphs of order 2..7: exact ambient-G minimum certificate.
 * Only connected graphs with RHS > n+1 require subset checks (baseline).
 */
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
using U=uint32_t;
int n; U a[8]{};
uint64_t total,conn,critical,fail;
int pop(U x){return __builtin_popcount(x);}int ct(U x){return __builtin_ctz(x);}
U nbr(U x){U t=0;while(x){int i=ct(x);x&=x-1;t|=a[i];}return t;}
bool bip(U s){int c[8],q[8];std::fill(c,c+n,-1);for(int i=0;i<n;i++)if((s>>i&1)&&c[i]<0){int l=0,h=1;q[0]=i;c[i]=0;while(l<h){int u=q[l++];for(U t=a[u]&s;t;t&=t-1){int v=ct(t);if(c[u]==c[v])return false;if(c[v]<0){c[v]=1-c[u];q[h++]=v;}}}}return true;}
int bnum(U all){for(int k=n;k>=1;k--)for(U s=1;s<=all;s++)if(pop(s)==k&&bip(s))return k;return 0;}
int gamma(U all){for(int k=1;k<=n;k++)for(U s=1;s<=all;s++)if(pop(s)==k&&(nbr(s)|s)==all){U t=s&-s;for(int z=0;z<n;z++)t|=nbr(t)&s;if(t==s)return k;}return n;}
void inspect(){++total;U all=(1u<<n)-1,seen=1;for(int i=0;i<n;i++)seen|=nbr(seen);if(seen!=all)return;++conn;
 int ec[8],D[8][8],rad=n;for(int u=0;u<n;u++){std::fill(D[u],D[u]+n,-1);D[u][u]=0;U f=1u<<u,s=f;int d=0;while(s!=all){++d;f=nbr(f)&~s;for(U t=f;t;t&=t-1)D[u][ct(t)]=d;s|=f;}ec[u]=d;rad=std::min(rad,d);}
 int R=2*((rad+1)/2);U S=0;for(int u=0;u<n;u++)if(ec[u]<=R)S|=1u<<u;
 int e=0;for(int u=0;u<n;u++){int h=n;for(U t=S;t;t&=t-1)h=std::min(h,D[u][ct(t)]);e=std::max(e,h);}
 int rhs=pop(nbr(S))+2*e;if(rhs<=n+1)return;++critical;
 int b=bnum(all),L=n==2?2:n-gamma(all);if(L+b<rhs){++fail;std::cout<<"FAIL n="<<n<<" RHS="<<rhs<<" L+b="<<L+b<<std::endl;}
}
void gen(int i,int j){if(i>=n-1){inspect();return;}if(j>=n){gen(i+1,i+2);return;}gen(i,j+1);a[i]^=1u<<j;a[j]^=1u<<i;gen(i,j+1);a[i]^=1u<<j;a[j]^=1u<<i;}
int main(){for(n=2;n<=7;n++){total=conn=critical=fail=0;gen(0,1);std::cout<<"n="<<n<<" labelled="<<total<<" connected="<<conn<<" critical="<<critical<<" fail="<<fail<<std::endl;assert(!fail);}}
