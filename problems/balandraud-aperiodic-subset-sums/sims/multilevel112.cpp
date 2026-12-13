// Exact multilevel character descent, conditional cutoff m<=285.
// g++ -O3 -std=c++17 multilevel112.cpp -o multilevel112 && ./multilevel112
#define main rankone682_main
#include "rankone682_112.cpp"
#undef main
#include <numeric>
// Exact excess-adaptive A80 dense integer interval certificates.
vector<I> dense_allow;
void initdense(I S){vector<I> U(S+1),C(S+1);for(I h=1;h<=S;++h){I k=2;while((I(1)<<k)-1<h+2*k)++k;I last=h+2*k-((I(1)<<(k-1))-1);assert(0<last&&last<=(I(1)<<(k-1)));U[h]=max(2*h+4*(k-2)+1+(I(1)<<(k-2)),2*h+4*(k-1)+1+last);C[h]=4*h*k+4*k*k-2*k;assert(U[h]-h>=U[h-1]-(h-1)&&C[h]>=C[h-1]);}auto ml=[](I x){I l=cr(2*x);while(l*(l-1)/2<x)++l;return l;};auto covered=[&](I s,I H){if(!H)return true;I l=ml(H);if(l>s)return false;I end=s-l;for(I h=1;h<=H;++h){l=max(U[h]-h,ml(H+C[h]));if(l<=s&&C[h]<=end+1)end=max(end,h==H?s*H:(h+1)*(s-l+1)-1);if(end>=s*H)return true;}return U[H]<=s+H&&C[H]<=end+1;};dense_allow.resize(S+1);for(I s=0;s<=S;++s){I l=0,r=s+1;while(r-l>1){I h=(l+r)/2;if(covered(s,h))l=h;else r=h;}assert(covered(s,l));dense_allow[s]=l;}}
I inv(I x){if(x<1)return -1;I a=2*cr(x);while(F(a)>x)--a;while(F(a+1)<=x)++a;return a;}
I Z(I c,I C){assert(C>=1);c=max<I>(0,c);I k=c/C,r=c%C;return 1+C*(F(k)-1)+r*(F(k+1)-F(k));}
I oddZ(I c,I h,I a){I L=h/2,nmax=h-F(a),z=Z(c,min(L,nmax));for(I n=L+1;n<=nmax;++n){I C=h-n,e=min(c,n-C);z=min(z,Z(c-e,C)+e);}return z;}
// All possible h, a, q, and all m in independent A112 residual.
void extraction(int lo=64,int hi=681){I vr=0,er=0,qr=0,minv=INT64_MAX,mine=INT64_MAX,minq=INT64_MAX;for(I m=lo;m<=hi;++m){I k=2*m/7,qmax=2*(F(m)-1)/(m+1),Ml=F(m-1)+1;Ml+=Ml%2;for(I q=2;q<=qmax;++q){I a=inv((F(m)-1)/q),margin=m-k-a-q+1;assert(margin>=0);minq=min(minq,margin);++qr;}
 for(I h=2;h<=m;++h){I A=inv(h-1);if(h%2==0)A=min(A,h/2-1);for(I a=0;a<=A;++a){if(h%2){I delta=h*Z(m-a-4,h-1)-F(m);assert(delta>=0);++vr;minv=min(minv,delta);}I c=m-k-a;I delta=h%2?2*(h*oddZ(c,h,a)-F(m)):Ml+h*Z(c,h/2)-2*F(m);assert(delta>=0);++er;mine=min(mine,delta);}}
 }cerr<<"virtual4 rows="<<vr<<" min="<<minv<<" 2m/7 lift rows="<<er<<" min="<<mine<<" large q rows="<<qr<<" min="<<minq<<"\n";}
vector<vector<int>> divlist;
// Minimum support cardinality lower bound under disjoint-pair greedy in a bin.
bool dense_ex(I h,I n,I budget){if(n<2)return false;if(n>h/2+1&& (h+3)/2<=budget)return true;I z=1;for(I i=0;i<budget/2&&2*i+1<n;++i){I left=n-2*i,d=h;for(I q:divlist[h])d=min(d,(2*cd(left,q)-1)*q);if(d<=1)break;I beta=min(z,h-z);z+=max<I>(1,cd(beta*(d-beta),d-1));if(z>=h)return true;}return false;}
I bincap(I m,I h){I n=min(h-1,m),l=0,r=n+1;while(r-l>1){I t=(l+r)/2;if(dense_ex(h,t,2*m/7))r=t;else l=t;}return l;}
vector<I> capbin;
I Xloss(I h){if(h<=1)return 1;if(h%2==0)return 1;return max<I>(1,2*capbin[h]-h);}
I Yloss(I h){if(h<=1)return 1;if(h%2==0)return 2;I a=inv(h-1),origin=max<I>(0,4*a+2-h);return max<I>(1,origin+2*max<I>(0,2*capbin[h]-h));}
vector<I> LX,LY;
void initcap(I m){I H=2*m+6;capbin.resize(H);LX.assign(H,1);LY.assign(H,1);for(I h=2;h<H;++h){if(h%2)capbin[h]=bincap(m,h);LX[h]=max(LX[h-1],Xloss(h));LY[h]=max(LY[h-1],Yloss(h));}}
I lx(I h){return LX[min<I>(h,LX.size()-1)];}I ly(I h){return LY[min<I>(h,LY.size()-1)];}
// Two monotone grid paths through all character sum levels give a uniform
// lower bound (4-2/t)a0 minus at most one central, two mixed, and 2t-4 other losses.
bool levelgate(I x,I a0){if(x<=a0)return true;I L=5;while(L*x>=3*(L-1)*a0&&L<=a0)L+=2;if(L>a0)return false;I X=lx(x),Y=ly(x),XY=(X+Y)/2;for(I t=3;t<L;t+=2){I error=Y+2*XY+(2*t-4)*X;if(t*x>= (4*t-2)*a0-t*error)return false;}return L*(x-a0)<(L-1)*(2*a0-ly((x-a0)/(L-1)));}
I lowd2(I s,I n,I a0){I a=2*s+1;if(a0<31)return 0;I hi=min({3*a0-2,3*a-4,a0+2*((n-1)/12)+1,a+2*max((n-1+s*(s-1)/2)/s,s+dense_allow[s])+1}),lo=0;while(lo<hi){I x=(lo+hi+1)/2;if(levelgate(x,a0))lo=x;else hi=x-1;}return lo;}
vector<I> gcache;
I subgap(I s){I a=2*s+1;if(gcache[s])return gcache[s];I ans=3*a;for(I h=2;2*h<ans;++h){I o=2*inv(h-1)+1;for(I eps:{0,1}){auto cap=[&](I k){I C=1+eps+2*k;if(h%2==0)return min(C*h/2+1,o+eps*(h/2+1)+k*h);I r=capbin[h],L=h/2,p=k==1?r:k*min(L,r)+(r>L);return (eps?h:o)+2*p;};I l=0,r=(a+1)/2;assert(cap(r)>=a);while(r-l>1){I k=(r+l)/2;if(cap(k)>=a)r=k;else l=k;}ans=min(ans,(eps+2*r)*h);}}return gcache[s]=ans;}
I highg2(I s,I n,I d2){I lo=2*s,hi=min({d2/2,cd(n,2),subgap(s)});return max(lo,hi);}
Res desc2(I m,I v,I Mh,I s,I &rows,I &spec,I &gainrows){I deficit=0;while(s>=15){rows++;I p=max<I>(0,s-v),bmin=max(F(s),pairedmin(s,v)),bmax=T(s)-deficit;if(bmax<bmin)return {true,s,deficit};if(deficit<0)return {false,s,deficit};I n=max(F(min(m-1,s+p))+1,bmin+T(p)+1),dmin=max(T(p)+1,n-bmax),beta=min(bmin,dmin),ratio=bmax*(Mh-1)/dmin;if(ratio<1)return {true,s,deficit};I bad=63-__builtin_clzll((uint64_t)ratio),a0=2*s+1-2*bad,d2=lowd2(s,n,a0),g=highg2(s,n,d2),a=increment(s,n,g,beta);spec+=(d2>=4*s+2);gainrows+=(a>s);deficit+=a-s;s--; }return {false,s,deficit};}
int main(int argc,char**argv){I lo=argc>1?atoll(argv[1]):64,hi=argc>2?atoll(argv[2]):681;assert(lo>=64&&hi<=681);initdense(hi/2+2);divlist.resize(2*hi+7);for(I d=1;d<(I)divlist.size();++d)for(I h=d;h<(I)divlist.size();h+=d)divlist[h].push_back(d);extraction(lo,hi);I rows=0,spec=0,gainrows=0,lastfail=0,passed=0;for(I m=lo;m<=hi;++m){initcap(m);gcache.assign(m/2+3,0);I parity=m%2,l=-1,r=(m-parity)/2+1;while(r-l>1){I t=(l+r)/2;if(exclude(m,2*t+parity))r=t;else l=t;}I u=2*r+parity-2,v=(u+1)/2;I Mh=Mmax(m);auto a=desc2(m,v,Mh,m/2,rows,spec,gainrows);auto b=parity?desc2(m,v,Mh,(m+1)/2,rows,spec,gainrows):a;bool ok=a.pass&&b.pass;passed+=ok;if(!ok)lastfail=m;cout<<m<<","<<u<<","<<ok<<","<<a.s<<","<<a.deficit<<","<<b.s<<","<<b.deficit<<","<<lx(2*m)<<","<<ly(2*m)<<endl;}cerr<<"m rows="<<(hi-lo+1)<<" pass="<<passed<<" lastfail="<<lastfail<<" states="<<rows<<" spec="<<spec<<" gain="<<gainrows<<"\n";assert(lastfail<=285);}
