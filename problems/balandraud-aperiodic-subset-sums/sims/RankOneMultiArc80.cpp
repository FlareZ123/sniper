#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <array>
#include <climits>
using ll=long long;using I=__int128_t;
ll F(ll m){return 1+(m+1)*(m+1)/4;}
ll Q(ll s){return s*(s+1)/2;}
ll cd(I a,I b){assert(a>=0&&b>0);return (a+b-1)/b;}
ll zlow(ll c,ll L){assert(c>=0&&L>=1);ll k=c/L,r=c%L;return 1+(L-r)*(F(k)-1)+r*(F(k+1)-1);}
int root(int x){assert(x>=0);int lo=0,hi=x+1;while(lo+1<hi){int a=lo+(hi-lo)/2;if(ll(a)*a<=x)lo=a;else hi=a;}return lo;}
int aq(int m,int q){int f=(F(m)-1)/q;return f?root(4*f-1)-1:-1;}
int ah(int h){int a=root(4*h-5)-1;return h%2?a:std::min(a,h/2-1);}
constexpr int TOP=540;
constexpr int LOW=256;
std::vector<std::vector<int>> divs(2*F(TOP));
int budget(int m,int M,int k){int vp=M&-M,q0=(vp==2?6:vp);int b=std::min(m-k-30,m-k-aq(m,q0));for(int h:divs[M]){int q=M/h,L=h/2,a=std::min(ah(h),aq(m,q));int lo=0,hi=std::min(m,q-1);while(lo<hi){int c=(lo+hi)/2;if(c>=q-1||M+h*zlow(c,L)>=2*F(m))hi=c;else lo=c+1;}if(lo>=q-1||M+h*zlow(lo,L)>=2*F(m))b=std::min(b,m-a-lo);else return -1;}return b;}
struct Ball{int d1,d2;};
ll dist(ll t,Ball p){ll q=t/p.d2,r=t%p.d2;return p.d2*q*(q+1)-p.d1*q+(2*q+1)*std::min<ll>(r,p.d1)+(2*q+2)*std::max<ll>(0,r-p.d1);}
// Every spectral estimate is an outward-rounded upper bound at scale 10^18.
constexpr ll SCALE=1000000000000000000LL;
ll mulup(ll a,ll b){return cd(I(a)*b,SCALE);}
ll powup(ll a,int n){ll z=SCALE;while(n){if(n&1)z=mulup(z,a);n/=2;if(n)a=mulup(a,a);}return z;}
ll fracup(ll a,ll b){return cd(I(SCALE)*a,b);}
ll prod(int s,int v,int e){int p=s-v,x=s+p;if(v==s)return powup(fracup(10000-e,10000),s);if(v==0)return powup(fracup(10000-e,10000),2*s);if(2*s*e<=10000*v)return powup(fracup(10000*v-s*e,10000*v),v);ll a=fracup(ll(s)*(10000-e),10000*x),b=fracup(2LL*s*(10000-e),10000*x);return mulup(powup(a,v),powup(b,2*p));}
const int KK[]={239,235,230,225,220,215,210,205,201};
ll est[9][TOP+1][TOP+1];
void init(){for(int ki=0;ki<9;ki++){int K=KK[ki],e=(K>=230?1049:913)*(400-K)/400;for(int s=97;s<=TOP;s++)for(int v=0;v<=s;v++)est[ki][s][v]=cd(I(prod(s,v,e))*100000000,(2*s+1)*I(10000-2*e)*(10000-2*e))+prod(s,v,2500);}}
Ball best(int m,int x,int s){int a=2*s+1;Ball b{2*s,4*s};if(s<97||2*F(x)<F(m)||F((2*m/7)/2)<a)return b;int p=x-s,v=s-p;ll D=Q(p)+F(m-x),C=F(m-x),f=F(m);assert(D<f&&C<f);for(int ki=0;ki<9;ki++)if(I(D)*SCALE>I(est[ki][s][s])*f*(f-D)||I(C)*SCALE>I(est[ki][s][v])*f*(f-C))return {2*s,KK[ki]*a/100};return b;}
int deltaMax(int m,int u,Ball b){ll al=(m+1)/2-1,s=(m+u)/2;bool st=b.d2>4*s;ll g=st?b.d2/2:2*s+2,e=st?g-2*s:3,c=g+2*e-2;ll lo=0,hi=F(m)-1;while(lo<hi){ll d=(lo+hi+1)/2;bool ok=I(8)*g*d*d<=I(al)*(I(4*d+c)*(4*d+c)+(st?0:8*g));if(ok)lo=d;else hi=d-1;}return lo;}
std::vector<std::vector<Ball>> bb;
std::vector<ll> growth(int m,int k,int u){std::vector<ll> z(m-k-29);z[0]=1;for(int i=0;i+1<(int)z.size();i++){ll b=z[i],x=m-k-i;ll a=LLONG_MAX;int s0=(x+std::max(0,u-k-i)+1)/2;int d2best=INT_MAX;for(int s=s0;s<=x;s++){Ball p=bb[x][s];if(p.d2>=d2best)continue;d2best=p.d2;a=std::min(a,cd(I(b)*b,dist(2*b-1,p)));if(p.d2==4*s)break;}if(b<=x+1)a=std::max(a,cd(I(b)*(x-b+1),x));z[i+1]=std::max(b+a,F(i+1));}return z;}
int main(int argc,char**argv){init();for(int h=2;h<(int)divs.size()/3;h+=2)for(int M=3*h;M<(int)divs.size();M+=h)divs[M].push_back(h);int low=argc>1?atoi(argv[1]):LOW,high=argc>2?atoi(argv[2]):TOP;ll rows=0,excluded=0;int last=0;for(int m=low;m<=high;m++){bb.assign(m+1,std::vector<Ball>(m+1));for(int x=30;x<=m;x++)for(int s=(x+1)/2;s<=x;s++)bb[x][s]=best(m,x,s);int u0=m%2?1:2,dmax=0;std::vector<int> dm(m+1);for(int u=u0;u<=m;u+=2)dmax=std::max(dmax,dm[u]=deltaMax(m,u,bb[m][(m+u)/2]));int lo=2*((F(m-1)+2)/2),hi=2*((F(m)-1+dmax)/2);hi=std::min<ll>(hi,2*F(m)-2);std::vector<int>b1((hi-lo)/2+1),b2(b1.size());std::vector<char>bad(b1.size());for(int M=lo;M<=hi;M+=2){int j=(M-lo)/2;b1[j]=budget(m,M,1);b2[j]=budget(m,M,2);}ll nbad=0;int umax=0;for(int u=u0;u<=m;u+=2){auto z1=growth(m,1,u),z2=growth(m,2,u);int h=std::min<ll>(hi,F(m)-1+dm[u]);for(int M=lo;M<=h;M+=2){++rows;int j=(M-lo)/2;if(b1[j]>=0&&b2[j]>=0&&2*z1.at(b1[j])>M&&2*z2.at(b2[j])>M){++excluded;continue;}bad[j]=1;nbad++;umax=u;}}int ct=0,first=0,lastM=0;for(int M=lo;M<=hi;M+=2)if(bad[(M-lo)/2]){++ct;if(!first)first=M;lastM=M;}if(ct)last=m;if(m%10==0||m==high||ct==0)std::cout<<m<<" "<<ct<<" residual triples "<<nbad<<" u_max "<<umax<<" M="<<first<<".."<<lastM<<" max "<<hi<<std::endl;}std::cout<<"rows "<<rows<<" excluded "<<excluded<<" last residual "<<last<<std::endl;}
