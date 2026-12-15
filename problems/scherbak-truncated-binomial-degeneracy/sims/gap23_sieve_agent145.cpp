// Exact all-ambient certificate, gap (2,3), first index a<4000.
// A94 special-residue criterion; new cubic elimination for ordinary residues.
#include <algorithm>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
using P=vector<int>;
struct F{
 int p;vector<int>iv;
 F(int n):p(n),iv(n){iv[1]=1;for(int i=2;i<p;i++)iv[i]=p-(long long)(p/i)*iv[p%i]%p;}
 int m(long long x)const{x%=p;return x<0?x+p:x;}
 int mul(int a,int b)const{return (long long)a*b%p;}
 int add(int a,int b)const{int s=a+b;return s>=p?s-p:s;}
 int sub(int a,int b)const{return a>=b?a-b:a-b+p;}
 static void trim(P &a){while(!a.empty()&&!a.back())a.pop_back();}
 P rem(P a,const P &b)const{while(a.size()>=b.size()){int j=a.size()-b.size(),v=mul(a.back(),iv[b.back()]);for(int i=0;i<(int)b.size()-1;i++)a[i+j]=sub(a[i+j],mul(v,b[i]));a.pop_back();trim(a);}return a;}
 int gcddeg(P a,P b)const{trim(a);trim(b);while(!b.empty()){P r=rem(move(a),b);a=move(b);b=move(r);}return int(a.size())-1;}
};
bool prime(int x){if(x<2)return false;for(int i=2;i*i<=x;i++)if(x%i==0)return false;return true;}
int test(const F& f,int a){
 int b=a+2,c=a+5,p=f.p;
 // gcd(2,3)=1, and gcd(a+1,b+1,c+1)=1. Only special test needed.
 int fa=1,fb=1,fc=1;
 for(int r=1;r<=b;r++){
   fa=r<=a?f.mul(fa,a-r+1):0;fb=f.mul(fb,b-r+1);fc=f.mul(fc,c-r+1);
   if(r>=2&&f.mul(2,f.sub(fc,fb))==f.mul(3,f.sub(fb,fa)))return r;
 }
 for(int r=c+1;r<p;r++){
   long long q=r-b,B=b;
   P k={f.m(3*(q-2)*(q-1)*(q+1)),f.m(6*B*q*q-12*B*q+6*B+6*q*q-6),f.m(4*B*B*q-2*B*B+14*B*q-4*B+6*q+6),f.m(2*B*(B+2)*(B+3))};
   assert(k[3]);for(int i=0;i<3;i++)k[i]=f.mul(k[i],f.iv[k[3]]);k[3]=1;
   // Compute S_j(t)=j/(r-j)*(1+t*S_{j-1}(t)) in F_p[t]/K.
   int x=0,y=0,z=0;P sa(3);
   for(int j=1;j<=b;j++){
     int h=f.mul(j,f.iv[r-j]);int X=f.mul(h,f.sub(1,f.mul(z,k[0]))),Y=f.mul(h,f.sub(x,f.mul(z,k[1]))),Z=f.mul(h,f.sub(y,f.mul(z,k[2])));
     x=X;y=Y;z=Z;if(j==a)sa={x,y,z};
   }
   P D={f.sub(x,sa[0]),f.sub(y,sa[1]),f.sub(z,sa[2])};
   if(f.gcddeg(move(k),move(D))>=2)return r;
 }
 return -1;
}
int main(int argc,char**argv){
 int lo=argc>1?atoi(argv[1]):1,hi=argc>2?atoi(argv[2]):3999,maxp=argc>3?atoi(argv[3]):10000;
 assert(1<=lo&&lo<=hi&&hi<=3999&&maxp<=10000);
 vector<F> fs;for(int p=2;p<=maxp;p++)if(prime(p))fs.emplace_back(p);
 int ok=0,miss=0,maxused=0,maxt=0;long long tries=0;
 for(int a=lo;a<=hi;a++){
   int att=0;bool found=false;for(auto&f:fs)if(f.p>a+5){att++;tries++;if(test(f,a)<0){printf("%d,%d,%d\n",a,f.p,att);ok++;maxused=max(maxused,f.p);maxt=max(maxt,att);found=true;break;}}
   if(!found){miss++;fprintf(stderr,"MISS a=%d\n",a);}
   if(a%100==0)fprintf(stderr,"a=%d closed=%d missed=%d attempts=%lld maxp=%d maxtries=%d\n",a,ok,miss,tries,maxused,maxt);
 }
 fprintf(stderr,"TOTAL closed=%d missed=%d attempts=%lld maxp=%d maxtries=%d\n",ok,miss,tries,maxused,maxt);return miss?1:0;
}
