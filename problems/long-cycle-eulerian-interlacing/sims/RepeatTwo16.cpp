// Exact finite bridge for multiplicities <=2, using integer linear functionals
// of normalized alphabet coefficients at dyadic brackets of Eulerian roots.
#include <gmpxx.h>
#include <algorithm>
#include <functional>
#include <iostream>
#include <stdexcept>
#include <vector>
using Z=mpz_class;using V=std::vector<Z>;
struct Br{Z lo,hi;};
constexpr unsigned bits=192;const Z grid=Z(1)<<bits;
void req(bool p,const char*s){if(!p)throw std::runtime_error(s);}
int mu(int n){int s=1;for(int p=2;p*p<=n;++p)if(n%p==0){n/=p;s=-s;if(n%p==0)return 0;}return n>1?-s:s;}
int parity(int d){return d&1?-1:1;}
V transform(const V&a){int d=a.size()-1;V p(d+1);for(int i=0;i<=d;++i){Z c=1;for(int j=0;j<=i;++j){if(j&1)mpz_submul(p[d-j].get_mpz_t(),a[i].get_mpz_t(),c.get_mpz_t());else mpz_addmul(p[d-j].get_mpz_t(),a[i].get_mpz_t(),c.get_mpz_t());if(j<i)c=c*(i-j)/(j+1);}}return p;}
// Evaluate y^d A((y-G)/y), for y integer in [0,G].
Z eval(const V&p,const Z&y){Z v=p.back(),term;for(int i=int(p.size())-2,j=1;i>=0;--i,++j){v*=y;mpz_mul_2exp(term.get_mpz_t(),p[i].get_mpz_t(),bits*j);v+=term;}return v;}
int sign(const V&p,const Z&y){Z z=eval(p,y);return mpz_sgn(z.get_mpz_t());}
Z inside(const Z&a,const Z&b){Z w=b-a;req(w>1,"dyadic grid exhausted");unsigned k=mpz_sizeinbase(w.get_mpz_t(),2);k=k>2?k-2:0;Z t=((a+b)>>(k+1))<<k;if(t<=a)t+=(Z(1)<<k);if(t>=b)t=(a+b)/2;req(a<t&&t<b,"bad dyadic point");return t;}
Br bracket(const V&p,Z a,Z b){int l=sign(p,a),u=sign(p,b);req(l*u==-1,"reference endpoints do not alternate");while(true){Z edge=std::min(a,Z(grid-b));if(edge>0&&(b-a)*(8192*p.size())<=edge)return{a,b};Z c=inside(a,b);int t=sign(p,c);if(t==0){Z h=std::min(Z(c-a),Z(b-c))/2;if(h<1)h=1;while(h>1&&h*(32768*p.size())>std::min(c,Z(grid-c)))h/=2;Z x=c-h,y=c+h;req(a<=x&&y<=b&&sign(p,x)*sign(p,y)==-1,"exact reference root bracket");return{x,y};}if(t==l)a=c;else{req(t==u,"bad root sign");b=c;}}}
std::vector<Br> next(const V&p,const std::vector<Br>&old){std::vector<Br>a;Z l=0;for(auto&x:old){a.push_back(bracket(p,l,x.lo));l=x.hi;}a.push_back(bracket(p,l,grid));req(a.size()==p.size()-1,"root count");return a;}
V multiply(const V&a,const V&b){V c(a.size()+b.size()-1);for(size_t i=0;i<a.size();i++)if(a[i]!=0)for(size_t j=0;j<b.size();j++)if(b[j]!=0)mpz_addmul(c[i+j].get_mpz_t(),a[i].get_mpz_t(),b[j].get_mpz_t());return c;}
V G(int j,int r){V a(j+1);a[0]=1;for(int d=2;d<=j;d++)if(j%d==0)a[j-j/d]+=mu(d);a[j]+=j*r;return a;}
Z at2(const V&c,int n,int sigma){Z z=0,w;for(int d=0;d<=n;d++){mpz_mul_2exp(w.get_mpz_t(),c[d].get_mpz_t(),n-d);if(sigma==-1&&d%2)z-=w;else z+=w;}return z;}
int main(int argc,char**argv){try{
 int N=argc>1?std::stoi(argv[1]):69;req(N>=6&&N<=100,"range");std::vector<V>A(N+1),B(N+1);A[1]={1};B[1]={1};
 for(int m=2;m<=N;m++){V b(m);auto&a=A[m-1];for(int j=0;j<m;j++){if(j<m-1)b[j]+=(j+1)*a[j];if(j>0)b[j]+=(m-j)*a[j-1];}A[m]=b;B[m]=transform(b);}
 std::vector<V> first(N+1),second(N+1);for(int j=3;j<=N;j++){first[j]=G(j,0);if(2*j<=N)second[j]=multiply(first[j],G(j,1));}
 std::vector<Br> old;unsigned long long rows=0,signs=0,exceptions=0;
 for(int n=3;n<=N;n++){
  old=next(B[n-1],old);const int deg=n-3;req(old.size()==size_t(deg+1),"root count");
  // Oriented sign witnesses for P=D/t; sign(D)=-sign(P) at all negative t.
  // For endpoint y, grid^d y^(n-d-1) A_(n-d)((y-grid)/y) is the
  // exact integer contribution to y^(n-1) D from alphabet loss d.
  std::vector<V> W;for(int j=0;j<deg;j++)for(int k=0;k<2;k++){
   const Z y=k?old[j+1].lo:old[j].hi;req(0<y&&y<grid,"interior");
   int orient=-parity(deg-j-k);V w(n);
   for(int d=0;d<n;d++){Z v=eval(B[n-d],y);mpz_mul_2exp(w[d].get_mpz_t(),v.get_mpz_t(),bits*d);w[d]*=orient;}W.push_back(std::move(w));
  }
  std::vector<int> part;
  std::function<void(int,int,const V&)>visit=[&](int left,int k,const V&c){
   if(!left){
    req(c.size()==size_t(n+1)&&c[0]==1&&c[1]==0&&c[n]==0,"alphabet degree");Z plus=0,minus=0;for(int d=0;d<=n;d++){plus+=c[d];minus+=parity(d)*c[d];}req(plus==0&&minus==0&&at2(c,n,1)>0&&at2(c,n,-1)>0,"degree or extreme sign");
    // Two isolated exact exceptions. We check the alphabet coefficients themselves;
    // the explicit numerator formulas in the proof derive by Eulerian identities.
    if(part==std::vector<int>{5}){req(c==V({1,0,0,0,-1,0}),"n5 exact");++exceptions;return;}
    if(part==std::vector<int>{3,3}){req(c==V({1,0,-2,3,1,-3,0}),"n6 exact");++exceptions;return;}
    for(auto&w:W){Z z=w[0];for(int d=2;d<n;d++)if(c[d]!=0)mpz_addmul(z.get_mpz_t(),c[d].get_mpz_t(),w[d].get_mpz_t());++signs;if(z<=0){std::cerr<<"FAIL n="<<n<<" type:";for(int j:part)std::cerr<<' '<<j;std::cerr<<" sign "<<mpz_sgn(z.get_mpz_t())<<'\n';throw std::runtime_error("strict gap");}}
    ++rows;return;
   }
   for(int j=k;j<=left;j++){part.push_back(j);visit(left-j,j+1,multiply(c,first[j]));if(2*j<=left){part.push_back(j);visit(left-2*j,j+1,multiply(c,second[j]));part.pop_back();}part.pop_back();}
  };
  visit(n,3,V{1});std::cout<<"PASS n="<<n<<" strict rows="<<rows<<" exceptions="<<exceptions<<" signs="<<signs<<std::endl;
 }
 return 0;
}catch(const std::exception&e){std::cerr<<e.what()<<'\n';return 1;}}
