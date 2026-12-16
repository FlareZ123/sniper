#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std; using I=int64_t; using J=__int128_t;
const int N=15; using Row=vector<I>;
int d,qmax; I z[N],cap[N],Y[15][N],G[N][N],a[N],b[N][N],cc[2],cl[2][N];
struct Term{int i,j,k;I c;}; vector<Term> cub;
struct Ell{J budget; I w[N],err[N],off[N],t[N][N];};Ell e[2];
vector<Row> slopes[2][4],support;Row p1,p5;
uint64_t nodes=0,leaves=0,normok=0,nonbase=0,projected=0,cubicok=0,supportok=0,extremeok=0,gateok=0,dirs=0;
ofstream out;
J getbig(istream&f){string s;f>>s;J n=0;for(char c:s){assert(c>='0'&&c<='9');n=10*n+c-'0';}return n;}
I fl(I x,I y){assert(y>0);return x>=0?x/y:-((-x+y-1)/y);}I ce(I x,I y){return -fl(-x,y);}
I isqrt(J x){assert(x>=0);I s=(I)sqrtl((long double)x);while(J(s+1)*(s+1)<=x)++s;while(J(s)*s>x)--s;return s;}
bool polyok(const Row&p,const Row&v){J r=0,pp=0,nn=0;size_t k=0;for(size_t i=0;i<v.size();i++){if(v[i]>0)pp+=v[i];else nn-=v[i];for(size_t j=i;j<v.size();j++)r+=J(p[k++])*v[i]*v[j];}assert(k==p.size());return r<=pp*nn;}
I linear(const Row&r,int start=0){I s=r[start];for(int i=0;i<d;i++)s+=r[start+1+i]*z[i];return s;}
void handle(){++leaves;I q=0;for(int i=0;i<d;i++)for(int j=0;j<d;j++)q+=G[i][j]*z[i]*z[j];if(q<0||q>qmax||q%24)return;++normok;
 I y[15]={};for(int i=0;i<15;i++)for(int j=0;j<d;j++)y[i]+=Y[i][j]*z[j];
 // The previously classified E-inclusive macro subspace (rank seven).
 if(y[2]==y[3]&&!y[5]&&!y[6]&&!y[10]&&!y[11]&&!y[12]&&!y[13]&&y[14]==-y[0]-y[1]-3*y[2]-y[4]-y[7]-y[8]-y[9])return;++nonbase;
 Row v(z,z+d);v.push_back(q/24);v.push_back(1);if(!polyok(p1,v))return;++projected;
 I ca=cc[0],cb=cc[1],u=0;for(int i=0;i<d;i++){ca+=cl[0][i]*z[i];cb+=cl[1][i]*z[i];u+=a[i]*z[i];for(int j=0;j<d;j++)u+=b[i][j]*z[i]*z[j];}for(auto t:cub)u+=t.c*z[t.i]*z[t.j]*z[t.k];if(u%gcd(gcd(ca,cb),I(5184)))return;++cubicok;
 I lo[2]={-1000000000,-1000000000},hi[2]={1000000000,1000000000};vector<pair<I,I>> lim;
 for(auto&r:support){I off=linear(r,4),l=r[2]-off,h=r[3]-off;lim.emplace_back(l,h);if(!r[1]&&r[0]>0){lo[0]=max(lo[0],ce(l,r[0]));hi[0]=min(hi[0],fl(h,r[0]));}if(!r[0]&&r[1]>0){lo[1]=max(lo[1],ce(l,r[1]));hi[1]=min(hi[1],fl(h,r[1]));}}
 assert(lo[0]>-1000000000&&lo[1]>-1000000000&&hi[0]<1000000000&&hi[1]<1000000000);if(lo[0]>hi[0]||lo[1]>hi[1])return;++supportok;
 I m[2][4];for(int o=0;o<2;o++)for(int g=0;g<4;g++){m[o][g]=1000000000;for(auto&r:slopes[o][g])m[o][g]=min(m[o][g],linear(r));}
 vector<array<I,4>> pairs;v.resize(d+6);v[d+5]=1;
 for(I al=lo[0];al<=hi[0];al++){I l=lo[1],h=hi[1];for(size_t k=0;k<support.size();k++){auto&r=support[k];I a0=lim[k].first-r[0]*al,b0=lim[k].second-r[0]*al;if(r[1]>0){l=max(l,ce(a0,r[1]));h=min(h,fl(b0,r[1]));}else if(r[1]<0){l=max(l,ce(-b0,-r[1]));h=min(h,fl(-a0,-r[1]));}else if(a0>0||b0<0){l=1;h=0;break;}}
 for(I be=l;be<=h;be++){I t=1000000000,s=1000000000;for(int g=0;g<4;g++){I k=(g/2)*al-(g%2)*be;t=min(t,m[0][g]+k);s=min(s,m[1][g]+k);}if(u+ca*al+cb*be+5184*(s-t))continue;++extremeok;v[d+1]=al;v[d+2]=be;v[d+3]=-t;v[d+4]=s;if(!polyok(p5,v))continue;++gateok;pairs.push_back({al,be,-t,s});}}
 if(pairs.empty())return;++dirs;out<<q<<' '<<u<<' '<<ca<<' '<<cb;for(I x:y)out<<' '<<x;out<<' '<<pairs.size();for(auto p:pairs)for(I x:p)out<<' '<<x;out<<'\n';
}
void rec(int i,J rem0,J rem1){++nodes;if(i<0){handle();return;}J rem[2]={rem0,rem1};I l=-cap[i],h=cap[i],shift[2];for(int k=0;k<2;k++){auto&a=e[k];I s=a.off[i];for(int j=i+1;j<d;j++)s+=a.t[i][j]*z[j];shift[k]=s;I r=isqrt(rem[k]/a.w[i])+a.err[i];l=max(l,ce(-r-s,a.t[i][i]));h=min(h,fl(r-s,a.t[i][i]));}for(I v=l;v<=h;v++){z[i]=v;J p[2];for(int k=0;k<2;k++){auto&a=e[k];I s=max(I(0),abs(shift[k]+a.t[i][i]*v)-a.err[i]);p[k]=J(a.w[i])*s*s;assert(p[k]<=rem[k]);}rec(i-1,rem0-p[0],rem1-p[1]);}}
int main(int argc,char**argv){assert(argc==3);ifstream f(argv[1]);out.open(argv[2]);f>>d>>qmax;assert(d>0&&d<=N);for(int i=0;i<d;i++)f>>cap[i];for(int i=0;i<15;i++)for(int j=0;j<d;j++)f>>Y[i][j];for(int i=0;i<d;i++)for(int j=0;j<d;j++)f>>G[i][j];for(auto&a:e){a.budget=getbig(f);for(int i=0;i<d;i++)f>>a.w[i];for(int i=0;i<d;i++)f>>a.err[i];for(int i=0;i<d;i++)f>>a.off[i];for(int i=0;i<d;i++)for(int j=0;j<d;j++)f>>a.t[i][j];}auto read=[&](Row&r,int n){r.resize(n);for(I&v:r)f>>v;};read(p1,(d+2)*(d+3)/2);read(p5,(d+6)*(d+7)/2);for(int i=0;i<d;i++)f>>a[i];for(int i=0;i<d;i++)for(int j=0;j<d;j++)f>>b[i][j];I cc0[N][N][N]={};for(int i=0;i<d;i++)for(int j=0;j<d;j++)for(int k=0;k<d;k++){I v;f>>v;array<int,3>s={i,j,k};sort(s.begin(),s.end());cc0[s[0]][s[1]][s[2]]+=v;}for(int i=0;i<d;i++)for(int j=i;j<d;j++)for(int k=j;k<d;k++)if(cc0[i][j][k])cub.push_back({i,j,k,cc0[i][j][k]});f>>cc[0]>>cc[1];for(int j=0;j<2;j++)for(int i=0;i<d;i++)f>>cl[j][i];for(auto&o:slopes)for(auto&g:o){int n;f>>n;g.resize(n);for(auto&r:g)read(r,d+1);}int n;f>>n;support.resize(n);for(auto&r:support)read(r,d+5);assert(f);rec(d-1,e[0].budget,e[1].budget);cout<<"nodes "<<nodes<<" leaves "<<leaves<<" norm "<<normok<<" nonbase "<<nonbase<<" projected "<<projected<<" cubic "<<cubicok<<" support "<<supportok<<" extremes "<<extremeok<<" pairgate "<<gateok<<" dirs "<<dirs<<endl;}
