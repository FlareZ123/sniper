#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using A=array<int,3>; using ll=long long;
int d,P,Q,g,Lu,Lv; A u,v; ll total=0, steep=0, corners=0, intervals=0, candidates=0, socles=0, nopure=0, nomixed=0; bool stopfirst=false; int verbose=0;
int mod(int x,int d){x%=d;return x<0?x+d:x;}
A z(int s,int t){return {s*u[0]+t*v[0],s*u[1]+t*v[1],s*u[2]+t*v[2]};}
A caps(A z,A r){A c;for(int i=0;i<3;i++)c[i]=(z[i]-r[i]+d-1)/d;return c;}
int sum(A x){return x[0]+x[1]+x[2];}
bool le(A a,A b){for(int i=0;i<3;i++)if(a[i]>b[i])return false;return true;}
bool corr(A c,A q,int i){c[i]--;return le(c,q);}
int beta(int lam){for(int j=1;j<=g;j++){int m=lam*j%g;if(le(z(P*m,0),z(0,Q*j)))return j;}abort();}
vector<pair<int,int>> H(int lam,int be){vector<pair<int,int>> h;int M=0;for(int t=0;t<Q*be;t++){if(t%Q==0&&t){M=max(M,lam*(t/Q)%g);}int cap=P*(g-M)-1;for(int s=0;s<=cap;s++)h.emplace_back(s,t);}return h;}
// Exact capacity uses all irreducible counts, arbitrary nonnegative pure quotients.
int capacity(A a,const vector<pair<int,int>>& h){A q,r;for(int i=0;i<3;i++){if(a[i]<0)return -1000000000;q[i]=a[i]/d;r[i]=a[i]%d;}int best=0;for(auto [s,t]:h){A c=caps(z(s,t),r);if(le(c,q))best=max(best,s+t-sum(c));}return sum(q)+best;}
bool socle(A a,int k,const vector<pair<int,int>>& h){if(capacity(a,h)!=k-1)return false;for(int i=0;i<3;i++){a[i]++;if(capacity(a,h)!=k)return false;a[i]--;}return true;}
void printA(A a){cout<<'['<<a[0]<<','<<a[1]<<','<<a[2]<<']';}
void output(int lam,int be,int S,int T,int s,int t,int l,int w,A r,A q,int gamma,const vector<pair<int,int>>&h){A aa;for(int i=0;i<3;i++)aa[i]=d*q[i]+r[i];int R=P+Lv-2;int k=R+1;bool pd=false,md=false;for(int j=0;j<3;j++){A x=aa;x[j]-=d;if(socle(x,k-1,h))pd=true;}for(A f:{u,v}){A x=aa;for(int j=0;j<3;j++)x[j]-=f[j];if(socle(x,k-1,h))md=true;}socles++;if(!pd)nopure++;if(!pd&&!md)nomixed++;if((!pd&&verbose>=1)||(!pd&&!md)){cout<<"SOCLE g="<<g<<" P="<<P<<" Q="<<Q<<" d="<<d<<" lambda="<<lam<<" beta="<<be<<" u=";printA(u);cout<<" v=";printA(v);cout<<" L="<<s<<","<<T<<" W="<<S<<","<<t<<" labels="<<l<<","<<w<<" r=";printA(r);cout<<" q=";printA(q);cout<<" gamma="<<gamma<<" a=";printA(aa);cout<<" E="<<sum(aa)-d*k+1<<" pure="<<pd<<" mixed="<<md<<"\n";if(stopfirst&&!pd&&!md)exit(0);}}
// Work only on literal residue intervals of the unused hit label. The
// endpoint caps are constant there. Third-label hits are generated exactly
// from all irreducible counts; all ordinary capacities are checked literally.
void residual(int lam,int be,int a,int b,int a0,int b0){int S=P*a+P-3,s=P*a0+P-1,T=Q*b+Q-3,t=Q*b0+Q-1;int R=P+Lv-2,k=R+1;assert(S+T-1==k);if(T>=Q*be)return;A zl=z(s,T),zw=z(S,t),zm=z(s,t),zlp=z(S+2,t-2),zwp=z(s-2,T+2);corners++;vector<pair<int,int>> h;for(int l=0;l<3;l++)for(int w=0;w<3;w++)if(l!=w){int j=3-l-w;A r{};r[l]=mod(zl[l]-1,d);r[w]=mod(zw[w]-1,d);vector<int> br{0,d};for(A zz:{zl,zw,zm,zlp,zwp})br.push_back(zz[j]%d);sort(br.begin(),br.end());br.erase(unique(br.begin(),br.end()),br.end());for(int bi=0;bi+1<(int)br.size();bi++){int lo=br[bi],hi=br[bi+1]-1;if(lo>hi)continue;r[j]=lo;A cl=caps(zl,r),cw=caps(zw,r),q;int gamma=s+T-sum(cl);if(S+t-sum(cw)!=gamma||gamma<0)continue;for(int i=0;i<3;i++)q[i]=max(cl[i]-(i==l),cw[i]-(i==w));if(sum(q)+gamma+1!=k)continue;if(corr(caps(zlp,r),q,l)||corr(caps(zwp,r),q,w))continue;A cm=caps(zm,r);if(!le(cm,q)||s+t-sum(cm)>gamma)continue;intervals++;if(h.empty())h=H(lam,be);vector<int> rs;for(auto [sh,th]:h){int rj=mod(sh*u[j]+th*v[j]-1,d);if(rj<lo||rj>hi)continue;r[j]=rj;A c=caps(z(sh,th),r);if(sh+th-sum(c)==gamma&&corr(c,q,j))rs.push_back(rj);}sort(rs.begin(),rs.end());rs.erase(unique(rs.begin(),rs.end()),rs.end());for(int rj:rs){r[j]=rj;A aa;for(int i=0;i<3;i++)aa[i]=d*q[i]+r[i];candidates++;if(capacity(aa,h)==k-1){assert(socle(aa,k,h));output(lam,be,S,T,s,t,l,w,r,q,gamma,h);}}}}}
void problem(int gg,int pp){g=gg;P=pp;Lu=g*P;Lv=g*Q;d=lcm(Lu,Lv);int us=d/Lu,vs=d/Lv;for(int aa=1;aa<Lu;aa++){if(gcd(aa,Lu)!=1)continue;u={us*aa,us*(Lu-aa),0};for(int lam=1;lam<g;lam++){if(gcd(lam,g)!=1)continue;for(int j=1;j<Q;j++){int b3=g*j;for(int b1=mod(lam*aa,g);b1<Lv-b3;b1+=g){if(!b1)continue;int b2=Lv-b3-b1;if(gcd(gcd(gcd(b1,b2),b3),Lv)!=1)continue;v={vs*b1,vs*b2,vs*b3};int q0=lcm(Lv/gcd(b3,Lv),us/gcd(us,v[0]));if(q0!=Q)continue;total++;if(u[0]<2*v[0]&&u[1]<2*v[1])continue;steep++; int be=beta(lam);if(be!=g)continue;int a=1,b=g-1,a0=0,J=1;while(lam*J%g!=1)J++;int b0=b-J;assert(b0>=0);residual(lam,be,a,b,a0,b0);}}}}}
int main(int argc,char**argv){int glo=argc>1?atoi(argv[1]):2,ghi=argc>2?atoi(argv[2]):6,qlo=argc>3?atoi(argv[3]):7,qhi=argc>4?atoi(argv[4]):30;verbose=argc>5?atoi(argv[5]):1;stopfirst=argc>6?atoi(argv[6]):0;for(int gg=glo;gg<=ghi;gg++){for(int qq=qlo;qq<=qhi;qq++){Q=qq;if(6*gg>=2*Q)continue;problem(gg,6);cerr<<"g="<<gg<<" Q="<<Q<<" total="<<total<<" steep="<<steep<<" corners="<<corners<<" intervals="<<intervals<<" candidates="<<candidates<<" socles="<<socles<<" nopure="<<nopure<<" nomixed="<<nomixed<<"\n";} } }
