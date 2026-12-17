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
std::vector<std::vector<V>> generate(int N){
 std::vector<std::vector<V>> rows(N+1);for(int n=3;n<=N;++n)for(int k=3;k<=std::min(n,std::max(3,n/2+1));++k)rows[n].push_back(V(n+1));
 for(int q=1;q<=N+1;++q){V powers(N+1),primitive(N+1),logder(N+1),f(N+1);powers[0]=1;for(int i=1;i<=N;++i)powers[i]=powers[i-1]*q;for(int j=1;j<=N;++j)for(int d=1;d<=j;++d)if(j%d==0)primitive[j]+=mu(d)*powers[j/d];
  for(int k=N;k>=3;--k){for(int i=k;i<=N;i+=k)logder[i]+=primitive[k];if(k>std::max(3,N/2+1))continue;std::fill(f.begin(),f.end(),0);f[0]=1;for(int n=k;n<=N;++n){Z z=logder[n];for(int i=k;i<=n-k;++i)if(logder[i]!=0&&f[n-i]!=0)mpz_addmul(z.get_mpz_t(),logder[i].get_mpz_t(),f[n-i].get_mpz_t());req(mpz_divisible_ui_p(z.get_mpz_t(),n),"alphabet division");mpz_divexact_ui(f[n].get_mpz_t(),z.get_mpz_t(),n);req(f[n]>=0,"negative alphabet count");if(q<=n+1&&k-3<(int)rows[n].size())rows[n][k-3][q-1]=f[n];}}
 }
 for(int n=3;n<=N;++n)for(auto& f:rows[n]){V choose(n+1),D(n+1);choose[0]=1;for(int j=1;j<=n;++j)choose[j]=choose[j-1]*(n+2-j)/j;for(int j=0;j<=n;++j){for(int i=0;i<=j;++i)if(i&1)mpz_submul(D[j].get_mpz_t(),choose[i].get_mpz_t(),f[j-i].get_mpz_t());else mpz_addmul(D[j].get_mpz_t(),choose[i].get_mpz_t(),f[j-i].get_mpz_t());req(D[j]>=0,"negative descent coefficient");}req(D[0]==0&&D[n-1]==0&&D[n]==0&&D[1]>0&&D[n-2]>0,"degree/endpoint mismatch");f=V(D.begin()+1,D.begin()+n-1);}
 // independently enumerate literal permutations for small sizes
 for(int n=3;n<=std::min(8,N);++n){std::vector<int>s(n);std::iota(s.begin(),s.end(),0);std::vector<V>counts(n+1,V(n-2));do{int md=n,des=0;std::vector<bool> vis(n);for(int i=0;i<n;++i){if(i&&s[i-1]>s[i])++des;if(!vis[i]){int l=0,j=i;do{vis[j]=true;++l;j=s[j];}while(j!=i);md=std::min(md,l);}}if(md>=3){req(des>=1&&des<=n-2,"literal descent degree");for(int k=3;k<=md;++k)++counts[k][des-1];}}while(std::next_permutation(s.begin(),s.end()));for(int k=3;k<=n;++k)req(counts[k]==rows[n][std::min(k-3,(int)rows[n].size()-1)],"literal mismatch");}
 return rows;
}
int main(int argc,char**argv){try{int N=argc>1?std::stoi(argv[1]):128;req(N>=6&&N<=128,"range 6..128");auto rows=generate(N);req(rows[3][0]==V{2}&&rows[4][0]==V{3,3}&&rows[5][0]==V{6,12,6},"small cases");V a{1};std::vector<Br> old;unsigned long long pairs=0,reps=0;for(int m=2;m<N;++m){V b(m);for(int j=0;j<m;++j){if(j<m-1)b[j]+=(j+1)*a[j];if(j>0)b[j]+=(m-j)*a[j-1];}a=std::move(b);auto g=transform(a);old=next(g,old);int n=m+1,d=n-3;req((int)old.size()==d+1,"Eulerian degree");if(n==5){req(a==V{1,11,11,1},"small Eulerian");continue;}for(auto&r:rows[n]){auto p=transform(r);req((int)p.size()==d+1,"long-cycle degree");for(int j=0;j<d;++j){req(old[j].hi<old[j+1].lo,"Eulerian brackets overlap");if(eval(p,old[j].hi)!=parity(d-j)||eval(p,old[j+1].lo)!=parity(d-j-1)){std::cerr<<"failed n="<<n<<" k="<<(&r-&rows[n][0]+3)<<" gap="<<j<<"\n";throw std::runtime_error("strict gap signs");}}++reps;}pairs+=n-2;if(n%10==0||n==N)std::cerr<<"PASS n="<<n<<" signs="<<signs<<"\n";}
 std::cout<<"PASS finite Eulerian comparison: n=3.."<<N<<" strict except n=5; represented rows="<<reps<<" cutoff labels="<<pairs<<" (n=5 excluded) exact signs="<<signs<<"\n";return 0;}catch(const std::exception&e){std::cerr<<"FAIL "<<e.what()<<"\n";return 1;}}
