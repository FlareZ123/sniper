// Exact Eulerian-vs-long-cycle certificate; derived from A107's independent
// logarithmic-derivative generator and integer projective root brackets.
#include <gmpxx.h>
#include <algorithm>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <vector>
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

#include <functional>
int main(int argc,char**argv){try{
 int N=argc>1?std::stoi(argv[1]):40;V a{1};std::vector<Br> old;unsigned long long rows=0;std::vector<V> necklace(N+1,V(N+2));
 for(int j=3;j<=N;++j)for(int q=1;q<=N+1;++q){Z z=0;for(int d=1;d<=j;++d)if(j%d==0&&mu(d)){Z pow;mpz_ui_pow_ui(pow.get_mpz_t(),q,j/d);z+=mu(d)*pow;}req(mpz_divisible_ui_p(z.get_mpz_t(),j),"necklace division");necklace[j][q]=z/j;}
 for(int n=3;n<=N;++n){int m=n-1;V b(m);for(int j=0;j<m;++j){if(j<m-1)b[j]+=(j+1)*a[j];if(j>0)b[j]+=(m-j)*a[j-1];}a=std::move(b);old=next(transform(a),old);if(n==5)continue;
 V choose(n+1);choose[0]=1;for(int j=1;j<=n;++j)choose[j]=choose[j-1]*(n+2-j)/j;
 std::vector<int> part;std::function<void(int,int)> visit=[&](int left,int k){if(!left){V f(n+1,1),D(n+1);for(int j:part)for(int q=1;q<=n+1;++q)f[q-1]*=necklace[j][q];for(int h=0;h<=n;++h){for(int i=0;i<=h;++i)D[h]+=parity(i)*choose[i]*f[h-i];req(D[h]>=0,"negative coefficient");}req(D[0]==0&&D[n-1]==0&&D[n]==0&&D[1]>0&&D[n-2]>0,"degree");auto p=transform(V(D.begin()+1,D.begin()+n-1));int deg=n-3;for(int j=0;j<deg;++j)if(eval(p,old[j].hi)!=parity(deg-j)||eval(p,old[j+1].lo)!=parity(deg-j-1)){std::cerr<<"FAIL n="<<n<<" type:";for(int x:part)std::cerr<<' '<<x;std::cerr<<" gap="<<j<<'\n';throw std::runtime_error("strict gap");}++rows;return;}for(int j=k;j<=left;++j){part.push_back(j);visit(left-j,j+1);part.pop_back();}};
 visit(n,3);std::cout<<"PASS n="<<n<<" rows="<<rows<<" signs="<<signs<<std::endl;
 }return 0;}catch(const std::exception&e){std::cerr<<e.what()<<'\n';return 1;}}
