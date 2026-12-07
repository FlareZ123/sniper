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
void search(int theta,int mode){settheta(theta);for(int x=0;x<Q;x++)tx[x]=addK(th[x],th2);auto fa=graph(0,1,0),ap=gpoints(fa);vector<vector<int>> ao(Q);fill(masks,masks+M,Bits(0));for(int i=0;i<31;i++)for(int j=0;j<i;j++)setmask(ap[i],ap[j],ALL);for(int k=0;k<Q;k++){ao[k]=outside(fa,k);Bits bit=Bits(1)<<k;for(int x:ao[k])for(int y:ap)setmask(x,y,bit);for(int i=0;i<Q;i++)for(int j=0;j<i;j++)setmask(ao[k][i],ao[k][j],bit);}
 for(int a=0;a<(mode?Q:1);a++)for(int s=1;s<5;s++)for(int j=0;j<(mode>=2?2:1);j++){
 int b=j?0:s,c=j?s:0;auto f0=graph(a,b,c);auto pts=gpoints(f0);Bits live=internal_mask(pts,ALL);if(!live)continue;g3pairs++;a4pairs+=pop(live);int n=norm[s];
 for(int coeff=1;coeff<Q;coeff++)if(norm[coeff]==n){auto f=graph(a,b?coeff:0,c?coeff:0),bp=gpoints(f);assert(internal_mask(bp,ALL)==live);vector<int> bo;bo.reserve(Q);for(int l=0;l<Q;l++){b4tested++;Bits surv=extension_mask(f,l,bp,live,bo);if(!surv)continue;auto bb=comb(bp,bo);for(int k=0;k<Q;k++)if((surv>>k)&1){auto aa=comb(ap,ao[k]);direct(aa,bb);cout<<"WITNESS theta="<<theta<<" k="<<k<<" a="<<a<<" b="<<(b?coeff:0)<<" c="<<(c?coeff:0)<<" l="<<l<<endl;witnesses++;}}}}
 testedtheta++;}
vector<int> theta_orbits(){vector<unsigned char> seen(K);vector<int> r;for(int x=Q;x<K;x++)if(!seen[x]){r.push_back(x);int y=x;for(int j=0;j<9;j++){assert(y>=Q&&!seen[y]);seen[y]=1;y=powK(y,5);}assert(y==x);}assert(r.size()==217000);return r;}
int main(int argc,char**argv){init();int n=argc>1?stoi(argv[1]):100,mode=argc>2?stoi(argv[2]):0;uint64_t seed=argc>3?stoull(argv[3]):20;mt19937_64 rng(seed);bool exact=argc>4;vector<int> ts;if(exact){ts=theta_orbits();int start=stoi(argv[4]);assert(start>=0&&start+n<=(int)ts.size());ts=vector<int>(ts.begin()+start,ts.begin()+start+n);}else for(int i=0;i<n;i++)ts.push_back(Q+rng()%(K-Q));for(int i=0;i<n;i++){search(ts[i],mode);if((i+1)%100==0)cout<<"theta="<<testedtheta<<" g3="<<g3pairs<<" a4="<<a4pairs<<" b4tested="<<b4tested<<" witnesses="<<witnesses<<endl;if(witnesses)break;}cout<<"TOTAL theta="<<testedtheta<<" g3="<<g3pairs<<" a4="<<a4pairs<<" b4tested="<<b4tested<<" witnesses="<<witnesses<<endl;}
