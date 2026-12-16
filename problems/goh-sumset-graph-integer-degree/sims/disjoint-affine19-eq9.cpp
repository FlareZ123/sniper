#include <algorithm>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <vector>
using namespace std;using I=long long;
int q,n,num,den;vector<int> divs,L;vector<pair<int,int>> pairs,parpairs;
I nodes=0,leaves=0,rows=0;int mode=0;
int cd(int a,int b){return (a+b-1)/b;}
int xlb(int b,int j){return j==1?2*b-1:(2*cd(b+1,j)-1)*j;}
int ylb(int b,int c,int k){return k==1?b+c-1:max(b+c-(k==2),(cd(b+1,k)+cd(c,k)-1)*k);}
int lb(int b,int c,vector<pair<int,int>> const& ps){int s=q+1;for(auto [j,k]:ps)s=min(s,xlb(b,j)+ylb(b,c,k));return s;}
int maxb(int c,int s,int mode){int a=0,b=min(q-c,(s-c+1)/2);auto const& ps=mode==2?parpairs:pairs;while(a<b){int m=(a+b+1)/2;if(lb(m,c,ps)<=s)a=m;else b=m-1;}return a;}
I product(int B,int T,int H,int a,int d){I ans=0;vector<int> cand={0,B,(d*(H-T))/a,(d*(H-T))/a+1,(d*H)/(2*a),(d*H)/(2*a)+1};for(int b:cand){b=max(0,min(B,b));ans=max(ans,(I)b*max(0,min(d*T,d*H-a*b)));}return ans;}
int tbound(int c,int u,int l){int t=min(c-1,u);if(l>1)t=min(t,(u+c*(c-1)/(l-1))/2);return t;}
bool safe(int c0,int c1,int s0,int s1){if((I)den*c1<2LL*num||s1<=c0)return true;int B=maxb(c0,s1,mode);if(B<1)return true;int T=min(c1-1,q-s0);if(T<1)return true;
 if(mode==0){T=tbound(c1,q-s0,L[c0]);return (I)den*B*T<(I)num*s0;}
 if(mode==1)return (I)den*product(B,T,n-c0+2*(n/19),3,2)<2LL*num*s0;
 return (I)den*product(B,T,n+n/19,2,1)<(I)num*s0;
}
void check(int c,int s){int B=maxb(c,s,mode);int T=min(c-1,q-s);if(mode==0)T=tbound(c,q-s,L[c]);if(T<1)return;int b0=(num*s+(I)den*T-1)/((I)den*T);for(int b=b0;b<=B;b++){
 int t=T;if(mode==1)t=min(t,n-c-(3*b+1)/2+2*(n/19));if(mode==2){int mx=-1;for(auto [j,k]:parpairs){int xx=xlb(b,j),yy=ylb(b,c,k);if(xx+yy<=s)mx=max(mx,n-xx);}t=min(t,mx);}if(t<1||(I)den*b*t<(I)num*s)continue;
 int req=(num*s+(I)den*b-1)/((I)den*b);
 // Least-counterexample restrictions established in Agent 9 affine-growth note.
 int ell=s-2*b-c+1;
 if(19*b<=q||ell<1||ell>=b-1||ell>=t-1)continue;
 req=max(req,ell+2);if(req>t)continue;
 rows++;printf("%d %d %d %d %d %d %d\n",q,mode,b,c,s,req,t);
 }}
void visit(int c0,int c1,int s0,int s1){nodes++;if(safe(c0,c1,s0,s1)){leaves++;return;}if(c0==c1&&s0==s1){check(c0,s0);leaves++;return;}if(c1-c0>=s1-s0){int m=(c0+c1)/2;visit(c0,m,s0,s1);visit(m+1,c1,s0,s1);}else{int m=(s0+s1)/2;visit(c0,c1,s0,m);visit(c0,c1,m+1,s1);}}
int main(int argc,char**argv){int limit=argc>1?atoi(argv[1]):1000;int start=argc>2?atoi(argv[2]):20;assert(20<=start&&start<limit&&limit<=10000);for(q=start;q<limit;q++){if(q%19||q%4==0||gcd(q,255255)!=1)continue;n=q/2;num=q%19==0?12*q-57:72*q-209;den=q%19==0?209:1254;divs.clear();for(int j=1;j<=q;j++)if(q%j==0)divs.push_back(j);if(divs.size()==2)continue;pairs.clear();parpairs.clear();for(int j:divs)if(2*j<q)for(int k:divs)if(2*k<q&&(I)j*k<=q){pairs.emplace_back(j,k);if(q%2==0&&n%j==0&&n%k==0&&(I)j*k<=n)parpairs.emplace_back(j,k);}
 L.assign(q,q);for(int c=1;c<q;c++)for(int j:divs)if(2*j!=q)L[c]=min(L[c],(2*cd(c,j)-1)*j);
 for(mode=0;mode<(q%2?1:3);mode++){int top=(mode==0?q-1:n);visit(1,top,1,q-1);}
 if(q%100==1)fprintf(stderr,"q=%d nodes=%lld leaves=%lld rows=%lld\n",q,nodes,leaves,rows);
 }fprintf(stderr,"FINAL nodes=%lld leaves=%lld rows=%lld\n",nodes,leaves,rows);assert(rows==0);}
