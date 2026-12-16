// Agent75, exact diagnostic for two-pair DFVS compiler, 2026-12-05.
// g++ -std=c++17 -O3 -Wall -Wextra urm_two_pair_agent75.cpp -o check && ./check
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
using U=uint32_t;
int pc(U x){return __builtin_popcount(x);}
int first(U x){return __builtin_ctz(x);}
int dfvs(const vector<U>&d){int n=d.size();U full=(1u<<n)-1;int best=n;for(U s=0;s<=full;s++){if(pc(s)>=best)continue;U left=full^s;for(bool progress=true;left&&progress;){progress=false;U t=left;while(t){int i=first(t);t&=t-1;if(!(d[i]&left)){left^=1u<<i;progress=true;}}}if(!left)best=pc(s);}return best;}
vector<U> gadget(const vector<U>&d,int k){int n=d.size(),m=n*k;vector<U>a(m);for(int i=0;i<n;i++){if(k==1){a[i]=(1u<<i)|d[i];continue;}a[2*i]=(3u<<(2*i));a[2*i+1]=1u<<(2*i+1);for(int j=0;j<n;j++)if(d[i]>>j&1)a[2*i+1]|=3u<<(2*j);}return a;}
// Oracle 1: enumerate equal-cardinality row/column subsets and count their
// perfect matchings up to 2, recursively; never uses the peeling lemma.
int exact(const vector<U>&a){int m=a.size();U full=(1u<<m)-1;vector<vector<U>> masks(m+1);for(U x=0;x<=full;x++)masks[pc(x)].push_back(x);vector<int8_t>memo(1ull<<(2*m),-1);auto cnt=[&](auto&&self,U l,U r)->int{if(!l)return 1;U key=(l<<m)|r;int8_t &v=memo[key];if(v>=0)return v;int i=first(l),sum=0;U t=a[i]&r;while(t&&sum<2){U b=t&-t;t^=b;sum+=self(self,l^(1u<<i),r^b);}return v=min(2,sum);};for(int z=m;z>=0;z--)for(U l:masks[z])for(U r:masks[z])if(cnt(cnt,l,r)==1)return z;return 0;}
// Oracle 2: independent right-subset singleton elimination, for larger graphs.
int peel(const vector<U>&a){int m=a.size();U full=(1u<<m)-1;for(int z=m;z>=0;z--)for(U s=0;s<=full;s++)if(pc(s)==z){U t=s;while(t){U del=0;for(U row:a){U x=row&t;if(x&&!(x&(x-1)))del|=x;}if(!del)break;t&=~del;}if(!t)return z;}return 0;}
int main(){int checks=0,onefail=0;for(int n=1;n<=4;n++){int ct=n*(n-1);int onefailn=0;for(U mask=0;mask<(1u<<ct);mask++){vector<U>d(n);int b=0;for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j){if(mask>>b&1)d[i]|=1u<<j;b++;}int f=dfvs(d);auto a=gadget(d,2);int u=exact(a);assert(u==2*n-f);assert(peel(a)==u);int v=exact(gadget(d,1));if(v!=n-f){if(!onefail){cout<<"first one-pair failure n="<<n<<" DFVS="<<f<<" URM="<<v<<" arcs:";for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(d[i]>>j&1)cout<<" "<<i<<"->"<<j;cout<<"\n";}onefail++;onefailn++;}checks++;}cout<<"n="<<n<<" exact checked "<<(1u<<ct)<<" one-pair failures "<<onefailn<<"\n";}mt19937 rng(751204);int randomchecks=0;for(int n=5;n<=8;n++)for(int j=0;j<100;j++){vector<U>d(n);unsigned p=10+rng()%81;for(int i=0;i<n;i++)for(int k=0;k<n;k++)if(i!=k&&rng()%100<p)d[i]|=1u<<k;int f=dfvs(d),u=peel(gadget(d,2));assert(u==2*n-f);randomchecks++;}cout<<"PASS exact "<<checks<<" random peeling "<<randomchecks<<" one-pair failures "<<onefail<<"\n";}
