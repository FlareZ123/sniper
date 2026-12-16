#include <boost/multiprecision/cpp_int.hpp>
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <stdexcept>
using boost::multiprecision::cpp_int;
using I=cpp_int; using U=uint64_t; using V=__uint128_t;
I ab(I a){return a<0?-a:a;}
I divex(const I&a,const I&b){if(b==0 || a%b!=0) throw std::runtime_error("inexact division");return a/b;}
I fl(const I&a,const I&b){assert(b>0); I q=a/b; if(a<0&&a%b!=0)--q; return q;}
I ce(const I&a,const I&b){return -fl(-a,b);}
U rt(U x){U y=std::sqrt((long double)x);while(V(y+1)*(y+1)<=x)++y;while(V(y)*y>x)--y;return y;}
U powu(U a,unsigned e){U z=1;while(e--) {assert(!a||z<=UINT64_MAX/a);z*=a;}return z;}
U mul(U a,U b,U n){return V(a)*b%n;}
U pw(U a,U e,U n){U b=1;while(e){if(e&1)b=mul(a,b,n);a=mul(a,a,n);e>>=1;}return b;}
// Only use compositeness witnesses; a pseudoprime is retained, not rejected.
bool maybePrime(U n){if(n<2)return false;for(U p:{2,3,5,7,11,13,17,19,23,29,31,37}){if(n==p)return true;if(n%p==0)return false;}U m=n-1;unsigned s=0;while(!(m&1)){m>>=1;++s;}for(U a:{2,3,5,7,11}){U x=pw(a,m,n);if(x==1||x==n-1)continue;bool pass=false;for(unsigned i=1;i<s;i++){x=mul(x,x,n);if(x==n-1){pass=true;break;}}if(!pass)return false;}return true;}
struct Counts{U low=0,near=0,hs=0,close=0,prime=0,quot=0,large=0,linear=0,disc=0,square=0,roots=0,digit=0,scalar=0;} cnt;
struct Shape{
 I d,j,A,L,T,R,W,X,Y,t,base,B2,B1,B0,C3,C2,C1,q1,q0,pmin,step;U g;
 Shape(U dd,U jj):d(dd),j(jj){g=dd%5==2?5:1;A=2*d*d-2*d+1;L=4*d-3;T=A-L;R=(3*d-1)*(2*d-2*j-1);W=T*R;X=A-j*L;Y=A+(d-j)*L;t=T*X*Y;base=j*(d-j)*L*L;B2=-2*d*j-d+2*j;B1=-2*d*d+2*d*j+3*d+2*j-2;B0=4*d-4*j-2;C3=-j*(d-j);C2=d*j+d-j*j-2*j;C1=-d+2*j+1;I q2=C3*R;q1=divex(B2*X*Y+C2*A*R+L*q2,A);q0=divex(B1*X*Y+C1*A*R+L*q1,A);pmin=d*d+2;step=divex(A,g)*d;}
 I offset(bool flip)const{return -3*j*j-(flip?12:4)*j-(flip?4:0);}
 void checkRoot(const I&p,const I&k,const I&v,bool flip){if(p<pmin||p%2==0)return;++cnt.roots;I n=k*p+v;if(n%W!=0)return;I u=n/W;if(u<2||u>p-2)return;n=u-1+j*p;if(n%2!=0)return;I l=n/2,m=d*p;if(l<1||l>=m)return;if(flip){u=p-u;l=m-l-1;}if(l%d!=0||l<1||l>=m||u<2||u>p-2)return;I a=p-1,b=d*d;while(a%d==0){a/=d;b*=d;}if(u%b!=0||u*(u-1)*(d-1)*(d-2)%(p-1)!=0)return;++cnt.digit;I orig=u*(u-1)*(m-1)*(m-2)-(p-1)*l*((p+2*u)*m-4*u-2*p*l);if(orig==0){++cnt.scalar;std::cerr<<"SURVIVOR d="<<d<<" j="<<j<<" p="<<p<<" u="<<u<<" l="<<l<<" flip="<<flip<<"\n";throw std::runtime_error("scalar survivor");}}
 void test(const I&h,bool flip){++cnt.quot;I k=base+A*offset(flip)+step*h,v=divex(t-L*k,A);I P2=A*k*k+B2*W*k+C3*W*W,P1=2*A*k*v+B1*W*k+W*T*q1,P0=A*v*v+B0*W*k+W*T*q0;if(P2==0){++cnt.linear;if(P1==0){if(P0==0)throw std::runtime_error("zero polynomial");return;}if(P0%P1==0)checkRoot(-P0/P1,k,v,flip);return;}if(ab(P2)*pmin*pmin>ab(P1)*pmin+ab(P0)){++cnt.large;return;}++cnt.disc;I D=P1*P1-4*P2*P0;if(D<0)return;I r=sqrt(D);if(r*r!=D)return;++cnt.square;for(int s:{-1,1}){I n=-P1+s*r,b=2*P2;if(n%b==0)checkRoot(n/b,k,v,flip);}}
 void interval(){I rad=8*d*j-4*j*j-4*j+1;assert(rad>0);I square=W*W*d*d*rad;I root=(-W*B2+sqrt(square))/(2*A);I E=ce(4*W,pmin)+ce(W*L+ab(t),A*pmin-L);for(bool flip:{false,true}){I c=base+A*offset(flip);I lo=ce(root-E-c,step),hi=fl(root+1+E-c,step);for(I h=lo;h<=hi;++h)test(h,flip);}}
};
void largeRange(U j,U g,U lo,U hi,U C){if(lo>=hi)return;U j5=powu(j,5),g2=g*g,K=C*C*g2*g2*j5,den=72*j*g2;assert(V(lo)*den*den>=K);U neg=g2*(180*j*j+300*j-9);assert(V(den)*(hi-1)+den>=neg);U h0=rt(den*lo-neg)+1,h1=rt(den*(hi-1)-neg+den-1);if(!(h0&1))++h0;for(U H=h0;H<=h1;H+=2){++cnt.hs;U N=H*H+neg,d=N/den,diff=N%den;if(d<lo||d>=hi||!diff||V(d)*diff*diff>=K)continue;if((d%5==2)!=(g==5)||!(d&1))continue;++cnt.close;if(!maybePrime(d))continue;++cnt.prime;I h=(I(H)-I(10*j-3)*g)/2;assert((I(H)-I(10*j-3)*g)%2==0);Shape sh(d,j);assert(sh.g==g);sh.test(h,false);sh.test(h,true);}}
int main(int argc,char**argv){U J=argc>1?std::stoull(argv[1]):10;assert(J>=1&&J<=20);for(U j=1;j<=J;++j){cnt=Counts{};U C=j==1?2000:1000,near=64*(j+1)*(j+1),small=std::max<U>(2049,std::max<U>(256,64*j*j));U cut=(C*C*powu(j,3)+5183)/5184;U lo=std::max(small,cut);for(U d=2049;d<lo;d+=2)if(maybePrime(d)){++cnt.low;Shape(d,j).interval();}for(U d=2049;d<near;d+=2)if(maybePrime(d)){++cnt.near;Shape(d,d-j-1).interval();}for(U g:{1,5}){U D=(C/8)*(C/8)*powu(g,4)*powu(j,5);largeRange(j,g,lo,D,C);}std::cout<<"j="<<j<<" low="<<cnt.low<<" near="<<cnt.near<<" H="<<cnt.hs<<" close="<<cnt.close<<" possible_prime="<<cnt.prime<<" quot="<<cnt.quot<<" large="<<cnt.large<<" linear="<<cnt.linear<<" disc="<<cnt.disc<<" square="<<cnt.square<<" roots="<<cnt.roots<<" digit="<<cnt.digit<<" scalar="<<cnt.scalar<<std::endl;}}
