#include <iostream>
#include <vector>
#include <queue>
#include <cstdint>
#include <cstdlib>
using namespace std;
int H,T; unsigned P,N; int a[20],b[20];
bool ok(int k) { k&=3; return k==1||k==2; }
template<class F> void rec(int j,int X,int z,int bn,int dn,F &f){
 if(j==0){f((bn*P+dn)*4+z);return;}
 int p=a[j]-b[j];
 for(int dd=0;dd<4;dd++){
   int c=b[j]-dd, X0=X-p+c;
   if(ok(2*X0*(b[j]-b[j-1])-c*c-(a[j-1]-b[j-1])*(a[j-1]-b[j-1])))
     rec(j-1,X0,z,bn,dn|(dd<<(2*(j-1))),f);
 }
}
template<class F> void outgoing(unsigned id,F f){
 int z=id%4; unsigned bn=(id/4)%P, an=(id/4)/P;
 for(int j=1;j<=T;j++) {a[j]=(an>>(2*(j-1)))&3;b[j]=(bn>>(2*(j-1)))&3;}
 int p=a[T]-b[T];
 for(int w=0;w<4;w++){
   int X=z-w;
   if(ok(X*(z+w-2*b[T])-p*p))rec(T,X,w,bn,0,f);
 }
}
int main(int argc,char**argv){
 int maxh=argc==2?atoi(argv[1]):5;
 if(maxh<2||maxh>6)return 2;
 for(H=2;H<=maxh;H++){
 T=H-1;P=1u<<(2*T);N=P*P*4;
 vector<unsigned> indeg(N),dist(N);uint64_t edges=0;
 for(unsigned i=0;i<N;i++)outgoing(i,[&](unsigned j){indeg[j]++;edges++;});
 queue<unsigned> q;for(unsigned i=0;i<N;i++)if(!indeg[i])q.push(i);unsigned removed=0,maxd=0;
 while(!q.empty()) {unsigned i=q.front();q.pop();removed++;maxd=max(maxd,dist[i]);outgoing(i,[&](unsigned j){dist[j]=max(dist[j],dist[i]+1);if(!--indeg[j])q.push(j);});}
 cout<<H<<" states "<<N<<" edges "<<edges<<" nonremoved "<<N-removed<<" max path "<<maxd<<endl;
 if(removed!=N||maxd!=1)return 1;
 }}
