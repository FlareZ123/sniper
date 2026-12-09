#include <algorithm>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <vector>
using namespace std;using I=long long;
int q,n;vector<int> divs,L;vector<pair<int,int>> pairs,parpairs;
I nodes=0,leaves=0,rows=0,afterCC=0,afterMix=0;int mode=0;
int cd(int a,int b){return (a+b-1)/b;}
int lb1(int a,int b){int x=q;for(int j:divs)x=min(x,(cd(a,j)+cd(b,j)-1)*j);return x;}
// Pollard (prime); Kneser (k=1); Grynkiewicz-Wang Theorem 1.8,
// Proposition 2.1 (general group): minimize over structural alternatives.
int truncLB(int a,int b,int k){
 assert(k>=1&&k<=min(a,b));
 if(divs.size()==2)return k*min(q,a+b-k);
 if(k==1)return lb1(a,b);
 int ans=k*(a+b)-(4*k*k-2*k)/3;
 for(int j:divs){if(j<=k)continue;int r=cd(a-k+1,j),w=cd(b-k+1,j);
  int d=max(0,a-r*j)+max(0,b-w*j),rho=(r+w)*j-a-b+d;
  if(d>=k||j-rho<=k||(r+w-1)*j>q)continue;
  ans=min(ans,max(k*(a+b)-k*k-(k-d)*(j-rho-k),k*(r+w-1)*j));
 }return max(0,ans);
}
bool eliminate(int b,int c,int s,int req){
 int u=q-s,g=c-req;
 for(int k=1;k<=c;k++)if(truncLB(c,c,k)-k*u>c*g)return true;
 afterCC++;
 int D=lb1(b,b);if(2*req-u>g)D=max(D,lb1(c,c));
 for(int k=1;k<=min(b,c);k++)if(2LL*truncLB(b,c,k)>(I)max(k,2*g)*(q-D))return true;
 afterMix++;return false;
}
int lb(int b,int c,vector<pair<int,int>> const& ps){int s=q+1;for(auto [j,k]:ps)s=min(s,(2*cd(b,j)-1)*j+(cd(b,k)+cd(c,k)-1)*k);return s;}
int maxb(int c,int s,int mode){int a=0,b=min(q-c,(s-c+1)/2);if(mode==1)return b;auto const& ps=mode==0?pairs:parpairs;while(a<b){int m=(a+b+1)/2;if(lb(m,c,ps)<=s)a=m;else b=m-1;}return a;}
// max b*min(T, H - a*b/d) over real 0<=b<=B, using exact
// scaled upper bound (denominator d); integer b optimum is checked near
// the kink and quadratic vertex with floor/ceil, not a floating estimate.
I product(int B,int T,int H,int a,int d){I ans=0;vector<int> cand={0,B,(d*(H-T))/a,(d*(H-T))/a+1,(d*H)/(2*a),(d*H)/(2*a)+1};for(int b:cand){b=max(0,min(B,b));ans=max(ans,(I)b*max(0,min(d*T,d*H-a*b)));}return ans;}
int tbound(int c,int u,int l){int t=min(c-1,u);if(l>1)t=min(t,(u+c*(c-1)/(l-1))/2);return t;}
bool safe(int c0,int c1,int s0,int s1){if(c1*17<=2*q||s1<=c0)return true;int B=maxb(c0,s1,mode);if(B<1)return true;int T=min(c1-1,q-s0);if(T<1)return true;
 if(mode==0){T=tbound(c1,q-s0,L[c0]);return 17LL*B*T<(I)q*s0;}
 if(mode==1)return 17*product(B,T,n-c0+2*(n/17),3,2)<2LL*q*s0;
 return 17*product(B,T,n+n/17,2,1)<(I)q*s0;
}
void check(int c,int s){int B=maxb(c,s,mode);int T=min(c-1,q-s);if(mode==0)T=tbound(c,q-s,L[c]);if(T<1)return;int b0=cd(q*s,17*T);for(int b=b0;b<=B;b++){
 int t=T;if(mode==1)t=min(t,n-c-(3*b+1)/2+2*(n/17));if(mode==2){int mx=-1;for(auto [j,k]:parpairs){int xx=(2*cd(b,j)-1)*j,yy=(cd(b,k)+cd(c,k)-1)*k;if(xx+yy<=s)mx=max(mx,n-xx);}t=min(t,mx);}if(t<1||17LL*b*t<(I)q*s)continue;
 int req=cd(q*s,17*b);rows++;if(eliminate(b,c,s,req))continue;printf("%d %d %d %d %d %d %d\n",q,mode,b,c,s,req,t);
 }}
void visit(int c0,int c1,int s0,int s1){nodes++;if(safe(c0,c1,s0,s1)){leaves++;return;}if(c0==c1&&s0==s1){check(c0,s0);leaves++;return;}if(c1-c0>=s1-s0){int m=(c0+c1)/2;visit(c0,m,s0,s1);visit(m+1,c1,s0,s1);}else{int m=(s0+s1)/2;visit(c0,c1,s0,m);visit(c0,c1,m+1,s1);}}
int main(int argc,char**argv){int limit=argc>1?atoi(argv[1]):5000;assert(3<=limit&&limit<=5000);for(q=3;q<limit;q++){if(q%4==0||gcd(q,15015)!=1)continue;n=q/2;divs.clear();for(int j=1;j<=q;j++)if(q%j==0)divs.push_back(j);pairs.clear();parpairs.clear();for(int j:divs)if(2*j<q)for(int k:divs)if(2*k<q&&(I)j*k<=q){pairs.emplace_back(j,k);if(q%2==0&&n%j==0&&n%k==0&&(I)j*k<=n)parpairs.emplace_back(j,k);}
 L.assign(q,q);for(int c=1;c<q;c++)for(int j:divs)if(2*j!=q)L[c]=min(L[c],(2*cd(c,j)-1)*j);
 for(mode=0;mode<(q%2?1:3);mode++){int top=(mode==0?q-1:n);visit(1,top,1,q-1);}
 if(q%100==1)fprintf(stderr,"q=%d nodes=%lld leaves=%lld rows=%lld\n",q,nodes,leaves,rows);
 }fprintf(stderr,"FINAL nodes=%lld leaves=%lld rows=%lld afterCC=%lld afterMix=%lld\n",nodes,leaves,rows,afterCC,afterMix);assert(afterMix==0);}
