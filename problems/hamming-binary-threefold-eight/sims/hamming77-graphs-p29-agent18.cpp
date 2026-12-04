#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <unordered_map>
#include <string>
#include <vector>
using namespace std;
using U=__uint128_t;
using Graph=array<array<int8_t,10>,10>;
Graph W{};int degree[10],rem[10],K,P,C,E,parity; long long loSeq=0,hiSeq=1000000000;
vector<int> cuts;int idx[1024], nb[10][256][9];
long long nodes=0,degreeSeq=0,raw=0,validU=0,positiveRaw=0,uniqueGraphs=0,rooted=0,survivors=0,lowRejected=0,capacityRejected=0,cliqueRejected=0;
int cost(int u){return 2*u*u-u;}
int canon(int x){return min(x,x^1023);}
int cnt(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int first(U x){uint64_t l=x;return l?__builtin_ctzll(l):64+__builtin_ctzll((uint64_t)(x>>64));}
void prep(){fill(begin(idx),end(idx),-1);for(int x=0;x<512;x++)if(__builtin_popcount((unsigned)x)%2==0){idx[x]=cuts.size();cuts.push_back(x);}assert(cuts.size()==256);for(int d=0;d<10;d++)for(int x=0;x<256;x++){int k=0;for(int j=0;j<10;j++)if(d!=j)nb[d][x][k++]=idx[canon(cuts[x]^(1<<d)^(1<<j))];}}
using Colors=array<uint64_t,10>;
uint64_t mix(uint64_t a,uint64_t b){return (a^b)*1099511628211ULL;}
Colors colors(const Graph&A){Colors c{},d{};for(int i=0;i<10;i++){int count[17]={};for(int j=0;j<10;j++)if(i!=j)count[A[i][j]+8]++;uint64_t h=1469598103934665603ULL;for(int z:count)h=mix(h,z);c[i]=h;}for(int round=0;round<3;round++){for(int i=0;i<10;i++){array<pair<int,uint64_t>,9> v;int k=0;for(int j=0;j<10;j++)if(i!=j)v[k++]={A[i][j],c[j]};sort(v.begin(),v.end());uint64_t h=c[i];for(auto [w,z]:v){h=mix(h,w+8);h=mix(h,z);}d[i]=h;}c=d;}return c;}
bool iso(const Graph& A,const Graph& B,const Colors&a,const Colors&b,int d=-1,int e=-1){int perm[10];fill(begin(perm),end(perm),-1);int used=0;if(d>=0){if(a[d]!=b[e])return false;perm[d]=e;used=1<<e;}
 auto rec=[&](auto&&self,int used)->bool{if(used==1023)return true;int v=-1,mask=0,best=11;for(int i=0;i<10;i++)if(perm[i]<0){int m=0;for(int j=0;j<10;j++)if(!(used>>j&1)&&a[i]==b[j]){bool ok=true;for(int k=0;k<10;k++)if(perm[k]>=0&&A[i][k]!=B[j][perm[k]]){ok=false;break;}if(ok)m|=1<<j;}int c=__builtin_popcount((unsigned)m);if(c<best){v=i;mask=m;best=c;if(!c)return false;}}assert(v>=0);while(mask){int j=__builtin_ctz((unsigned)mask);mask&=mask-1;perm[v]=j;if(self(self,used|(1<<j)))return true;perm[v]=-1;}return false;};return rec(rec,used);}
map<Colors,vector<pair<Graph,Colors>>> newcache;
bool isnew(const Colors& c){Colors k=c;sort(k.begin(),k.end());auto&b=newcache[k];for(auto&[A,a]:b)if(iso(W,A,c,a))return false;b.push_back({W,c});return true;}
bool clique(U P,int k,const vector<U>& adj){if(k<=0)return true;if(cnt(P)<k)return false;int vs[128],cs[128],m=0,c=0;U todo=P;while(todo){c++;U color=todo;while(color){int v=first(color);U b=U(1)<<v;vs[m]=v;cs[m++]=c;todo&=~b;color&=~(b|adj[v]);}}for(int i=m-1;i>=0;i--){if(cs[i]<k)return false;int v=vs[i];U b=U(1)<<v;if(clique(P&adj[v],k-1,adj))return true;P&=~b;}return false;}
// Filter t=1 sites. They have f=g=0, three f-neighbor units and exactly one g-neighbor unit.
// For simple packings a t=1 site needs at least 3 non-t=1 neighbors; if exactly 3,
// all have f=1, and its sole g-neighbor must be an overlap with t>=5.
// The set of such tight sites needs a transversal by at most C overlap sites.
bool lowFilter(int d,const int*t){
 if(E!=0)return true;
 vector<array<uint64_t,4>> tight;
 for(int x=0;x<256;x++)if(t[x]==1){int count=0;array<uint64_t,4> mask{};for(int y:nb[d][x]){if(t[y]>=3)count++;if(t[y]>=5)mask[y/64]|=uint64_t(1)<<(y%64);}if(count<3)return false;if(count==3){bool any=false;for(auto u:mask)any|=u!=0;if(!any)return false;tight.push_back(mask);}}
 if(C==1&&!tight.empty()){auto mask=tight[0];for(auto m:tight)for(int j=0;j<4;j++)mask[j]&=m[j];bool any=false;for(auto u:mask)any|=u!=0;if(!any)return false;}
 return true;
}
void eval(int sum){raw++;if(sum<5||sum%4!=1)return;validU++;int t[256],wd[10]={};for(int a=0;a<10;a++)for(int b=a+1;b<10;b++){wd[a]+=W[a][b];wd[b]+=W[a][b];}for(int i=0;i<256;i++){int x=cuts[i],k=__builtin_popcount((unsigned)x),cross=0;if(k>5){x^=1023;k=10-k;}for(int v=x;v;v&=v-1){int a=__builtin_ctz((unsigned)v);cross+=wd[a];for(int q=v&(v-1);q;q&=q-1)cross-=2*W[a][__builtin_ctz((unsigned)q)];}t[i]=(sum-3)/2+k*(10-k)/4-cross;if(t[i]<1||!(t[i]&1))return;}positiveRaw++;Colors c=colors(W);if(!isnew(c))return;uniqueGraphs++;
 vector<int> tested;
 for(int d=0;d<10;d++){bool equiv=false;for(int e:tested)if(iso(W,W,c,c,d,e)){equiv=true;break;}if(equiv)continue;tested.push_back(d);rooted++;
  if(!lowFilter(d,t)){lowRejected++;continue;}
  vector<int> full;int capn[4]={};for(int x=0;x<256;x++){int cap=min(3,t[x]/2);for(int j=0;j<9;j++)cap=min(cap,t[nb[d][x][j]]);capn[cap]++;if(cap==3)full.push_back(x);}
  int mink=100;for(int h1=0;h1<=P;h1++){int h2=P-h1,num=75-2*P+h1;if(num<0||num%3)continue;int h3=num/3;if(h1+h3<21||h3>capn[3]||h2+h3>capn[2]+capn[3]||P+h3>256-capn[0])continue;mink=min(mink,h3);}if(mink==100){capacityRejected++;continue;}
  assert(full.size()<=128);int n=full.size();vector<U> adj(n);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){int x=full[i],y=full[j];bool ok=true;int diff=cuts[x]^cuts[y];if(__builtin_popcount((unsigned)diff)>5)diff^=1023;if(__builtin_popcount((unsigned)diff)==2){if(diff>>d&1){if(t[x]<9||t[y]<9)ok=false;}else for(int v=diff;v;v&=v-1){int j=__builtin_ctz((unsigned)v),z=idx[canon(cuts[x]^(1<<d)^(1<<j))];if(t[z]<6)ok=false;}}if(ok){adj[i]|=U(1)<<j;adj[j]|=U(1)<<i;}}
  U all=n==128?~U(0):((U(1)<<n)-1);if(!clique(all,mink,adj)){cliqueRejected++;continue;}
  survivors++;cout<<"M "<<d<<" "<<sum;for(int a=0;a<10;a++)for(int b=a+1;b<10;b++)cout<<" "<<int(W[a][b]);cout<<"\n";
 }
}
bool sameprefix(int i,int j,int row){if(degree[i]!=degree[j])return false;for(int a=0;a<row;a++)if(W[a][i]!=W[a][j])return false;return true;}
void rows(int i,int sum);
void row(int i,int j,int budget,int sum){nodes++;if(j==10){if(!budget)rows(i+1,sum);return;}int s=0;for(int k=j;k<10;k++)s+=rem[k];if(s<budget)return;int lo=-8;if(j>i+1&&sameprefix(j-1,j,i))lo=W[i][j-1];for(int u=-8;u<=8;u++){int c=cost(u);if(u<lo||c>budget||c>rem[j])continue;W[i][j]=W[j][i]=u;rem[j]-=c;row(i,j+1,budget-c,sum+u);rem[j]+=c;}}
void rows(int i,int sum){if(i==10){eval(sum);return;}int budget=rem[i];if(budget<0)return;int s=0,m=0;for(int j=i;j<10;j++){s+=rem[j];m=max(m,rem[j]);}if(s%2||2*m>s)return;row(i,i+1,budget,sum);}
void degrees(int i,int prev,int budget){if(i==10){if(!budget){long long seq=degreeSeq++;if(seq>=loSeq&&seq<hiSeq){newcache.clear();copy(begin(degree),end(degree),begin(rem));rows(0,0);}}return;}for(int d=prev;d<=K&&d*(10-i)<=budget;d+=2){if(budget-d>(9-i)*K)continue;degree[i]=d;degrees(i+1,d,budget-d);}}
int main(int argc,char**argv){K=argc>1?atoi(argv[1]):21;P=argc>2?atoi(argv[2]):29;C=argc>3?atoi(argv[3]):1;E=argc>4?atoi(argv[4]):0;if(argc>5)loSeq=atoll(argv[5]);if(argc>6)hiSeq=atoll(argv[6]);assert(K+2*P+2*C+3*E==81);assert(K<=21);prep();for(parity=0;parity<=1;parity++)degrees(0,parity,2*K);cerr<<"K="<<K<<" p="<<P<<" c="<<C<<" e="<<E<<" degreeSeq="<<degreeSeq<<" raw="<<raw<<" validU="<<validU<<" positiveRaw="<<positiveRaw<<" uniquePositive="<<uniqueGraphs<<" rooted="<<rooted<<" lowRejected="<<lowRejected<<" capacityRejected="<<capacityRejected<<" cliqueRejected="<<cliqueRejected<<" survivors="<<survivors<<" nodes="<<nodes<<"\n";}
