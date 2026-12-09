// Independent direct projective-point enumeration for q=3,5,7 (prime).
// Different arithmetic: polynomial convolution/reduction, no discriminants or affine masks.
#include <cassert>
#include <iostream>
#include <vector>
#include <numeric>
#include <array>
#include <cstdint>
#include <algorithm>
#include <omp.h>
using namespace std;
struct Field{int p,Q,N;array<int,4> f;vector<int>E,L;Field(int p):p(p),Q(p*p*p*p),N(Q-1){E.resize(N);L.resize(Q);bool ok=false;for(int z=Q-1;z>0&&!ok;--z){int w=z;for(int j=0;j<4;j++)f[j]=w%p,w/=p;if(!f[0])continue;int x=1,k=0;do{E[k++]=x;x=mul(x,p);}while(x&&x!=1&&k<N);ok=k==N&&x==1;}assert(ok);for(int i=0;i<N;i++)L[E[i]]=i;cerr<<"primitive polynomial (low coeffs)";for(int x:f)cerr<<" "<<x;cerr<<"\n";}
 int add(int a,int b)const{int s=0,z=1;for(int j=0;j<4;j++,z*=p){s+=((a%p+b%p)%p)*z;a/=p;b/=p;}return s;}
 int mul(int a,int b)const{int A[4],B[4],C[7]={};for(int i=0;i<4;i++){A[i]=a%p;a/=p;B[i]=b%p;b/=p;}for(int i=0;i<4;i++)for(int j=0;j<4;j++)C[i+j]=(C[i+j]+A[i]*B[j])%p;for(int i=6;i>=4;i--)for(int j=0;j<4;j++)C[i-4+j]=(C[i-4+j]+p-(C[i]*f[j])%p)%p;int v=0;for(int i=3;i>=0;i--)v=v*p+C[i];return v;}
 int trace(int a)const{int s=0,x=a;for(int j=0;j<4;j++){s=add(s,x);x=x?E[(1LL*L[x]*p)%N]:0;}assert(s<p);return s;}
};
int main(){omp_set_num_threads(min(4,omp_get_max_threads()));for(int q:{3,5,7}){Field F(q);int Q=F.Q,N=F.N,M=N/(q-1);vector<vector<uint8_t>> T[3];int ex=1;for(int d=0;d<3;d++){ex*=q;T[d].assign(Q,vector<uint8_t>(M));for(int a=1;a<Q;a++)for(int j=0;j<M;j++)T[d][a][j]=F.trace(F.E[(F.L[a]+1LL*j*(ex-1))%N]);}
 uint64_t count=0,survivors=0;int reps=gcd(q-1,4);for(int r=0;r<reps;r++){auto &v=T[0][F.E[r]];uint64_t total=0,good=0;
 #pragma omp parallel for reduction(+:total,good) schedule(dynamic,8)
 for(int b=0;b<Q;b++)for(int d=0;d<Q;d++){auto &u=T[1][b];auto &w=T[2][d];unsigned seen=0;for(int j=0;j<M;j++){seen|=1u<<((v[j]+u[j]+w[j])%q);if(seen==(1u<<q)-1)break;}total+=q;good+=q-__builtin_popcount(seen);}
 count+=total;survivors+=good;cout<<"q="<<q<<" rep="<<r<<" normalized tuples="<<total<<" zero-free="<<good<<endl;}
 cout<<"DIRECT q="<<q<<" tuples="<<count<<" exceptions="<<survivors<<endl;assert(!survivors);
 }}
