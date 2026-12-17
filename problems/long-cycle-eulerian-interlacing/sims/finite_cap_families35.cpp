// Exact Eulerian-vs-bounded-multiplicity cycle types, adapted from finite_distinct_type35.cpp.
#include <gmpxx.h>
#include <algorithm>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <vector>
#include <functional>
using Z=mpz_class; using V=std::vector<Z>;
struct Br {Z lo,hi;};
const unsigned bits=192; const Z grid=Z(1)<<bits;
unsigned long long signs=0;
void req(bool p,const char* s){if(!p)throw std::runtime_error(s);}
int mu(int n){int s=1;for(int p=2;p*p<=n;++p)if(n%p==0){n/=p;s=-s;if(n%p==0)return 0;}return n>1?-s:s;}
int parity(int d){return d&1?-1:1;}
V transform(const V& a){int d=a.size()-1;V p(d+1);for(int i=0;i<=d;++i){Z c=1;for(int j=0;j<=i;++j){if(j&1)mpz_submul(p[d-j].get_mpz_t(),a[i].get_mpz_t(),c.get_mpz_t());else mpz_addmul(p[d-j].get_mpz_t(),a[i].get_mpz_t(),c.get_mpz_t());if(j<i)c=c*(i-j)/(j+1);}}return p;}
int eval(const V& p,const Z& y){++signs;if(y==0)return mpz_sgn(p[0].get_mpz_t());unsigned shift=std::min<unsigned>(bits,mpz_scan1(y.get_mpz_t(),0)),den=bits-shift;Z z=y>>shift,v=p.back(),term;for(int i=(int)p.size()-2,j=1;i>=0;--i,++j){v*=z;mpz_mul_2exp(term.get_mpz_t(),p[i].get_mpz_t(),den*j);v+=term;}return mpz_sgn(v.get_mpz_t());}
Z inside(const Z& a,const Z& b){Z w=b-a;req(w>1,"dyadic grid exhausted");unsigned k=mpz_sizeinbase(w.get_mpz_t(),2);k=k>2?k-2:0;Z t=((a+b)>>(k+1))<<k;if(t<=a)t+=(Z(1)<<k);if(t>=b)t=(a+b)/2;req(a<t&&t<b,"bad dyadic point");return t;}
Br bracket(const V& p,Z a,Z b){int l=eval(p,a),u=eval(p,b);req(l*u==-1,"reference endpoints do not alternate");while(true){Z edge=std::min(a,Z(grid-b));if(edge>0&&(b-a)*(8192*p.size())<=edge)return{a,b};Z c=inside(a,b);int t=eval(p,c);if(t==0){Z h=std::min(Z(c-a),Z(b-c))/2;if(h<1)h=1;while(h>1&&h*(32768*p.size())>std::min(c,Z(grid-c)))h/=2;Z x=c-h,y=c+h;req(a<=x&&y<=b&&eval(p,x)*eval(p,y)==-1,"exact reference root bracket");return{x,y};}if(t==l)a=c;else{req(t==u,"bad root sign");b=c;}}}
std::vector<Br> next(const V& p,const std::vector<Br>& old){std::vector<Br>a;Z l=0;for(auto& x:old){a.push_back(bracket(p,l,x.lo));l=x.hi;}a.push_back(bracket(p,l,grid));req(a.size()==p.size()-1,"next root count");return a;}
using Sparse=std::vector<std::pair<int,Z>>;
V multiply(const V&a,const Sparse&b){V c(a.size()+b.back().first);for(size_t i=0;i<a.size();++i)if(a[i]!=0)for(auto& [j,v]:b)mpz_addmul(c[i+j].get_mpz_t(),a[i].get_mpz_t(),v.get_mpz_t());return c;}
Sparse sparse(const V&a){Sparse b;for(size_t i=0;i<a.size();++i)if(a[i]!=0)b.push_back({i,a[i]});return b;}
int family=0;
int cap(int j){return j==3?1:(j==4?(family?3:2):(family?2:3));}
Z eval_scaled(const V&p,const Z&y,int maxdeg){unsigned shift=std::min<unsigned>(bits,mpz_scan1(y.get_mpz_t(),0)),den=bits-shift;Z z=y>>shift,v=p.back(),term;int d=p.size()-1;for(int i=d-1,j=1;i>=0;--i,++j){v*=z;mpz_mul_2exp(term.get_mpz_t(),p[i].get_mpz_t(),den*j);v+=term;}v<<=den*(maxdeg-d);return v;}
int main(int argc,char**argv){try{
 int N=argc>1?std::stoi(argv[1]):40;int minN=argc>2?std::stoi(argv[2]):3;family=argc>3?std::stoi(argv[3]):0;req(family==0||family==1,"family");V a{1};std::vector<Br> old;unsigned long long rows=0;std::vector<V> A(N+1);A[1]=a;
 std::vector<std::vector<Sparse>> polys(N+1);
 for(int j=3;j<=N;++j){V b{1};for(int r=0;r<cap(j)&&j*(r+1)<=N;++r){Sparse g;if(r)g.push_back({0,Z(j*r)});for(int d=j;d>=1;--d)if(j%d==0&&mu(d))g.push_back({j/d,Z(mu(d))});b=multiply(b,g);polys[j].push_back(sparse(b));}}
 // A_h Eulerian polynomial with h permutations; projective numerator y^(h-1) A_h((y-1)/y).
 for(int h=2;h<=N;++h){V b(h);for(int j=0;j<h;++j){if(j<h-1)b[j]+=(j+1)*a[j];if(j>0)b[j]+=(h-j)*a[j-1];}a=std::move(b);A[h]=transform(a);}
 for(int n=3;n<=N;++n){old=next(A[n-1],old);if(n==5||n<minN)continue;int deg=n-3;std::vector<V> evals;for(int j=0;j<deg;++j)for(int side=0;side<2;++side){auto& y=side?old[j+1].lo:old[j].hi;int orient=-parity(deg-j-side);V v(n+1);for(int h=1;h<=n;++h)v[h]=orient*eval_scaled(A[h],y,n-1);evals.push_back(std::move(v));}
 std::vector<std::pair<int,int>> part;std::function<void(int,int,const V&)> visit=[&](int left,int k,const V& f){if(!left){req(f.size()==size_t(n+1)&&f[0]==0&&f[n]==1,"alphabet degree");auto sp=sparse(f);for(size_t j=0;j<evals.size();++j){Z value=0;for(auto& [h,c]:sp)mpz_addmul(value.get_mpz_t(),c.get_mpz_t(),evals[j][h].get_mpz_t());++signs;if(value<=0){std::cerr<<"FAIL n="<<n<<" type:";for(auto [x,r]:part)std::cerr<<' '<<x<<'^'<<r;std::cerr<<" sample="<<j<<'\n';throw std::runtime_error("strict gap");}}++rows;return;}for(int j=k;j<=left;++j)for(int r=1;r<=cap(j)&&j*r<=left;++r){part.emplace_back(j,r);visit(left-j*r,j+1,multiply(f,polys[j][r-1]));part.pop_back();}};
 visit(n,3,V{1});std::cout<<"PASS n="<<n<<" rows="<<rows<<" signs="<<signs<<std::endl;
 }return 0;}catch(const std::exception&e){std::cerr<<e.what()<<'\n';return 1;}}
