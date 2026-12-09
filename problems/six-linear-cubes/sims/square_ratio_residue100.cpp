// Exhaustive F_3[t] obstruction for primitive square-ratio reductions.
// g*(z^2+s^2-r^2*s^2)=-(r^2+1)^2, r(0)=z(0)=0,s(0)=1.
// All polynomials are exact mod 3; no floating point or height assumptions on z.
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
constexpr int MAXD=40;
struct Poly { array<int,MAXD+1> a{}; int d=-1; void trim(){while(d>=0&&a[d]==0)--d;} };
int mod(int x){x%=3;return x<0?x+3:x;}
Poly add(Poly x,const Poly& y,int sign=1){x.d=max(x.d,y.d);for(int i=0;i<=y.d;i++)x.a[i]=mod(x.a[i]+sign*y.a[i]);x.trim();return x;}
Poly mul(const Poly& x,const Poly& y){Poly z;if(x.d<0||y.d<0)return z;z.d=x.d+y.d;assert(z.d<=MAXD);for(int i=0;i<=x.d;i++)for(int j=0;j<=y.d;j++)z.a[i+j]+=x.a[i]*y.a[j];for(int i=0;i<=z.d;i++)z.a[i]%=3;z.trim();return z;}
Poly constant(int x){Poly p;p.a[0]=mod(x);p.d=p.a[0]?0:-1;return p;}
bool divide(Poly x,const Poly& y,Poly& q){assert(y.d>=0);q=Poly();q.d=x.d-y.d;while(x.d>=y.d){int i=x.d-y.d,c=x.a[x.d]*y.a[y.d]%3;q.a[i]=c;for(int j=0;j<=y.d;j++)x.a[i+j]=mod(x.a[i+j]-c*y.a[j]);x.trim();}q.trim();return x.d<0;}
bool equal(const Poly& x,const Poly& y){return x.d==y.d&&x.a==y.a;}
bool root(const Poly& x,Poly& z){z=Poly();if(x.d<0)return true;if(x.d%2||x.a[x.d]!=1)return false;z.d=x.d/2;z.a[z.d]=1;for(int i=z.d-1;i>=0;i--){int sum=0;for(int j=i+1;j<=z.d;j++)sum+=z.a[j]*z.a[z.d+i-j];z.a[i]=mod(2*(x.a[z.d+i]-sum));}return equal(mul(z,z),x);}
Poly decode(int code,int d,int c0){Poly p;p.a[0]=c0;p.d=d;for(int i=1;i<=d;i++){p.a[i]=code%3;code/=3;}p.trim();return p;}
int main(int argc,char** argv){int d=argc>1?atoi(argv[1]):5;assert(d>=1&&4*d<=MAXD);int m=1;for(int i=0;i<d;i++)m*=3;
 vector<Poly> R(m),S(m),N(m);const Poly one=constant(1);
 for(int i=0;i<m;i++){auto r=decode(i,d,0),s=decode(i,d,1);R[i]=mul(r,r);S[i]=mul(s,s);auto u=add(R[i],one);N[i]=mul(u,u);for(int k=0;k<=N[i].d;k++)N[i].a[k]=mod(-N[i].a[k]);}
 long long pairs=0,divisible=0,squares=0,solutions=0;
 for(int i=0;i<m;i++)for(int j=0;j<m;j++){
  if(i==0&&j==0)continue; ++pairs;auto g=add(add(one,S[j]),R[i],-1);assert(g.d>=0&&g.a[0]==2);Poly H;
  if(!divide(N[i],g,H))continue; ++divisible;auto zz=add(add(H,S[j],-1),mul(R[i],S[j]));Poly z;
  if(!root(zz,z))continue;++squares;if(z.a[0])continue;++solutions;
  cout<<"SOLUTION r_code="<<i<<" s_code="<<j<<" z=";for(int k=0;k<=z.d;k++)cout<<z.a[k];cout<<"\n";
 }
 cout<<"degree="<<d<<" pairs="<<pairs<<" divisible="<<divisible<<" squares="<<squares<<" exceptional="<<solutions<<"\n";
 return solutions?1:0;
}
