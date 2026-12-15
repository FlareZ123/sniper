#include <algorithm>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using P=vector<int>;
struct F {
 int p; vector<int> inv;
 explicit F(int p):p(p),inv(p){inv[1]=1;for(int a=2;a<p;a++)inv[a]=p-(long long)(p/a)*inv[p%a]%p;}
 void trim(P& a){while(!a.empty()&&!a.back())a.pop_back();}
 P sub(P a,const P& b){a.resize(max(a.size(),b.size()));for(size_t i=0;i<b.size();i++){a[i]-=b[i];if(a[i]<0)a[i]+=p;}trim(a);return a;}
 bool gcdnonconst(P a,P b){
  if(a.size()<b.size())swap(a,b);
  while(b.size()>1){int h=inv[b.back()];for(int i=(int)a.size()-1;i>=(int)b.size()-1;i--){int t=(long long)a[i]*h%p;if(!t)continue;int j0=i-(int)b.size()+1;for(int j=0;j<(int)b.size()-1;j++){int z=a[j0+j]-(long long)t*b[j]%p;a[j0+j]=z<0?z+p:z;}a[i]=0;}
   trim(a);swap(a,b);
  }
  return b.empty()&&a.size()>1;
 }
 vector<P> polys(int d){vector<P> s(d);for(int m=1;m<d;m++){int k=(long long)m*inv[d-m]%p;s[m].resize(m);s[m][0]=k;for(int j=1;j<m;j++)s[m][j]=(long long)k*s[m-1][j-1]%p;}return s;}
};
int main(int argc,char**argv){int D=argc>1?atoi(argv[1]):100;if(D<3||D>=1009)return 2;F f(1009),g(1013);long long tests=0,mod1=0,mod2=0;
for(int d=3;d<=D;d++){
 auto s=f.polys(d),t=g.polys(d);vector<vector<P>> a(d,vector<P>(d)),b(d,vector<P>(d));
 for(int i=0;i<d;i++)for(int j=i+1;j<d;j++){a[i][j]=f.sub(s[j],s[i]);b[i][j]=g.sub(t[j],t[i]);if(a[i][j].size()!=size_t(j)||b[i][j].size()!=size_t(j)){cerr<<"unexpected degree\n";return 1;}}
 for(int i=0;i<d;i++)for(int j=i+1;j<d;j++)for(int k=j+1;k<d;k++){
  ++tests;if(!f.gcdnonconst(a[i][j],a[i][k]))continue;++mod1;if(!g.gcdnonconst(b[i][j],b[i][k]))continue;++mod2;cout<<"CANDIDATE "<<d<<" "<<i<<" "<<j<<" "<<k<<endl;
 }
 if(d%10==0||d==D)cerr<<"through "<<d<<" triples="<<tests<<" modular1="<<mod1<<" modular2="<<mod2<<endl;
}
if(D==100 && (tests!=4082925 || mod1!=4007 || mod2!=5))return 3;
}
