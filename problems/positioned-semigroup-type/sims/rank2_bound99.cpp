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
void examine(int mode,int a1,int a2,int b1,int b2,int c1,int c2,I lower){auto &ct=C[mode];++ct.tuples;
 I al=a1+a2,be=b1+b2,ga=c1+c2,a=be*ga-I(b2)*c2,b=al*ga-I(a2)*c1,c=al*be-I(a1)*b1;
 I cap=min<I>(M,min({a,b,c})-1);if(cap<lower||a==b||b==c||a==c)return;
 if(gcd(gcd(a,b),c)!=1)return;++ct.primitive;
 I W;
 if(mode==0){I x=max(a1,a2);W=x*a+b2*b+c2*c;
  // All three listed factorizations must have length <= m-1.
  lower=max({lower,x+b2+c2+1,x-a1+b2+be+1,x-a2+c2+ga+1});
 }else{W=be*b+c1*c;lower=max({lower,be+c1+1,a1+ga+1,al+b2+1});}
 lower=max<I>(lower,4);if(lower>cap)return;++ct.eligible;
 LShape H(a,b,c,b1,b2,c1,c2);
 for(I m=lower;m<=cap;++m){++ct.mtested;bool ok=true;
  for(I k=m;k<=W;k+=m)if(H.contains(W-k)){ok=false;break;}
  if(ok){++ct.survivors;cout<<"SURVIVOR M="<<M<<" m="<<m<<" W="<<W<<" H="<<a<<","<<b<<","<<c<<" coeff="<<a1<<","<<a2<<","<<b1<<","<<b2<<","<<c1<<","<<c2<<" lower="<<lower<<"\n";}
 }
}
int main(int argc,char**argv){M=argc>1?stoi(argv[1]):100;assert(4<=M&&M<=2000);int shard=argc>2?stoi(argv[2]):0,nshard=argc>3?stoi(argv[3]):1;assert(0<=shard&&shard<nshard);
 // Template A, both b1<=b2 and c1<=c2 excluded analytically (see note).
 // Otherwise all of the central box is in canonical L_a.
 for(int x=1;4*(x+1)<=M;++x){if(x%nshard!=shard)continue;
  for(int b2=1;I(x+1)*(b2+1)*2<=M;++b2)for(int c2=1;I(x+1)*(b2+1)*(c2+1)<=M;++c2){I base=I(x+1)*(b2+1)*(c2+1);
   for(int a1=1;a1<=x;++a1)for(int sw=0;sw<=1;++sw){if(sw&&a1==x)continue;int aa=sw?x:a1,ab=sw?a1:x;I B=x-aa+1,D=x-ab+1;
    int maxb=min<I>(M-1-2*b2,1+(M-base)/B);
    for(int b1=1;b1<=maxb;++b1){I left=base+B*(b1-1);int maxc=min<I>(M-1-2*c2,1+(M-left)/D);
     for(int c1=1;c1<=maxc;++c1){if(b1<=b2&&c1<=c2)continue;I U=left+D*(c1-1);examine(0,aa,ab,b1,b2,c1,c2,U);}
    }
   }
  }
 }
 // Template B: lower bound is linear in a2,b1,c2, with positive coefficients.
 for(int a1=1;a1<M;++a1){if(a1%nshard!=shard)continue;
  for(int b2=1;I(a1+1)*b2<=M;++b2)for(int c1=1;I(b2+1)*c1<=M&&I(a1)*(c1+1)<=M;++c1){
   I base=I(b2)*c1+I(a1)*c1+I(a1)*b2-1,B=b2+1,D=c1+1,E=a1+1;
   if(base+B+D+E>M)continue;
   int A=min<I>((M-base-D-E)/B,M-1-a1-b2);
   for(int a2=1;a2<=A;++a2){I p=base+B*a2;int BB=min<I>((M-p-E)/D,M-1-b2-c1);
    for(int b1=1;b1<=BB;++b1){I q=p+D*b1;int CC=min<I>((M-q)/E,M-1-a1-c1);
     for(int c2=1;c2<=CC;++c2)examine(1,a1,a2,b1,b2,c1,c2,q+E*c2);
    }
   }
  }
 }
 for(int i=0;i<2;++i){auto t=C[i];cout<<"template="<<i<<" tuples="<<t.tuples<<" primitive="<<t.primitive<<" eligible="<<t.eligible<<" mtested="<<t.mtested<<" survivors="<<t.survivors<<"\n";}
}
