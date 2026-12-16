#include <array>
#include <vector>
#include <cassert>
#include <iostream>
#include <algorithm>
using namespace std;
using V=array<int,3>;
struct Field {
  int q,n; V mod; vector<V> v; vector<int> inv,proj,rep,ix; vector<vector<int>> lines;
  vector<vector<int>> col;
  Field(int q_,V mod_):q(q_),n(q*q*q),mod(mod_) {
    for(int a=0;a<n;a++)v.push_back({a%q,a/q%q,a/q/q});
    proj.resize(n,-1); ix.resize(n,-1);
    for(int a=1;a<n;a++){V u=v[a];int b=0;while(!u[b])b++; int s=1;while(s*u[b]%q!=1)s++; for(int&i:u)i=i*s%q;proj[a]=enc(u); if(proj[a]==a){ix[a]=rep.size();rep.push_back(a);}}
    assert((int)rep.size()==q*q+q+1);
    inv.resize(rep.size());
    for(int i=0;i<(int)rep.size();i++){int a=rep[i],b=1;while(b<n && mul(a,b)!=1)b++;assert(b<n);inv[i]=ix[proj[b]];}
    for(int i=0;i<(int)rep.size();i++){assert(inv[inv[i]]==i); vector<int> l;for(int j=0;j<(int)rep.size();j++)if(dot(v[rep[i]],v[rep[j]])==0)l.push_back(j);assert((int)l.size()==q+1);lines.push_back(l);}
    int N=rep.size();col.assign(N*N,vector<int>(N));for(int i=0;i<N;i++)for(int j=0;j<N;j++)for(int k=0;k<N;k++)col[i*N+j][k]=(det(v[rep[i]],v[rep[j]],v[rep[k]])==0);
    for(auto&l:lines)for(int a=0;a<q+1;a++)for(int b=a+1;b<q+1;b++)for(int c=b+1;c<q+1;c++)assert(!col[inv[l[a]]*N+inv[l[b]]][inv[l[c]]]);
  }
  int enc(V a){return a[0]+q*a[1]+q*q*a[2];}
  int norm(int x){x%=q;return x<0?x+q:x;}
  int dot(V a,V b){return norm(a[0]*b[0]+a[1]*b[1]+a[2]*b[2]);}
  int det(V a,V b,V c){return norm(a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]));}
  int mul(int a,int b){int z[5]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)z[i+j]+=v[a][i]*v[b][j]; for(int i=4;i>=3;i--){int c=norm(z[i]);for(int j=0;j<3;j++)z[i-3+j]-=c*mod[j];}return enc({norm(z[0]),norm(z[1]),norm(z[2])});}
  int apply(int a,int b,int c,int x){V z;for(int j=0;j<3;j++)z[j]=norm(v[a][j]*v[x][0]+v[b][j]*v[x][1]+v[c][j]*v[x][2]);return enc(z);}
  void check(){int N=rep.size();long long count=0,surv=0;vector<long long>passed(N+1); vector<array<int,3>>ex;for(int a:rep)for(int b=1;b<n;b++)for(int c=1;c<n;c++){if(!det(v[a],v[b],v[c]))continue;count++;vector<int>f(N,-1);int nl=0;for(auto&l:lines){for(int i:l)if(f[i]<0){int x=apply(a,b,c,rep[inv[i]]);assert(x);f[i]=inv[ix[proj[x]]];}bool arc=true;for(int i=0;i<q+1&&arc;i++)for(int j=i+1;j<q+1&&arc;j++)for(int k=j+1;k<q+1;k++)if(col[f[l[i]]*N+f[l[j]]][f[l[k]]]){arc=false;break;}if(!arc)break;nl++;}passed[nl]++;if(nl==N){surv++;if(ex.size()<5)ex.push_back({a,b,c});}}
  long long expected=1LL*(n-1)*(n-q)*(n-q*q)/(q-1);assert(count==expected);cout<<"q="<<q<<" PGL="<<count<<" line-to-arc survivors="<<surv<<"\n";for(int i=0;i<=N;i++)if(passed[i])cout<<i<<" lines: "<<passed[i]<<"\n";for(auto a:ex)cout<<"survivor "<<a[0]<<","<<a[1]<<","<<a[2]<<"\n";assert(surv==0);
  }
};
int main(){Field(3,{2,2,0}).check();Field(5,{1,1,0}).check();}
