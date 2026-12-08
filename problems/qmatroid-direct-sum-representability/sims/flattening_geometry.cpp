/* Exact determinant-tensor recognition by split members of a quadratic pencil.
   Generic finite-field arithmetic: compile -DPRIME=3,5,7 (prime fields),
   or -DPRIME=4,8,9,16,25,27 (extension fields).
   This header has no dependency on the principal-minor enumeration. */
#pragma once
#include <bits/stdc++.h>
#ifndef PRIME
#define PRIME 3
#endif
namespace FG {
constexpr int q=PRIME;
constexpr int p=q==4||q==8||q==16?2:q==9||q==27?3:q==25?5:q;
constexpr int e=q==4||q==9||q==25?2:q==8||q==27?3:q==16?4:1;
// For q=4,8,9,16,25,27 respectively: x^2+x+1, x^3+x+1, x^2+1, x^4+x+1, x^2+2, x^3+2*x+2.
constexpr int modulus=q==4?3:q==8?3:q==9?1:q==16?3:q==25?2:q==27?8:0;
using Mat=std::array<std::array<int,4>,4>;
struct FF{
 int a[q][q],m[q][q],n[q],iv[q],root[q][q][q];
 FF(){for(int x=0;x<q;x++)for(int y=0;y<q;y++){
   if(e==1){a[x][y]=(x+y)%p;m[x][y]=x*y%p;continue;}
   int xx[4]={},yy[4]={},z[7]={},v=x,w=y,t=1;for(int i=0;i<e;i++){xx[i]=v%p;yy[i]=w%p;v/=p;w/=p;;}
   int sum=0;for(int i=0;i<e;i++){sum+=t*((xx[i]+yy[i])%p);t*=p;for(int j=0;j<e;j++)z[i+j]+=xx[i]*yy[j];}
   for(int i=2*e-2;i>=e;i--){int c=z[i]%p,b=modulus;for(int j=0;j<e;j++){z[i-e+j]=(z[i-e+j]+p*p-c*(b%p))%p;b/=p;}}
   int prod=0;t=1;for(int i=0;i<e;i++)prod+=t*(z[i]%p),t*=p;a[x][y]=sum;m[x][y]=prod;
  }for(int x=0;x<q;x++)for(int y=0;y<q;y++){if(a[x][y]==0)n[x]=y;if(m[x][y]==1)iv[x]=y;}
  for(int A=0;A<q;A++)for(int B=0;B<q;B++)for(int C=0;C<q;C++){int mask=0;for(int x=0;x<q;x++)if(a[a[m[A][m[x][x]]][m[B][x]]][C]==0)mask|=1<<x;root[A][B][C]=mask;}
  for(int x=1;x<q;x++)assert(m[x][iv[x]]==1);
 }
 int sub(int x,int y)const{return a[x][n[y]];}int mul3(int x,int y,int z)const{return m[m[x][y]][z];}
 int det(int a0,int b,int c,int d)const{return sub(m[a0][d],m[b][c]);}
};
inline const FF F{};
inline int rank(Mat A){int r=0;for(int j=0;j<4;j++){int k=r;while(k<4&&!A[k][j])k++;if(k==4)continue;std::swap(A[r],A[k]);int d=F.iv[A[r][j]];for(int i=r+1;i<4;i++)if(A[i][j]){int s=F.m[d][A[i][j]];for(int l=j+1;l<4;l++)A[i][l]=F.sub(A[i][l],F.m[s][A[r][l]]);A[i][j]=0;}r++;}return r;}
inline int det4(const Mat&A){int v=0;for(int j=0;j<4;j++){int t[3],k=0;for(int i=0;i<4;i++)if(i!=j)t[k++]=i;int d=F.a[F.sub(F.m[A[1][t[0]]][F.det(A[2][t[1]],A[2][t[2]],A[3][t[1]],A[3][t[2]])],F.m[A[1][t[1]]][F.det(A[2][t[0]],A[2][t[2]],A[3][t[0]],A[3][t[2]])])][F.m[A[1][t[2]]][F.det(A[2][t[0]],A[2][t[1]],A[3][t[0]],A[3][t[1]])]];int z=F.m[A[0][j]][d];v=j&1?F.sub(v,z):F.a[v][z];}return v;}
inline Mat transpose(const Mat&A){Mat B{};for(int i=0;i<4;i++)for(int j=0;j<4;j++)B[i][j]=A[j][i];return B;}
// Coefficients of Q(x)=det(reshape(T*x)): diagonal and mixed terms.
inline Mat quad(const Mat&T){Mat A{};for(int i=0;i<4;i++){A[i][i]=F.det(T[0][i],T[1][i],T[2][i],T[3][i]);for(int j=0;j<i;j++)A[i][j]=A[j][i]=F.a[F.det(T[0][i],T[1][i],T[2][j],T[3][j])][F.det(T[0][j],T[1][j],T[2][i],T[3][i])];}return A;}
// Does a quadratic form factor as two F-linear forms?  If a nonzero
// square coefficient exists, use a root pair and solve uniquely for
// the other coefficients, or a repeated root (polar rank-one case).
inline bool factors(const Mat&A){int i=0;while(i<4&&!A[i][i])i++;if(i==4){ // all diagonals zero: linear factors must have disjoint support
 int a=0,b=0;bool nz=false;for(int j=0;j<4;j++)for(int k=j+1;k<4;k++)if(A[j][k]){a=j;b=k;nz=true;break;}if(!nz)return true;
 // Normalize l_a=1, r_b=A_ab.  Each other index belongs to either support (or neither).
 int L[4]={},R[4]={};L[a]=1;R[b]=A[a][b];int ib=F.iv[R[b]];for(int j=0;j<4;j++)if(j!=a&&j!=b){L[j]=F.m[A[b][j]][ib];R[j]=A[a][j];if(L[j]&&R[j])return false;}
 for(int j=0;j<4;j++)for(int k=j+1;k<4;k++)if(F.a[F.m[L[j]][R[k]]][F.m[L[k]][R[j]]]!=A[j][k])return false;return true;
 }
 // l_i=1, r_i=d, with r_j=A_ij-d*l_j.  The diagonal equations give
 // d*l_j^2-A_ij*l_j+A_jj=0; check at most 2^3 combinations.
 int d=A[i][i],js[3],mask[3],n=0;for(int j=0;j<4;j++)if(j!=i){js[n]=j;mask[n]=F.root[d][F.n[A[i][j]]][A[j][j]];if(!mask[n])return false;n++;}
 for(int u=mask[0];u;u&=u-1){int l0=__builtin_ctz(u),r0=F.sub(A[i][js[0]],F.m[d][l0]);for(int v=mask[1];v;v&=v-1){int l1=__builtin_ctz(v),r1=F.sub(A[i][js[1]],F.m[d][l1]);if(F.a[F.m[l0][r1]][F.m[l1][r0]]!=A[js[0]][js[1]])continue;for(int w=mask[2];w;w&=w-1){int l2=__builtin_ctz(w),r2=F.sub(A[i][js[2]],F.m[d][l2]);if(F.a[F.m[l0][r2]][F.m[l2][r0]]==A[js[0]][js[2]]&&F.a[F.m[l1][r2]][F.m[l2][r1]]==A[js[1]][js[2]])return true;}}}
 return false;
}
inline bool nonzeroLambda(Mat A){ // test det(T*x)-lambda*det(x), lambda != 0
 // Any diagonal d_i !=0 provides a quadratic root constraint on the
 // partner pair j,k: two binary restrictions must simultaneously split.
 // Instead of q trials, intersect precomputed lambda masks for 3x3 minors
 // of the polar matrix in odd characteristic.  In char 2 use all lambdas.
 int mask=(1<<q)-2;
 if constexpr(p!=2){int i=0;while(i<4&&!A[i][i])i++;if(i<4){int j=i==0||i==3?1:0,k=3-j;int a=F.a[A[j][j]][A[j][j]],b=F.a[A[k][k]][A[k][k]],c=F.a[A[i][i]][A[i][i]],u=A[j][k],v=A[j][i],w=A[k][i];int sg=j==0?1:F.n[1];
   // polar minor det as function of u-lambda*sg
   int AA=F.n[c],BB=F.a[F.m[w][v]][F.m[w][v]],CC=F.sub(F.mul3(a,b,c),F.a[F.mul3(a,w,w)][F.mul3(b,v,v)]);
   int roots=F.root[AA][BB][CC];mask=0;for(int z=roots;z;z&=z-1){int x=__builtin_ctz(z),l=F.m[F.sub(u,x)][sg];if(l)mask|=1<<l;}
 }}
 for(int z=mask;z;z&=z-1){int l=__builtin_ctz(z);Mat B=A;B[0][3]=B[3][0]=F.sub(B[0][3],l);B[1][2]=B[2][1]=F.a[B[1][2]][l];if(factors(B))return true;}return false;
}
inline int d2(const std::array<int,4>&x){return F.det(x[0],x[1],x[2],x[3]);}
inline bool pencilSingular(const Mat&A){std::array<int,4> u{},v{};int j=0;while(j<4&&A[j]==u)j++;assert(j<4);u=A[j];int k=0;while(k<4&&!u[k])k++;assert(k<4);for(int i=j+1;i<4;i++){int a=F.m[A[i][k]][F.iv[u[k]]];v=A[i];for(int l=0;l<4;l++)v[l]=F.sub(v[l],F.m[a][u[l]]);if(v!=std::array<int,4>{})break;}assert((v!=std::array<int,4>{}));if(!d2(u)||!d2(v))return true;for(int a=1;a<q;a++){auto w=v;for(int j=0;j<4;j++)w[j]=F.a[w[j]][F.m[a][u[j]]];if(!d2(w))return true;}return false;}
inline bool real(const Mat&T){Mat A=quad(T);if(nonzeroLambda(A))return true;if(det4(T))return false;int r=rank(T);if(r<=1)return r==1;if(r==2)return pencilSingular(T)&&pencilSingular(transpose(T));return factors(A)&&factors(quad(transpose(T)));}
}
