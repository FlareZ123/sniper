// Exact finite prime overlap/nonclique certificate at target 17 b t >= q s.
// A44's scalar generator, with A90's new start-capacity and ungated terminal tests.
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
// All chosen l give necessary weighted packing bounds. Full integer loop is complete.
for(int l=g+1;l<=c;l++){int k=std::max({1,g,ceildiv(I(2)*g*(l-g),l)});if(k<=std::min(b,c)&&I(l)*std::min(q,2*c-l)+I(2)*(l-g)*std::min(q,b+c-k)>I(l)*q)return false;}
return true;}
bool hull(int q,int b,int c,int s,int t,int ell){int u=q-s; if(t>3*ell+1&&b>ell&&b+c>ell&&q-(b+c)>2*ell){if(ell==1&&b>=4&&b+c>=3&&u>=4)return true;if(ell==2&&q>=53&&b>=5&&b+c>=4&&u>=5)return true;}
if(b>=9*(ell+2)&&u>=9*(ell+2)){I X=I(2)*1963*q-I(9253)*(20*ell+33);if(X>=0&&X*X>=I(9253)*9253*(8*ell+9))return true;}return false;}
// Sum_{j=0}^{k-1} min(q,1+floor(j/H)*(m-1)); exact closed form.
I tail(int q,int m,int H,int k){int n=k/H,r=k%H,d=m-1;if(!d)return k;
 int unsat=std::min(n,(q-2)/d+1); // i with 1+i*d<q
 return I(H)*(I(unsat)+I(d)*unsat*(unsat-1)/2+I(n-unsat)*q)+I(r)*std::min(q,1+n*d);}
bool terminal(int q,int b,int c,int s,int t){
 int h=s-b-c-t,g=c-t;if(h<0)return false;if(!h)return b<=2;if(b<=2)return true;
 bool Y=t>h+g;int W=std::min(h,b);
 if(t>2*h&&t+3*h<=q){W=std::min(W,4*h+1-b);if(b>4*h)return false;if(Y&&b>h+2)W=std::min(W,(4*h-b)/3);}
 for(int w=0;w<=W;w++){
  int H=Y?h-w:h,m=std::max(1,b-w-1);
  int A=b-w-h-1,J=std::min(g,h-w),kmax=std::min(t,A);
  // p>=A, p<=b-w-1; y-t<=J; see theorem (SC).
  if(kmax>0){int k=std::min(kmax,std::max(1,(A+J)/2)),k2=std::min(kmax,k+1);
   if(I(k)*(A-k)>I(b-w-1-k)*J||I(k2)*(A-k2)>I(b-w-1-k2)*J)continue;}
  if(H==0){if(m>1)continue;return true;}
  bool reject=false;int Kmix=std::max(1,2*g);
  for(int j=1;j*H<t-g;j++)if(I(j+1)*b+c-I(j)*w-2*j>q || (Kmix<=std::min(b,c)&&I(2)*std::min(q,b+c-Kmix)+std::min(q,1+j*(m-1))>q)){reject=true;break;}
  if(reject)continue;
  int K=std::min(t,q-(s-b-c));
  for(int i=0;i*H<=K;i++){int lo=std::max(1,i*H),hi=std::min(K,(i+1)*H);if(lo>hi)continue;int slope=std::min(q,1+i*(m-1)),mid=std::max(lo,std::min(hi,slope/2));
   for(int k:{lo,hi,mid,std::min(hi,mid+1)})if(tail(q,m,H,k)>I(k)*k){reject=true;break;}if(reject)break;}
  if(!reject)return true;
 }
 return false;
}
int main(int argc,char**argv){int maxq=argc>1?atoi(argv[1]):499,minq=argc>2?atoi(argv[2]):17;if(minq<17||maxq>2000)return 2;I n=0,base=0,surv=0;for(int q=minq;q<=maxq;q++)if(prime(q)){I count=0;for(int b=q/17+1;b<=(q-1)/2;b++){int m=ceildiv(I(2)*q*b,I(17)*b-q)+1,M=I(17)*b*q/(q+I(17)*b)-2*b+1;for(int c=m;c<=M;c++){int s0=2*b+c-1;int lo=std::max(s0+1,ceildiv(I(17)*b*(b+c),I(17)*b-q)),hi=std::min({s0+b-2,(int)(I(17)*b*(c-1)/q),(int)(I(17)*b*q/(q+I(17)*b))});for(int s=lo;s<=hi;s++){int ell=s-s0,t=std::max(ell+2,ceildiv(I(q)*s,I(17)*b));++n;if(t>std::min({c-1,q-s,s-b-c}))continue;if(hull(q,b,c,s,t,ell))continue;if(!scalar(q,b,c,s,t))continue;++base;if(!terminal(q,b,c,s,t))continue;++count;++surv;printf("ROW %d %d %d %d %d %d\n",q,b,c,s,t,ell);}}}if(count){printf("q=%d count=%lld\n",q,(long long)count);fflush(stdout);}}printf("total=%lld base=%lld survivors=%lld\n",(long long)n,(long long)base,(long long)surv);}
