#define main orig_main
#include "projective7.cpp"
#undef main
using U64=uint64_t;using V=vector<int>;using Mat=vector<V>;using Seven=array<int,7>;
struct Result{int rank;Mat ker;};
Result nullspace(Mat M,int n){int r=0;V pivot;for(int j=0;j<n;j++){int t=r;while(t<(int)M.size()&&M[t][j]==0)t++;if(t==(int)M.size())continue;swap(M[r],M[t]);int v=inv[M[r][j]];for(int k=j;k<n;k++)M[r][k]=md(M[r][k]*v);for(int i=0;i<(int)M.size();i++)if(i!=r&&M[i][j]){int z=M[i][j];for(int k=j;k<n;k++)M[i][k]=md(M[i][k]-z*M[r][k]);}pivot.push_back(j);r++;}Mat K;for(int j=0;j<n;j++)if(find(pivot.begin(),pivot.end(),j)==pivot.end()){V a(n);a[j]=1;for(int k=0;k<r;k++)a[pivot[k]]=md(-M[k][j]);K.push_back(a);}return {r,K};}
using U64=uint64_t;
struct Root{int n=0,v[17]{};};Root rt[17][17][17];
int main(int argc,char**argv){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;
for(int a=0;a<17;a++)for(int b=0;b<17;b++)for(int c=0;c<17;c++)for(int x=0;x<17;x++)if(!md(a*x*x+b*x+c))rt[a][b][c].v[rt[a][b][c].n++]=x;
int c;U64 key;while(cin>>c>>key){if(argc>1&&stoi(argv[1])!=c)continue;int A=0;V E;Vec W{};W.fill(1);for(int t=0;t<18;t++)if((key>>(3*t))&7){A|=1<<t;if(t!=17)for(int x=0;x<17;x++)W[x]=W[x]*ipow(md(x-t),(key>>(3*t))&7)%17;}else if(t<17)E.push_back(t);assert(E.size()==18-c);
 Mat L1;for(int u=0;u<4;u++){V row;for(int j=2;j<(int)E.size();j++)row.push_back(W[E[j]]*ipow(E[j],u)%17);L1.push_back(row);}auto res=nullspace(L1,E.size()-2);vector<Vec> basis;for(auto&v:res.ker){Vec z{};for(int j=2;j<(int)E.size();j++)z[E[j]]=v[j-2];basis.push_back(z);}int d=basis.size();assert(d==12-c);
 int Q[3][9][9]{};for(int j=0;j<3;j++)for(int a=0;a<d;a++)for(int b=a;b<d;b++){int s=0;for(int x:E)s+=W[x]*ipow(x,j)%17*basis[a][x]*basis[b][x];Q[j][a][b]=md((a==b?1:2)*s);}
 // choose a quadratic with nonzero final diagonal if possible, by reordering the basis.
 int qi=-1,last=-1;for(int j=0;j<3;j++)for(int a=0;a<d;a++)if(Q[j][a][a]&&last<0){qi=j;last=a;}if(last>=0){swap(basis[last],basis[d-1]);memset(Q,0,sizeof Q);for(int j=0;j<3;j++)for(int a=0;a<d;a++)for(int b=a;b<d;b++){int s=0;for(int x:E)s+=W[x]*ipow(x,j)%17*basis[a][x]*basis[b][x];Q[j][a][b]=md((a==b?1:2)*s);}for(int a=0;a<d;a++)for(int b=a;b<d;b++)swap(Q[0][a][b],Q[qi][a][b]);}
 vector<Vec> out;set<Vec> seen;long long prefixes=0,qpass=0,hpass=0;int coeff[9]{};auto test=[&](){qpass++;Vec z{};for(int x:E){int s=0;for(int j=0;j<d;j++)s+=coeff[j]*basis[j][x];z[x]=md(s);}for(int j=3;j<=4;j++)for(int k=0;k<=4-j;k++){int s=0;for(int x:E)s+=W[x]*ipow(x,k)%17*ipow(z[x],j);if(s%17)return;}hpass++;for(int a=0;a<17;a++){int n[17]{};for(int x:E)if(++n[md(z[x]-a*x)]>6)return;}int sc=0;for(int x:E)if(z[x]){sc=inv[z[x]];break;}assert(sc);for(int x:E)z[x]=z[x]*sc%17;if(seen.insert(z).second)out.push_back(z);};
 auto leaf=[&](const array<int,3>&C,const array<int,3>&B){prefixes++;auto&r=rt[Q[0][d-1][d-1]][B[0]][C[0]];for(int j=0;j<r.n;j++){int x=r.v[j];if(md(C[1]+B[1]*x+Q[1][d-1][d-1]*x*x)||md(C[2]+B[2]*x+Q[2][d-1][d-1]*x*x))continue;coeff[d-1]=x;test();}};
 auto dfs=[&](auto&&self,int a,array<int,3> C,array<array<int,9>,3> B)->void{if(a==d-1){array<int,3>b{};for(int j=0;j<3;j++)b[j]=B[j][a];leaf(C,b);return;}for(int x=0;x<17;x++){coeff[a]=x;auto C1=C;auto B1=B;for(int j=0;j<3;j++){C1[j]=md(C[j]+B[j][a]*x+Q[j][a][a]*x*x);for(int b=a+1;b<d;b++)B1[j][b]=md(B[j][b]+Q[j][a][b]*x);}self(self,a+1,C1,B1);}};
 for(int l=0;l<d;l++){fill(coeff,coeff+d,0);coeff[l]=1;if(l==d-1){if(!Q[0][l][l]&&!Q[1][l][l]&&!Q[2][l][l])test();continue;}array<int,3>C{};array<array<int,9>,3>B{};for(int j=0;j<3;j++){C[j]=Q[j][l][l];for(int b=l+1;b<d;b++)B[j][b]=Q[j][l][b];}dfs(dfs,l+1,C,B);}
 cout<<key<<" "<<A<<" "<<out.size();for(auto&z:out){cout<<" ";for(int x:E)cout<<char('a'+z[x]);}cout<<"\n";cerr<<"c "<<c<<" key "<<key<<" prefixes "<<prefixes<<" qpass "<<qpass<<" hpass "<<hpass<<" cap "<<out.size()<<"\n";}
}
