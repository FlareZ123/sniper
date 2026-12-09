#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using Vec=array<int,3>; using F=array<int,27>; using Row=array<int,70>;
int mod(int x){return (x%3+3)%3;}
Vec dec(int x){return {x%3,x/3%3,x/9};}
int enc(Vec x){return mod(x[0])+3*mod(x[1])+9*mod(x[2]);}
int add(int a,int b){auto x=dec(a),y=dec(b);return enc({x[0]+y[0],x[1]+y[1],x[2]+y[2]});}
int sub(int a,int b){auto x=dec(a),y=dec(b);return enc({x[0]-y[0],x[1]-y[1],x[2]-y[2]});}
int mul(int a,int n){auto x=dec(a);return enc({x[0]*n,x[1]*n,x[2]*n});}
int dot(int a,int b){auto x=dec(a),y=dec(b);return mod(x[0]*y[0]+x[1]*y[1]+x[2]*y[2]);}
int carry(int a,int b){auto x=dec(a),y=dec(b);return enc({(x[0]+y[0])/3,(x[1]+y[1])/3,(x[2]+y[2])/3});}
int A[27][27],D[27][27],C[27][27],id[27][3];vector<int> dirs;
uint32_t image(const F&f,int u){uint32_t m=0;for(int x=0;x<27;x++)m|=1u<<D[D[f[A[x][u]]][f[x]]][C[x][u]];return m;}
int pc(uint32_t x){return __builtin_popcount(x);}
// All directions of the affine span: a plane has a unique normal.
int normal(uint32_t m){int first=__builtin_ctz(m),ans=0,n=0;for(int l:dirs){bool good=true;for(int x=0;x<27;x++)if((m>>x&1)&&dot(l,D[x][first])){good=false;break;}if(good){ans=l;n++;}}return n==1?ans:0;}
bool collinear(uint32_t m,int u){int first=__builtin_ctz(m);uint32_t line=(1u<<first)|(1u<<A[first][u])|(1u<<A[first][mul(u,2)]);return (m&~line)==0;}
struct Stats{uint64_t all=0,keep=0,nondeg=0,eq=0,eqnd=0;int min=1000,minnd=1000;map<int,int> dims;map<array<int,3>,uint64_t> profiles;};
void examine(F&f,const array<int,4>&us,Stats&s){s.all++;for(int u:us)if(pc(image(f,u))>4)return;s.keep++;int count=1,a=0,b=0,e=0;bool nd=true;uint32_t normals=0;for(int u:dirs){auto m=image(f,u);int n=pc(m);count+=2*n;if(collinear(m,u))nd=false;if(n<=4){int l=normal(m);if(!l||(normals>>l&1))nd=false;normals|=1u<<l;}if(n==3)a++;else if(n==4)b++;else if(n>=5)e+=n-5;}s.min=min(s.min,count);assert(count>=125);if(count==125)s.eq++;if(nd){s.nondeg++;s.minnd=min(s.minnd,count);if(count==125){s.eqnd++;s.profiles[{a,b,e}]++;}}}
void run(const array<int,4>&us,const array<int,4>&ls,Stats&s){
 vector<Row> mat;for(int k=0;k<4;k++)for(int x=0;x<27;x++){
  int u=us[k],l=ls[k];Row r{};auto co=dec(l);for(int j=0;j<3;j++)for(auto [y,sg]:array<pair<int,int>,3>{{{A[x][u],1},{x,-1},{u,-1}}})if(id[y][j]>=0)r[id[y][j]]=mod(r[id[y][j]]+sg*co[j]);r[69]=dot(l,C[x][u]);mat.push_back(r);
 }
 auto original=mat;vector<int> piv,free;int rank=0;
 for(int j=0;j<69;j++){
   int i=rank;while(i<(int)mat.size()&&!mat[i][j])i++;if(i==(int)mat.size()){free.push_back(j);continue;}
   swap(mat[rank],mat[i]);if(mat[rank][j]==2)for(int c=j;c<70;c++)mat[rank][c]=mod(2*mat[rank][c]);
   for(int k=0;k<(int)mat.size();k++)if(k!=rank&&mat[k][j]){int z=mat[k][j];for(int c=j;c<70;c++)mat[k][c]=mod(mat[k][c]-z*mat[rank][c]);}
   piv.push_back(j);rank++;
 }
 for(int i=rank;i<(int)mat.size();i++){for(int j=0;j<69;j++)assert(mat[i][j]==0);if(mat[i][69]){s.dims[-1]++;return;}}
 s.dims[free.size()]++;assert(free.size()<=9);
 vector<array<int,69>> bases;array<int,69> particular{};
 for(int i=0;i<rank;i++)particular[piv[i]]=mat[i][69];
 for(int j:free){array<int,69> v{};v[j]=1;for(int i=0;i<rank;i++)v[piv[i]]=mod(-mat[i][j]);bases.push_back(v);}
 for(auto&r:original){int z=0;for(int j=0;j<69;j++)z+=r[j]*particular[j];assert(mod(z)==r[69]);for(auto&b:bases){z=0;for(int j=0;j<69;j++)z+=r[j]*b[j];assert(mod(z)==0);}}
 auto unpack=[](const array<int,69>&v){F f{};for(int x=0;x<27;x++)if(id[x][0]>=0)f[x]=enc({v[id[x][0]],v[id[x][1]],v[id[x][2]]});return f;};
 F f=unpack(particular);vector<F> bs;for(auto&v:bases)bs.push_back(unpack(v));
 // ternary reflected odometer: each digit advances by +1 mod3;
 // carry after three increments restores that digit to zero.
 vector<int> digit(free.size());while(true){examine(f,us,s);size_t i=0;for(;i<digit.size();i++){for(int x=0;x<27;x++)f[x]=A[f[x]][bs[i][x]];if(++digit[i]<3)break;digit[i]=0;}if(i==digit.size())break;}
}
int main(){for(int a=0;a<27;a++)for(int b=0;b<27;b++){A[a][b]=add(a,b);D[a][b]=sub(a,b);C[a][b]=carry(a,b);}int j=0;for(int x=0;x<27;x++)for(int i=0;i<3;i++)id[x][i]=(x==0||x==1||x==3||x==9)?-1:j++;assert(j==69);for(int x=1;x<27;x++)if(x<mul(x,2))dirs.push_back(x);assert(dirs.size()==13);
 for(array<int,4> us: {array<int,4>{1,3,4,7},array<int,4>{1,3,9,4},array<int,4>{1,3,9,13}}){Stats s;vector<int> opts[4];for(int i=0;i<4;i++)for(int l:dirs)if(!dot(l,us[i]))opts[i].push_back(l);for(int a:opts[0])for(int b:opts[1])if(b!=a)for(int c:opts[2])if(c!=a&&c!=b)for(int d:opts[3])if(d!=a&&d!=b&&d!=c)run(us,{a,b,c,d},s);
 cout<<"configuration ";for(int u:us)cout<<u<<",";cout<<" dims ";for(auto [d,n]:s.dims)cout<<d<<":"<<n<<" ";cout<<" all="<<s.all<<" retained="<<s.keep<<" min="<<s.min<<" equality="<<s.eq<<" nondeg="<<s.nondeg<<" minnd="<<s.minnd<<" eqnd="<<s.eqnd<<"\n";for(auto [p,n]:s.profiles)cout<<" profile "<<p[0]<<","<<p[1]<<","<<p[2]<<": "<<n<<"\n";
 }
}
