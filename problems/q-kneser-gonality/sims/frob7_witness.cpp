#define main census_main
#include "frob7.cpp"
#undef main
using Mat=array<V,5>;
int packv(V v){int a=0;for(int i=0;i<5;i++)a+=mod(v[i])*pw[i];return a;}
V unpackv(int a){V v{};for(int i=0;i<5;i++)v[i]=a/pw[i]%7;return v;}
Mat ident(){Mat A{};for(int i=0;i<5;i++)A[i][i]=1;return A;}
Mat mm(const Mat&A,const Mat&B){Mat C{};for(int i=0;i<5;i++)for(int j=0;j<5;j++){int s=0;for(int k=0;k<5;k++)s+=A[i][k]*B[k][j];C[i][j]=s%7;}return C;}
V mv(const Mat&A,const V&b){V c{};for(int i=0;i<5;i++){int s=0;for(int j=0;j<5;j++)s+=A[i][j]*b[j];c[i]=s%7;}return c;}
int inverse(Mat A,Mat&B){B=ident();int r=0;for(int j=0;j<5;j++){int k=r;while(k<5&&!A[k][j])k++;if(k==5)continue;swap(A[r],A[k]);swap(B[r],B[k]);int v=invp[A[r][j]];for(int t=0;t<5;t++){A[r][t]=A[r][t]*v%7;B[r][t]=B[r][t]*v%7;}for(int k=0;k<5;k++)if(k!=r&&A[k][j]){int c=7-A[k][j];for(int t=0;t<5;t++){A[k][t]=(A[k][t]+c*A[r][t])%7;B[k][t]=(B[k][t]+c*B[r][t])%7;}}r++;}return r;}
vector<V> nullspace(Mat A){int r=0;vector<int> piv;for(int j=0;j<5;j++){int k=r;while(k<5&&!A[k][j])k++;if(k==5)continue;swap(A[r],A[k]);int v=invp[A[r][j]];for(int t=0;t<5;t++)A[r][t]=A[r][t]*v%7;for(int k=0;k<5;k++)if(k!=r&&A[k][j]){int c=7-A[k][j];for(int t=0;t<5;t++)A[k][t]=(A[k][t]+c*A[r][t])%7;}piv.push_back(j);r++;}vector<V>B;for(int j=0;j<5;j++)if(find(piv.begin(),piv.end(),j)==piv.end()){V x{};x[j]=1;for(int i=0;i<r;i++)x[piv[i]]=mod(-A[i][j]);B.push_back(x);}return B;}
Mat getmat(P u,int x,bool trans){auto A=mat(u,x);Mat B{};for(int i=0;i<5;i++)for(int j=0;j<5;j++)B[i][j]=A[trans?5*j+i:5*i+j];return B;}
vector<pair<int,int>> irred;
vector<Mat>L(VQ),Li(VQ);
bool check(int x,int y){Mat A=mm(Li[x],L[y]),AA=mm(A,A);for(auto [c,d]:irred){Mat B{};for(int i=0;i<5;i++)for(int j=0;j<5;j++)B[i][j]=(AA[i][j]+d*A[i][j]+(i==j?c:0))%7;auto D=nullspace(B);if(D.empty())continue;assert(D.size()==2);cout<<"WITNESS "<<x<<" "<<y<<" D "<<packv(D[0])<<" "<<packv(D[1])<<" E "<<packv(mv(L[x],D[0]))<<" "<<packv(mv(L[x],D[1]))<<endl;return true;}return false;}
int main(){initialize();for(int c=0;c<7;c++)for(int d=0;d<7;d++){bool ok=true;for(int x=0;x<7;x++)if((x*x+d*x+c)%7==0)ok=false;if(ok)irred.push_back({c,d});}assert(irred.size()==21);vector<P>reps={{10,729,785},{10,930,395},{10,2186,1571},{93,109,1965},{93,1003,1574},{93,1482,1963},{489,193,398},{489,683,1},{489,905,2352},{1585,1471,1966},{1585,1615,395},{1585,1924,397}};
 vector<pair<int,int>>lines;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){vector<pair<int,int>>free;for(int k=i+1;k<5;k++)if(k!=j)free.push_back({0,k});for(int k=j+1;k<5;k++)free.push_back({1,k});int tot=1;for(auto u:free)tot*=7;for(int a=0;a<tot;a++){V x{},y{};x[i]=1;y[j]=1;int z=a;for(auto [row,col]:free){(row?y:x)[col]=z%7;z/=7;}lines.push_back({packv(x),packv(y)});}}assert(lines.size()==140050);shuffle(lines.begin(),lines.end(),mt19937(717));
 for(auto u:reps)for(bool trans:{false,true}){for(int a=1;a<VQ;a++){L[a]=getmat(u,a,trans);assert(inverse(L[a],Li[a])==5);}cout<<"TEST "<<u.a<<" "<<u.b<<" "<<u.c<<" trans="<<trans<<endl;long count=0;bool found=false;for(auto [x,y]:lines){count++;if(check(x,y)){found=true;break;}}cout<<"lines "<<count<<" found "<<found<<endl;assert(!found&&count==140050);}
}
