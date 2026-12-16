#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std; using I=int64_t;
I egcd(I a,I b,I &x,I &y){if(!b){x=1;y=0;return a;}I p,q,d=egcd(b,a%b,p,q);x=q;y=p-(a/b)*q;return d;}
I mod(I n,I a){n%=a;return n<0?n+a:n;}
I inv(I a,I m){I x,y;I g=egcd(a,m,x,y);assert(g==1);return mod(x,m);}
struct T2{I u,v,iv;T2(I U,I V):u(U),v(V),iv(inv(u,v)){};pair<I,I> coords(I n)const{I x=mod(mod(n,v)*iv,v);return {x,(n-x*u)/v};}bool contains(I n)const{return n>=0&&coords(n).second>=0;}};
struct H3{T2 T;I d,c,ic;H3(T2 t,I D,I C):T(t),d(D),c(C),ic(inv(c,d)){};pair<I,I> norm(I n)const{I z=mod(mod(n,d)*ic,d);return {(n-z*c)/d,z};}bool contains(I n)const{return n>=0&&T.contains(norm(n).first);}};
struct Counts{I um=0,tuples=0,xy=0,xyz=0,capacity=0,rank2=0,local=0,wap=0,allap=0,positioned=0;} C;
int main(int argc,char**argv){int M=argc>1?stoi(argv[1]):100;assert(4<=M&&M<=2000);int shard=argc>2?stoi(argv[2]):0,nshard=argc>3?stoi(argv[3]):1;assert(0<=shard&&shard<nshard);
 for(I u=4;2*u+1<M;++u){for(I v=u+1;u+v<M;++v){if(gcd(u,v)!=1)continue;T2 T(u,v);
  for(I m=u+v+1;m<=M;++m){if((u*131+v*17+m)%nshard!=shard||!T.contains(m)||T.contains(u*v-m))continue;++C.um;
   I mind=max<I>(4,m/u+1);
   for(I A=2;A<=v-2&&6*(A+1)+mind-2<=m;++A)for(I B=2;B<=u-2&&2*(A+1)*(B+1)+mind-2<=m;++B){I c=A*u+B*v;if(c<=m)continue;
    for(I d=mind;d<=m-2*(A+1)*(B+1)+2;++d){if(gcd(c,d)!=1||gcd(m,d)!=1)continue;I a=d*u,b=d*v;if(a==c||b==c)continue;++C.tuples;H3 H(T,d,c);
     I L=0,P=v; vector<pair<I,I>> gaps(d,{v,0});bool ok=true;
     // Residue powers j*m for 1<=j<d suffice because d*m belongs to H.
     for(I j=1;j<d;++j){auto[h,z]=H.norm(j*m);auto[x,y]=T.coords(h);if(y>=0)continue; if(y<=-u||x==0){ok=false;break;}L=max(L,-y);P=min(P,x);gaps[z]={x,-y};}
     if(!ok||L<B+1||P>v-A-1)continue;
     I X=A-1+P,Y=u+B-1-L;
     if(X<A||X>v-2||Y<B||Y>u-2)continue;++C.xy;
     I za=d,zb=d;for(I z=1;z<d;++z){auto[x,s]=gaps[z];if(s>L-B&&za==d)za=z;if(s>0&&x<X+1&&zb==d)zb=z;}
     if(za!=zb||za<2||za>d-2)continue;I Z=za-1;++C.xyz;
     I D=(Z+1)*(X+1)*(Y+1)+(d-Z-1)*(X-A+1)*(Y-B+1);if(D>m)continue;++C.capacity;
     I W=X*a+Y*b+Z*c,Ctop=W+m;auto[h,K]=H.norm(Ctop);if(!T.contains(h-u*v))continue;++C.rank2;
     I w[4]={(X+1)*a,(Y+1)*b,(X-A+1)*a+(Z+1)*c,(Y-B+1)*b+(Z+1)*c};
     for(int i=0;i<4;i++){if(w[i]>W||H.contains(W-w[i])||!H.contains(Ctop-w[i])){ok=false;break;}for(int j=0;j<i;j++)if(w[i]==w[j])ok=false;}if(!ok)continue;++C.local;
     for(I k=1;k<=d;++k)if(H.contains(W-k*m)){ok=false;break;}if(!ok)continue;++C.wap;
     for(I e:w)for(I k=1;k<=d;++k)if(H.contains(e-k*m)){ok=false;break;}if(!ok)continue;++C.allap;
     vector<I> Ap(m,INT64_MAX/4);Ap[0]=0;vector<bool> used(m);for(I t=0;t<m;t++){I r=-1;for(I j=0;j<m;j++)if(!used[j]&&(r<0||Ap[j]<Ap[r]))r=j;if(Ap[r]==INT64_MAX/4)break;used[r]=true;for(I g:{a,b,c})Ap[(r+g)%m]=min(Ap[(r+g)%m],Ap[r]+g);}
     if(*max_element(Ap.begin(),Ap.end())!=W)continue;for(I j=0;j<m;j++)if(Ap[j]+Ap[mod(W-j,m)]>Ctop){ok=false;break;}if(!ok)continue;
     int type=0;for(I j=0;j<m;j++){bool mx=true;for(I g:{a,b,c})if(Ap[(j+g)%m]==Ap[j]+g)mx=false;type+=mx;}
     if(type>=5){++C.positioned;cout<<"SURVIVOR m="<<m<<" a,b,c="<<a<<","<<b<<","<<c<<" W="<<W<<" type="<<type<<endl;}
    }
   }
  }
 }}
 cout<<"um="<<C.um<<" tuples="<<C.tuples<<" xy="<<C.xy<<" xyz="<<C.xyz<<" capacity="<<C.capacity<<" rank2="<<C.rank2<<" local="<<C.local<<" wap="<<C.wap<<" allap="<<C.allap<<" positioned="<<C.positioned<<endl;
}
