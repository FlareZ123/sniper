// Exact scalar exclusions for mixed odd BGGH minimum counterexamples, order <10000.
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
std::vector<int> divisors(int M){std::vector<int> ds;for(int j=1;j*j<=M;++j)if(M%j==0){ds.push_back(j);if(j*j!=M)ds.push_back(M/j);}std::sort(ds.begin(),ds.end());return ds;}
bool prime(int p){if(p<2)return false;for(int i=2;i*i<=p;++i)if(p%i==0)return false;return true;}
int main(){I ec[3]={},eb[3]={},pc=0,pb=0,bc[2]={},bb[2]={},adapt=0,adaptbad=0;int em=0,pm=0,bm[2]={};
for(int M=15;M<10000;M+=6){auto ds=divisors(M);std::vector<int> ps;for(int p:ds)if(prime(p))ps.push_back(p);if(ps.size()<2)continue;
int m0=1,mmax=root(4*M-5);while(2*F(m0)<=M+1)++m0;
for(int m=m0;m<=mmax;++m){
for(int h:ds)if(h<M&&h%3==0)for(int a=0;a<=cap(M,h,m);++a)for(int mode=0;mode<3;++mode){int z=0;if(mode==0){if(a<1||m-a<2)continue;z=std::max(1,Q(m-a,h)-2);}else if(mode==1){if((h==3&&a)||m-a<3)continue;z=Q(m-a-2,h);}else{if((h==3&&a)||m-a<4)continue;z=Q(m-a-4,2*h/3);}++ec[mode];if(!contradict(M,h,m,a,z)){++eb[mode];em=M;}}
if(M<57)continue;
for(int l:ps)if(l>=5){int b=root(4*l-5)+1;for(int aj=0;aj<=cap(M,l,m);++aj){for(int L=b;L<=std::min(l,m-aj);++L){int t=1;while(t<=L/2&&t*(L-t)+F(aj)<l)++t;assert(t<=L/2);for(int h:ds)if(h<M&&h%l==0){int A=cap(M,h,m);for(int a=aj;a<=(h==l?std::min(A,aj):A);++a){int mult=h/l*L;if(h%3==0)mult=std::min(mult,h/3+1);int c=m-a-2*t,z=Q(c,mult);++pc;if(!contradict(M,h,m,a,z)){if(h==l&&l==L&&L==5&&aj==2&&t==1&&(m-4)%10==0&&contradict(M,h,m,a,z+1))continue;++pb;pm=M;if(pb<=10)printf("prime residual %d %d %d %d %d %d %d %d %d\n",M,m,h,l,aj,L,a,t,z);}}}}}}
if(M%5==0&&cap(M,5,m)>=2)for(int h:ds)if(h<M&&h%5==0)for(int a=2;a<=(h==5?2:cap(M,h,m));++a){int mult=h/5*3;if(h%3==0)mult=std::min(mult,h/3+1);int z=Q(m-a-2,mult);++adapt;if(!contradict(M,h,m,a,z)){++adaptbad;printf("adaptive residual %d %d %d %d %d\n",M,m,h,a,z);}}
for(int mode=0;mode<2;++mode){int den=5-mode;for(int h:ds)if(h>1&&h<M){int mult=h;for(int l:ps)if(h%l==0&&l>=5)mult=std::min(mult,h/l*root(4*l-5));if(h%3==0)mult=std::min(mult,h/3+1);for(int a=0;a<=cap(M,h,m);++a){int c=std::max(0,m-a-m/den),L=mult;if(h==5&&a==2)L=std::min(L,2);int z=Q(c,L);if(h%3==0){int e=std::min(c,h==3&&a?0:1);z=std::max({z,Q(c-e,h/3)+e,Q(c,h/3+e)});}if(mode)for(int l:ps)if(l>=5&&h%l==0&&10*(l-1)<=m){int e=std::min(c,l-2);z=std::max({z,Q(c-e,h/l)+e,Q(c,h/l+e)});}++bc[mode];if(!contradict(M,h,m,a,z)){++bb[mode];bm[mode]=M;if(bb[mode]<=10)printf("budget residual %d %d %d %d %d %d\n",mode,M,m,h,a,z);}}}}
}}
printf("E3 %lld %lld %lld residual %lld %lld %lld maxM %d\n",(long long)ec[0],(long long)ec[1],(long long)ec[2],(long long)eb[0],(long long)eb[1],(long long)eb[2],em);printf("prime %lld residual %lld maxM %d; adaptive %lld residual %lld\n",(long long)pc,(long long)pb,pm,(long long)adapt,(long long)adaptbad);printf("budget %lld %lld residual %lld %lld maxM %d %d\n",(long long)bc[0],(long long)bc[1],(long long)bb[0],(long long)bb[1],bm[0],bm[1]);
assert(em==51&&pb==0&&adaptbad==0&&bb[0]==0&&bb[1]==0);
}
