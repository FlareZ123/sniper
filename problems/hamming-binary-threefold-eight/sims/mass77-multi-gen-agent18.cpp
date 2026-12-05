#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using U=__uint128_t;
using Graph=array<array<int8_t,10>,10>;
Graph W{};int degree[10],rem[10],wd[10],K,P,C,E,parity;long long loSeq=0,hiSeq=1000000000;
vector<int> cuts;int idx[1024], nb[10][256][9];
long long nodes=0,degreeSeq=0,raw=0,validU=0,positiveRaw=0,uniqueGraphs=0,rooted=0,survivors=0,lowRejected=0,capacityRejected=0,cliqueRejected=0,earlyRejected=0,arcRejected=0;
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
using B256=array<uint64_t,4>;
bool intersects(const B256&a,const B256&b){return (a[0]&b[0])||(a[1]&b[1])||(a[2]&b[2])||(a[3]&b[3]);}
int size(const B256&a){return __builtin_popcountll(a[0])+__builtin_popcountll(a[1])+__builtin_popcountll(a[2])+__builtin_popcountll(a[3]);}
// All tight t=1 sites require one overlap. Exact hitting-set recursion, no cutoffs.
bool cover(const vector<B256>& masks,B256 chosen,int budget){const B256*best=nullptr;for(auto&m:masks)if(!intersects(m,chosen)&&(!best||size(m)<size(*best)))best=&m;if(!best)return true;if(!budget)return false;for(int j=0;j<4;j++)for(uint64_t bits=(*best)[j];bits;bits&=bits-1){B256 a=chosen;a[j]|=bits&-bits;if(cover(masks,a,budget-1))return true;}return false;}
bool lowFilter(int d,const int*t){if(E!=0)return true;vector<B256> tight;for(int x=0;x<256;x++)if(t[x]==1){int count=0;B256 mask{};for(int y:nb[d][x]){if(t[y]>=3)count++;if(t[y]>=5)mask[y/64]|=uint64_t(1)<<(y%64);}if(count<3)return false;if(count==3){if(!size(mask))return false;tight.push_back(mask);}}return cover(tight,{},C);}
// Necessary one-dimensional sum propagation. For f,g independently keep attainable
// min/max ranges, but center states couple the two. Queue only affected equations.
// This is a safe relaxation of the full CSP; rejects only empty domains.
using M=uint16_t; // state 4*g+f, including multiplicity
int gmin[65536],gmax[65536],fmin[65536],fmax[65536];
void masksPrep(){for(int m=1;m<65536;m++){gmin[m]=4;fmin[m]=4;for(int s=0;s<16;s++)if(m>>s&1){gmin[m]=min(gmin[m],s/4);gmax[m]=max(gmax[m],s/4);fmin[m]=min(fmin[m],s%4);fmax[m]=max(fmax[m],s%4);}}}
bool arcFilter(int d,const int*t,int*cap){M dom[256];int q[256],qh=0,qt=0,qn=0;bool in[256]={};auto push=[&](int x){if(!in[x]){in[x]=true;q[qt++]=x;qt&=255;qn++;}};for(int x=0;x<256;x++){M m=0;for(int g=0;g<=cap[x];g++)for(int f=0;f<=3;f++)if(2*g+3*f<=t[x]&&g*f<=C&&f*(f-1)<=E)m|=1<<(4*g+f);dom[x]=m;push(x);}auto restrict=[&](int x,M m){m&=dom[x];if(!m)return false;if(m!=dom[x]){dom[x]=m;push(x);for(int y:nb[d][x])push(y);}return true;};while(qn){int x=q[qh++];qh&=255;qn--;in[x]=false;int fl=0,fh=0,gl=0,gh=0;for(int y:nb[d][x]){M m=dom[y];fl+=fmin[m];fh+=fmax[m];gl+=gmin[m];gh+=gmax[m];}M m=0;for(int s=0;s<16;s++)if(dom[x]>>s&1){int f=3-s/4,g=t[x]-2*(s/4)-3*(s%4);if(fl<=f&&f<=fh&&gl<=g&&g<=gh)m|=1<<s;}if(!restrict(x,m))return false;int fL=4,fH=-1,gL=28,gH=-1;for(int s=0;s<16;s++)if(m>>s&1){int f=3-s/4,g=t[x]-2*(s/4)-3*(s%4);fL=min(fL,f);fH=max(fH,f);gL=min(gL,g);gH=max(gH,g);}for(int y:nb[d][x]){M a=dom[y],b=0; // the ranges fl..gh may predate domain shrinks of other neighbors, safe
int lf=fL-fh+fmax[a],hf=fH-fl+fmin[a],lg=gL-gh+gmax[a],hg=gH-gl+gmin[a];for(int s=0;s<16;s++)if(a>>s&1&&lf<=s%4&&s%4<=hf&&lg<=s/4&&s/4<=hg)b|=1<<s;if(!restrict(y,b))return false;}}
int gl=0,gh=0,fl=0,fh=0,cl=0,ch=0,pl=0,ph=0,ol=0,oh=0,el=0,eh=0,ftl=0,fth=0,gtl=0,gth=0;for(int x=0;x<256;x++){M m=dom[x];gl+=gmin[m];gh+=gmax[m];fl+=fmin[m];fh+=fmax[m];int a=10,b=0,c=1,e=0,o=1,h=0,rlo=7,rhi=0;for(int s=0;s<16;s++)if(m>>s&1){int g=s/4,f=s%4;a=min(a,g*f);b=max(b,g*f);c=min(c,int(g==1||g==2));e=max(e,int(g==1||g==2));o=min(o,g%2);h=max(h,g%2);rlo=min(rlo,f*(f-1));rhi=max(rhi,f*(f-1));}cl+=a;ch+=b;pl+=c;ph+=e;ol+=o;oh+=h;el+=rlo;eh+=rhi;ftl+=t[x]*fmin[m];fth+=t[x]*fmax[m];gtl+=t[x]*gmin[m];gth+=t[x]*gmax[m];cap[x]=gmax[m];}int tg=33*75;for(int a=0;a<10;a++)for(int b=a+1;b<10;b++){int v=1-4*W[a][b];tg+=(a==d||b==d?-7:5)*v*v;}assert(tg%8==0);tg/=8;return el<=E&&E<=eh&&ftl<=312-K&&312-K<=fth&&gtl<=tg&&tg<=gth&&gl<=75&&75<=gh&&fl<=77&&77<=fh&&cl<=C&&C<=ch&&pl<=P&&P<=ph&&oh>=21;}
void eval(int sum){raw++;if(sum<5||sum%4!=1)return;validU++;int t[256];for(int i=0;i<256;i++){int x=cuts[i],k=__builtin_popcount((unsigned)x),cross=0;if(k>5){x^=1023;k=10-k;}for(int v=x;v;v&=v-1){int a=__builtin_ctz((unsigned)v);cross+=wd[a];for(int q=v&(v-1);q;q&=q-1)cross-=2*W[a][__builtin_ctz((unsigned)q)];}t[i]=(sum-3)/2+k*(10-k)/4-cross;if(t[i]<1||!(t[i]&1))return;}positiveRaw++;Colors c=colors(W);if(!isnew(c))return;uniqueGraphs++;vector<int> tested;
 for(int d=0;d<10;d++){bool equiv=false;for(int e:tested)if(iso(W,W,c,c,d,e)){equiv=true;break;}if(equiv)continue;tested.push_back(d);rooted++;
 if(!lowFilter(d,t)){lowRejected++;continue;}int caps[256];for(int x=0;x<256;x++){int cap=min(3,t[x]/2);for(int y:nb[d][x])cap=min(cap,t[y]);caps[x]=cap;}if(!arcFilter(d,t,caps)){arcRejected++;continue;}
 vector<int> full;int capn[4]={};for(int x=0;x<256;x++){int cap=caps[x];capn[cap]++;if(cap==3)full.push_back(x);}
 int mink=100;for(int h1=0;h1<=P;h1++){int h2=P-h1,num=75-2*P+h1;if(num<0||num%3)continue;int h3=num/3;if(h1+h3<21||h3>capn[3]||h2+h3>capn[2]+capn[3]||P+h3>256-capn[0])continue;mink=min(mink,h3);}if(mink==100){capacityRejected++;continue;}
 assert(full.size()<=128);int n=full.size();vector<U> adj(n);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){int x=full[i],y=full[j];bool ok=true;int diff=cuts[x]^cuts[y];if(__builtin_popcount((unsigned)diff)>5)diff^=1023;if(__builtin_popcount((unsigned)diff)==2){if(diff>>d&1){if(t[x]<9||t[y]<9)ok=false;}else for(int v=diff;v;v&=v-1){int j=__builtin_ctz((unsigned)v),z=idx[canon(cuts[x]^(1<<d)^(1<<j))];if(t[z]<6)ok=false;}}if(ok){adj[i]|=U(1)<<j;adj[j]|=U(1)<<i;}}
 U all=n==128?~U(0):((U(1)<<n)-1);if(!clique(all,mink,adj)){cliqueRejected++;continue;}survivors++;cout<<"M "<<d<<" "<<sum;for(int a=0;a<10;a++)for(int b=a+1;b<10;b++)cout<<" "<<int(W[a][b]);cout<<"\n";
 }}
bool sameprefix(int i,int j,int row){if(degree[i]!=degree[j])return false;for(int a=0;a<row;a++)if(W[a][i]!=W[a][j])return false;return true;}
void rows(int i,int sum,int loss);
// At completed row i the weighted degrees of vertices <=i are exact.  U_final <= K-4loss.
bool prefixOK(int i,int loss){int Umax=K-4*loss;if(Umax<5)return false;int L2=(Umax+3)/2,L4=(Umax+7)/2;for(int a=0;a<i;a++)if(wd[a]+wd[i]-2*W[a][i]>L2)return false;for(int a=0;a<i;a++)for(int b=a+1;b<i;b++)for(int c=b+1;c<i;c++)if(wd[a]+wd[b]+wd[c]+wd[i]-2*(W[a][b]+W[a][c]+W[a][i]+W[b][c]+W[b][i]+W[c][i])>L4)return false;return true;}
void row(int i,int j,int budget,int sum,int loss){nodes++;if(j==10){if(!budget){if(prefixOK(i,loss))rows(i+1,sum,loss);else earlyRejected++;}return;}int s=0;for(int k=j;k<10;k++)s+=rem[k];if(s<budget)return;int lo=-8;if(j>i+1&&sameprefix(j-1,j,i))lo=W[i][j-1];int upper=min(budget,rem[j]);for(int u=-4;u<=4;u++){int c=cost(u);if(u<lo||c>upper)continue;int dl=(c-u)/4;if(K-4*(loss+dl)<5)continue;W[i][j]=W[j][i]=u;rem[j]-=c;wd[i]+=u;wd[j]+=u;row(i,j+1,budget-c,sum+u,loss+dl);wd[i]-=u;wd[j]-=u;rem[j]+=c;}}
void rows(int i,int sum,int loss){if(i==10){assert(sum==K-4*loss);eval(sum);return;}int budget=rem[i];if(budget<0)return;int s=0,m=0;for(int j=i;j<10;j++){s+=rem[j];m=max(m,rem[j]);}if(s%2||2*m>s)return;row(i,i+1,budget,sum,loss);}
void degrees(int i,int prev,int budget){if(i==10){if(!budget){long long seq=degreeSeq++;if(seq>=loSeq&&seq<hiSeq){newcache.clear();copy(begin(degree),end(degree),begin(rem));fill(begin(wd),end(wd),0);rows(0,0,0);}}return;}for(int d=min(prev,budget);d>=parity;d--){if(d%2!=parity)continue;if(budget-d>(9-i)*d||budget-d<(9-i)*parity)continue;degree[i]=d;degrees(i+1,d,budget-d);}}
int main(int argc,char**argv){K=argc>1?atoi(argv[1]):21;P=argc>2?atoi(argv[2]):27;C=argc>3?atoi(argv[3]):3;E=argc>4?atoi(argv[4]):0;if(argc>5)loSeq=atoll(argv[5]);if(argc>6)hiSeq=atoll(argv[6]);assert(K+2*P+2*C+3*E==81);assert(K<=43);prep();masksPrep();for(parity=0;parity<=1;parity++)degrees(0,K,2*K);cerr<<"K="<<K<<" p="<<P<<" c="<<C<<" e="<<E<<" range="<<loSeq<<":"<<hiSeq<<" degreeSeq="<<degreeSeq<<" raw="<<raw<<" validU="<<validU<<" positiveRaw="<<positiveRaw<<" uniquePositive="<<uniqueGraphs<<" rooted="<<rooted<<" lowRejected="<<lowRejected<<" arcRejected="<<arcRejected<<" capacityRejected="<<capacityRejected<<" cliqueRejected="<<cliqueRejected<<" survivors="<<survivors<<" nodes="<<nodes<<" earlyRejected="<<earlyRejected<<"\n";}
