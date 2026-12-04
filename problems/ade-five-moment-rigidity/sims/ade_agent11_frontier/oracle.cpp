#include <vector>
#include <cmath>
#include <algorithm>
#include <limits>
#include <cassert>
using namespace std;
constexpr double inf=1e300;
struct Result{vector<double>val;vector<int>choice;};
Result dp(int n,int budget,const int*r,const double*w,const double*b){
 vector<double> old(budget+1,-inf),now(budget+1),used(budget+1);
 vector<int> choice((long long)n*(budget+1));old[0]=0;
 for(int i=0;i<n;++i){int k=r[i];now=old;fill(used.begin(),used.end(),-inf);int* ptr=choice.data()+i*(budget+1);
 for(int s=k;s<=budget;++s){double v=old[s-k]+w[i]+b[i],u=used[s-k]+w[i];int copies=1;
 if(u>v){v=u;copies=ptr[s-k]+1; /* ptr tracks used only until final max */}
 used[s]=v;ptr[s]=copies;}
 // ptr currently stores counts for all used states; reset to zero if old wins.
 for(int s=k;s<=budget;++s){if(used[s]>now[s]) now[s]=used[s];else ptr[s]=0;}
 old.swap(now);}
 return {move(old),move(choice)};
}
extern "C" double support(int n,int p,int q,const int*r,const double*wpos,const double*wneg,const double*bonus,int*cp,int*cq){
 auto a=dp(n,p,r,wpos,bonus),b=dp(n,q,r,wneg,bonus);
 double best=-inf;int sp=-1,sq=-1;
 for(int u=0;u<=min(p,q);++u){double x=a.val[p-u]+b.val[q-u];if(x>best){best=x;sp=p-u;sq=q-u;}}
 assert(sp>=0&&sq>=0&&best>-inf/2);
 for(int i=n-1;i>=0;--i){cp[i]=a.choice[(long long)i*(p+1)+sp];sp-=cp[i]*r[i];cq[i]=b.choice[(long long)i*(q+1)+sq];sq-=cq[i]*r[i];}assert(sp==0&&sq==0);
 return best;
}
extern "C" double support2(int np,int nq,int p,int q,const int*rp,const int*rq,const double*wp,const double*wq,const double*bp,const double*bq,int*cp,int*cq){
 auto a=dp(np,p,rp,wp,bp),b=dp(nq,q,rq,wq,bq);
 double best=-inf;int sp=-1,sq=-1;
 for(int u=0;u<=min(p,q);++u){double x=a.val[p-u]+b.val[q-u];if(x>best){best=x;sp=p-u;sq=q-u;}}
 if(sp<0||best<-inf/2)return -inf;
 for(int i=np-1;i>=0;--i){cp[i]=a.choice[(long long)i*(p+1)+sp];sp-=cp[i]*rp[i];}for(int i=nq-1;i>=0;--i){cq[i]=b.choice[(long long)i*(q+1)+sq];sq-=cq[i]*rq[i];}assert(sp==0&&sq==0);
 return best;
}
