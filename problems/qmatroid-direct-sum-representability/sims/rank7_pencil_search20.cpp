// Exact extension test for sampled reciprocal rank-seven triples, q=5,m=9.
// A negative sampled run is not a global exclusion.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
constexpr int Q=125,Q2=Q*Q,K=Q2*Q,M=(K-1)/4;
int ad[Q][Q],mu[Q][Q],ne[Q],iv[Q],p5[Q],p25[Q],tr[Q],rr[3],ss[3];
int addE(int a,int b){int r=0,d=1;for(int i=0;i<3;i++,d*=5){r+=((a%5+b%5)%5)*d;a/=5;b/=5;}return r;}
int mulE(int a,int b){int x[3],y[3],c[5]={};for(int i=0;i<3;i++){x[i]=a%5;a/=5;y[i]=b%5;b/=5;}for(int i=0;i<3;i++)for(int j=0;j<3;j++)c[i+j]+=x[i]*y[j];for(int i=4;i>=3;i--){c[i-1]-=c[i];c[i-3]-=c[i];}int r=0,d=1;for(int i=0;i<3;i++,d*=5)r+=((c[i]%5+5)%5)*d;return r;}
int powE(int x,int n){int r=1;while(n){if(n&1)r=mu[r][x];x=mu[x][x];n>>=1;}return r;}
inline int addK(int a,int b){return ad[a%Q][b%Q]+Q*ad[a/Q%Q][b/Q%Q]+Q2*ad[a/Q2][b/Q2];}
inline int scK(int a,int x){return mu[a%Q][x]+Q*mu[a/Q%Q][x]+Q2*mu[a/Q2][x];}
int mulK(int a,int b){int x[3]={a%Q,a/Q%Q,a/Q2},y[3]={b%Q,b/Q%Q,b/Q2},c[5]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)c[i+j]=ad[c[i+j]][mu[x[i]][y[j]]];for(int i=0;i<3;i++)c[i]=ad[c[i]][ad[mu[c[3]][rr[i]]][mu[c[4]][ss[i]]]];return c[0]+Q*c[1]+Q2*c[2];}
int powK(int a,int n){int r=1;while(n){if(n&1)r=mulK(r,a);a=mulK(a,a);n>>=1;}return r;}
int logs[K],pexp[M];vector<int> reps;
void init(){for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){ad[a][b]=addE(a,b);mu[a][b]=mulE(a,b);}for(int a=0;a<Q;a++){ne[a]=mu[a][4];p5[a]=powE(a,5);p25[a]=powE(a,25);tr[a]=ad[a][ad[p5[a]][p25[a]]];assert(tr[a]<5);if(a){iv[a]=powE(a,123);assert(mu[a][iv[a]]==1);}}for(int x=1;x<Q;x++){bool ok=true;for(int s=2;s<5;s++)if(mu[s][x]<x)ok=false;if(ok)reps.push_back(x);}assert(reps.size()==31&&reps[0]==1);
 int r0,r1;for(r0=1;r0<Q;r0++){bool found=false;for(r1=0;r1<Q;r1++){bool ok=true;for(int x=0;x<Q;x++)if(ad[mu[mu[x][x]][x]][ne[ad[r0][mu[r1][x]]]]==0){ok=false;break;}if(ok){found=true;break;}}if(found)break;}assert(r0<Q&&r1<Q);rr[0]=r0;rr[1]=r1;rr[2]=0;ss[0]=0;ss[1]=r0;ss[2]=r1;int g=Q;for(;g<K;g++){if(powK(g,M/19)<5||powK(g,M/31)<5||powK(g,M/829)<5)continue;break;}assert(g<K);fill(logs,logs+K,-1);int x=1;for(int i=0;i<M;i++){pexp[i]=x;for(int s=1;s<5;s++){int a=scK(x,s);assert(a&&logs[a]==-1);logs[a]=i;}x=mulK(x,g);}assert(x>0&&x<5);for(int a=1;a<K;a++)assert(logs[a]>=0);cout<<"K modulus T^3="<<r0<<"+"<<r1<<"T, generator="<<g<<endl;}
inline int diff(int a,int b){int d=a-b;return d<0?d+M:d;}
inline int sumlog(int a,int b){int d=a+b;return d>=M?d-M:d;}
using V=array<int,9>;
V dig(int a){V v{};for(int i=0;i<9;i++){v[i]=a%5;a/=5;}return v;}
V vplus(V a,const V&b,int c){for(int i=0;i<9;i++)a[i]=(a[i]+c*b[i])%5;return a;}
int dot(const V&a,const V&b){int d=0;for(int i=0;i<9;i++)d+=a[i]*b[i];return d%5;}
V tensor(int a,int b){auto x=dig(a),y=dig(b);V v{};for(int i=0;i<3;i++)for(int j=0;j<3;j++)v[3*i+j]=x[i]*y[j]%5;return v;}
V transpose(V v){V w{};for(int i=0;i<3;i++)for(int j=0;j<3;j++)w[3*i+j]=v[3*j+i];return w;}
struct RR{vector<V> rows;vector<int> piv;};
RR rref(vector<V> a,int n=9){int k=0;RR R;for(int j=0;j<n&&k<(int)a.size();j++){int l=k;while(l<(int)a.size()&&!a[l][j])l++;if(l==(int)a.size())continue;swap(a[l],a[k]);int t=iv[a[k][j]];for(int i=0;i<n;i++)a[k][i]=a[k][i]*t%5;for(int i=0;i<(int)a.size();i++)if(i!=k&&a[i][j])a[i]=vplus(a[i],a[k],5-a[i][j]);R.piv.push_back(j);k++;}a.resize(k);R.rows=move(a);return R;}
V reduce(V v,const RR&R){for(int i=0;i<(int)R.piv.size();i++)if(v[R.piv[i]])v=vplus(v,R.rows[i],5-v[R.piv[i]]);return v;}
V normal(V v){int x=0;for(int a:v)if(a){x=a;break;}assert(x);for(int&i:v)i=i*iv[x]%5;return v;}
vector<V> null(const RR&R,int n=9){vector<V> out;for(int j=0;j<n;j++)if(find(R.piv.begin(),R.piv.end(),j)==R.piv.end()){V v{};v[j]=1;for(int i=0;i<(int)R.piv.size();i++)v[R.piv[i]]=(5-R.rows[i][j])%5;out.push_back(v);}return out;}
int code(const V&v,int n=9){int x=0;for(int i=n-1;i>=0;i--)x=5*x+v[i];return x;}
vector<V> quotient_points(const RR&R,int n=9){vector<int> js;for(int j=0;j<n;j++)if(find(R.piv.begin(),R.piv.end(),j)==R.piv.end())js.push_back(j);int N=1;for(int j:js)N*=5;vector<V> out;for(int c=1;c<N;c++){V v{};int a=c,first=0;for(int j:js){v[j]=a%5;a/=5;if(!first&&v[j])first=v[j];}if(first==1)out.push_back(v);}return out;}
int basis[3]={1,5,25};vector<V>D;
struct Hole{V v,z;};struct Templates{int b;vector<Hole>A,B;};vector<Templates> templates;
vector<Hole> holes(int a,int b,bool flip){vector<V> d=D;if(flip){swap(a,b);for(V&v:d)v=transpose(v);}vector<V> S=d;for(int e:basis)S.push_back(tensor(e,b));auto RS=rref(S);assert(RS.rows.size()==5);vector<V> hs;for(V t:quotient_points(rref({dig(b)},3),3)){auto R=S;for(int e:basis)R.push_back(tensor(e,code(t,3)));auto N=null(rref(R));assert(N.size()==1);hs.push_back(N[0]);}assert(hs.size()==6);auto all=S;for(int e:basis)all.push_back(tensor(a,e));auto QZ=rref(all);assert(QZ.rows.size()==7);vector<Hole>out;for(V v:quotient_points(RS)){bool ok=true;for(V h:hs)if(!dot(v,h)){ok=false;break;}if(!ok)continue;V z=normal(reduce(v,QZ));if(flip)v=transpose(v);out.push_back({v,z});}assert(out.size()==40);
 if(flip){auto orig=D;for(int e:basis)orig.push_back(tensor(e,a));for(int e:basis)orig.push_back(tensor(b,e));auto R=rref(orig);for(auto&h:out)h.z=normal(reduce(h.v,R));}return out;}
void prep(){int dual[3];for(int i=0;i<3;i++){dual[i]=0;for(int x=1;x<Q;x++){bool ok=true;for(int j=0;j<3;j++)if(tr[mu[x][basis[j]]]!=(i==j))ok=false;if(ok){assert(!dual[i]);dual[i]=x;}}assert(dual[i]);}V t{};for(int j=0;j<3;j++)t[j]=tr[basis[j]];for(V z:null(rref({t},3),3)){V v{};for(int i=0;i<3;i++)v=vplus(v,tensor(mu[code(z,3)][basis[i]],dual[i]),1);D.push_back(v);}assert(D.size()==2);int cnt=0;for(int b:reps){Templates t{b,holes(1,b,false),holes(1,b,true)};for(auto&a:t.A)for(auto&c:t.B)cnt+=a.z!=c.z;templates.push_back(move(t));}assert(cnt==39014);cout<<"templates="<<cnt<<endl;}
int eval(const V&v,const array<int,9>&p){int x=0;for(int j=0;j<9;j++)if(v[j])x=addK(x,scK(p[j],v[j]));return x;}
struct Ext{V z;int alpha;vector<int>outside;};
bool rank2(int alpha,const array<int,Q>&T,const vector<V>&N){int x=0,y=0;for(int e:basis){auto v=dig(mulK(alpha,T[e]));int a=dot(v,N[0]),b=dot(v,N[1]);if(a||b){if(!x&&!y){x=a;y=b;}else if((x*b-y*a)%5)return true;}}return false;}
vector<Ext> extensions(const vector<Hole>&H,const array<int,9>&p,int scale,const array<int,Q>&S,const array<int,Q>&T,const vector<V>&N){vector<Ext> out;assert(scale);int invlog=logs[scale];for(auto&h:H){int v=eval(h.v,p);assert(v);int alpha=pexp[diff(logs[v],invlog)];if(!rank2(alpha,T,N))continue;Ext e{h.z,alpha,{}};e.outside.reserve(Q);for(int s:S){int x=addK(alpha,s);assert(x);e.outside.push_back(logs[x]);}out.push_back(move(e));}return out;}
uint64_t masks[M];uint32_t epochs[M],epoch=0;
inline void setmask(int d,uint64_t m){if(epochs[d]!=epoch){epochs[d]=epoch;masks[d]=m;}else masks[d]|=m;}
inline uint64_t drop(uint64_t live,int d){return d&&epochs[d]==epoch?live&~masks[d]:live;}
uint64_t trials=0,rank7s=0,extA=0,extB=0,pairs=0,wins=0,eligible=0;
void literal(const vector<int>&sa,const vector<int>&tb,const Ext&A,const Ext&B){auto a=sa,b=tb;a.insert(a.end(),A.outside.begin(),A.outside.end());b.insert(b.end(),B.outside.begin(),B.outside.end());vector<int>prod;for(int x:a)for(int y:b)prod.push_back(sumlog(x,y));sort(prod.begin(),prod.end());assert(prod.size()==24336&&adjacent_find(prod.begin(),prod.end())==prod.end());}
void search(int x,int y){trials++;array<int,Q>S{},T{};int xi=powK(x,K-2),yi=powK(y,K-2);for(int a=0;a<Q;a++){S[a]=addK(a,addK(scK(x,p5[a]),scK(y,p25[a])));T[a]=addK(a,addK(scK(xi,p5[a]),scK(yi,p25[a])));}array<int,9>p;vector<V>rows;for(int i=0;i<3;i++)for(int j=0;j<3;j++){int z=mulK(S[basis[i]],T[basis[j]]);p[3*i+j]=z;rows.push_back(dig(z));}auto R=rref(rows);if(R.rows.size()!=7)return;rank7s++;for(V d:D)assert(!eval(d,p));auto N=null(R);assert(N.size()==2);vector<int>sa,tb;for(int a:reps){assert(S[a]&&T[a]);sa.push_back(logs[S[a]]);tb.push_back(logs[T[a]]);}for(auto&t:templates){auto A=extensions(t.A,p,T[t.b],S,T,N),B=extensions(t.B,p,S[1],T,S,N);extA+=A.size();extB+=B.size();if(A.empty()||B.empty())continue;epoch++;assert(epoch);for(int k=0;k<(int)A.size();k++){auto&a=A[k];uint64_t bit=uint64_t(1)<<k;for(int i=0;i<Q;i++){for(int z:sa){int d=diff(a.outside[i],z);assert(d);setmask(d,bit);setmask(M-d,bit);}for(int j=0;j<i;j++){int d=diff(a.outside[i],a.outside[j]);assert(d);setmask(d,bit);setmask(M-d,bit);}}}for(auto&b:B){uint64_t live=0;for(int k=0;k<(int)A.size();k++)if(A[k].z!=b.z)live|=uint64_t(1)<<k;pairs+=__builtin_popcountll(live);for(int i=0;i<Q&&live;i++){for(int z:tb){int d=diff(b.outside[i],z);assert(d);live=drop(live,d);if(!live)break;}for(int j=0;j<i&&live;j++){int d=diff(b.outside[i],b.outside[j]);assert(d);live=drop(live,d);}}while(live){int k=__builtin_ctzll(live);live&=live-1;literal(sa,tb,A[k],b);wins++;cout<<"WITNESS x="<<x<<" y="<<y<<" b="<<t.b<<" alpha="<<A[k].alpha<<" beta="<<b.alpha<<" Sbasis="<<S[1]<<","<<S[5]<<","<<S[25]<<" Tbasis="<<T[1]<<","<<T[5]<<","<<T[25]<<endl;}}}}
int main(int argc,char**argv){init();prep();int n=argc>1?stoi(argv[1]):100;uint64_t seed=argc>2?stoull(argv[2]):20;mt19937_64 rng(seed);for(int i=0;i<n;i++){int x=1+rng()%(K-1),y=1+rng()%(K-1);search(x,y);if((i+1)%10==0||wins)cout<<"trials="<<trials<<" rank7="<<rank7s<<" extA="<<extA<<" extB="<<extB<<" pairs="<<pairs<<" witnesses="<<wins<<endl;if(wins)break;}cout<<"TOTAL trials="<<trials<<" rank7="<<rank7s<<" extA="<<extA<<" extB="<<extB<<" pairs="<<pairs<<" witnesses="<<wins<<endl;}
