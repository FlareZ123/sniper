#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;using I=int64_t;using W=__int128_t;
I mod(W x,I q){I v=x%q;return v<0?v+q:v;}
I inv(I a,I n){if(n==1)return 0;I b=n,u=1,v=0;while(b){I t=a/b,r=a-t*b;a=b;b=r;r=u-t*v;u=v;v=r;}assert(a==1);return mod(u,n);}
I isqrt(W a){assert(a>=0);I w=sqrtl((long double)a);while(W(w)*w>a)--w;while(W(w+1)*(w+1)<=a)++w;return w;}
int main(int argc,char**argv){I P=argc>1?atoll(argv[1]):2000,MAX=argc>2?atoll(argv[2]):10000000;vector<int>spf(P+1);for(I i=2;i<=P;i++)if(!spf[i]){spf[i]=i;for(I j=i*i;j<=P;j+=i)if(!spf[j])spf[j]=i;}I checks=0,sol=0,interior=0;
for(I p=5;p<=P;p+=2)if(spf[p]==p){for(I a=2;a<=p/2;a++){I Q=(p-1)/gcd(p-1,a*(a-1));vector<I>rs{0};I M=1;for(I h=Q;h>1;){I q=spf[h],v=1;do{v*=q;h/=q;}while(h%q==0);I u=inv(M%v,v);size_t n=rs.size();for(size_t i=0;i<n;i++){I x=rs[i];rs[i]=x+M*mod(-W(x)*u,v);rs.push_back(x+M*mod(W(1-x)*u,v));}M*=v;}for(I r:rs){I j=(r+1)%Q;if(!j)j=Q;I step=Q;if(Q%2){if(j%2==0)j+=Q;step*=2;}else if(j%2==0)continue;for(;j*p<=MAX;j+=step){I m=p*j;if(m<5)continue;W num=W(a)*(a-1)*(m-1)*(m-2);assert(num%(p-1)==0);W c=num/(p-1),b=W(p+2*a)*m-4*a,delta=b*b-8*p*c;checks++;if(delta<0)continue;I t=isqrt(delta);if(W(t)*t!=delta)continue;for(int e:{-1,1}){W w=b+e*W(t);if(w%(4*p))continue;I l=w/(4*p);if(l<1||l>m-2)continue;sol++;bool in=l>1&&l<m-2;if(in)interior++;cout<<"solution "<<p<<" "<<m<<" "<<a<<" "<<l<<" interior "<<in<<endl;}}}}}
cout<<"COMPLETE P="<<P<<" MAX="<<MAX<<" checks="<<checks<<" sol="<<sol<<" interior="<<interior<<endl;}
