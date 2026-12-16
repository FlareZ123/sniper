#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using Row=array<uint8_t,70>;
using F=array<int,27>;
int a3[27][27],s3[27][27],carry[27][27],dv[27][27],idx[27];
int digit(int a,int i){return i==0?a/9:i==1?(a/3)%3:a%3;}
int id(int a,int b,int c){return a*9+b*3+c;}
int mod(int a){a%=3;return a<0?a+3:a;}
int dot(int a,int b){int z=0;for(int i=0;i<3;i++)z+=digit(a,i)*digit(b,i);return z%3;}
vector<int> P;vector<int> normals[27];vector<Row> mat[27][27];
void init(){
 int k=0;
 for(int x=0;x<27;x++){
  idx[x]=(x==0||x==1||x==3||x==9)?-1:k;
  if(idx[x]>=0)k+=3;
  if(x){int i=0;while(!digit(x,i))i++;if(digit(x,i)==1)P.push_back(x);}
  for(int y=0;y<27;y++){
   int a[3],b[3],c[3];
   for(int i=0;i<3;i++){int p=digit(x,i),q=digit(y,i);a[i]=(p+q)%3;b[i]=mod(p-q);c[i]=(p+q)/3;}
   a3[x][y]=id(a[0],a[1],a[2]);s3[x][y]=id(b[0],b[1],b[2]);carry[x][y]=id(c[0],c[1],c[2]);
  }
 }
 assert(k==69&&P.size()==13);
 for(int u:P)for(int l:P)if(dot(u,l)==0){normals[u].push_back(l);
  for(int x=0;x<27;x++){
   Row r{};
   int pos[3]={a3[x][u],x,u},sign[3]={1,-1,-1};
   for(int j=0;j<3;j++)if(idx[pos[j]]>=0)for(int i=0;i<3;i++)r[idx[pos[j]]+i]=mod(r[idx[pos[j]]+i]+sign[j]*digit(l,i));
   r[69]=dot(l,carry[x][u]);mat[u][l].push_back(r);
  }
 }
}
struct Affine{bool ok;F f;vector<F> basis;};
Affine solve(array<int,4>u,array<int,4>l){
 vector<Row> a;
 for(int i=0;i<4;i++)a.insert(a.end(),mat[u[i]][l[i]].begin(),mat[u[i]][l[i]].end());
 int r=0;vector<int> piv,free;
 for(int i=0;i<69;i++){
  int j=r;while(j<(int)a.size()&&!a[j][i])j++;
  if(j==(int)a.size()){free.push_back(i);continue;}
  swap(a[r],a[j]);if(a[r][i]==2)for(int c=i;c<=69;c++)a[r][c]=a[r][c]*2%3;
  for(int t=0;t<(int)a.size();t++)if(t!=r&&a[t][i]){int v=a[t][i];for(int c=i;c<=69;c++)a[t][c]=mod(a[t][c]-v*a[r][c]);}
  piv.push_back(i);r++;
 }
 for(int t=r;t<(int)a.size();t++)if(a[t][69])return {false,{}, {}};
 auto encode=[](array<int,69>v){F f{};for(int x=0;x<27;x++)if(idx[x]>=0)f[x]=id(v[idx[x]],v[idx[x]+1],v[idx[x]+2]);return f;};
 array<int,69> v{};for(int i=0;i<r;i++)v[piv[i]]=a[i][69];
 Affine out{true,encode(v),{}};
 for(int j:free){v.fill(0);v[j]=1;for(int i=0;i<r;i++)v[piv[i]]=mod(-a[i][j]);out.basis.push_back(encode(v));}
 // Independently verify the returned affine parameterization.
 auto check=[&](F f,bool hom){for(int i=0;i<4;i++)for(int x=0;x<27;x++){
  int y=a3[x][u[i]];int t=s3[s3[f[y]][f[x]]][f[u[i]]];assert(dot(l[i],t)==(hom?0:dot(l[i],carry[x][u[i]])));
 }};
 check(out.f,false);for(F b:out.basis)check(b,true);
 return out;
}
int count(F const& f,int u,int limit=27){uint32_t m=0;int c=0;for(int x=0;x<27;x++){
 int d=s3[s3[f[a3[x][u]]][f[x]]][carry[x][u]];
 uint32_t b=1u<<d;if(!(m&b)){m|=b;if(++c>limit)return c;}}
 return c;
}
int main(){init();long long total=0,accepted=0;int global=1000;map<int,long long> hist;
 array<array<int,4>,3> cfg={array<int,4>{9,3,12,15},array<int,4>{9,3,1,12},array<int,4>{9,3,1,13}};
 for(int type=0;type<3;type++){
  auto u=cfg[type];long long tested=0,good=0;int best=1000;map<int,int> dims;map<int,long long> hs;
  for(int a:normals[u[0]])for(int b:normals[u[1]])for(int c:normals[u[2]])for(int d:normals[u[3]]){
   array<int,4> l{a,b,c,d};auto ls=l;sort(ls.begin(),ls.end());if(adjacent_find(ls.begin(),ls.end())!=ls.end())continue;
   auto sp=solve(u,l);if(!sp.ok){dims[-1]++;continue;}int dim=sp.basis.size();dims[dim]++;
   assert(dim<=9);long long n=1;for(int i=0;i<dim;i++)n*=3;
   F f=sp.f;vector<int>dig(dim,0);
   for(long long m=0;m<n;m++){
    tested++;bool goodlow=true;for(int k=0;k<4;k++)if(count(f,u[k],4)>4){goodlow=false;break;}
    if(goodlow){good++;int sum=0;for(int v:P)sum+=count(f,v);int D=1+2*sum;best=min(best,D);hs[D]++;
     if(D<125){cerr<<"COUNTEREXAMPLE type="<<type<<" l="<<a<<","<<b<<","<<c<<","<<d<<" D="<<D<<" f=";for(auto x:f)cerr<<x<<",";cerr<<"\n";return 1;}}
    if(m+1<n)for(int i=0;i<dim;i++){
     for(int x=0;x<27;x++)f[x]=a3[f[x]][sp.basis[i][x]];
     dig[i]=(dig[i]+1)%3;if(dig[i])break;
    }
   }
  }
  total+=tested;accepted+=good;global=min(global,best);for(auto [k,v]:hs)hist[k]+=v;
  cout<<"type="<<type<<" dims=";for(auto [k,v]:dims)cout<<k<<":"<<v<<",";cout<<" tested="<<tested<<" low="<<good<<" min="<<best<<" hist=";for(auto [k,v]:hs)cout<<k<<":"<<v<<",";cout<<"\n";
 }
 cout<<"PASS tested="<<total<<" low="<<accepted<<" min="<<global<<"\n";
}
