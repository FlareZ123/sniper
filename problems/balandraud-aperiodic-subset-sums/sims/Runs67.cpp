// A67: exhaustive local three-run census for the ternary valid-triangle gap.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using ll=long long;
struct Run {int i,j,l;};
struct Seg {int j,a,b;bool operator<(const Seg&z)const{return j<z.j||(j==z.j&&a<z.a);}};
int mod(int x,int h){int t=x%h;return t<0?t+h:t;}
struct Group{
 int h,q,c,n;
 Group(int H,int Q,int C):h(H),q(Q),c(C),n(H*Q){}
 int add(int a,int b)const{int j=a/h+b/h,i=a%h+b%h;if(j>=q){j-=q;i+=c;}return j*h+i%h;}
 int neg(int a)const{int j=a/h,i=a%h;return j?(q-j)*h+mod(-i-c,h):mod(-i,h);}
 int elem(int i,int j)const{return j*h+mod(i,h);}
 Run sum(Run a,Run b)const{int j=a.j+b.j,i=a.i+b.i;if(j>=q){j-=q;i+=c;}return{mod(i,h),j,min(h,a.l+b.l-1)};}
 int cardinal(const Run*rs,int k)const{Seg z[16];int v=0;for(int a=0;a<k;++a){int i=mod(rs[a].i,h),j=rs[a].j,l=rs[a].l;if(i+l<=h)z[v++]={j,i,i+l};else{z[v++]={j,i,h};z[v++]={j,0,i+l-h};}}sort(z,z+v);int s=0,j=-1,b=0;for(int a=0;a<v;++a){if(z[a].j!=j){j=z[a].j;b=0;}s+=max(0,z[a].b-max(b,z[a].a));b=max(b,z[a].b);}return s;}
 int doubling(const Run*rs,int k)const{Run d[6];int t=0;for(int i=0;i<k;++i)for(int j=i;j<k;++j)d[t++]=sum(rs[i],rs[j]);return cardinal(d,t);}
 int span(const vector<int>&w,int mask)const{int g=n;for(int i=0;i<int(w.size());++i)if(mask>>i&1){int a=w[i]%h,b=w[i]/h;g=gcd(g,h*b);g=gcd(g,abs(q*a+c*b));for(int j=0;j<i;++j)if(mask>>j&1)g=gcd(g,abs(a*(w[j]/h)-b*(w[j]%h)));}return n/g;}
 int support(const vector<int>&w,int mask)const{vector<uint8_t>a(n);a[0]=1;vector<int>v{0};for(int i=0;i<int(w.size());++i)if(mask>>i&1){int len=v.size();for(int j=0;j<len;++j){int x=add(v[j],w[i]);if(!a[x]){a[x]=1;v.push_back(x);}}}return v.size();}
};
ll shapes=0,doubles=0,injective=0,weak=0,invalid=0,hits=0;
void test(const Group&G,Run*rs,int k,int s){++shapes;if(G.cardinal(rs,k)!=2*s+1)return;if(G.doubling(rs,k)>4*s+3)return;++doubles;vector<uint8_t>A(G.n);for(int i=0;i<k;++i)for(int j=0;j<rs[i].l;++j)A[G.elem(rs[i].i+j,rs[i].j)]=1;int t=-1;if(G.n%2==0){for(int x=1;x<G.n;++x)if(G.add(x,x)==0){assert(t<0);t=x;}assert(t>0);if(A[t])return;int pairs=0;for(int x=0;x<G.n;++x)if(A[x]&&A[G.add(x,t)]&&x<G.add(x,t)){if(G.neg(x)!=G.add(x,t)||++pairs>1)return;}}
 ++injective;vector<int>w;for(int x=1;x<G.n;++x)if(A[x]){int y=G.neg(x);assert(A[y]);if(x<y)w.push_back(x);}assert(int(w.size())==s);int mask=(1<<s)-1;assert(G.span(w,mask)==G.n);int b=G.support(w,mask);if(b>s*(s+1)/2)return;++weak;
 for(int x:w)if(G.add(G.add(x,x),x)==0){++invalid;return;}
 for(int sub=1;sub<=mask;++sub){int h=G.span(w,sub);if(2*G.support(w,sub)>h){++invalid;return;}}
 ++hits;cout<<"HIT "<<s<<" "<<G.n<<" "<<G.h<<" "<<G.q<<" "<<G.c<<" "<<b<<"\n";
}
int main(int argc,char**argv){int maxn=argc>1?stoi(argv[1]):1536;for(int s=4;s<=14;++s)for(int n=s*(s+1);n<=maxn;++n){if(n%3!=0)continue; // all ternary spans; ternary-free spans handled by A11
 if(n%2&& (s%2==0||2*s*s+3*s<=2*n+5))continue;
 for(int h=2;h<=n;++h)if(n%h==0){int q=n/h;if(q>=4&&h<=s+1)continue;
 for(int r=0;r<s;++r){int l=s-r;if(2*r+1>=h||l>=h)continue;for(int c=0;c<h;++c){if(n%2==0&&gcd(gcd(h,q),c)%2==0)continue;Group G(h,q,c);Run rs[3]={{-r,0,2*r+1},{q==1?c:0,q==1?0:1,l},{q==1?-c-l+1:-c-l+1,q==1?0:q-1,l}};
 test(G,rs,3,s);
 if(q<=2&&2*l<h&&mod((q==1?2*c:c)+2*l-1,h)==0){rs[1].l=2*l;test(G,rs,2,s);}
 }
 }
 }
 }
 cout<<"shapes="<<shapes<<" double="<<doubles<<" Tfiltered="<<injective<<" weak="<<weak<<" invalid="<<invalid<<" hits="<<hits<<"\n";return hits!=0;}
