// Search structured E-scattered four-spaces in K/F, [K:E]=[E:F]=3.
#include <algorithm>
#include <array>
#include <map>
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
struct G{int a,b,c;array<int,Q>f;};
vector<G> fs;
vector<int> exps(M),coords(K);int ec[Q],esc[Q];
vector<int> H;
void init2(){init();for(int x=0;x<Q;x++)if(!ad[x][ad[p5[x]][p25[x]]])H.push_back(x);assert(H.size()==25);
 for(int x=1;x<K;x++)if(x==1||!exps[logs[x]])exps[logs[x]]=x;
 for(int x=1;x<Q;x++){int y=x,s=1;for(int t=2;t<5;t++)if(mu[x][t]<y)y=mu[x][s=t];ec[x]=lower_bound(reps.begin(),reps.end(),y)-reps.begin();esc[x]=s;assert(reps[ec[x]]==mu[x][s]);}
 for(int a=0;a<Q;a++)for(int b=0;b<5;b++)for(int c=0;c<(b?Q:5);c++)if(norm[b]!=norm[c]){G g;g.a=a;g.b=b;g.c=c;bool ok=true;for(int x=0;x<Q;x++){g.f[x]=ad[mu[a][x]][ad[mu[b][p5[x]]][mu[c][p25[x]]]];}for(int x:reps)if(mu[g.f[x]][iv[x]]<5){ok=false;break;}if(ok)fs.push_back(g);}assert(fs.size()==10800);cout<<"graph-orbits="<<fs.size()<<endl;
}
vector<int> theta_classes(){vector<unsigned char> seen(K);vector<int> ret;long long size=0;map<int,int> counts;for(int t=Q;t<K;t++)if(!seen[t]){ret.push_back(t);int n=0,x=t;for(int j=0;j<9;j++){for(int d=-1;d<5;d++){int invden=d<0?1:powK(addK(x,d),K-2);for(int a=0;a<5;a++)for(int b=0;b<5;b++)if(d<0?a!=0:(a*d-b)%5!=0){int y=mulK(addK(scK(x,a),b),invden);assert(y>=Q);if(!seen[y]){seen[y]=1;n++;}}}x=powK(x,5);}assert(x==t);counts[n]++;size+=n;}assert(size==K-Q);cout<<"theta-classes="<<ret.size()<<" covered="<<size;for(auto [n,c]:counts)cout<<" orbit-"<<n<<"="<<c;cout<<endl;return ret;}
vector<int> get_A(int theta){settheta(theta);vector<int> a;for(int x:H)for(int y:H)if(x||y)a.push_back(logs[addK(x,th[y])]);sort(a.begin(),a.end());a.erase(unique(a.begin(),a.end()),a.end());assert(a.size()==156);return a;}
vector<int> get_R(const vector<int>& a){mark_ratios(a);vector<int> r;for(int i=1;i<M;i++)if(marks[i]==epoch)r.push_back(i);return r;}
void prep_coords(){int h2[Q];for(int c=0;c<Q;c++)h2[c]=scK(th2,c);for(int c=0;c<Q;c++)for(int b=0;b<Q;b++){int v=addK(th[b],h2[c]);for(int a=0;a<Q;a++)coords[v-v%Q+ad[v%Q][a]]=a+Q*b+Q2*c;}}
int seen[31*Q],stamp=0;
long long tested_graphs=0,tested_quotient=0,uncovered=0,attempts=0;
vector<uint32_t> cache[31*Q]; // normalized graph point x*(z+theta), x projective in E
void search2(int theta){auto ap=get_A(theta),R=get_R(ap);prep_coords();
 vector<int> R2;for(int r:R){int v=exps[r],t=v-v%5;if(t>=Q){int e=logs[t];if(r==e)R2.push_back(r);}} // affine orbits, with constant F-coordinate zero; discard E-ratios
 mt19937 rng(theta);shuffle(R2.begin(),R2.end(),rng);
 for(int j=0;j<31;j++){int x=reps[j];for(int z=0;z<Q;z++){
  auto&c=cache[j*Q+z];c.clear();int u=logs[addK(mu[x][z],th[x])];
  for(int r:R2){int e=r+u;if(e>=M)e-=M;int w=coords[exps[e]],d=w/Q2;if(!d)continue;int a=mu[esc[d]][w%Q],b=mu[esc[d]][w/Q%Q];c.push_back((Q*ec[d]<<14)|(b<<7)|a);}
 }}
 vector<int> bp;bp.reserve(31);int nf[Q];for(auto&g:fs){stamp++;tested_graphs++;for(int x=0;x<Q;x++)nf[x]=ne[g.f[x]];
 #ifdef CHECK_GRAPHS
 bp.clear();for(int x:reps)bp.push_back(logs[addK(g.f[x],th[x])]);assert(internal(bp));
 #endif
 int left=31*Q;
 for(int j=0;j<31;j++){int x=reps[j],z=mu[g.f[x]][iv[x]];auto&cc=cache[j*Q+z];for(uint32_t w:cc){int i=(w>>14)+ad[w&127][nf[(w>>7)&127]];attempts++;if(seen[i]!=stamp){seen[i]=stamp;left--;if(!left)break;}}if(!left)break;}
 tested_quotient+=31*Q;uncovered+=left;
 if(left){bp.clear();for(int x:reps)bp.push_back(logs[addK(g.f[x],th[x])]);for(int i=0;i<31*Q;i++)if(seen[i]!=stamp){int c=reps[i/Q],k=i%Q;vector<int> bb=bp;int v=addK(k,scK(th2,c));for(int x=0;x<Q;x++)bb.push_back(logs[addK(v,addK(g.f[x],th[x]))]);direct(ap,bb);cout<<"WITNESS theta="<<theta<<" a="<<g.a<<" b="<<g.b<<" c="<<g.c<<" k="<<k<<" theta2coeff="<<c<<endl;}}
 }
}
int main(int argc,char**argv){init2();auto ts=theta_classes();int start=argc>1?stoi(argv[1]):0,n=argc>2?stoi(argv[2]):1;assert(start>=0&&start+n<=(int)ts.size());for(int i=start;i<start+n;i++){auto begin=chrono::steady_clock::now();search2(ts[i]);cout<<"i="<<i<<" theta="<<ts[i]<<" graphs="<<tested_graphs<<" quotient="<<tested_quotient<<" uncovered="<<uncovered<<" attempts="<<attempts<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<endl;if(uncovered)break;}}
