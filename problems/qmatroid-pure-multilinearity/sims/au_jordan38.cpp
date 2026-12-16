#include <array>
#include <vector>
#include <iostream>
#include <cstdint>
#include <algorithm>
using namespace std;
int q,Q,f[3],A[64][64],M[64][64],I[64],N[64],tr[64];
int add0(int a,int b){return q==4?a^b:(a+b)%q;}
int mul0(int a,int b){if(q==3)return a*b%3;int r=0;while(b){if(b&1)r^=a;b>>=1;a<<=1;if(a&4)a^=7;}return r;}
int neg0(int a){return q==4?a:(q-a)%q;}
int sub0(int a,int b){return add0(a,neg0(b));}
int inv0(int a){for(int b=1;b<q;b++)if(mul0(a,b)==1)return b;abort();}
array<int,3> dig(int a){return {a%q,a/q%q,a/(q*q)};}
int enc(array<int,3> a){return a[0]+q*a[1]+q*q*a[2];}
int add(int a,int b){auto x=dig(a),y=dig(b);for(int k=0;k<3;k++)x[k]=add0(x[k],y[k]);return enc(x);}
int mul(int a,int b){auto x=dig(a),y=dig(b);int c[5]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)c[i+j]=add0(c[i+j],mul0(x[i],y[j]));for(int i=4;i>=3;i--)for(int j=0;j<3;j++)c[i-3+j]=sub0(c[i-3+j],mul0(c[i],f[j]));return c[0]+q*c[1]+q*q*c[2];}
int powr(int a,int e){int r=1;while(e){if(e&1)r=M[r][a];a=M[a][a];e>>=1;}return r;}
int sub(int a,int b){return A[a][N[b]];}
int ev(array<int,3> v,int a){auto x=dig(a);return A[A[M[v[0]][x[0]]][M[v[1]][x[1]]]][M[v[2]][x[2]]];}
int eta,al,ba[3];
using Row=array<int,13>;
struct System {vector<Row> rows;vector<int> piv,free;bool solve(){int r=0;for(int j=0;j<12;j++){int k=r;while(k<(int)rows.size()&&!rows[k][j])k++;if(k==(int)rows.size()){free.push_back(j);continue;}swap(rows[k],rows[r]);int b=inv0(rows[r][j]);for(int i=j;i<=12;i++)rows[r][i]=mul0(rows[r][i],b);for(int k=0;k<(int)rows.size();k++)if(k!=r&&rows[k][j]){int s=rows[k][j];for(int i=j;i<=12;i++)rows[k][i]=sub0(rows[k][i],mul0(s,rows[r][i]));}piv.push_back(j);r++;}for(int i=r;i<(int)rows.size();i++)if(rows[i][12])return false;return true;}
array<int,12> get(int t){array<int,12>x{};for(int j:free){x[j]=t%q;t/=q;}for(int k=0;k<(int)piv.size();k++){int a=rows[k][12];for(int j:free)a=sub0(a,mul0(rows[k][j],x[j]));x[piv[k]]=a;}return x;}};
int expr(array<int,3> c,array<int,3> d,int z,int u,int a){int h=sub(ev(c,M[al][a]),M[al][ev(c,a)]),j=sub(ev(d,M[al][a]),M[al][ev(d,a)]);return tr[M[u][A[h][M[z][j]]]];}
int main(int argc,char**argv){q=argc>1?atoi(argv[1]):3;Q=q*q*q;al=q;ba[0]=1;ba[1]=q;ba[2]=q*q;
 for(int fi=1;fi<Q;fi++){auto a=dig(fi);if(!a[0])continue;bool ok=true;for(int x=0;x<q;x++){int y=1;for(int j=2;j>=0;j--)y=add0(mul0(y,x),a[j]);if(!y)ok=false;}if(ok){for(int k=0;k<3;k++)f[k]=a[k];break;}}
 for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){A[a][b]=add(a,b);M[a][b]=mul(a,b);if(!A[a][b])N[a]=b;if(M[a][b]==1)I[a]=b;}
 for(int a=0;a<Q;a++){tr[a]=A[A[a][powr(a,q)]][powr(a,q*q)];if(tr[a]>=q)abort();}
 for(eta=1;eta<Q;eta++)if(!tr[eta]&&!tr[M[al][eta]])break;
 cout<<"q="<<q<<" poly="<<f[0]<<","<<f[1]<<","<<f[2]<<",1 eta="<<eta<<endl;
 uint64_t pairs=0,consistent=0,solutions=0,invD=0,full=0,survivors=0;array<uint64_t,13>hist{};
 // unknowns are the 3 base-q coefficients of c(alpha), c(alpha^2), d(alpha), d(alpha^2).
 for(int C=1;C<Q;C++)for(int D=0;D<Q;D++){
  System sys;bool ok=true;
  for(int z=0;z<q;z++){int k=sub(A[C][M[D][z]],M[z][z]);if(!k){ok=false;break;}int u=M[eta][I[k]];
   for(int a:ba){Row row{};array<int,3>c{0,0,0},d{1,0,0};int e0=expr(c,d,z,u,a);row[12]=sub0(tr[M[u][a]],e0);
    for(int j=0;j<12;j++){auto c1=c,d1=d;int v=ba[j%3];if(j<6)c1[1+j/3]=v;else d1[1+(j-6)/3]=v;row[j]=sub0(expr(c1,d1,z,u,a),e0);}sys.rows.push_back(row);
   }
  }
  if(!ok)continue;pairs++;if(!sys.solve())continue;consistent++;hist[sys.free.size()]++;
  int count=1;for(int k:sys.free)count*=q;
  for(int code=0;code<count;code++){solutions++;auto x=sys.get(code);array<int,3>c{0,enc({x[0],x[1],x[2]}),enc({x[3],x[4],x[5]})},d{1,enc({x[6],x[7],x[8]}),enc({x[9],x[10],x[11]})};
   ok=true;for(int a=1;a<Q;a++)if(!ev(d,a)){ok=false;break;}if(!ok)continue;invD++;
   for(int z=q;z<Q;z++){int k=sub(sub(A[C][M[D][z]],ev(c,z)),M[ev(d,z)][z]);if(!k){ok=false;break;}int u=M[eta][I[k]];for(int a:ba)if(expr(c,d,z,u,a)!=tr[M[u][a]]){ok=false;break;}if(!ok)break;}
   if(ok){survivors++;cout<<"SURVIVOR C,D="<<C<<","<<D<<" c="<<c[1]<<","<<c[2]<<" d="<<d[1]<<","<<d[2]<<endl;}
  }
 }
 cout<<"pairs="<<pairs<<" consistent="<<consistent<<" solutions="<<solutions<<" invD="<<invD<<" survivors="<<survivors<<" free histogram";for(int k=0;k<=12;k++)if(hist[k])cout<<" "<<k<<":"<<hist[k];cout<<endl;
}
