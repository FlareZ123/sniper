#define main oldmain
#include "odd_small_half94.cpp"
#undef main
I ball(int U,int c,int y,int extra=0){int b=std::min(y,U-y),alpha=y-F(c-1)-extra;if(alpha<0)return -1;I total=0;for(int j=1,remaining=U-1;remaining>0;++j){int count=std::min(2*c,remaining);total+=I(count)*std::min(j*alpha,b);remaining-=count;}return total;}
int bcap(int M,int n,int m){int a=std::min({(n-1)/2,cap(M,3*n,m)-1,root(4*n-5)-1});if(ds[n].size()==2)a=std::min(a,(root(8*n-15)-1)/2);return a;}
int bcred(int n,int a){int b=F(a);if(ds[n].size()==2)b=std::max(b,T(a)+1);if(a>=3)b=std::max(b,a+4);return b;}
bool nonfaith(int M,int m,int c,int target,bool debug=false){int U=M/3;for(int n:ds[U])if(n>1&&n<c){int h=3*n,j=(c-1)/n,a=bcap(M,n,m);int v=a+j*n;if(n%3==0&&E9(M,m))v=std::min(v,a+j*n/3+7);
for(int l:ps[n])if(l>=5){v=std::min(v,a+j*(h/l)*root(4*l-5));if(m>=8*(l-1))v=std::min(v,a+j*(h/l)+l-2);int b=j*(h/l),tt=std::min(m/4,c-a);if(b<=0||tt<0)continue;int u=tt/b,r=tt%b,weight=(b-r)*(u*u/4)+r*((u+1)*(u+1)/4);if(weight>=l-1)v=c-1;}
if(v<c)continue;for(int N:ds[U])if(N<U&&N%n==0){int q=U/N,ap=std::min(bcap(M,N,m),c-1);if(N==n)ap=std::min(ap,a);for(int aa=0;aa<=ap;++aa){int z=std::max(1,Q(c-aa,N)-2);if(N==n&&n==3){if(aa!=1||c!=3*j+1)continue;int b=F(j);if(j==2)b=4;if(j>=3)b=std::max(b,j+4);z=std::max(z,3*b-4);}if(z>=q)continue;int Y=N*z+std::max(1,bcred(N,aa)*std::max(0,std::min(ps[q][0],c-aa+1)-z));if(Y>=target)continue;if(debug)printf("badline %d %d %d %d %d %d %d %d %d\n",M,m,c,n,N,aa,z,Y,target);return false;}}}return true;}
int acap(int M,int h,int m){int A=cap(M,h,m);if(ds[h].size()==2)A=std::min(A,(root(8*h-15)-1)/2);if(h==9&&9*(m*m-M)>M*(m-1))A=std::min(A,3);return A;}
bool tri2(int M,int m,int h,int s,int a){if(tri(M,m,h,s,a))return true;if(ds[h].size()!=2)return false;int c=s-a,q=M/h,C=std::max((h+1)/2,T(a)+1);if(a>=3)C=std::max(C,a+4);int L=h==3?2:root(4*h-5);if(h==5&&a==2)L=2;int best=100000000;for(int b=1;b<=std::min((L+1)/2,c);++b){int z=Q(c,b);if(z>=q)continue;int z1=C*z+(b>1?std::min(h-C,b-1)*Q(c-2,b):0);best=std::min(best,z1);}return best>=T(s)+1;}
void targets(int M,int m,int S,int *t){int k=root(M),smin=std::min(S,m/2-1);
 if(m<=2*k-2)smin=S;
 t[3]=2+S-smin;
 auto require=[&](int q,int out){int p=ps[q].back();t[p]=std::max(t[p],out);};
 for(int s=std::max(1,smin);s<k&&s<=S;++s){int D=S-s;
  for(int h:ds[M])if(h>=5&&h<M&&M/h!=3)for(int a=0;a<=std::min(s,acap(M,h,m));++a)if(!tri2(M,m,h,s,a))require(M/h,std::min(s-a+1,M/h-1)+D);
 }
 if(m>=2*k-1){for(int h:ds[M])if(h>=3&&h<M){int q=M/h,A=acap(M,h,m);
  int L=h;for(int l:ps[h])L=std::min(L,l==3?h/3+1:h/l*root(4*l-5));for(int s=k;s<=k+1&&s<=S;++s)for(int a=0;a<=std::min(s,A);++a){int e=std::max(2,2*((2*s-2*a+2*L-1)/(2*L)));if(e*h<=2*s+2)require(q,s-a+1+S-s);}
 }}
}
int z(int M,int h,int m,int s,int a){return std::min(M/h,signedZ(h,m,std::max(0,s-a),a));}
int minpair(int M,int m,int H,int S,int R){int q=M/H,best=2*q;for(int h:ds[M])if(h>=H&&h%H==0&&h<M&&M/h!=3)for(int g:ds[M])if(g>=H&&g%H==0&&g<M&&M/g!=3){for(int a=0;a<=std::min(S,acap(M,h,m));++a)for(int b=0;b<=std::min(R,acap(M,g,m));++b){if((h==H&&g==H||h==9&&g==9&&9*(m*m-M)>M*(m-1))&&a+b>cap(M,h,m))continue;if(h==H&&a+b>cap(M,g,m))continue;if(g==H&&a+b>cap(M,h,m))continue;best=std::min(best,(h/H)*z(M,h,m,S,a)+(g/H)*z(M,g,m,R,b));}}
 return std::min(best,q+2);
}
I vosperball(int M,int s,int y,int lo){int b=std::min(y,M-y),alpha=y-lo,rem=M-1;I v=0;for(int j=1;rem>0;++j){int n=std::min(rem,j==1?2*s:2*s+2);rem-=n;v+=I(n)*std::min(j*alpha,b);}return v;}
int main(){
 for(int i=1;i<10000;++i)for(int j=i;j<10000;j+=i)ds[j].push_back(i);
 for(int i=2;i<10000;++i)if(ds[i].size()==2)for(int j=i;j<10000;j+=i)ps[j].push_back(i);
 I fb=0,nb=0,rb=0,gen=0,pc=0,wc[2]={},rows=0;int fm=0;
 for(int M=57;M<=1125;M+=6){if(ps[M].size()<2)continue;int m0=1,mmax=root(4*M-5),k=root(M),U=M/3;while(2*F(m0)<=M+1)++m0;
  for(int off=0;off<=1;++off){int s=k+off,lo=T(s-1)+1-off,hi=T(s)-1-off;for(int y=lo;y<=hi&&y<M;++y){++wc[off];assert(vosperball(M,s,y,lo)<I(y)*(M-y));}}
  for(int m=m0;m<=mmax;++m){
   for(int p:ps[M])if(p>=5){++gen;assert(m/2-1>cap(M,M/p,m));}
   for(int s=std::max(1,m/2-1);s<k&&s<=(m+1)/2;++s){int c=s-1,target=(T(s)+2)/2;if(ds[U].size()==2){assert(T(c)+1>=target);continue;}
    for(int y=F(c);y<target;++y)if(ball(U,c,y)>=I(y)*(U-y)){++fb;fm=M;int d=c-1,eq=F(d);bool strong=(eq>U/ps[U][0]&&ball(U,d,eq)<I(eq)*(U-eq)&&nonfaith(M,m,d,eq+1));if(!strong||ball(U,c,y,1)>=I(y)*(U-y)){++rb;printf("faith remains %d %d %d %d %d %d\n",M,m,c,y,target,strong);}}
    if(!nonfaith(M,m,c,target,true))++nb;
   }
   for(int skew=0;skew<=(m==2*k);++skew){int S=m/2-skew,R=m-S;int t[10000]={},u[10000]={};targets(M,m,S,t);targets(M,m,R,u);++rows;printf("row %d %d %d",M,m,skew);for(int p:ps[M])if(t[p]||u[p])printf(" %d:%d:%d",p,t[p],u[p]);puts("");
    if(m==2*k-1||m==2*k)for(int H:ds[M])if(H>1&&H<M){++pc;assert(minpair(M,m,H,S,R)>=M/H+2);}
   }
  }
 }
 fprintf(stderr,"faithful repair %lld max%d residual %lld; nonfaith residual %lld; generation %lld; pair %lld; weak %lld %lld; split %lld\n",(long long)fb,fm,(long long)rb,(long long)nb,(long long)gen,(long long)pc,(long long)wc[0],(long long)wc[1],(long long)rows);
 assert(fb==52&&fm==441&&rb==0&&nb==0&&wc[0]==3850&&wc[1]==4026&&rows==2747);
 return 0;
}
