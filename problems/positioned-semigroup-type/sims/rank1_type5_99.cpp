#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;using I=int64_t;
struct Count{I tuples=0,primitive=0,eligible=0,mtested=0,survivors=0;};
Count C[2];int M;
I egcd(I a,I b,I &x,I &y){if(!b){x=1;y=0;return a;}I p,q,d=egcd(b,a%b,p,q);x=q;y=p-(a/b)*q;return d;}
I mod(I n,I a){n%=a;return n<0?n+a:n;}
I ceilpos(I n,I d){assert(n>0&&d>0);return (n+d-1)/d;}
struct LShape{
 I a,b,c,b1,b2,c1,c2,be,ga,U,V;
 LShape(I aa,I bb,I cc,int B1,int B2,int C1,int C2):a(aa),b(bb),c(cc),b1(B1),b2(B2),c1(C1),c2(C2),be(b1+b2),ga(c1+c2){I y,z,p,q;I g=egcd(b,c,y,z);assert(egcd(g,a,p,q)==1);y=mod(y*p,a);z=mod(z*p,a);U=mod(ga*y+b2*z,a);V=mod(c2*y+be*z,a);}
 pair<I,I> coords(I n)const{I u=mod(n*U,a),v=mod(n*V,a);I y=(be*u-b2*v)/a,z=(ga*v-c2*u)/a;
  assert((be*u-b2*v)%a==0&&(ga*v-c2*u)%a==0);
  assert(y>-b2&&y<be&&z>-c2&&z<ga&&(y>=0||z>=0));
  if(y<0){if(z<c2){I k=min(ceilpos(-y,b1),ceilpos(c2-z,c1));y+=k*b1;z+=k*c1;}if(y<0){assert(z>=c2);y+=be;z-=c2;}}
  else if(z<0){if(y<b2){I k=min(ceilpos(-z,c1),ceilpos(b2-y,b1));y+=k*b1;z+=k*c1;}if(z<0){assert(y>=b2);y-=b2;z+=ga;}}
  assert(0<=y&&y<be&&0<=z&&z<ga&&(y<b1||z<c1));assert(mod(y*b+z*c-n,a)==0);
  return {y,z};}
 bool contains(I n)const{auto[y,z]=coords(n%a);return n>=y*b+z*c;}
};
struct Counts{I tuples=0,primitive=0,Wtested=0,mtested=0,local=0,wap=0,allap=0,positioned=0;};Counts T;
void examine(int a1,int a2,int b1,int b2,int c1,int c2){++T.tuples;
 I al=a1+a2,be=b1+b2,ga=c1+c2,a=be*ga-I(b2)*c2,b=al*ga-I(a2)*c1,c=al*be-I(a1)*b1;
 I cap=min<I>(M,min({a,b,c})-1);I lowA=al+I(b1+1)*(c1+1)-1,lowB=(be+I(a1+1)*(c2+1))/2; // ceil((beta+product-1)/2)
 I minm=max({lowA,lowB,be+1,I(a1+c2+1),al+1,I(b1+c1+1),I(4)});
 if(minm>cap||a==b||b==c||a==c||gcd(gcd(a,b),c)!=1)return;
 ++T.primitive;
 // Rank-one W in alpha direction, normalized to least a exponent.
 LShape H(a,b,c,b1,b2,c1,c2);
 auto L=[&](I y,I z)->I{return (y+1)*(z+1)-max<I>(0,y-b1+1)*max<I>(0,z-c1+1);};
 for(I Y=b1;Y<be;++Y){if(L(Y,c1)+al>cap)break;for(I Z=c1;Z<ga;++Z){I l0=L(Y,Z),l1=L(Y-b1,Z-c1),d0=l0+al*l1;if(d0>cap)break;
  for(I x=0;x<al-1;++x){I D=d0+x*l0;if(D>cap)break;
   if((x>=a1&&Z>=c2)||(x>=a2&&Y>=b2))continue; // other move at normalized W
   if((Y==be-1&&x<a1)||(Z==ga-1&&x<a2))continue; // fewer than 4 distinct minima
   I W=x*a+Y*b+Z*c;I w[4]={(Y+1)*b,(Z+1)*c,(Y-b1+1)*b+(x+1)*a,(Z-c1+1)*c+(x+1)*a};
   bool valid=true;for(int i=0;i<4;i++){if(w[i]>W||H.contains(W-w[i])){valid=false;break;}for(int j=0;j<i;j++)if(w[i]==w[j])valid=false;}if(!valid)continue;
   ++T.Wtested;
   I lo=max({minm,D,x+Y+Z+1,x+al+Y-b1+Z-c1+1});
   for(I m=lo;m<=cap;++m){++T.mtested;
    // Descent to a primitive four-generator counterexample preserves type and lowers m.
    if(gcd(gcd(m,a),b)>1||gcd(gcd(m,a),c)>1||gcd(gcd(m,b),c)>1)continue;
    I C=W+m;if(C<be*b||!H.contains(C-be*b))continue;
    bool ok=true;for(I e:w)if(!H.contains(C-e)){ok=false;break;}if(!ok)continue;++T.local;
    for(I k=m;k<=W;k+=m)if(H.contains(W-k)){ok=false;break;}if(!ok)continue;++T.wap;
    for(I e:w)for(I k=m;k<=e;k+=m)if(H.contains(e-k)){ok=false;break;}if(!ok)continue;++T.allap;
    // Compute exact Ap(S,m) by Dijkstra only for rare surviving tuples.
    vector<I> A(m,INT64_MAX/4);A[0]=0;vector<bool> used(m);for(I t=0;t<m;t++){I r=-1;for(I j=0;j<m;j++)if(!used[j]&&(r<0||A[j]<A[r]))r=j;if(A[r]==INT64_MAX/4)break;used[r]=true;for(I g:{a,b,c})A[(r+g)%m]=min(A[(r+g)%m],A[r]+g);}
    if(*max_element(A.begin(),A.end())!=W)continue;
    for(I j=0;j<m;j++)if(A[j]+A[mod(W-j,m)]>C){ok=false;break;}if(!ok)continue;
    int type=0;for(I j=0;j<m;j++){bool mx=true;for(I g:{a,b,c})if(A[(j+g)%m]==A[j]+g)mx=false;type+=mx;}
    if(type>=5){++T.positioned;cout<<"SURVIVOR m="<<m<<" a,b,c="<<a<<","<<b<<","<<c<<" W="<<W<<" type="<<type<<endl;}
   }
  }
 }}
}
int main(int argc,char**argv){M=argc>1?stoi(argv[1]):40;assert(4<=M&&M<=2000);int shard=argc>2?stoi(argv[2]):0,nshard=argc>3?stoi(argv[3]):1;assert(0<=shard&&shard<nshard);
 for(int b1=1;2*(b1+1)+1<=M;++b1){for(int c1=1;I(b1+1)*(c1+1)+1<=M;++c1){int A=M+1-(b1+1)*(c1+1);for(int a1=1;a1<A;++a1)if((131*b1+17*c1+a1)%nshard==shard)for(int a2=1;a2<=A-a1;++a2){
  for(int b2=1;b2<=M-1-b1;++b2){int B=min(M-1-a1,(2*M-(b1+b2)+1)/(a1+1)-1);for(int c2=1;c2<=B;++c2)examine(a1,a2,b1,b2,c1,c2);}
 }}}
 cout<<"tuples="<<T.tuples<<" primitive="<<T.primitive<<" Wtested="<<T.Wtested<<" mtested="<<T.mtested<<" local="<<T.local<<" wap="<<T.wap<<" allap="<<T.allap<<" positioned="<<T.positioned<<endl;
}
