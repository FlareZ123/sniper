#include <algorithm>
#include <cassert>
#include <boost/multiprecision/cpp_int.hpp>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using I=__int128_t;
using Z=boost::multiprecision::cpp_int;
I ab(I a){return a<0?-a:a;}
I mod(I a,I m){I x=a%m;return x<0?x+m:x;}
I flo(I a,I m){return (a-mod(a,m))/m;}
I cei(I a,I m){return -flo(-a,m);}
I gcdI(I a,I b){while(b){I c=a%b;a=b;b=c;}return a;}
I inv(I a,I m){a=mod(a,m);I b=m,x=1,y=0;while(b){I q=a/b,c=a-q*b,z=x-q*y;a=b;b=c;x=y;y=z;}assert(a==1);return mod(x,m);}
string str(I z){if(!z)return "0";bool n=z<0;if(n)z=-z;string r;while(z){r+=char('0'+z%10);z/=10;}if(n)r+='-';reverse(r.begin(),r.end());return r;}
struct Stats{uint64_t shapes=0,cong=0,interval=0,orient=0,large=0,linear=0,discs=0,squares=0,integral=0,range=0,digit=0,original=0,scalars=0;};
Stats s;
struct Shape{
 I d,j,A,L,T,R,X,Y,W,r,t,B2,B1,B0,C3,C2,C1,q2,q1,q0,pmin;
 Shape(I dd,I jj):d(dd),j(jj){
  A=2*d*d-2*d+1; L=4*d-3;T=A-L;R=(3*d-1)*(2*d-2*j-1);X=A-j*L;Y=A+(d-j)*L;W=T*R;r=A*W;t=T*X*Y;
  B2=-2*d*j-d+2*j;B1=-2*d*d+2*d*j+3*d+2*j-2;B0=4*d-4*j-2;
  C3=-j*(d-j);C2=d*j+d-j*j-2*j;C1=-d+2*j+1;
  q2=C3*R; I n1=B2*X*Y+C2*A*R+L*q2;assert(n1%A==0);q1=n1/A;
  I n0=B1*X*Y+C1*A*R+L*q1;assert(n0%A==0);q0=n0/A;
  assert(B0*X*Y-A*R==-L*q0);
  pmin=d*d+2;
 }
 I f(I k)const{return A*k*k+B2*W*k+C3*W*W;}
 I cross(I target)const{I lo=0,hi=W;assert(f(lo)<target&&f(hi)>=target);while(hi-lo>1){I mid=(lo+hi)/2;if(f(mid)>=target)hi=mid;else lo=mid;}return hi;}
 pair<I,I> interval()const{
  I E=cei((ab(L)+ab(B1)+ab(C2))*pmin*pmin+(ab(B0)+ab(C1))*pmin+1,pmin*pmin*pmin);
  assert(E>0 && E<-C3 && f(W)>=E*W*W);
  I Amin=A*pmin-L;
  I lo=cross(-E*W*W)-1+min(I(0),flo(-t,Amin));
  I hi=cross(E*W*W)+max(I(0),cei(W*L-t,Amin));
  return {lo,hi};
 }
 void root(const Z& p,I k,I v,bool flip)const{
  ++s.integral;
  if(p<pmin||p%2!=1)return;
  I pmod=(p%d).convert_to<I>();if(pmod==0)return;
  if(!flip?mod(j*pmod,d)!=1:mod((j+1)*pmod,d)!=d-1)return;
  ++s.range;
  Z un=Z(k)*p+v;if(un%W!=0)return;Z u=un/W;
  if(u<2||u>p-2)return;
  Z l2=u-1+Z(j)*p;if(l2%2!=0)return;Z l=l2/2,m=Z(d)*p;
  if(l<1||l>=m)return;
  ++s.digit;
  if(flip){u=p-u;l=m-l-1;}
  if(u<2||u>p-2||l<1||l>=m||u%(d*d)!=0||l%d!=0||(2*l-u+1)%p!=0)return;
  Z pd=p-1,ud=u;while(pd%d==0){pd/=d;if(ud%d!=0)return;ud/=d;}if(ud%(d*d)!=0)return;
  if(u*(u-1)*(d-1)*(d-2)%(p-1)!=0)return;
  ++s.original;
  Z lhs=u*(u-1)*(m-1)*(m-2),rhs=(p-1)*l*((p+2*u)*m-4*u-2*p*l);
  assert(lhs==rhs);
  ++s.scalars;
  cout<<"INTEGER SURVIVOR d="<<str(d)<<" j="<<str(j)<<" k="<<str(k)<<" p="<<p<<" u="<<u<<" l="<<l<<" flip="<<flip<<"\n";
 }
 void examine(I k,bool flip)const{
  ++s.orient;I vn=t-L*k;assert(vn%A==0);I v=vn/A;
  I a=A*k*k+B2*W*k+C3*W*W;
  I b=2*A*k*v+B1*W*k+W*T*q1;
  I c=A*v*v+B0*W*k+W*T*q0;
  // If |a| exceeds the upper bound on the other terms after division by p^2,
  // the equation cannot have a root at p>=pmin. Integer floor+1 is conservative.
  if(a && ab(a)>ab(b)/pmin+ab(c)/(pmin*pmin)+1){++s.large;return;}
  if(a==0){++s.linear;if(b==0){if(c==0){cerr<<"Identically zero polynomial d="<<str(d)<<" j="<<str(j)<<" k="<<str(k)<<"\n";exit(3);}return;}if((-c)%b==0)root(Z(-c/b),k,v,flip);return;}
  ++s.discs;Z disc=Z(b)*b-4*Z(a)*c;if(disc<0)return;Z rr=sqrt(disc);assert(rr*rr<=disc&&(rr+1)*(rr+1)>disc);if(rr*rr!=disc)return;++s.squares;
  Z den=2*Z(a),prev=0;bool got=false;
  for(int sig:{-1,1}){Z num=-Z(b)+sig*rr;if(num%den!=0)continue;Z p=num/den;if(got&&p==prev)continue;got=true;prev=p;assert(Z(a)*p*p+Z(b)*p+c==0);root(p,k,v,flip);}
 }
 void run()const{
  ++s.shapes;
  I g=gcdI(A,L);assert(g==1||g==5);if(t%g!=0)return;++s.cong;
  I step=A/g,kr=mod(inv(L/g,step)*(t/g),step);
  auto [lo,hi]=interval();I first=lo+mod(kr-lo,step);
  for(I k=first;k<=hi;k+=step){
   ++s.interval;
   for(int f:{0,1}){
    I pmod=f?mod(-inv(j+1,d),d):inv(j,d),umod=f?pmod:0;
    if(mod(k*(A*pmod-L)-r*umod+t,d)!=0)continue;
    examine(k,f);
   }
  }
 }
};
int main(int argc,char**argv){int H=argc>1?atoi(argv[1]):251;if(H<5||H>2048)return 1;vector<bool> isp(H+1,true);isp[0]=isp[1]=false;for(int p=2;p*p<=H;p++)if(isp[p])for(int j=p*p;j<=H;j+=p)isp[j]=false;
 for(int d=5;d<=H;d+=2)if(isp[d])for(int j=1;j<=d-2;j++)Shape(d,j).run();
 cout<<"deletion primes <= "<<H<<" shapes="<<s.shapes<<" congruence="<<s.cong<<" interval="<<s.interval<<" oriented="<<s.orient<<" large="<<s.large<<" linear="<<s.linear<<" discriminants="<<s.discs<<" square="<<s.squares<<" integer="<<s.integral<<" range="<<s.range<<" digit="<<s.digit<<" original="<<s.original<<" scalar="<<s.scalars<<"\n";
 return s.scalars?4:0;
}
