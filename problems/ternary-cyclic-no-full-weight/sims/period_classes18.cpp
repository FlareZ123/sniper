// Exact Gaussian-period classification and prime examples, C++17.
// g++ -O3 -std=c++17 period_classes18.cpp -o period_classes18 && ./period_classes18
#include <algorithm>
#include <cassert>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using V=std::vector<int>;
int mod(int x){x%=3;return x<0?x+3:x;}
int wt(unsigned x){int n=0;for(;x;x&=x-1)++n;return n;}
int ipow(int a,int b){int x=1;while(b--)x*=a;return x;}
void print(const V& p){for(int v:p)std::cout<<v;}
struct Result{int upper, minweight, distinct, witness;V signs;};
Result census(const V&p,int f){
 int r=p.size(),q=1<<r;std::vector<bool> up(q,false);int best=r+1, witness=0;V bs;
 for(int a=0;a<q;++a){V s(r);for(int i=0;i<r;++i)s[i]=1+((a>>i)&1);
  if(mod(1+f*std::accumulate(s.begin(),s.end(),0)))continue;
  int m=0;for(int j=0;j<r;++j){int v=1;for(int i=0;i<r;++i)v+=s[i]*p[(i+j)%r];if(mod(v))m|=1<<j;}
  up[m]=true;if(wt(m)<best){best=wt(m);witness=m;bs=s;}
 }
 assert(best<=r);int distinct=std::count(up.begin(),up.end(),true);
 for(int i=0;i<r;++i)for(int m=0;m<q;++m)if(m&(1<<i))up[m]=up[m]||up[m^(1<<i)];
 return {int(std::count(up.begin(),up.end(),false)),best,distinct,witness,bs};
}
std::set<V> orbit(const V&p){int r=p.size();std::set<V> o;
 for(int a=1;a<r;++a)if(std::gcd(a,r)==1)for(int b=0;b<r;++b){V t(r);for(int i=0;i<r;++i)t[i]=p[(a*i+b)%r];o.insert(t);}
 return o;
}
void classify(int r,int f,int want_n,int want_classes,int want_upper,int want_w){
 int n=mod(r*f+1),total=0,maxupper=0,maxw=0,exact=0;std::set<V> seen;int classes=0;
 for(int a=0;a<ipow(3,r);++a){int x=a,sum=0;V p(r);for(int&i:p){i=x%3;x/=3;sum+=i;}if(mod(sum)!=2)continue;
  bool good=true;for(int k=0;k<=r/2;++k){int z=0;for(int i=0;i<r;++i)z+=p[i]*p[(i+k)%r];if(mod(z)!=mod(n*(k==r/2)-f)){good=false;break;}}
  if(!good)continue;++total;if(seen.count(p))continue;
  auto o=orbit(p);seen.insert(o.begin(),o.end());++classes;auto c=census(*o.begin(),f);
  maxupper=std::max(maxupper,c.upper);maxw=std::max(maxw,c.minweight);if(c.upper==ipow(3,r/2))++exact;
  print(*o.begin());std::cout<<" orbit="<<o.size()<<" upper="<<c.upper<<" min="<<c.minweight<<" seeds="<<c.distinct<<"\n";
 }
 assert(int(seen.size())==total&&total==want_n&&classes==want_classes&&maxupper==want_upper&&maxw==want_w);
 std::cout<<"r="<<r<<" fmod3="<<f<<" vectors="<<total<<" classes="<<classes<<" upper="<<maxupper<<" minmax="<<maxw<<" exact_classes="<<exact<<"\n";
}
// Independently construct a period vector by splitting the fixed group algebra.
// Use a primitive generator g so nonzero cosets appear in cyclic order.
V matvec(const std::vector<V>&M,const V&e){V z(e.size());for(int i=0;i<int(e.size());++i)z[i]=mod(std::inner_product(M[i].begin(),M[i].end(),e.begin(),0));return z;}
void prime_example(int n,int want_f,int want_upper,int want_w){
 for(int d=2;d*d<=n;++d)assert(n%d);
 int f=1,x=3%n;while(x!=1){x=x*3%n;++f;}assert(f==want_f&&f%2);int r=(n-1)/f;
 int g=2;for(;;++g){int k=1,y=g%n;while(y!=1){y=int(1LL*y*g%n);++k;}if(k==n-1)break;}
 V A{0};std::vector<V>C{{0}};V I(n,-1);I[0]=0;int a=1;
 for(int i=1;i<=r;++i){A.push_back(a);V c;int b=a;for(int j=0;j<f;++j){assert(I[b]==-1);I[b]=i;c.push_back(b);b=b*3%n;}assert(b==a);C.push_back(c);a=int(1LL*a*g%n);}
 assert(std::find(I.begin(),I.end(),-1)==I.end());
 int inv=n%3;assert(inv);V e(r+1,mod(-inv));e[0]=mod(e[0]+1);V p;
 std::vector<std::vector<V>> Ms;
 for(int i=1;i<=r;++i){std::vector<V>M(r+1,V(r+1));for(int j=0;j<=r;++j)for(int b:C[i])++M[j][I[(A[j]-b+n)%n]];Ms.push_back(M);
  bool found=false;for(int v=0;v<3;++v){V z=matvec(M,e);for(int j=0;j<=r;++j)z[j]=mod(z[j]-v*e[j]);V w=matvec(M,z),en=e;for(int j=0;j<=r;++j)en[j]=mod(e[j]-w[j]+v*z[j]);
   if(std::any_of(en.begin(),en.end(),[](int u){return u!=0;})){e=en;p.push_back(v);found=true;break;}}
  assert(found);
 }
 assert(std::any_of(e.begin(),e.end(),[](int u){return u!=0;}));
 assert(mod(e[0]+f*std::accumulate(e.begin()+1,e.end(),0))==0);
 for(int i=0;i<r;++i){V z=matvec(Ms[i],e);for(int j=0;j<=r;++j)assert(z[j]==mod(p[i]*e[j]));}
 auto c=census(p,f%3);assert(c.upper==want_upper&&c.minweight==want_w);
 std::cout<<"n="<<n<<" f="<<f<<" g="<<g<<" period=";print(p);std::cout<<" eigen=";print(e);std::cout<<" upper="<<c.upper<<" min="<<c.minweight<<" witness="<<c.witness<<" signs=";print(c.signs);std::cout<<"\n";
 if(c.minweight==2){int m=c.witness;assert(wt(m)==2);int k=0;while(!(m>>k&1))++k;assert(m&(1<<((k+r/2)%r)));assert(c.upper==ipow(3,r/2));}
}
int main(){classify(10,1,200,6,543,4);classify(14,2,1568,24,8522,5);prime_example(431,43,523,4);prime_example(491,49,503,4);prime_example(1583,113,2453,3);prime_example(2843,203,2187,2);std::cout<<"PASS\n";}
