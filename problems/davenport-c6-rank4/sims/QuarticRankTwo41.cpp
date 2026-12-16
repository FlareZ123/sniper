#include <array>
#include <vector>
#include <map>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <cassert>
#include <fstream>
using namespace std;
using V=array<int,2>;using R=array<int,4>;using Q=array<int,4>;using Tup=array<int,12>;using Tr=array<int,3>;using Mat=array<int,6>;
const V dirs[7]={{0,0},{1,0},{1,1},{1,2},{1,3},{1,4},{0,1}};
const Q forms[4]={{0,0,1,0},{0,1,0,1},{0,1,0,2},{1,0,1,1}};
const int inv[5]={0,1,3,2,4};
vector<vector<Tr>> cls;vector<int> C;int W[16];int md(int a){a%=5;return a<0?a+5:a;}int mul(int a,int b){return a*b%5;}int pow4(int a){return a?1:0;}
int polar(Q f,V a,V b,V c){return md(f[0]*a[0]*b[0]*c[0]+2*f[1]*(a[0]*b[0]*c[1]+a[0]*b[1]*c[0]+a[1]*b[0]*c[0])+2*f[2]*(a[0]*b[1]*c[1]+a[1]*b[0]*c[1]+a[1]*b[1]*c[0])+f[3]*a[1]*b[1]*c[1]);}
V scale(V a,int s){return{mul(a[0],s),mul(a[1],s)};}
V add(V a,V b){return {md(a[0]+b[0]),md(a[1]+b[1])};}
int det(V a,V b){return md(a[0]*b[1]-a[1]*b[0]);}
void setup(){map<int,vector<Tr>> M;for(int w=0;w<16;w++)for(int i=0;i<12;i++)W[w]|=(__builtin_popcount(w&(i+4))&1)<<i;
for(int i=0;i<12;i++)for(int j=i+1;j<12;j++)for(int k=j+1;k<12;k++){int m=(1<<i)|(1<<j)|(1<<k),key=m;for(int w:W)key=min(key,m^w);M[key].push_back({i,j,k});}for(auto&c:M)cls.push_back(c.second);assert(cls.size()==116);for(int m=0;m<4096;m++){int t=0;for(int i=0;i<12;i++)if(m>>i&1)t^=i+4;if(!t)C.push_back(m);}assert(C.size()==256);}
vector<int> signs[4096];
vector<int>& reps(int S){auto& out=signs[S];if(out.size())return out;bool seen[4096]={};for(int m=0;m<4096;m+=2)if((m&S)==m&&!seen[m]){out.push_back(m);for(int c:C)if(!(c&1))seen[m^(c&S)]=true;}return out;}
struct Eq{vector<pair<Tr,int>> ts;};
vector<Eq> equations(int f,const Tup& u){vector<Eq> eq;for(auto&cl:cls){Eq e;for(auto tr:cl){int v=polar(forms[f],dirs[u[tr[0]]],dirs[u[tr[1]]],dirs[u[tr[2]]]);if(v)e.ts.push_back({tr,v});}assert(e.ts.size()!=1);if(e.ts.size())eq.push_back(e);}return eq;}
bool sat(const vector<Eq>& eq,const Tup&s){for(auto&e:eq){int v=0;for(auto [t,c]:e.ts)v+=c*s[t[0]]*s[t[1]]*s[t[2]];if(md(v))return false;}return true;}
Q triple(V a,V b,V c){return{md(a[0]*b[0]*c[0]),md(a[0]*b[0]*c[1]+a[0]*b[1]*c[0]+a[1]*b[0]*c[0]),md(a[0]*b[1]*c[1]+a[1]*b[0]*c[1]+a[1]*b[1]*c[0]),md(a[1]*b[1]*c[1])};}
bool full(array<V,12> v){v[0]=scale(v[0],4);Q piv[4]{};int rank=0;for(auto &cl:cls){Q a{};for(auto t:cl){Q b=triple(v[t[0]],v[t[1]],v[t[2]]);for(int i=0;i<4;i++)a[i]=md(a[i]+b[i]);}for(int i=0;i<4;i++)if(a[i]){if(piv[i][i]){int k=a[i];for(int j=i;j<4;j++)a[j]=md(a[j]-k*piv[i][j]);}else{int k=inv[a[i]];for(int j=i;j<4;j++)piv[i][j]=mul(a[j],k);if(++rank==4)return true;break;}}}return false;}
struct Counts{uint64_t dir=0,scalars=0,sat=0,full=0,quart=0,sol=0,root2=0,root2q=0;array<uint64_t,7> roots{};};
// Signed tuples v have v0=q for coordinate purposes (actual unsigned y0=-q).
// D vanishes on the midpoint signed cube shifted by +/-q.
void test(int f,const Tup& u,const Tup&s,Counts& ct,ostream& os){array<V,12> v;for(int i=0;i<12;i++)v[i]=scale(dirs[u[i]],s[i]);if(!full(v))return;ct.full++;
 V q=v[0],r=det(q,{1,0})?V{1,0}:V{0,1};int dinv=inv[det(q,r)];array<V,12> z;for(int i=0;i<12;i++)z[i]={mul(det(v[i],r),dinv),mul(det(q,v[i]),dinv)};
 Q cc={polar(forms[f],q,q,q),mul(3,polar(forms[f],q,q,r)),mul(3,polar(forms[f],q,r,r)),polar(forms[f],r,r,r)};Q a={mul(cc[0],inv[3]),cc[1],mul(cc[2],4),mul(cc[3],3)};
 V total{};for(auto t:z)total=add(total,t);uint32_t pts=0;for(int c:C){V t=total;for(int i=0;i<12;i++)if(c>>i&1)t=add(t,scale(z[i],3));t=scale(t,3);int y=t[1];pts|=1u<<(md(t[0]+1)+5*y);pts|=1u<<(md(t[0]-1)+5*y);}if(pts==((1u<<25)-1))return;
 vector<Mat> rows;for(int i=0;i<25;i++)if(pts>>i&1){int x=i%5,y=i/5,xx=mul(x,x),yy=mul(y,y);Mat rr={pow4(y),xx,mul(x,y),yy,1,md(-a[0]*pow4(x)-a[1]*xx*x*y-a[2]*xx*yy-a[3]*x*yy*y)};rows.push_back(rr);}
 vector<int> piv;int n=rows.size(),rank=0;for(int j=0;j<5;j++){int k=rank;while(k<n&&!rows[k][j])k++;if(k==n)continue;swap(rows[k],rows[rank]);auto &row=rows[rank];int t=inv[row[j]];for(int i=j;i<=5;i++)row[i]=mul(row[i],t);for(int k=0;k<n;k++)if(k!=rank&&rows[k][j]){int t=rows[k][j];for(int i=j;i<=5;i++)rows[k][i]=md(rows[k][i]-t*row[i]);}piv.push_back(j);rank++;}for(int k=rank;k<n;k++)if(rows[k][5])return;ct.quart++;
 int free=1;for(int i=rank;i<5;i++)free*=5;bool hasroot2=false,hasroot2q=false;for(int j=0;j<free;j++){array<int,5> w{};int t=j;for(int i=0;i<5;i++)if(find(piv.begin(),piv.end(),i)==piv.end()){w[i]=t%5;t/=5;}for(int k=0;k<rank;k++){int v=rows[k][5];for(int i=0;i<5;i++)if(i!=piv[k])v-=rows[k][i]*w[i];w[piv[k]]=md(v);}ct.sol++;
 int roots=0;for(int i=1;i<=6;i++){int x=dirs[i][0],y=dirs[i][1];if(!md(a[0]*pow4(x)+a[1]*x*x*x*y+a[2]*x*x*y*y+a[3]*x*y*y*y+w[0]*pow4(y)))roots++;}ct.roots[roots]++;if(roots<2)continue;hasroot2=true;if(!a[0])hasroot2q=true;
 os<<f<<' ';for(auto v:z)os<<v[0]+5*v[1]<<',';os<<' ';for(int x:a)os<<x;for(int x:w)os<<x;os<<' '<<roots<<' '<<__builtin_popcount(pts)<<'\n';
 }if(hasroot2)ct.root2++;if(hasroot2q)ct.root2q++;
}

int polar_table[7][7][7];
bool rowok(R a){for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)if(polar_table[a[i]][a[j]][a[k]])return false;return true;}
bool transmin(R a){for(int t=1;t<4;t++){R b;for(int i=0;i<4;i++)b[i]=a[i^t];if(b<a)return false;}return true;}
bool allclasses(const Tup&u){for(auto&cl:cls){int n=0;for(auto tr:cl)n+=polar_table[u[tr[0]]][u[tr[1]]][u[tr[2]]]!=0;if(n==1)return false;}return true;}

void scalars(int f,const Tup& u,Counts& c){int S=0;for(int i=0;i<12;i++)if(u[i])S|=1<<i;auto eq=equations(f,u);c.dir++;
  int F=S^1;for(int m=F;;m=(m-1)&F){Tup s{};for(int i=0;i<12;i++)if(S>>i&1)s[i]=(m>>i&1)?2:1;for(int sign:reps(S)){Tup t=s;for(int i=1;i<12;i++)if(sign>>i&1)t[i]=md(-t[i]);c.scalars++;if(!sat(eq,t))continue;c.sat++;test(f,u,t,c,cout);}if(!m)break;}
}
int main(){setup();Counts ct[4];for(int f=0;f<4;f++){
 for(int a=0;a<7;a++)for(int b=0;b<7;b++)for(int c=0;c<7;c++)polar_table[a][b][c]=polar(forms[f],dirs[a],dirs[b],dirs[c]);
 vector<R> rows,As,Bs;for(int a=0;a<7;a++)for(int b=0;b<7;b++)for(int c=0;c<7;c++)for(int d=0;d<7;d++){R r{a,b,c,d};if(!rowok(r))continue;rows.push_back(r);if(a&&b<=c&&c<=d)As.push_back(r);if(transmin(r))Bs.push_back(r);}
 for(R a:As)for(R b:Bs){int dom[4];for(int k=0;k<4;k++){int m=0;for(int c=0;c<7;c++){bool ok=true;for(int i=0;i<4;i++)if(polar_table[a[i]][b[i^k]][c])ok=false;if(ok)m|=1<<c;}dom[k]=m;}
  for(R c:rows){if(c<b)continue;bool ok=true;for(int k=0;k<4;k++)if(!(dom[k]>>c[k]&1)){ok=false;break;}if(!ok)continue;Tup u;copy(a.begin(),a.end(),u.begin());copy(b.begin(),b.end(),u.begin()+4);copy(c.begin(),c.end(),u.begin()+8);int mask=0;for(int x:u)if(x)mask|=1<<x;if(__builtin_popcount(mask)<2)continue;if(!allclasses(u))continue;scalars(f,u,ct[f]);}
 }
 auto &c=ct[f];cerr<<f<<" directions "<<c.dir<<" scalars "<<c.scalars<<" sat "<<c.sat<<" full "<<c.full<<" quartic "<<c.quart<<" solutions "<<c.sol<<" root2 "<<c.root2<<" root2q "<<c.root2q<<" roots";for(int i=0;i<7;i++)cerr<<' '<<c.roots[i];cerr<<'\n';
 }}
