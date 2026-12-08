/* Exact enumeration of determinant-image holes modulo an anisotropic
   three-tensor. Independent literal matrix-contraction test and norm-circle
   Laurent-root criterion. g++ -O3 -march=native -std=c++17 -fopenmp
   -DPRIME=q triple_holes.cpp -o holes ; ./holes [sample_count, 0=full] [seed]
   Supports q=2,3,4,5,7,8,9,11,13 (FG arithmetic). */
#include "flattening_geometry.cpp"
#include <omp.h>
using namespace std;using U=uint64_t;using FG::q;using FG::F;
constexpr int Q=q*q;
struct Quad {
 int t=0,n=0;int a[Q][Q],m[Q][Q],neg[Q],bar[Q],norm[Q],iv[Q],tr[Q];
 vector<int> reps,torus;
 Quad(){bool found=false;for(int T=0;T<q&&!found;T++)for(int N=1;N<q;N++)if(!F.root[1][F.n[T]][N]){t=T;n=N;found=true;break;}assert(found);
 for(int x=0;x<Q;x++)for(int y=0;y<Q;y++){int a0=x%q,a1=x/q,b0=y%q,b1=y/q,k=F.m[a1][b1];a[x][y]=F.a[a0][b0]+q*F.a[a1][b1];m[x][y]=F.sub(F.m[a0][b0],F.m[n][k])+q*F.a[F.a[F.m[a0][b1]][F.m[a1][b0]]][F.m[t][k]];if(!a[x][y])neg[x]=y;if(m[x][y]==1)iv[x]=y;}
 for(int x=0;x<Q;x++){bar[x]=F.a[x%q][F.m[t][x/q]]+q*F.n[x/q];norm[x]=m[x][bar[x]];tr[x]=a[x][bar[x]];assert(norm[x]<q&&tr[x]<q&&(!x||norm[x]));if(norm[x]==1)torus.push_back(x);}
 assert(torus.size()==q+1);for(int k=0;k<q;k++)reps.push_back(q*k);
 }
 int sub(int x,int y)const{return a[x][neg[y]];}
}E;
int aniso[Q][q];
void setup(){for(int l=0;l<Q;l++)for(int n=0;n<q;n++){aniso[l][n]=1;for(int k=0;k<q;k++)if(E.norm[E.sub(l,k)]==n){aniso[l][n]=0;break;}}}
bool direct(int a,int b,int c,int d){for(int w:E.torus)if(!aniso[E.a[a][E.m[b][w]]][E.norm[E.a[c][E.m[d][w]]]])return false;return true;}
bool algebra(int a,int b,int c,int d){if(!b)return (!c||!d)&&aniso[a][F.a[E.norm[c]][E.norm[d]]];int prod=E.m[d][E.bar[c]],u=E.m[prod][E.iv[b]];if(E.tr[u])return false;int beta=E.a[a][u];if(F.a[E.norm[c]][E.norm[d]]!=F.sub(E.norm[a],E.norm[beta]))return false;for(int w:E.torus){int z=E.a[beta][E.m[b][w]];if(z<q)return false;}return true;}
int main(int argc,char**argv){setup();U total=U(q)*Q*Q*Q,n=argc>1?stoull(argv[1]):0,seed=argc>2?stoull(argv[2]):20261208;bool sampled=n>0;if(!sampled)n=total;U win=0,w0=0,w1=0,bad=0,r2=0,r3=0,r4=0,rankbad=0;double st=omp_get_wtime();
#pragma omp parallel for reduction(+:win,w0,w1,bad,r2,r3,r4,rankbad) schedule(static)
 for(U i=0;i<n;i++){U x=i;if(sampled){x+=seed+0x9e3779b97f4a7c15ull;x=(x^(x>>30))*0xbf58476d1ce4e5b9ull;x=(x^(x>>27))*0x94d049bb133111ebull;x=(x^(x>>31))%total;}int a=E.reps[x%q];x/=q;int b=x%Q;x/=Q;int c=x%Q;int d=x/Q;bool h=direct(a,b,c,d),j=algebra(a,b,c,d);if(h!=j)bad++;if(h){win++;if(b)w1++;else w0++;
 int pred=(!c&&!d)?2:E.norm[c]==E.norm[d]?3:4;FG::Mat T{};
 for(int zi=0;zi<2;zi++)for(int xi=0;xi<2;xi++){int z=zi?q:1,xx=xi?q:1;int v0=E.m[z][xx],v1=E.a[E.m[E.a[E.m[a][z]][E.m[b][E.bar[z]]]][xx]][E.m[E.a[E.m[c][z]][E.m[d][E.bar[z]]]][E.bar[xx]]];
 T[2*xi][zi]=v0%q;T[2*xi+1][zi]=v0/q;T[2*xi][zi+2]=v1%q;T[2*xi+1][zi+2]=v1/q;}
 int rr=FG::rank(T);rankbad+=(rr!=pred);r2+=rr==2;r3+=rr==3;r4+=rr==4;
 }}
 U predicted=U(q-1)+U(q*q-1)*q*(q-2)*(q-2)/2;
 U pred2=U(q-1)+U(q*q-1)*(q-2)/2,pred3=U(q*q-1)*(q+1)*(q-2-q%2)/2;
 cout<<"q="<<q<<" count="<<n<<" full="<<!sampled<<" holes="<<win<<" b0="<<w0<<" b1="<<w1<<" predicted="<<predicted<<" ranks="<<r2<<","<<r3<<","<<r4<<" rankbad="<<rankbad<<" mismatch="<<bad<<" seconds="<<omp_get_wtime()-st<<"\n";assert(!bad&&!rankbad&&(sampled||(win==predicted&&r2==pred2&&r3==pred3&&r4==win-r2-r3)));}
