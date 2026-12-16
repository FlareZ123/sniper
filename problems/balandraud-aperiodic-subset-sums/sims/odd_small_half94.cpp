#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdio>
#include <cstdint>
#include <vector>
using I=int64_t;
int root(int n){assert(n>=0);int r=sqrt((double)n);while((r+1)*(r+1)<=n)++r;while(r*r>n)--r;return r;}
int F(int m){return 1+(m+1)*(m+1)/4;}
int T(int s){return s*(s+1)/2;}
int Q(int c,int b){c=std::max(c,0);assert(b>0);int t=c/b,r=c%b;return 1+(b-r)*(F(t)-1)+r*(F(t+1)-1);}
int cap(int M,int h,int m){int B=std::min(h-1,(F(m)-1)/(M/h));assert(B>=1);return root(4*B-1)-1;}
bool contradict(int M,int h,int m,int a,int z){int q=M/h;return z>=q||q*F(a)+(h-F(a))*std::max(0,z)>=F(m);}
std::vector<int> ds[10000],ps[10000];
int signedZ(int h,int m,int c,int a){int z=1;for(int l:ps[h]){int L=h/l*(l==3?3:root(4*l-5));if(l==3)L=std::min(L,h/3+1);if(l==5&&h==5&&a==2)L=2;z=std::max(z,Q(c,(L+1)/2));if(l==3||m>=8*(l-1)){int e=std::min(c,l==3&&h==3&&a?0:l-2);z=std::max(z,Q(c-e,(h/l+1)/2)+e);}}return z;}
int zcredit(int h,int m,int c,int a){int z=1;for(int l:ps[h]){int L=h/l*(l==3?3:root(4*l-5));if(l==3)L=std::min(L,h/3+1);if(l==5&&h==5&&a==2)L=2;z=std::max(z,Q(c,L));if(l==3||m>=8*(l-1)){int e=std::min(c,l==3&&h==3&&a?0:l-2);z=std::max(z,Q(c-e,h/l)+e);}}return z;}
bool E9(int M,int m){if(M%9)return false;for(int a=0;a<=cap(M,9,m);++a){int g=std::max(9-F(a),3),t=a+2*g;if(t<=m/4)continue;for(int h:ds[M])if(h<M&&h%9==0)for(int ap=a;ap<=(h==9?a:cap(M,h,m));++ap){int c=std::max(0,m-ap-t);if(!contradict(M,h,m,ap,zcredit(h,m,c,ap)))return false;}}return true;}
bool tri(int M,int m,int h,int s,int a){int q=M/h,c=s-a,z=signedZ(h,m,c,a);if(z>=q||a==0)return true;int B=h+1;for(int d:ds[h])if(d>1&&(a>=13||(1<<a)>d/2)){int r=1;while((1<<r)<=d/2)++r;int b=(d+1)/2;if(ds[d].size()==2)b=std::max(b,T(r)+1);if(r>=3)b=std::max(b,r+4);B=std::min(B,h/d*b);}if(B==h+1)return true;int C=F(a);if(ds[h].size()==2)C=std::max(C,T(a)+1);if(a>=3)C=std::max(C,a+4);return z*std::max(B,C)>=T(s)+1;}
int main(){for(int i=1;i<10000;++i)for(int j=i;j<10000;j+=i)ds[j].push_back(i);for(int i=2;i<10000;++i)if(ds[i].size()==2)for(int j=i;j<10000;j+=i)ps[j].push_back(i);
I e9bad=0,tribad=0,epbad=0,linebad=0,tric=0,epc=0;int e9max=0,trimax=0,epmax=0,linemax=0;
for(int M=57;M<10000;M+=6){if(ps[M].size()<2)continue;int m0=1,mmax=root(4*M-5),k=root(M);while(2*F(m0)<=M+1)++m0;for(int m=m0;m<=mmax;++m){if(M%9==0&&!E9(M,m)){++e9bad;e9max=M;}
for(int h:ds[M])if(h>=3&&h<M&&M/h!=3){int A=cap(M,h,m);if(ds[h].size()==2)A=std::min(A,(root(8*h-15)-1)/2);for(int s=std::max(1,m/2-1);s<k&&s<=(m+1)/2;++s)for(int a=0;a<=std::min(s,A);++a){++tric;if(h==3){if(a==1&&signedZ(h,m,s-a,a)<M/h&&2*signedZ(h,m,s-a,a)<T(s)+1){++linebad;linemax=M;}}else if(!tri(M,m,h,s,a)){++tribad;trimax=M;if(tribad<=10)printf("triangle residual %d %d %d %d %d\n",M,m,h,s,a);}}
if(m>=2*k-1){++epc;int z=signedZ(h,m,std::max(0,k-1-A),A);if(2*z<M/h+2){++epbad;epmax=M;if(epbad<=10)printf("endpoint residual %d %d %d %d %d\n",M,m,h,A,z);}}
}}}
printf("E9 residual %lld max %d; h>=5 tri %lld rows %lld residual max %d; ep %lld rows %lld residual max %d; h3 line %lld max %d\n",(long long)e9bad,e9max,(long long)tric,(long long)tribad,trimax,(long long)epc,(long long)epbad,epmax,(long long)linebad,linemax);
assert(e9max==477&&trimax==1113);
return 0;
}
