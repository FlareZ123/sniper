// Exact diagnostic of the one-unit, unit-gap minimal-triple theorem.
// C++17; default C<=350; distinguished triple witnesses, deduplicated.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using V=vector<int>;using Key=array<int,6>;using LL=long long;using I=__int128_t;
bool rep2(int a,int b,int n){if(n<0)return false;int g=gcd(a,b);if(n%g)return false;a/=g;b/=g;n/=g;if(a>b)swap(a,b);for(int i=0;i<a&&i*b<=n;++i)if((n-i*b)%a==0)return true;return false;}
bool rep3(int a,int b,int c,int n){for(int i=0;i*c<=n;++i)if(rep2(a,b,n-i*c))return true;return false;}
bool regular(int C,const V&w,const vector<V>&divs){for(int x:w)for(int e:divs[x]){int l=0,r=0;for(int z:w){l+=z%e==0;r+=(C-z)%e==0;}if(l>r)return false;}return true;}
bool no_pair(int C,const V&w){for(int i=0;i<int(w.size());++i)for(int j=i+1;j<int(w.size());++j){int k=0;for(int z:w)k+=rep2(w[i],w[j],C-z);if(k<2)return false;}return true;}
LL coeffs(int C,const V&w){int T=(int(w.size())*C-2*accumulate(w.begin(),w.end(),0))/2;assert(T>=0);vector<I>f(T+1);f[0]=1;for(int z:w)for(int i=z;i<=T;++i)f[i]+=f[i-z];for(int z:w)for(int i=T;i>=C-z;--i)f[i]-=f[i-(C-z)];for(I x:f)assert(x>=0);return T+1;}
// All nonunit subsets of a transformed quotient; one unit denominator is
// implicit, and the numerator vector contains its extra label M.
LL check_c2(const V&w,const V&n){assert(n.size()==w.size()+1);int top=*max_element(n.begin(),n.end());LL count=0;for(int mask=1;mask<(1<<w.size());++mask){vector<bool>s(top+1);s[0]=true;for(int j=0;j<int(w.size());++j)if(mask>>j&1)for(int i=w[j];i<=top;++i)s[i]=s[i]||s[i-w[j]];int got=0;for(int x:n)got+=s[x];assert(got>=__builtin_popcount(unsigned(mask)));++count;}return count;}
struct Stats{LL coeff=0,c2=0,translations=0;map<string,LL> branch;};
void verify(int C,int a,int b,int c,int u,int v,const vector<V>&divs,Stats&out){
  int X=C-u,Y=C-v,M=C-1,A=C-a,B=C-b,D=C-c;
  int e=gcd(gcd(a,b),c),L=lcm(a,b),F=L+Y-a-b-c,K=X+C-a-b;
  V w={1,a,b,c,u,v};out.coeff+=coeffs(C,w);
  assert(X%a==0&&X%b==0&&Y%c==0);
  if(e>1&&C%e==0){V core={a,b,c,u,v};assert(regular(C,core,divs)&&no_pair(C,core));++out.branch["scaled regular five-core"];return;}
  assert(M%e==0&&u%e==1%e&&v%e==1%e&&F%e==0);
  auto inS=[&](int n){return rep3(a,b,c,n);};
  auto trans=[&](int n){assert(inS(n));++out.translations;};
  // Correct the unit coordinate by one only on an internal-box wrap.
  auto internal_cycle=[&](int W,int w0,int T){assert(T%w0==0);trans(W-w0);trans(W-w0+T-1);trans(W-w0+T-1+M);};
  auto M_cycle=[&](int W,int w0){assert(M%w0==0);trans(W-w0);trans(W-w0+M);};
  auto unit_cycle=[&](int W){trans(W-1);trans(W-1+M);};
  auto window=[&](int W){assert(W+M>F&&W>C/2&&M>C/2);};
  auto chooseW=[&](int T,int w0){ // the two internal labels left after matching T
    int z[3]={a,b,c};for(int i=0;i<3;++i)if(C-z[i]==T){int r=z[(i+1)%3],s=z[(i+2)%3];if(rep2(r,s,C-w0-r))return C-r;assert(rep2(r,s,C-w0-s));return C-s;}assert(false);return 0;};
  int I0[3]={A,B,D};
  for(int i=0;i<3;++i)for(int j=0;j<3;++j)if(i!=j&&I0[i]%u==0&&I0[j]%v==0){window(I0[3-i-j]);++out.branch["distinct internal matches"];return;}
  for(int i=0;i<3;++i)if(I0[i]%u==0&&I0[i]%v==0){
    for(int j=0;j<3;++j)if(i!=j&&rep2(u,v,I0[j])){window(I0[3-i-j]);++out.branch["shared internal + internal represented"];return;}
    if(rep2(u,v,M)){int W=chooseW(I0[i],u);trans(W-u);trans(W-u+M);++out.branch["shared internal + unit gap represented"];return;}
  }
  auto core=[&](int x){return X%x==0||Y%x==0||A%x==0||B%x==0||D%x==0;};
  bool cu=core(u),cv=core(v),ou=X%u==0||Y%u==0,ov=X%v==0||Y%v==0;
  if(!cu){assert(M%u==0);for(int T:I0)if(T%v==0){M_cycle(chooseW(T,u),u);++out.branch["M-only + internal"];return;}}
  if(!cv){assert(M%v==0);for(int T:I0)if(T%u==0){M_cycle(chooseW(T,v),v);++out.branch["M-only + internal"];return;}}
  if(!cv){
    assert(M%v==0&&(ou||M%u==0));M_cycle(K,v);
    out.c2+=check_c2({a,b,c,u,v},{X,Y,D,X-a,X-b,M});
    ++out.branch[cu?"v M-only, u outside":"both M-only"];return;
  }
  if(!cu){
    assert(M%u==0&&ov);M_cycle(A,u);
    out.c2+=check_c2({a,b,c,u,v},{X,Y,A,B,Y-c,M});
    ++out.branch["u M-only, v outside"];return;
  }
  bool shared=rep2(u,v,X)&&rep2(u,v,Y);
  if((ov&&(ou||D%u==0))||(D%v==0&&(ou||(D%u==0&&shared)))){
    out.c2+=check_c2({a,b,c,u,v},{X,Y,D,X-a,X-b,M});
    if(D%v==0){internal_cycle(K,v,D);++out.branch["core split pair, v internal c"];}
    else{assert(ov);unit_cycle(K);out.c2+=check_c2({a,b,c,v},{K,X,Y,Y-c,M});++out.branch["core split pair, v outside"];}
    return;
  }
  if(ov&&(A%u==0||B%u==0)){
    if(A%u!=0){swap(a,b);swap(A,B);}
    internal_cycle(B,u,A);out.c2+=check_c2({a,b,c,u,v},{X,Y,A,B,Y-c,M});
    ++out.branch["core split c, u internal a/b"];return;
  }
  if((A%v==0&&(ou||(A%u==0&&shared)))||(B%v==0&&(ou||(B%u==0&&shared)))){
    if(!(A%v==0&&(ou||(A%u==0&&shared)))){swap(a,b);swap(A,B);}
    internal_cycle(D,v,A);out.c2+=check_c2({a,b,c,u,v},{X,Y,A,D,X-b,M});
    ++out.branch["core split b, v internal a/b"];return;
  }
  cerr<<"uncovered "<<C<<' '<<a<<' '<<b<<' '<<c<<' '<<u<<' '<<v<<'\n';assert(false);
}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):350;assert(5<=N&&N<=1000);vector<V>divs(N+1);for(int i=1;i<=N;++i)for(int j=i;j<=N;j+=i)divs[j].push_back(i);set<Key>cases;Stats out;LL orientations=0,primitive=0,scaled=0;for(int C=5;C<=N;++C){int M=C-1;for(int X=C/2+1;X<=C-2;++X){int u=C-X;for(int a:divs[X])if(a>1&&2*a<C)for(int b:divs[X])if(b>=a&&2*b<C){int g=gcd(a,b);for(int Y=(C/(2*g)+1)*g;Y<=C-2;Y+=g){if(2*Y<=C||!rep2(a,b,Y))continue;int v=C-Y;for(int c:divs[Y])if(c>1&&2*c<C){if(!rep2(a,c,X)||!rep2(b,c,X)||!rep2(a,c,Y)||!rep2(b,c,Y))continue;if(rep3(a,b,c,C)||rep3(a,b,c,M))continue;V w={1,a,b,c,u,v};if(!regular(C,w,divs)||!no_pair(C,w))continue;++orientations;array<int,3>t={a,b,c};sort(t.begin(),t.end());Key k={C,t[0],t[1],t[2],min(u,v),max(u,v)};if(!cases.insert(k).second)continue;if(gcd(g,c)==1)++primitive;else ++scaled;verify(C,a,b,c,u,v,divs,out);}}}}}
cout<<"C <= "<<N<<"; split orientations "<<orientations<<"; canonical distinguished triples "<<cases.size()<<"; gcd 1 "<<primitive<<"; gcd >1 "<<scaled<<'\n';for(auto[s,n]:out.branch)cout<<s<<": "<<n<<'\n';cout<<"direct coefficient checks "<<out.coeff<<"; transformed C2 subset checks "<<out.c2<<"; exact monoid-translation checks "<<out.translations<<'\n';}
