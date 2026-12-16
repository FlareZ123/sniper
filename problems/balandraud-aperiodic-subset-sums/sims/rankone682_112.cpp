// Exact integer scalar sieve for conditional unique-involution cutoff m<682.
// g++ -O3 -std=c++17 rankone682_112.cpp -o rankone682 && ./rankone682
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using I=int64_t;using W=__int128_t;
I F(I m){return 1+(m+1)*(m+1)/4;}
I T(I m){return m*(m+1)/2;}
I cr(I x){if(x<=0)return 0;I lo=0,hi=1;while(hi*hi<x)hi*=2;while(hi-lo>1){I mid=(hi+lo)/2;if(mid*mid>=x)hi=mid;else lo=mid;}return hi;}
I cd(I x,I y){assert(y>0);return x<=0?x/y:(x+y-1)/y;}
I defect(I m,I u){I g=m+u+2,a=(m+1)/2-1;auto good=[&](I z){return W(8)*g*z*(z-1)<=W(a)*(W(4*z+2+g)*(4*z+2+g)-24*g);};I lo=0,hi=2*F(m);assert(good(lo)&&!good(hi));while(hi-lo>1){I t=(lo+hi)/2;if(good(t))lo=t;else hi=t;}return lo;}
I cap(I m,I Mhi){I q=Mhi/(m+1);I n=max(2*cr(m)+4,(m+1)/2+2);if(q>=3)n=max({n,1+cr(cd((m+2)*(m+2),3)),q-2+cr(cd((m+2)*(m+2),q))});return n;}
I need(I m,I M,I nc){return max(nc,cr(max<I>(0,4*F(m)-2*M+21))-1);}
I D(I k,I d){I j=k/d,v=k%d;return d*j*(j+1)/2+v*(j+1);}
I gain(I z,I d){I t=2*z-1;I a=cd(z*z,D(t,d));I j=t/d;if(j){I t0=j*d;a=max(a,cd(z*(t0-z+1),D(t0,d)));}return max(a,cd(z*(d-z+1),d));}
I run(I m,I u,I b,I ell,I stop){I z=T(ell)+1;for(I i=ell;i<b;i++){I j=i-ell+2,dels=min(j,u+ell);I d=max(m-2-i,m+u-2*dels-2*((j-dels)/2));assert(d>=30);z=max(F(i+1),z+gain(z,d));if(z>stop)return z;}return z;}
I up(I m,I u){I v=min(2*(F(m)-1),F(m)-1+defect(m,u));return v-v%2;}
bool exclude(I m,I u){I ml=F(m-1)+1;ml+=ml%2;I mh=up(m,u);if(ml>mh)return true;I nc=cap(m,mh);for(I M=ml;M<=mh;){I n=need(m,M,nc),b=m-n;assert(b>=0&&n>=2);I l=M/2,r=mh/2+1;while(r-l>1){I t=(l+r)/2;if(need(m,2*t,nc)==n)l=t;else r=t;}I H=2*l;I z=run(m,u,b,0,H/2); if(z<=H/2)return false;M=H+2;}
 return true;
}
I J(I h){I c=h-1,j=0;while(c){c=c*(c-1)/(h-1);j++;}return j;}
vector<I> JM;
I loss(I h){assert(h>=0&&h<(I)JM.size());return max<I>(1,8*JM[h]-4);}
I Mmax(I m){return min(2*(F(m)-1),F(m)-1+defect(m,m%2?1:2));}
I pairedmin(I s,I v){I l=0,r=min(s,v);while(l<r){I k=(l+r)/2;if((k+2)/2>=s-k)r=k;else l=k+1;}return T(s-l)+F(l);}
I lowdoubling(I s,I n,I a0){I a=2*s+1;if(a0<31)return 0;I hi=min({3*a0-2,(12*a0-1)/5,3*a-4,a0+2*((n-1)/12)+1,a+2*((n-1+s*(s-1)/2)/s)+1}),lo=0;while(lo<hi){I x=(lo+hi+1)/2;bool gate=x<=a0||(3*x<10*a0-15*loss(x)&&5*(x-a0)<4*(2*a0-loss((x-a0)/4)));if(gate)lo=x;else hi=x-1;}return lo;}
I highgrowth(I s,I n,I d2){I a=2*s+1,lo=2*s,hi=max(lo,d2/2);while(lo<hi){I g=(lo+hi+1)/2;if(2*g<=n&&3*g<=2*(2*a-loss((g-1)/2)))lo=g;else hi=g-1;}return lo;}
I increment(I s,I n,I g,I beta){I e=g-2*s,x=4*beta+2*e+g-2;I a=I((W(8)*g*beta*beta+W(x)*x-1)/(W(x)*x));I g0=2*s+2,d=(4*beta+2+g0)*(4*beta+2+g0)-24*g0;if(beta>=2&&n>=2*(2*s+1))a=max(a,I((W(8)*g0*beta*(beta-1)+d-1)/d));return a;}
struct Res{bool pass;I s,deficit;};
Res descent(I m,I v,I Mh,I s,I &rows,I &spec,I &gainrows){I deficit=0;while(s>=15){rows++;I p=max<I>(0,s-v),bmin=max(F(s),pairedmin(s,v)),bmax=T(s)-deficit;if(bmax<bmin)return {true,s,deficit};if(deficit<0)return {false,s,deficit};I n=max(F(min(m-1,s+p))+1,bmin+T(p)+1),dmin=max(T(p)+1,n-bmax),beta=min(bmin,dmin),ratio=bmax*(Mh-1)/dmin;if(ratio<1)return {true,s,deficit};I bad=63-__builtin_clzll((uint64_t)ratio),a0=2*s+1-2*bad,d2=lowdoubling(s,n,a0),g=highgrowth(s,n,d2),a=increment(s,n,g,beta);spec+=(d2>=4*s+2);gainrows+=(a>s);deficit+=a-s;s--; }return {false,s,deficit};}

// Exact certificates for the aggregate pairing budget.
I clg(I n){assert(n>=1);I k=0,v=1;while(v<n){v*=2;++k;}return k;}
I finv(I n){I a=0;while(F(a+1)<=n)++a;return a;}
void extract_cert(){
 I rows=0,margin=INT64_MAX;
 for(I m=144;m<=8191;++m){I L=clg(2*(F(m)-1));assert(8*(L+clg(L))<=m);}
 for(I h=3;h<128;h+=2){I k=2*JM[h],a=finv(h-1),m=144,c=m-a-k;
  // Multiply by h-1; the real quadratic lift payment must dominate 4F.
  I delta=4*h*(h-1)+h*c*c+2*h*(h-1)*c-(h-1)*(m*m+2*m+5);
  I slope=2*h*c+2*h*(h-1)-(h-1)*(2*m+2);
  assert(c>=0&&delta>0&&slope>=0);margin=min(margin,delta);++rows;
 }
 cerr<<"aggregate odd lift rows="<<rows<<" min scaled margin="<<margin<<" quarter budget rows="<<(8191-144+1)<<"\n";
}

int main(int argc,char**argv){I lo=argc>1?atoll(argv[1]):144,hi=argc>2?atoll(argv[2]):8191;assert(lo>=144&&hi<=8191&&lo<=hi);JM.resize(50000);for(I h=2;h<(I)JM.size();h++)JM[h]=max(JM[h-1],J(h));extract_cert();I rows=0,spec=0,gainrows=0,passed=0,failed=0,lastfail=0,tot=0;I minterminal=100000,maxterminal=0;for(I m=lo;m<=hi;m++){
 I parity=m%2,l=-1,r=(m-parity)/2+1;while(r-l>1){I t=(l+r)/2;if(exclude(m,2*t+parity))r=t;else l=t;}I u=2*r+parity-2,v=(u+1)/2;I Mh=Mmax(m);auto a=descent(m,v,Mh,m/2,rows,spec,gainrows);auto b=parity?descent(m,v,Mh,(m+1)/2,rows,spec,gainrows):a;bool ok=a.pass&&b.pass;passed+=ok;failed+=!ok;tot++;if(!ok)lastfail=m;else{minterminal=min({minterminal,a.s,b.s});maxterminal=max({maxterminal,a.s,b.s});}cout<<m<<","<<u<<","<<ok<<","<<a.s<<","<<a.deficit<<","<<b.s<<","<<b.deficit<<"\n";}
 cerr<<"m rows="<<tot<<" pass="<<passed<<" fail="<<failed<<" lastfail="<<lastfail<<" descent rows="<<rows<<" spec="<<spec<<" gain="<<gainrows<<" terminal range="<<minterminal<<","<<maxterminal<<"\n";assert(lastfail<682);return 0;
}
