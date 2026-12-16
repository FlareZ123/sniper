#define SEVEN_ALIGN_LIB
#include "SevenAlign.cpp"
// Exact exceptional first-jet compatibility and simple-root propagation.
using Small=vector<int>;
struct Basis{int n,r=0;vector<Small> R;vector<int> used;Basis(int n):n(n),R(n,Small(n)),used(n){}bool add(Small v){for(int i=0;i<n;i++)if(v[i]){if(used[i]){int z=v[i];for(int j=i;j<n;j++)v[j]=m(v[j]-z*R[i][j]);}else{int z=iv[v[i]];for(int j=i;j<n;j++)v[j]=m(v[j]*z);R[i]=v;used[i]=1;r++;return true;}}return false;}};
vector<Row> complement(const Jet& J){Basis T(VARS);for(int i=0;i<B;i++){int C[B][B]={};C[0][0]=1;int n=0;for(int k=0;k<B;k++)if(k!=i){for(int r=n+1;r>=1;r--)for(int s=0;s<=r;s++)C[r][s]=m(C[r][s]-x(J.s[k])*C[r-1][s]-(s?y(J.s[k])*C[r-1][s-1]:0));n++;}for(int vel=0;vel<2;vel++){Row v{};for(int z=0;z<VARS;z++){auto[j,h]=J.vars[z];if(h>=vel&&h-vel<=j-1)v[z]=m(-C[j-1][h-vel]);}for(int r=0;r<J.rank;r++){int f=0;for(int z=0;z<VARS;z++)f+=J.J[r][z]*v[z];assert(m(f)==0);}assert(T.add(Small(v.begin(),v.end())));}}assert(T.r==2*B);vector<Row> C;for(auto v:J.ker)if(T.add(Small(v.begin(),v.end())))C.push_back(v);assert((int)C.size()==VARS-J.rank-2*B);return C;}
// Derivative of coefficient [z^6 r s] of prod(1-z*l+r*q1+s*q2).
// Compute at seven distinct finite directions. Every coefficient has weighted degree 10.
struct Trace {
 Jet &J;
 vector<Row> Cbasis;
 int DLs[7][11][11]={};
 Basis T;
 using P=array<int,7>;
 array<P,3> A{};
 array<array<P,3>,3> Bp{};
 P C{};
 vector<array<int,35>> rows;
 Trace(Jet&J):J(J),Cbasis(complement(J)),T(Cbasis.size()){
 assert(Cbasis.size()<=7);
 for(int v=0;v<(int)Cbasis.size();v++){auto&W=Cbasis[v];for(int a=0;a<=10;a++)for(int b=0;b<=10-a;b++){
 int e=a+b,z=0;for(int k=0;k<35;k++){auto[j,h]=J.vars[k];if(e>=j&&b>=h&&b-h<=e-j)z+=W[k]*J.H[e-j][b-h];}DLs[v][a][b]=m(-e*m(z)*iv[bc[e][b]]);}}
 }
 void add(int d){
  int uq[7];for(int i=0;i<7;i++)uq[i]=m(x(J.s[i])+d*y(J.s[i]));
  C={};C[0]=1;for(int u:uq)for(int j=6;j>=1;j--)C[j]=m(C[j]-u*C[j-1]);
  for(int q=0;q<3;q++)for(int j=0;j<=6;j++){int z=0;for(int i=0;i<7;i++)z+=pw[x(J.s[i])][2-q]*pw[y(J.s[i])][q]*pw[uq[i]][j];A[q][j]=m(z);}
  for(int q=0;q<3;q++)for(int r=q;r<3;r++)for(int j=0;j<=6;j++){int z=0;for(int i=0;i<7;i++)z+=pw[x(J.s[i])][4-q-r]*pw[y(J.s[i])][q+r]*pw[uq[i]][j];Bp[q][r][j]=m((j+1)*z);}
  // Coefficients of C(Aq*Ar-Bqr). Its coefficient z^6 is zero for a genuine seven-set.
  P F[3][3]={},CA[3]={};
  for(int q=0;q<3;q++)for(int j=0;j<=6;j++){int z=0;for(int k=0;k<=j;k++)z+=C[k]*A[q][j-k];CA[q][j]=m(z);}
  for(int q=0;q<3;q++)for(int r=q;r<3;r++){for(int j=0;j<=6;j++){int z=-Bp[q][r][j];for(int k=0;k<=j;k++)z+=A[q][k]*A[r][j-k];F[q][r][j]=m(z);}int z=0;for(int k=0;k<=6;k++)z+=C[k]*F[q][r][6-k];assert(!m(z));}
  // For each initial kernel basis direction, compute delta moments with linearized Newton.
  // Build six rows in kernel coordinates, using all mixed moments of total degree <=10.
  array<int,35> rr[3][3]={};
  int kdim=Cbasis.size();
  for(int v=0;v<kdim;v++){
   auto &W=Cbasis[v];auto &DL=DLs[v];
   P dc={},da[3]={},db[3][3]={};for(int k=0;k<35;k++){auto[j,h]=J.vars[k];if(j<=6)dc[j]=m(dc[j]+W[k]*pw[d][h]);}
   for(int q=0;q<3;q++)for(int j=0;j<=6;j++){int z=0;for(int k=0;k<=j;k++)z+=bc[j][k]*pw[d][k]*DL[2-q+j-k][q+k];da[q][j]=m(z);}
   for(int q=0;q<3;q++)for(int r=q;r<3;r++)for(int j=0;j<=6;j++){int z=0;for(int k=0;k<=j;k++)z+=bc[j][k]*pw[d][k]*DL[4-q-r+j-k][q+r+k];db[q][r][j]=m((j+1)*m(z));}
   for(int q=0;q<3;q++)for(int r=q;r<3;r++){int z=0;for(int k=0;k<=6;k++)z+=dc[k]*F[q][r][6-k]+da[q][k]*CA[r][6-k]+da[r][k]*CA[q][6-k]-C[k]*db[q][r][6-k];rr[q][r][v]=m(z);}
  }
  for(int q=0;q<3;q++)for(int r=q;r<3;r++)T.add(Small(rr[q][r].begin(),rr[q][r].begin()+kdim));
 }
 vector<Row> basis(){int kdim=Cbasis.size();for(int d=0;d<7&&T.r<kdim;d++)add(d);vector<Row> out;
 for(int i=0;i<kdim;i++)if(!T.used[i]){Small v(kdim);v[i]=1;for(int j=kdim-1;j>=0;j--)if(T.used[j]){int z=0;for(int k=j+1;k<kdim;k++)z+=T.R[j][k]*v[k];v[j]=m(-z);}Row W{};for(int j=0;j<kdim;j++)for(int k=0;k<VARS;k++)W[k]=m(W[k]+v[j]*Cbasis[j][k]);out.push_back(W);}
 assert((int)out.size()==kdim-T.r);return out;
 }
};
#ifndef SEVEN_TRACE_LIB
int main(int argc,char**argv){init();generate();int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):(int)shapes.size();W cnt[22][22]={};double t=omp_get_wtime();
 #pragma omp parallel for schedule(dynamic,16)
 for(int i=lo;i<hi;i++){S s=shapes[i];if(maxline(s)==7)continue;Jet J(s);J.reduce();Trace T(J);auto C=T.basis();int rank=21-C.size();
 #pragma omp critical
 {cnt[J.rank][rank]++;if(rank<21){cout<<"EX "<<i<<" old "<<J.rank<<" rank "<<rank<<" NEG";for(int p:s)cout<<" "<<p;cout<<"\n";}if(i%10000==0)cerr<<"TRACE "<<i<<" sec "<<omp_get_wtime()-t<<endl;}}
 for(int i=0;i<22;i++)for(int j=i;j<22;j++)if(cnt[i][j])cout<<i<<" -> "<<j<<" "<<cnt[i][j]<<"\n";cout<<"sec "<<omp_get_wtime()-t<<endl;
}
#endif
