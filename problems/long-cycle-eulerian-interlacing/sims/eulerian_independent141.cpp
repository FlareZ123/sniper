#include <gmpxx.h>
#include <algorithm>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <vector>
using Z=mpz_class; using V=std::vector<Z>;
const unsigned B=192; const Z G=Z(1)<<B;
unsigned long long signs=0;
void check(bool x,const char* m){if(!x)throw std::runtime_error(m);}
int sg(const Z& x){return mpz_sgn(x.get_mpz_t());}
// Homogenize via repeated multiplication by y-1; no binomial table.
V projective(const V& a){int d=(int)a.size()-1;V res(d+1),pow{1};for(int i=0;i<=d;++i){for(int j=0;j<=i;++j)mpz_addmul(res[d-i+j].get_mpz_t(),a[i].get_mpz_t(),pow[j].get_mpz_t());if(i<d){V next(i+2);for(int j=0;j<=i;++j){next[j]-=pow[j];next[j+1]+=pow[j];}pow.swap(next);}}return res;}
int sign_at(const V& a,const Z& y){
 ++signs;if(y==0)return sg(a[0]);if(y==G){Z z=0;for(auto& x:a)z+=x;return sg(z);}
 unsigned sh=std::min<unsigned>(B,mpz_scan1(y.get_mpz_t(),0)), den=B-sh;
 Z b=y>>sh,v=a.back(),term;
 for(int j=(int)a.size()-2,i=1;j>=0;--j,++i){v*=b;mpz_mul_2exp(term.get_mpz_t(),a[j].get_mpz_t(),den*i);v+=term;}return sg(v);
}
Z split(const Z& l,const Z& r){Z w=r-l;unsigned sh=mpz_sizeinbase(w.get_mpz_t(),2);sh=sh>2?sh-2:0;Z mid=(l+r)/2;Z c=(mid>>sh)<<sh;if(c<=l)c+=Z(1)<<sh;if(c>=r)c=mid;check(l<c&&c<r,"interior");return c;}
struct Br{Z l,r;};
Br isolate(const V& a,Z l,Z r){
 int sl=sign_at(a,l),sr=sign_at(a,r);check(sl*sr==-1,"reference bracket not opposite");
 for(;;){Z edge=std::min(l,Z(G-r));if(edge>0&&(r-l)*8192*a.size()<=edge)return{l,r};
  check(r-l>2,"grid exhausted");Z c=split(l,r);int s=sign_at(a,c);
  if(!s){Z h=std::min(Z(c-l),Z(r-c))/2;while(h>1&&h*32768*a.size()>std::min(c,Z(G-c)))h/=2;if(h<1)h=1;Z x=c-h,y=c+h;check(l<=x&&y<=r&&sign_at(a,x)*sign_at(a,y)==-1,"exact root bracket");return{x,y};}
  if(s==sl)l=c;else {check(s==sr,"root sign invalid");r=c;}
 }
}
std::vector<Br> next_roots(const V& a,const std::vector<Br>& old){std::vector<Br> res;Z l=0;for(auto& b:old){res.push_back(isolate(a,l,b.l));l=b.r;}res.push_back(isolate(a,l,G));check(res.size()+1==a.size(),"degree mismatch");return res;}
// Count primitive necklace types by subtracting all proper-period words,
// then count multisets directly by a product of binomial series.
std::vector<std::vector<V>> polys(int N){
 std::vector<std::vector<V>> all(N+1);for(int n=3;n<=N;++n)all[n].assign(std::min(n,std::max(3,n/2+1))-3+1,V(n+1));
 for(int q=1;q<=N+1;++q){
  V prim(N+1),f(N+1);Z power=1;f[0]=1;
  for(int j=1;j<=N;++j){power*=q;prim[j]=power;for(int e=1;e<j;++e)if(j%e==0)prim[j]-=prim[e];check(prim[j]>=0&&mpz_divisible_ui_p(prim[j].get_mpz_t(),j),"primitive count");}
  for(int k=N;k>=3;--k){Z M=prim[k]/k;V coef(N/k+1);coef[0]=1;
   for(int a=1;a<=N/k;++a){Z z=coef[a-1]*(M+a-1);check(mpz_divisible_ui_p(z.get_mpz_t(),a),"multiset division");coef[a]=z/a;}
   V next=f;for(int a=1;a<=N/k;++a)for(int j=a*k;j<=N;++j)if(f[j-a*k]!=0)mpz_addmul(next[j].get_mpz_t(),coef[a].get_mpz_t(),f[j-a*k].get_mpz_t());f.swap(next);
   for(int n=k;n<=N;++n)if(k-3<(int)all[n].size()&&q<=n+1)all[n][k-3][q-1]=f[n];
  }
 }
 for(int n=3;n<=N;++n)for(auto& f:all[n]){
  // Triangular inversion of the color-assignment binomial formula,
  // rather than the author's convolution with (1-t)^(n+1).
  V D(n+1),c(n+1);for(int h=0;h<=n;++h)mpz_bin_uiui(c[h].get_mpz_t(),n+h,n);
  for(int h=0;h<=n;++h){D[h]=f[h];for(int j=0;j<h;++j)mpz_submul(D[h].get_mpz_t(),D[j].get_mpz_t(),c[h-j].get_mpz_t());check(D[h]>=0,"negative descent coefficient");}
  check(D[0]==0&&D[n-1]==0&&D[n]==0&&D[1]>0&&D[n-2]>0,"degree/endpoints");f=V(D.begin()+1,D.begin()+n-1);
 }
 // literal enumeration validates cycle restriction AND ordinary descent orientation.
 for(int n=3;n<=std::min(N,8);++n){std::vector<int> p(n);std::iota(p.begin(),p.end(),0);std::vector<V> ct(n+1,V(n-2));do{int k=n,d=0;for(int i=1;i<n;++i)d+=p[i-1]>p[i];std::vector<bool> seen(n);for(int i=0;i<n;++i)if(!seen[i]){int l=0,j=i;do{seen[j]=true;++l;j=p[j];}while(j!=i);k=std::min(k,l);}if(k>=3){check(d>=1&&d<=n-2,"literal degree");for(int l=3;l<=k;++l)++ct[l][d-1];}}while(std::next_permutation(p.begin(),p.end()));for(int k=3;k<=n;++k)check(ct[k]==all[n][std::min(k-3,(int)all[n].size()-1)],"literal mismatch");}
 return all;
}
int main(int argc,char** argv){try{int N=argc>1?std::stoi(argv[1]):128;check(N>=6&&N<=128,"range");auto rows=polys(N);check(rows[3][0]==V{2}&&rows[4][0]==V{3,3}&&rows[5][0]==V{6,12,6},"small polynomials");
 V A{1};std::vector<Br> roots;unsigned long long cases=0,labels=0,gaps=0;
 for(int m=2;m<N;++m){V E(m);for(int j=0;j<m-1;++j){E[j]+=(j+1)*A[j];E[j+1]+=(m-1-j)*A[j];}A.swap(E);roots=next_roots(projective(A),roots);int n=m+1,d=n-3;check((int)roots.size()==d+1,"root count");if(n==5){check(A==V{1,11,11,1},"A4");continue;}
  for(auto& row:rows[n]){V p=projective(row);check((int)p.size()==d+1,"P degree");for(int j=0;j<d;++j){check(roots[j].r<roots[j+1].l,"overlap");int s=sign_at(p,roots[j].r),t=sign_at(p,roots[j+1].l);check(s*t==-1,"P lacks gap sign change");++gaps;}++cases;}
  labels+=n-2;if(n%16==0||n==N)std::cerr<<"n="<<n<<" signs="<<signs<<"\n";
 }
 std::cout<<"PASS independent direct-multiset / triangular-inversion / homogeneous-sign finite bridge n=3.."<<N<<"; strict represented="<<cases<<", cutoff labels="<<labels<<", certified gaps="<<gaps<<", exact signs="<<signs<<"\n";
 }catch(const std::exception& e){std::cerr<<"FAIL "<<e.what()<<"\n";return 1;}}
