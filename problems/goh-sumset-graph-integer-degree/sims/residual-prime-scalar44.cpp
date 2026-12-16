#include <algorithm>
#include <vector>
#include <cstdio>
#include <cstdint>
#include <cstdlib>
#include <cmath>
using I=int64_t;
bool prime(int q){if(q<2)return false;for(int d=2;d*d<=q;d++)if(q%d==0)return false;return true;}
int ceildiv(I a,I b){return (a+b-1)/b;}
bool scalar(int q,int b,int c,int s,int t){int u=q-s,g=c-t;if(t>std::min({c-1,u,s-b-c}))return false;if(I(std::min(q,2*c-1)-1)*std::max(0,2*t-u)>I(c)*(c-1))return false;
int k=std::max(0,(2*c-u)/2);if(k>0&&I(k)*std::min(q,2*c-k)>I(u)*k+I(c)*g)return false;k=std::min(c,std::max(0,(2*c-u+1)/2));if(k>0&&I(k)*std::min(q,2*c-k)>I(u)*k+I(c)*g)return false;
if(2*t-u>g){int k=std::max(1,2*g);if(k<=std::min(b,c)&&I(2)*k*std::min(q,b+c-k)>I(std::max(k,2*g))*(q-std::min(q,2*c-1)))return false;}
// All chosen l give necessary weighted packing bounds. For speed test an approximate maximizing l first, then an exact full loop.
int l0=std::clamp((int)std::sqrt(std::max(0,2*g*(b+c-4*g))),g+1,c);auto bad=[&](int l){int k=std::max({1,g,ceildiv(I(2)*g*(l-g),l)});return k<=std::min(b,c)&&I(l)*std::min(q,2*c-l)+I(2)*(l-g)*std::min(q,b+c-k)>I(l)*q;};
for(int l=std::max(g+1,l0-2);l<=std::min(c,l0+2);l++)if(bad(l))return false;for(int l=g+1;l<=c;l++)if(bad(l))return false;
return true;}
bool hull(int q,int b,int c,int s,int t,int ell){int u=q-s; if(t>3*ell+1&&b>ell&&b+c>ell&&q-(b+c)>2*ell){if(ell==1&&b>=4&&b+c>=3&&u>=4)return true;if(ell==2&&q>=53&&b>=5&&b+c>=4&&u>=5)return true;}
if(b>=9*(ell+2)&&u>=9*(ell+2)){I X=I(2)*1963*q-I(9253)*(20*ell+33);if(X>=0&&X*X>=I(9253)*9253*(8*ell+9))return true;}return false;}
int main(int argc,char**argv){if(argc<2||argc>5)return 2;int maxq=atoi(argv[1]),den=argc>=3?atoi(argv[2]):16,num=argc>=5?atoi(argv[4]):1,minq=argc>=4?atoi(argv[3]):17;if(minq<17||maxq>2000||den<1||den>100000||num<1||num>6381||I(17)*num<den)return 2;I n=0,surv=0;int last=0;for(int q=minq;q<=maxq;q++)if(prime(q)){I count=0;for(int b=num*q/den+1;b<=(q-1)/2;b++){int m=ceildiv(I(2)*num*q*b,I(den)*b-I(num)*q)+1,M=I(den)*b*q/(I(num)*q+I(den)*b)-2*b+1;for(int c=m;c<=M;c++){int s0=2*b+c-1;int lo=std::max(s0+1,ceildiv(I(den)*b*(b+c),I(den)*b-I(num)*q)),hi=std::min({s0+b-2,(int)(I(den)*b*(c-1)/(num*q)),(int)(I(den)*b*q/(I(num)*q+I(den)*b))});for(int s=lo;s<=hi;s++){int ell=s-s0,t=std::max(ell+2,ceildiv(I(num)*q*s,I(den)*b));++n;if(t>std::min({c-1,q-s,s-b-c}))continue;if(hull(q,b,c,s,t,ell))continue;if(!scalar(q,b,c,s,t))continue;++count;++surv; if(q<=2000)printf("ROW %d %d %d %d %d %d\n",q,b,c,s,t,ell);}}}if(q%100<10){fprintf(stderr,"progress %d n=%lld\n",q,(long long)n);fflush(stderr);}if(count){last=q;printf("q=%d count=%lld\n",q,(long long)count);fflush(stdout);}}printf("total=%lld survivors=%lld last=%d\n",(long long)n,(long long)surv,last);}
