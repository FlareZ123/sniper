// Exact finite diagnostics for the Hermitian/one-rank pencil count.
// g++ -O3 -std=c++17 check_quadratic_head_agent2.cpp -o check && ./check
#include <cassert>
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint64_t;
U powu(U q,int e){U z=1;for(int i=0;i<e;i++)z*=q;return z;}
struct Field{
 int q,Q,s,p; int add[25][25]{},mul[25][25]{},neg[25]{},inv[25]{},bar[25]{};
 Field(int q):q(q),Q(q*q){
   // z^2=s*z-p; choose first monic irreducible quadratic.
   bool found=false;for(s=0;s<q&&!found;s++)for(p=0;p<q;p++){
     bool ok=true;for(int x=0;x<q;x++)if((x*x-s*x+p+q*q)%q==0)ok=false;
     if(ok){found=true;break;}}
   assert(found);--s;
   for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){
     int x=a%q,y=a/q,u=b%q,v=b/q;
     add[a][b]=(x+u)%q+q*((y+v)%q);
     mul[a][b]=(x*u-p*y*v+q*q*q)%q+q*((x*v+y*u+s*y*v)%q);
   }
   for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){
     if(add[a][b]==0)neg[a]=b;
     if(mul[a][b]==1)inv[a]=b;}
   for(int a=0;a<Q;a++){int z=1;for(int k=0;k<q;k++)z=mul[z][a];bar[a]=z;}
   for(int a=0;a<Q;a++){assert(bar[bar[a]]==a);if(a)assert(mul[a][inv[a]]==1);}
 }
 int sub(int a,int b)const{return add[a][neg[b]];}
};
using Mat=std::array<int,16>;
int rank(const Field &f,Mat a,int d){
 int k=0;for(int j=0;j<d&&k<d;j++){
   int i=k;while(i<d&&!a[i*d+j])i++;if(i==d)continue;
   for(int l=0;l<d;l++)std::swap(a[i*d+l],a[k*d+l]);
   int u=f.inv[a[k*d+j]];
   for(int i=k+1;i<d;i++)if(a[i*d+j]){
     int c=f.mul[a[i*d+j]][u];
     for(int l=j;l<d;l++)a[i*d+l]=f.sub(a[i*d+l],f.mul[c][a[k*d+l]]);
   }k++;
 }return k;
}
std::pair<U,U> hermitianCounts(const Field &f,int d){
 if(d==0)return {1,1};
 U total=powu(f.q,d*d),h=0,r=0;
 int c=f.q;assert(f.bar[c]!=c);
 for(U mask=0;mask<total;mask++){
   U t=mask;Mat a{};for(int i=0;i<d;i++){a[i*d+i]=t%f.q;t/=f.q;}
   for(int i=0;i<d;i++)for(int j=i+1;j<d;j++){
     int v=t%f.Q;t/=f.Q;a[i*d+j]=v;a[j*d+i]=f.bar[v];}
   assert(t==0);if(rank(f,a,d)==d)h++;
   a[0]=f.add[a[0]][c];if(rank(f,a,d)==d)r++;
 }
 return {h,r};
}
U H(int q,int d){ // |GL_d(q²)| / |U_d(q)|, canceled exactly
 // H_d = q^{d(d-1)/2} product_{i=1}^d (q^i+(-1)^i)
 U a=powu(q,d*(d-1)/2);for(int i=1;i<=d;i++)a*=powu(q,i)+(i%2?-1:1);return a;
}
U R(int q,int d){assert(d>=2);return powu(q,2*d-1)*H(q,d-1)+powu(q,2*d-3)*(powu(q,2*d-2)-1)*H(q,d-2);}
U fullResidual(const Field& f,int d){
 U total=powu(f.Q,d*d),count=0,all=0;
 for(U m=0;m<total;m++){
   U t=m;Mat a{};for(int i=0;i<d*d;i++){a[i]=t%f.Q;t/=f.Q;}
   if(rank(f,a,d)!=d)continue;all++;
   int matches=0;
   for(int l=1;l<f.Q;l++)if(f.mul[l][f.bar[l]]==1){
     Mat diff{};for(int i=0;i<d;i++)for(int j=0;j<d;j++)
       diff[i*d+j]=f.sub(a[i*d+j],f.mul[l][f.bar[a[j*d+i]]]);
     if(rank(f,diff,d)<=1)matches++;
   }
   assert(matches<=1);count+=(matches!=0);
 }
 U gl=1;for(int i=0;i<d;i++)gl*=powu(f.Q,d)-powu(f.Q,i);
 assert(all==gl);return count;
}
int main(){
 for(int q:{2,3,5}){
   Field f(q);
   for(int d=2;d<=(q==2?4:3);d++){
     auto [h,r]=hermitianCounts(f,d);
     assert(h==H(q,d));assert(r==R(q,d));
     std::cout<<"q="<<q<<" d="<<d<<" H="<<h<<" R="<<r<<" PASS\n";
   }
 }
 Field f(2);int d=3;U expected=(f.q+1)*H(f.q,d)+(powu(f.q,2*d)-1)*R(f.q,d);
 U actual=fullResidual(f,d);assert(actual==expected);
 std::cout<<"full GF(4) 3x3 invertible residual: "<<actual<<" PASS\n";
}
