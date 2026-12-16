#define main signed_seven_main
#include "SignedSeven.cpp"
#undef main
// Differential alignment test for seven planar point factors, degrees <=10.
constexpr int B=7,E=10,VARS=35,ROWS=80;
int bc[11][11];
using Row=array<int,VARS>;
struct Jet{
 S s;array<Row,ROWS> J{};int rank=0;vector<Row> ker;
 array<pair<int,int>,VARS> vars;
 int M[11][11]={};int H[11][11]={};int F[8][8][8]={};
 Jet(S ss):s(ss){int v=0;for(int j=1;j<=7;j++)for(int h=0;h<=j;h++)vars[v++]={j,h};assert(v==VARS);
  for(int p:s)for(int a=0;a<=E;a++)for(int b=0;b<=E-a;b++)M[a][b]=m(M[a][b]+pw[x(p)][a]*pw[y(p)][b]);
  // H=prod_i (1-u(x_i+s*y_i))^{-1} truncated to u-degree 9.
  H[0][0]=1;for(int p:s)for(int a=1;a<E;a++)for(int b=0;b<=a;b++)H[a][b]=m(H[a][b]+x(p)*H[a-1][b]+(b?y(p)*H[a-1][b-1]:0));
  // Coefficients of f_k(X,Y)=[s^k]prod_i[(X-x_i)+s(Y-y_i)].
  F[0][0][0]=1;int n=0;for(int p:s){int T[8][8][8]={};for(int k=0;k<=n;k++)for(int a=0;a<=n;a++)for(int b=0;b<=n-a;b++){int z=F[k][a][b];if(z){T[k][a+1][b]+=z;T[k][a][b]-=x(p)*z;T[k+1][a][b+1]+=z;T[k+1][a][b]-=y(p)*z;}}n++;for(int k=0;k<=n;k++)for(int a=0;a<=n;a++)for(int b=0;b<=n-a;b++)F[k][a][b]=m(T[k][a][b]);}
  int DL[VARS][11][11]={};for(int v=0;v<VARS;v++){auto[j,h]=vars[v];for(int a=0;a<=E;a++)for(int b=0;b<=E-a;b++){int e=a+b;if(e>=j&&b>=h&&b-h<=e-j)DL[v][a][b]=m(-e*H[e-j][b-h]*iv[bc[e][b]]);}}
  int row=0;for(int k=0;k<=7;k++)for(int r=0;r<=3;r++)for(int q=0;q<=3-r;q++){for(int v=0;v<VARS;v++){auto[j,h]=vars[v];int val=0;for(int a=0;a<=7;a++)for(int b=0;b<=7-a;b++)val+=F[k][a][b]*DL[v][a+r][b+q];if(k>=h&&k-h<=7-j)val+=bc[7-j][k-h]*M[7-j-k+h+r][k-h+q];J[row][v]=m(val);}row++;}assert(row==ROWS);
 }
 void reduce(){int r=0;vector<int> piv;for(int v=0;v<VARS;v++){int i=r;while(i<ROWS&&!J[i][v])i++;if(i==ROWS)continue;swap(J[i],J[r]);int f=iv[J[r][v]];for(int j=v;j<VARS;j++)J[r][j]=m(J[r][j]*f);for(int k=0;k<ROWS;k++)if(k!=r&&J[k][v]){int z=J[k][v];for(int j=v;j<VARS;j++)J[k][j]=m(J[k][j]-z*J[r][j]);}piv.push_back(v);r++;}rank=r;assert(rank<=21);for(int v=0;v<VARS;v++)if(find(piv.begin(),piv.end(),v)==piv.end()){Row R{};R[v]=1;for(int j=0;j<r;j++)R[piv[j]]=m(-J[j][v]);ker.push_back(R);}assert((int)ker.size()==VARS-rank);}
};
int maxline(const S&s){int r=0;for(int i:s)for(int j:s)if(i!=j){int k=0;for(int p:s)k+=det(x(j)-x(i),x(p)-x(i),y(j)-y(i),y(p)-y(i))==0;r=max(r,k);}return r;}
void init(){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(m(i*j)==1)iv[i]=j;for(int i=0;i<17;i++){pw[i][0]=1;for(int j=1;j<16;j++)pw[i][j]=m(i*pw[i][j-1]);}for(int e=0;e<=10;e++)for(int b=0;b<=e;b++)bc[e][b]=binom(e,b)%17;}
#ifndef SEVEN_ALIGN_LIB
int main(int argc,char**argv){init();generate();int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):(int)shapes.size();W cnt[22][8]={};double t=omp_get_wtime();
 #pragma omp parallel for schedule(dynamic,1)
 for(int i=lo;i<hi;i++){S s=shapes[i];int mx=maxline(s);if(mx==7)continue;Jet j(s);j.reduce();
 #pragma omp critical
 {cnt[j.rank][mx]++;if(j.rank<21){cout<<"EX "<<i<<" rank "<<j.rank<<" maxline "<<mx<<" NEG";for(int p:s)cout<<" "<<p;cout<<"\n";}}}
 for(int r=0;r<22;r++)for(int k=2;k<7;k++)if(cnt[r][k])cout<<"RANK "<<r<<" MAXLINE "<<k<<" COUNT "<<cnt[r][k]<<"\n";cout<<"SECONDS "<<omp_get_wtime()-t<<endl;
}

#endif
