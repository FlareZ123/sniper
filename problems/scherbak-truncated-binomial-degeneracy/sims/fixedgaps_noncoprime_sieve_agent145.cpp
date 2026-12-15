#include <algorithm>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <vector>
using namespace std;using P=vector<int>;
struct F{
 int p;vector<int>iv;
 F(int n):p(n),iv(n){iv[1]=1;for(int i=2;i<p;i++)iv[i]=p-(long long)(p/i)*iv[p%i]%p;}
 int m(long long x)const{x%=p;return x<0?x+p:x;}
 int mul(int a,int b)const{return (long long)a*b%p;}
 int add(int a,int b)const{int s=a+b;return s>=p?s-p:s;}
 int sub(int a,int b)const{return a>=b?a-b:a-b+p;}
 int pow(int x,int a)const{int r=1;for(;a;a/=2,x=mul(x,x))if(a&1)r=mul(r,x);return r;}
 static void trim(P &a){while(!a.empty()&&!a.back())a.pop_back();}
 P rem(P a,const P &b)const{while(a.size()>=b.size()){int j=a.size()-b.size(),v=mul(a.back(),iv[b.back()]);for(int i=0;i<(int)b.size()-1;i++)a[i+j]=sub(a[i+j],mul(v,b[i]));a.pop_back();trim(a);}return a;}
 int gcddeg(P a,P b)const{trim(a);trim(b);while(!b.empty()){P r=rem(move(a),b);a=move(b);b=move(r);}return int(a.size())-1;}
 P elimination(int L,int M,int a,int r)const{
   int b=a+L,c=b+M,q=r-b;P g(L,1),h(M,1),k(L+M-1);
   for(int i=1;i<L;i++)g[i]=mul(mul(g[i-1],b-i+1),iv[q+i]);
   for(int j=1;j<M;j++)h[j]=mul(mul(h[j-1],c-j+1),iv[q-M+j]);
   for(int i=0;i<L;i++)for(int j=0;j<M;j++)k[i+j]=add(k[i+j],mul(mul(g[i],h[j]),M+i-j));
   assert(k.back());int f=iv[k.back()];for(int&v:k)v=mul(v,f);return k;
 }
};
bool prime(int x){if(x<2)return false;for(int i=2;i<=x/i;i++)if(x%i==0)return false;return true;}
int test(const F& f,int L,int M,int a){
 int b=a+L,c=b+M,p=f.p;
 const int g=gcd(L,M);
 if(g>=3){
   P u(g,1),h(g,0);
   for(int j=a+1;j<=c;j++){
     int coef=f.m((long long)(j<=b?M:-L)*f.iv[j]);
     h[0]=f.add(h[0],coef);h[(g-j%g)%g]=f.sub(h[(g-j%g)%g],coef);
   }
   if(f.gcddeg(move(u),move(h))>=2)return 0;
 }
 int fa=1,fb=1,fc=1;
 for(int r=1;r<=b;r++){
   fa=r<=a?f.mul(fa,a-r+1):0;fb=f.mul(fb,b-r+1);fc=f.mul(fc,c-r+1);
   if(g>=2&&r<=a&&f.pow(fb,(L+M)/g)==f.mul(f.pow(fa,M/g),f.pow(fc,L/g)))return r;
   if(r>=2&&f.mul(L,f.sub(fc,fb))==f.mul(M,f.sub(fb,fa)))return r;
 }
 const int H=std::gcd(a+1,g);
 auto neg_removed=[&](){
   assert(H>=2&&p>c+1);
   vector<int> harmonic(c+2);for(int j=1;j<=c+1;j++)harmonic[j]=f.add(harmonic[j-1],f.iv[j]);
   P u(H,1),v(H,0);
   // Direct harmonic derivative of F_m at d=-1, reduced modulo u^H-1.
   for(int m:{a,b,c}){
     int wt=m==a?-M:(m==b?L+M:-L);
     for(int j=0;j<=m;j++){
       int coef=f.mul(f.mul(f.m(wt),f.iv[m+1]),f.sub(f.sub(harmonic[m+1],1),harmonic[j]));
       v[(m-j)%H]=f.add(v[(m-j)%H],coef);
     }
   }
   int bad=f.gcddeg(move(u),move(v));assert(bad>=0&&bad<=H-1);return 2*(H-1-bad);
 };
 for(int r=c+1;r<p;r++){
   P k=f.elimination(L,M,a,r);int n=k.size()-1;P s(n),sa(n);
   for(int j=1;j<=b;j++){
     int lead=s.back(),u=f.mul(j,f.iv[r-j]);for(int i=n-1;i>=1;i--)s[i]=f.mul(u,f.sub(s[i-1],f.mul(lead,k[i])));s[0]=f.mul(u,f.sub(1,f.mul(lead,k[0])));if(j==a)sa=s;
   }
   for(int i=0;i<n;i++)s[i]=f.sub(s[i],sa[i]);
   int D=f.gcddeg(move(k),move(s));
   if(D>=2&&r==p-1&&H>=2){int removed=neg_removed();assert(D>=removed);D-=removed;}
   if(D>=2)return r;
 }
 return -1;
}
int main(int argc,char**argv){
 assert(argc==6);int L=atoi(argv[1]),M=atoi(argv[2]),lo=atoi(argv[3]),hi=atoi(argv[4]),maxp=atoi(argv[5]);
 assert(L>=1&&M>=2&&L+M<=20&&1<=lo&&lo<=hi&&hi<=20000&&maxp<=30000);
 vector<int> ps;for(int p=2;p<=maxp;p++)if(prime(p))ps.push_back(p);
 vector<F> fs;size_t first=0,next=0;
 int ok=0,miss=0,maxused=0,maxt=0;long long tries=0;
 for(int a=lo;a<=hi;a++){
   int c=a+L+M;while(first<ps.size()&&ps[first]<=c)first++;
   if(next<first){next=first;fs.clear();}
   while(!fs.empty()&&fs.front().p<=c)fs.erase(fs.begin());
   int att=0;bool found=false;for(size_t i=first;i<ps.size();i++){
     size_t j=i-first;if(j>=fs.size()){assert(next==i);fs.emplace_back(ps[i]);next++;}
     att++;tries++;if(test(fs[j],L,M,a)<0){printf("%d,%d,%d\n",a,fs[j].p,att);ok++;maxused=max(maxused,fs[j].p);maxt=max(maxt,att);found=true;break;}
   }
   if(!found){miss++;fprintf(stderr,"MISS L=%d M=%d a=%d\n",L,M,a);}
   if(a%500==0)fprintf(stderr,"L=%d M=%d a=%d closed=%d missed=%d attempts=%lld maxp=%d maxtries=%d\n",L,M,a,ok,miss,tries,maxused,maxt);
 }
 fprintf(stderr,"TOTAL L=%d M=%d closed=%d missed=%d attempts=%lld maxp=%d maxtries=%d\n",L,M,ok,miss,tries,maxused,maxt);return miss?1:0;
}
