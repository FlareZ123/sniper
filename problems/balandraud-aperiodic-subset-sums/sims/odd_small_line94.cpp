#define main half_main
#include "odd_small_half94.cpp"
#undef main
I ball(int U,int c,int y){int b=std::min(y,U-y),alpha=y-F(c-1);if(alpha<0)return -1;I total=0;for(int j=1,remaining=U-1;remaining>0;++j){int count=std::min(2*c,remaining);total+=I(count)*std::min(j*alpha,b);remaining-=count;}return total;}
int main(){for(int i=1;i<10000;++i)for(int j=i;j<10000;j+=i)ds[j].push_back(i);for(int i=2;i<10000;++i)if(ds[i].size()==2)for(int j=i;j<10000;j+=i)ps[j].push_back(i);
I fc=0,fb=0,nc=0,nb=0;int fm=0,nm=0;for(int M=57;M<10000;M+=6){if(ps[M].size()<2)continue;int m0=1,mmax=root(4*M-5),k=root(M);while(2*F(m0)<=M+1)++m0;int U=M/3;for(int c=m0/2-2;c<=k-2;++c){int s=c+1,lo=std::max(m0,2*c+1),hi=std::min(mmax,2*c+5);if(lo>hi)continue;int t=(T(s)+2)/2;
for(int y=F(c);y<t;++y){++fc;if(ball(U,c,y)>=I(y)*(U-y)){++fb;fm=M;if(fb<=10)printf("faithful residual %d %d %d %d\n",M,c,y,t);}}
for(int n:ds[U])if(n>1&&n<c){++nc;int h=3*n,j=(c-1)/n,a=std::min((n-1)/2,cap(M,h,hi)-1);int v=a+j*n;if(n%3==0&&M>477)v=std::min(v,a+j*(n/3)+7);
for(int l:ps[n])if(l>=5){v=std::min(v,a+j*(h/l)*root(4*l-5));if(lo>=8*(l-1))v=std::min(v,a+j*(h/l)+l-2);int b=j*(h/l),tt=std::min(lo/4,c-a);if(b<=0||tt<0)continue;int u=tt/b,r=tt%b,weight=(b-r)*(u*u/4)+r*((u+1)*(u+1)/4);if(weight>=l-1)v=c-1;}
if(v>=c){bool ok=true;for(int N:ds[U])if(N<U&&N%n==0){int ap=std::min({(N-1)/2,cap(M,3*N,hi)-1,c});if(N==n)ap=std::min(ap,a);if(M>1125&&(U/N==3||U/N==5||U/N==7))ap=std::min(ap,c-(U/N+1));int z=std::max(1,Q(c-ap,N)-2);if(z>=U/N)continue;if(N*z+1<t){ok=false;if(nb<10)printf("nonfaithful lift %d %d %d %d %d %d %d %d\n",M,c,n,N,ap,z,t,hi);break;}}if(!ok){++nb;nm=M;if(nb<=10)printf("nonfaithful residual %d %d %d %d %d %d %d\n",M,c,n,a,j,lo,hi);}}}
}}
printf("faithful %lld residual %lld max %d; nonfaithful %lld residual %lld max %d\n",(long long)fc,(long long)fb,fm,(long long)nc,(long long)nb,nm);
assert(fm==453&&nm==1125);
}
