// Independent rank-eight fixed-kernel monomial-family complete parameter exclusion.
// GF(4)[r]/(r^9+r^4+1), packed base-4 polynomial coefficients.
#include <array>
#include <vector>
#include <iostream>
#include <cassert>
#include <algorithm>
#include <cstdint>
using namespace std;
constexpr int Q=1<<18,N=(Q-1)/3,R=4,Z=2;
constexpr int T[4][4]={{0,0,0,0},{0,1,2,3},{0,2,3,1},{0,3,1,2}};
int sc(int a,int x){int z=0;for(int i=0;i<9;i++)z|=T[a][(x>>(2*i))&3]<<(2*i);return z;}
int sh(int x){int h=x>>16;return ((x<<2)&(Q-1))^h^(h<<8);}
int mul0(int a,int b){int z=0;for(int j=8;j>=0;j--)z=sh(z)^sc((b>>(2*j))&3,a);return z;}
int pw0(int a,int e){int z=1;while(e){if(e&1)z=mul0(z,a);a=mul0(a,a);e>>=1;}return z;}
vector<int> ex(Q-1),lg(Q,-1);
int mul(int a,int b){return a&&b?ex[(lg[a]+lg[b])%(Q-1)]:0;}
int inv(int a){assert(a);return ex[(Q-1-lg[a])%(Q-1)];}
int cls(int a){assert(a);return lg[a]%N;}
struct Vec{int x,y;};
Vec add(Vec a,Vec b){return {a.x^b.x,a.y^b.y};}
Vec scale(int c,Vec v){return {sc(c,v.x),sc(c,v.y)};}
int det(Vec a,Vec b){return mul(a.x,b.y)^mul(a.y,b.x);}
vector<int> basis(vector<int> a){array<int,9>p{};vector<int>b;for(int x:a){for(int j=8;j>=0;j--){int d=x>>(2*j)&3;if(!d)continue;if(p[j])x^=sc(d,p[j]);else {p[j]=sc(T[d][2]==1?2:d==1?1:3,x);b.push_back(x);break;}}}return b;}
vector<vector<int>> projective(int n){vector<vector<int>> out;for(int x=1;x<(1<<(2*n));x++){vector<int> a(n);int k=0;for(int j=0;j<n;j++){a[j]=(x>>(2*j))&3;if(!k&&a[j])k=a[j];}if(k==1)out.push_back(a);}return out;}
int main(){
 int g=0;for(int a=2;a<Q;a++){bool ok=true;for(int p:{3,7,19,73})if(pw0(a,(Q-1)/p)==1)ok=false;if(ok){g=a;break;}}
 assert(g);int a=1;for(int i=0;i<Q-1;i++){assert(lg[a]<0);ex[i]=a;lg[a]=i;a=mul0(a,g);}assert(a==1);for(int i=1;i<Q;i++)assert(lg[i]>=0);cout<<"primitive="<<g<<" classes="<<N<<'\n';
 int r[13];r[0]=1;for(int i=1;i<13;i++)r[i]=mul(R,r[i-1]);
 int A=1^r[6]^sc(Z,r[12]),B=sc(Z,r[2])^r[4]^sc(Z,r[10]);int b=mul(B,inv(A));int h=mul(r[6],b)^r[4];
 vector<Vec> W={{1,0},{r[2],h},{r[4],b},{r[6],1}};
 vector<int> factors={1,R,1^R,2^R,3^R};
 auto dirs=projective(4);assert(dirs.size()==85);vector<int> cover(N);int left=N,idx=0;
 for(auto co:dirs){Vec u={0,0};for(int i=0;i<4;i++)u=add(u,scale(co[i],W[i]));assert(u.x);vector<int> d;for(auto v:W)d.push_back(det(u,v));int dim0=basis(d).size();int m=d.size();for(int i=0;i<m;i++)d.push_back(mul(R,d[i]));auto bas=basis(d);assert(dim0==3&&bas.size()==6);auto ps=projective(bas.size());assert(ps.size()==1365);int newc=0;
 for(auto v:ps){int z=0;for(int i=0;i<6;i++)z^=sc(v[i],bas[i]);assert(z);for(int f:factors){int C=(cls(mul(f,u.x))-cls(z)+N)%N;if(cover[C]++==0){left--;newc++;}}}
 idx++;cout<<"direction "<<idx<<" newly excluded="<<newc<<" remaining="<<left<<'\n';if(!left)break;
 }
 int hist[1000]{};for(int c:cover){assert(c<1000);hist[c]++;}cout<<"final remaining="<<left<<" coverage histogram";for(int i=0;i<1000;i++)if(hist[i])cout<<' '<<i<<':'<<hist[i];cout<<'\n';
 if(left){auto dirs5=projective(5);int successes=0;for(int j=0;j<N;j++)if(!cover[j]){int c=ex[j];vector<Vec>S=W;for(auto &v:S)v.y=mul(v.y,c);S.push_back({0,1});bool ok=true;for(auto co:dirs5){Vec u={0,0};for(int i=0;i<5;i++)u=add(u,scale(co[i],S[i]));vector<int>d;for(auto v:S)d.push_back(det(u,v));if(basis(d).size()!=4){ok=false;break;}for(int i=0;i<5;i++)d.push_back(mul(R,d[i]));if(basis(d).size()!=8){ok=false;break;}}if(ok){successes++;cout<<"survivor packed c="<<c<<'\n';}}cout<<"full splitting successes="<<successes<<'\n';}
}
