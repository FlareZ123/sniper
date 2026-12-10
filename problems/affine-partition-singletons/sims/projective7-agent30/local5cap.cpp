#include <bits/stdc++.h>
using namespace std;constexpr int q=17;
inline int m(int x){int a=x%q;return a<0?a+q:a;}
int inv(int x){for(int y=1;y<q;y++)if(m(x*y)==1)return y;abort();}
vector<int> rt[q][q][q];
int E[18],W[18],A[4][18],Z[18][8],F[3][8][8],d,n,v[8],es[18],cs;
long long prefixes,quadratics,higher,cap;string code;
// Test complete vector after quadratic conditions.
void check(){quadratics++;int z[18];for(int i=0;i<n;i++){int s=0;for(int j=0;j<d;j++)s+=Z[i][j]*v[j];z[i]=s%q;}int sum3=0,sum31=0,sum4=0;for(int i=0;i<n;i++){int z2=z[i]*z[i]%q,z3=z2*z[i]%q;sum3+=W[i]*z3;sum31+=W[i]*E[i]*z3;sum4+=W[i]*z3*z[i];}if(sum3%q||sum31%q||sum4%q)return;higher++;
for(int a=0;a<q;a++){int cnt[q]={};for(int i=0;i<n;i++)if(++cnt[m(z[i]-a*E[i])]>5)return;}cap++;
cout<<cs<<' '<<code;for(int i=0;i<n;i++)cout<<' '<<z[i];cout<<'\n';}
// At the last free coordinate, exactly enumerate roots of Q0; Q1,Q2 screen.
void finish(const array<int,3>&C,const array<int,3>&B){prefixes++;for(int x:rt[F[0][d-1][d-1]][B[0]][C[0]]){if(m(F[1][d-1][d-1]*x*x+B[1]*x+C[1])||m(F[2][d-1][d-1]*x*x+B[2]*x+C[2]))continue;v[d-1]=x;check();}}
// Maintain each form's constant and coefficients for unassigned coordinates.
void rec(int i,bool nz,const array<int,3>&C,const array<array<int,8>,3>&B){if(i==d-1){if(nz)finish(C,{B[0][i],B[1][i],B[2][i]});else{prefixes++;v[i]=1;if(!F[0][i][i]&&!F[1][i][i]&&!F[2][i][i])check();}return;}
int maxx=nz?16:1;for(int x=0;x<=maxx;x++){v[i]=x;auto D=C;auto T=B;for(int k=0;k<3;k++){D[k]=m(C[k]+x*B[k][i]+F[k][i][i]*x*x);for(int j=i+1;j<d;j++)T[k][j]=m(B[k][j]+2*x*F[k][i][j]);}rec(i+1,nz||x!=0,D,T);}}
int main(int argc,char**argv){for(int a=0;a<q;a++)for(int b=0;b<q;b++)for(int c=0;c<q;c++)for(int x=0;x<q;x++)if(!m(a*x*x+b*x+c))rt[a][b][c].push_back(x);
long long tp=0,tq=0,th=0,tc=0;while(cin>>cs>>code){if(argc>1&&cs!=atoi(argv[1]))continue;assert(code.size()==18&&code.back()!='0');n=0;for(int i=0;i<18;i++)es[i]=code[i]-'0';for(int t=0;t<q;t++)if(!es[t])E[n++]=t;d=n-6;assert(d>0&&d<=8&&n==18-cs);for(int i=0;i<n;i++){W[i]=1;for(int t=0;t<q;t++)for(int k=0;k<es[t];k++)W[i]=m(W[i]*(E[i]-t));A[0][i]=W[i];for(int k=1;k<4;k++)A[k][i]=m(A[k-1][i]*E[i]);}
// First two heights zero. First four other columns invertible Vandermonde.
for(int i=0;i<4;i++){int p=i;while(!A[p][i+2])p++;for(int j=2;j<n;j++)swap(A[i][j],A[p][j]);int x=inv(A[i][i+2]);for(int j=2;j<n;j++)A[i][j]=m(A[i][j]*x);for(int k=0;k<4;k++)if(k!=i){x=A[k][i+2];for(int j=2;j<n;j++)A[k][j]=m(A[k][j]-x*A[i][j]);}}
memset(Z,0,sizeof Z);for(int i=0;i<4;i++)for(int j=0;j<d;j++)Z[i+2][j]=m(-A[i][j+6]);for(int j=0;j<d;j++)Z[j+6][j]=1;
memset(F,0,sizeof F);for(int k=0;k<3;k++)for(int i=0;i<d;i++)for(int j=0;j<d;j++){int s=0;for(int t=0;t<n;t++){int w=W[t];for(int l=0;l<k;l++)w=m(w*E[t]);s+=w*Z[t][i]*Z[t][j];}F[k][i][j]=s%q;}
prefixes=quadratics=higher=cap=0;rec(0,false,{},{});cerr<<cs<<' '<<code<<" prefixes "<<prefixes<<" quadratics "<<quadratics<<" higher "<<higher<<" cap "<<cap<<'\n';tp+=prefixes;tq+=quadratics;th+=higher;tc+=cap;}
cerr<<"TOTAL "<<tp<<' '<<tq<<' '<<th<<' '<<tc<<'\n';}
