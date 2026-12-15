#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <utility>
#include <string>
#include <map>
using namespace std; using U=uint64_t;using K=array<U,3>;
K mod,neg,logt[2420],g[180][4][2];int d;
inline K add(K a,const K&b){for(int i=0;i<3;i++){a[i]+=b[i];if(a[i]>=mod[i])a[i]-=mod[i];}return a;}
inline K sub(K a,const K&b){for(int i=0;i<3;i++){a[i]+=mod[i]-b[i];if(a[i]>=mod[i])a[i]-=mod[i];}return a;}
inline U mix(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
inline U hashkey(const K&a){return mix(a[0]+0x9e3779b97f4a7c15ULL)^mix(a[1]+0x846ca68bULL)^mix(a[2]+0x71e429b3ULL);}
bool allowed(int j,int s){return j==0?s==0:j==3?s==1:true;}
struct Pos{int c,lo,hi;};using List=vector<Pos>;
U countlists(const List&v){U a[4]={1,0,0,0};for(auto p:v){U b[4];copy(a,a+4,b);for(int j=p.lo;j<=p.hi;j++){U sum=0;for(int k=0;k<=j;k++)sum+=a[k];b[j]+=(j==0||j==3?1:2)*sum;}copy(b,b+4,a);}return a[0]+a[1]+a[2]+a[3];}
template<class F> void enumerate(const List&v,int start,int last,K k,F&visit){visit(k);for(int i=start;i<(int)v.size();i++){auto p=v[i];for(int j=max(last,p.lo);j<=p.hi;j++)for(int s=0;s<2;s++)if(allowed(j,s))enumerate(v,i+1,j,add(k,g[p.c][j][s]),visit);}}
// Two monotone binary attachment indicators, for a positive region with an off-path zero region.
U countpend(int n){array<U,4>a{1,0,0,0};while(n--){auto b=a;for(int u=0;u<2;u++)for(int z=0;z<2;z++)for(int v=u;v<2;v++)for(int w=z;w<2;w++)b[2*v+w]+=a[2*u+z]*(v+w==0?1:2);a=b;}return a[0]+a[1]+a[2]+a[3];}
template<class F> void pend(int start,int n,int u,int z,int b,K k,F&visit){visit(k);for(int r=start;r<=n;r++)for(int v=u;v<2;v++)for(int w=z;w<2;w++)for(int s=0;s<2;s++)if(allowed(v+w,s))pend(r+1,n,v,w,b,add(k,g[r+b*w][v+w][s]),visit);}
// All hash collisions are retained as exact right targets; replay all left lists if any occur.
// A false hash equality can only add work, not hide an exact match.
template<class E1,class E2> void search(U nl,U nr,K target,E1 left,E2 right){
 assert(nl>0&&nr>0);vector<U>table;table.reserve(nl);U bits=1<<20;while(bits<12*nl)bits*=2;vector<U>bloom(bits/64);auto setbit=[&](U x){x&=bits-1;bloom[x>>6]|=1ULL<<(x&63);};auto hasbit=[&](U x){x&=bits-1;return (bloom[x>>6]>>(x&63))&1ULL;};
 auto store=[&](const K&k){U h=hashkey(k);table.push_back(h);setbit(h);setbit(mix(h+0x9e3779b97f4a7c15ULL));};left(store);assert(table.size()==nl);sort(table.begin(),table.end());
 cerr<<"stored "<<nl<<" right "<<nr<<endl;
 const int B=20;vector<U>idx((1<<B)+1);U pos=0;for(U i=0;i<(1<<B);i++){while(pos<nl&&(table[pos]>>(64-B))<i)pos++;idx[i]=pos;}idx[1<<B]=nl;
 U visits=0,hashhits=0,exact=0;map<K,U>targets;
 auto query=[&](const K&k){++visits;K want=sub(target,k);U h=hashkey(want);if(!hasbit(h)||!hasbit(mix(h+0x9e3779b97f4a7c15ULL)))return;U i=h>>(64-B);if(binary_search(table.begin()+idx[i],table.begin()+idx[i+1],h)){++hashhits;++targets[want];}};right(query);assert(visits==nr);
 if(hashhits){auto replay=[&](const K&k){auto it=targets.find(k);if(it!=targets.end()){exact+=it->second;cerr<<"EXACT "<<k[0]<<" "<<k[1]<<" "<<k[2]<<endl;}};left(replay);}
 cout<<"left "<<nl<<" right "<<nr<<" hashhits "<<hashhits<<" exact "<<exact<<endl;if(exact)exit(1);
}
void block(List&v,int start,int end,int lo,int hi){for(int c=start;c<=end;c++)v.push_back({c,lo,hi});}
int main(int argc,char**argv){assert(argc>=3);d=atoi(argv[1]);string mode=argv[2];assert(d>=1&&d<=60);for(U&v:mod)cin>>v;for(U&v:neg)cin>>v;for(int t=0;t<2420;t++){long long x,y,z;cin>>x>>y>>z;if(t==0||t==1210){assert(x==-1&&y==-1&&z==-1);continue;}assert(x>=0&&y>=0&&z>=0&&(U)x<mod[0]&&(U)y<mod[1]&&(U)z<mod[2]);logt[t]={(U)x,(U)y,(U)z};}assert(cin);assert(add(neg,neg)==K{}&&neg!=K{});for(int c=1;c<3*d;c++)for(int j=0;j<=3;j++)for(int s=0;s<2;s++)if(allowed(j,s)){int t=(1089*(1-s)+(847+d)*j-c)%2420;if(t<0)t+=2420;assert(t!=0&&t!=1210);g[c][j][s]=s?add(logt[t],neg):logt[t];}
 assert(add(g[d][1][0],g[2*d][2][1])==K{});
 if(mode=="sep"){int m=d/2;List l,r;block(l,1,d-1,0,1);block(l,d+1,d+m,1,1);block(r,d+m+1,2*d-1,1,2);block(r,2*d+1,3*d-1,2,3);U nl=countlists(l),nr=countlists(r);auto left=[&](auto&f){enumerate(l,0,0,K{},f);};auto right=[&](auto&f){enumerate(r,0,0,K{},f);};if(nl<=nr)search(nl,nr,neg,left,right);else search(nr,nl,neg,right,left);}
 else if(mode=="pend"){List v;block(v,2*d+1,3*d-1,2,3);K target=sub(neg,g[2*d][2][1]);auto left=[&](auto&f){enumerate(v,0,0,K{},f);};auto right=[&](auto&f){pend(1,d-1,0,0,d,K{},f);};search(countlists(v),countpend(d-1),target,left,right);}
 else assert(false);
}
