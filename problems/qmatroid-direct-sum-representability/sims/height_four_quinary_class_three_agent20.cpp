// Search structured E-scattered four-spaces in K/F, [K:E]=[E:F]=3.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
constexpr int Q=125, Q2=Q*Q, K=Q2*Q, M=(K-1)/4;
int ad[Q][Q],mu[Q][Q],ne[Q],iv[Q],p5[Q],p25[Q],norm[Q];
int addE(int a,int b){int r=0,d=1;for(int i=0;i<3;i++,d*=5){r+=((a%5+b%5)%5)*d;a/=5;b/=5;}return r;}
int mulE(int a,int b){int x[3],y[3],c[5]={};for(int i=0;i<3;i++){x[i]=a%5;a/=5;y[i]=b%5;b/=5;}for(int i=0;i<3;i++)for(int j=0;j<3;j++)c[i+j]+=x[i]*y[j];for(int i=4;i>=3;i--){c[i-1]-=c[i];c[i-3]-=c[i];}int r=0,d=1;for(int i=0;i<3;i++,d*=5)r+=((c[i]%5+5)%5)*d;return r;}
int powE(int x,int n){int r=1;while(n){if(n&1)r=mu[r][x];x=mu[x][x];n>>=1;}return r;}
int r0,r1,r2;int rr[3],ss[3];
inline int addK(int a,int b){return ad[a%Q][b%Q]+Q*ad[a/Q%Q][b/Q%Q]+Q2*ad[a/Q2][b/Q2];}
inline int scK(int a,int x){return mu[a%Q][x]+Q*mu[a/Q%Q][x]+Q2*mu[a/Q2][x];}
int mulK(int a,int b){int x[3]={a%Q,a/Q%Q,a/Q2},y[3]={b%Q,b/Q%Q,b/Q2},c[5]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)c[i+j]=ad[c[i+j]][mu[x[i]][y[j]]];for(int i=0;i<3;i++)c[i]=ad[c[i]][ad[mu[c[3]][rr[i]]][mu[c[4]][ss[i]]]];return c[0]+Q*c[1]+Q2*c[2];}
int powK(int a,int n){int r=1;while(n){if(n&1)r=mulK(r,a);a=mulK(a,a);n>>=1;}return r;}
int logs[K],marks[M],epoch=0;
vector<int> reps;
void init(){for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){ad[a][b]=addE(a,b);mu[a][b]=mulE(a,b);}for(int a=0;a<Q;a++){ne[a]=mu[a][4];p5[a]=powE(a,5);p25[a]=powE(a,25);norm[a]=powE(a,31);if(a){iv[a]=powE(a,123);assert(mu[a][iv[a]]==1);}}for(int x=1;x<Q;x++){bool ok=true;for(int s=2;s<5;s++)if(mu[s][x]<x)ok=false;if(ok)reps.push_back(x);}assert(reps.size()==31&&reps[0]==1);
 for(r0=1;r0<Q;r0++){bool found=false;for(r1=0;r1<Q;r1++){bool ok=true;for(int x=0;x<Q;x++)if(ad[mu[mu[x][x]][x]][ne[ad[r0][mu[r1][x]]]]==0){ok=false;break;}if(ok){found=true;break;}}if(found)break;}r2=0;assert(r0<Q&&r1<Q);rr[0]=r0;rr[1]=r1;rr[2]=r2;ss[0]=mu[r2][r0];ss[1]=ad[r0][mu[r2][r1]];ss[2]=ad[r1][mu[r2][r2]];int g=Q;for(;g<K;g++){if(powK(g,M/19)<5||powK(g,M/31)<5||powK(g,M/829)<5)continue;break;}assert(g<K);fill(logs,logs+K,-1);int x=1;for(int i=0;i<M;i++){for(int s=1;s<5;s++){int a=scK(x,s);assert(a&&logs[a]==-1);logs[a]=i;}x=mulK(x,g);}assert(x>0&&x<5);for(int a=1;a<K;a++)assert(logs[a]>=0);cout<<"K modulus T^3="<<r0<<"+"<<r1<<"T, generator="<<g<<"\n";}
inline int diff(int a,int b){int d=a-b;return d<0?d+M:d;}
void mark_ratios(const vector<int>& a){epoch++;for(int i=0;i<(int)a.size();i++)for(int j=0;j<i;j++){int d=diff(a[i],a[j]);assert(d);marks[d]=marks[M-d]=epoch;}}
bool valid(const vector<int>& a,const vector<int>& b){for(int x:a)for(int y:b){int d=diff(x,y);if(d==0||marks[d]==epoch)return false;}return true;}
bool internal(const vector<int>& a){for(int i=0;i<(int)a.size();i++)for(int j=0;j<i;j++){int d=diff(a[i],a[j]);if(!d||marks[d]==epoch)return false;}return true;}
int th[Q],th2;
void settheta(int theta){assert(theta>=Q);for(int x=0;x<Q;x++)th[x]=scK(theta,x);th2=mulK(theta,theta);}
vector<int> graph(int a,int b,int c){vector<int> v(Q);for(int x=0;x<Q;x++)v[x]=ad[mu[a][x]][ad[mu[b][p5[x]]][mu[c][p25[x]]]];return v;}
vector<int> gpoints(const vector<int>& f){vector<int> v;for(int x:reps){int z=addK(f[x],th[x]);assert(z);v.push_back(logs[z]);}return v;}
vector<int> outside(const vector<int>& f,int k){vector<int> v(Q);for(int x=0;x<Q;x++){int z=addK(ad[f[x]][k],addK(th[x],th2));assert(z);v[x]=logs[z];}return v;}
bool extension(const vector<int>& f,int k,const vector<int>& bp,vector<int>& out){out.clear();for(int x=0;x<Q;x++){int z=logs[addK(ad[f[x]][k],addK(th[x],th2))];for(int y:bp){int d=diff(z,y);if(!d||marks[d]==epoch)return false;}for(int y:out){int d=diff(z,y);if(!d||marks[d]==epoch)return false;}out.push_back(z);}return true;}
vector<int> comb(vector<int>a,const vector<int>& b){a.insert(a.end(),b.begin(),b.end());return a;}
void direct(const vector<int>& a,const vector<int>& b){vector<int> prod;for(int x:a)for(int y:b){int z=x+y;if(z>=M)z-=M;prod.push_back(z);}sort(prod.begin(),prod.end());assert(prod.size()==24336&&adjacent_find(prod.begin(),prod.end())==prod.end());}
struct G{int a,b,c;vector<int> f,pts;};
// Fix A3=x^5+theta*x. For B3 use one E-scaling representative per
// monomial coefficient norm, and every scalar part a in E.
// A4 k and B4 l are unrestricted; scale B3 back through all coefficients.
using Bits=unsigned __int128;
constexpr Bits ALL=(Bits(1)<<125)-1;
Bits masks[M];
long long testedtheta=0,g3pairs=0,a4pairs=0,b4tested=0,witnesses=0;
inline void setmask(int x,int y,Bits bit){int d=diff(x,y);assert(d);masks[d]|=bit;masks[M-d]|=bit;}
inline Bits drop(Bits live,int x,int y){int d=diff(x,y);return d?live&~masks[d]:0;}
Bits internal_mask(const vector<int>& a,Bits live){for(int i=0;i<(int)a.size()&&live;i++)for(int j=0;j<i&&live;j++)live=drop(live,a[i],a[j]);return live;}
int pop(Bits x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int tx[Q];
Bits extension_mask(const vector<int>& f,int k,const vector<int>& bp,Bits live,vector<int>& out){out.clear();for(int x=0;x<Q&&live;x++){int u=tx[x];int z=logs[u-u%Q+ad[u%Q][ad[f[x]][k]]];for(int y:bp){live=drop(live,z,y);if(!live)return 0;}for(int y:out){live=drop(live,z,y);if(!live)return 0;}out.push_back(z);}return live;}
constexpr int N=78125;
int traces[Q],h0;vector<int> H,hpts;Bits good[N];int normq[N];array<int,25> lift[N];
int addq(int a,int b){return ad[a/5%Q][b/5%Q]*5+ad[a/(5*Q)][b/(5*Q)]*5*Q+(a%5+b%5)%5;}
int scq(int a,int s){return mu[a/5%Q][s]*5+mu[a/(5*Q)][s]*5*Q+(a%5)*s%5;}
int elem(int a){return mu[h0][a%5]+(a/5%Q)*Q+(a/(5*Q))*Q2;}
void prep(int theta){settheta(theta);auto f=graph(0,1,0),ap=gpoints(f);fill(masks,masks+M,Bits(0));for(int i=0;i<31;i++)for(int j=0;j<i;j++)setmask(ap[i],ap[j],ALL);for(int k=0;k<Q;k++){auto ao=outside(f,k);Bits bit=Bits(1)<<k;for(int x:ao)for(int y:ap)setmask(x,y,bit);for(int i=0;i<Q;i++)for(int j=0;j<i;j++)setmask(ao[i],ao[j],bit);}
 for(int x=0;x<Q;x++){traces[x]=ad[x][ad[p5[x]][p25[x]]];assert(traces[x]<5);if(!traces[x])H.push_back(x);if(traces[x]==1)h0=x;}assert(H.size()==25);for(int x:H)if(x)hpts.push_back(logs[x]);sort(hpts.begin(),hpts.end());hpts.erase(unique(hpts.begin(),hpts.end()),hpts.end());assert(hpts.size()==6);assert(internal_mask(hpts,ALL)==ALL);
 for(int a=1;a<N;a++){int v=a;while(v%5==0)v/=5;normq[a]=scq(a,iv[v%5]);}
 long long goodpts=0,goodbits=0;for(int a=1;a<N;a++)if(normq[a]==a){int v=elem(a);Bits live=ALL;int i=0;for(int h:H)lift[a][i++]=logs[addK(v,h)];for(int x:lift[a]){for(int y:hpts){live=drop(live,x,y);if(!live)break;}if(!live)break;}good[a]=live;goodpts+=live!=0;goodbits+=pop(live);}cout<<"theta="<<theta<<" goodpts="<<goodpts<<" goodbits="<<goodbits<<endl;}
long long tested=0,pass6=0,pass6bits=0,witnesses3=0;
void checkU(int a,int b){int x=a/5%Q,y=a/(5*Q),z=b/5%Q,w=b/(5*Q);if(mu[x][w]==mu[y][z])return;tested++;Bits live=good[a]&good[b];for(int s=1;s<5&&live;s++)live&=good[normq[addq(a,scq(b,s))]];if(!live)return;pass6++;pass6bits+=pop(live);for(int u:lift[a]){for(int v:lift[b]){live=drop(live,u,v);if(!live)break;}if(!live)break;}if(!live)return;for(int k=0;k<Q;k++)if((live>>k)&1){vector<int> aa=hpts;for(int i=0;i<6;i++){int q=i==5?b:normq[addq(a,scq(b,i))];for(int v:lift[q])aa.push_back(v);}auto f=graph(0,1,0);direct(aa,comb(gpoints(f),outside(f,k)));cout<<"WITNESS theta="<<" a="<<a<<" b="<<b<<" k="<<k<<endl;witnesses3++;}}
int main(int argc,char**argv){init();int theta=argc>1?stoi(argv[1]):125;prep(theta);int pw[7]={1,5,25,125,625,3125,15625};for(int i=0;i<7;i++)for(int j=i+1;j<7;j++){vector<int> as{pw[i]},bs{pw[j]};for(int k=i+1;k<7;k++)if(k!=j){int sz=as.size();for(int s=1;s<5;s++)for(int n=0;n<sz;n++)as.push_back(as[n]+s*pw[k]);}for(int k=j+1;k<7;k++){int sz=bs.size();for(int s=1;s<5;s++)for(int n=0;n<sz;n++)bs.push_back(bs[n]+s*pw[k]);}for(int a:as)for(int b:bs)checkU(a,b);}assert(tested==12613125);cout<<"TOTAL tested="<<tested<<" pass6="<<pass6<<" pass6bits="<<pass6bits<<" witnesses="<<witnesses3<<endl;}
