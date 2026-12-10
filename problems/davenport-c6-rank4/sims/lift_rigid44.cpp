#include <array>
#include <vector>
#include <map>
#include <algorithm>
#include <iostream>
#include <numeric>
#include <cassert>
#include <cstdint>
using namespace std;
using V=array<int,4>; using X=array<int,20>;using B=array<int,10>;using Tri=array<int,3>;using T12=array<int,12>;
const int inv[5]={0,1,3,2,4};
int mod(int x){return (x%5+5)%5;}
const array<V,12> Y={V{2,3,0,0},V{2,3,0,0},V{3,4,0,0},V{3,4,0,0},V{0,1,2,0},V{0,1,2,0},V{0,1,3,0},V{0,1,3,0},V{3,3,2,0},V{3,3,2,0},V{3,3,3,0},V{3,3,3,0}};
vector<Tri> M;int mi[4][4][4],mx[4][4];vector<pair<int,int>> M2;X T{};
vector<int> pure,mixed;
vector<vector<Tri>> classes;
int det(V a,V b,V c){return mod(a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]));}
void init(){
 for(int i=0;i<4;i++)for(int j=i;j<4;j++)for(int k=j;k<4;k++){int z=M.size();M.push_back({i,j,k});if(k==3)mixed.push_back(z);else pure.push_back(z);Tri p{i,j,k};do{mi[p[0]][p[1]][p[2]]=z;}while(next_permutation(p.begin(),p.end()));}
 for(int i=0;i<4;i++)for(int j=i;j<4;j++){mx[i][j]=mx[j][i]=M2.size();M2.push_back({i,j});}
 T[mi[0][0][0]]=1;T[mi[0][0][1]]=4;T[mi[0][2][2]]=1;T[mi[1][1][1]]=1;
 int D[16]={};for(int w=0;w<16;w++)for(int g=0;g<12;g++)if(__builtin_popcount(w&(g+4))%2)D[w]|=1<<g;
 map<int,vector<Tri>> cl;for(int a=0;a<12;a++)for(int b=a+1;b<12;b++)for(int c=b+1;c<12;c++){int m=(1<<a)|(1<<b)|(1<<c),q=m;for(int d:D)q=min(q,m^d);cl[q].push_back({a,b,c});}for(auto&[m,z]:cl)classes.push_back(z);assert(classes.size()==116);
}
// row-echelon basis in width N, normalized pivots, reduce by prior pivots
// returns inserted pivot or -1
 template<size_t N>int insert(array<array<int,N>,N>&basis,array<int,N>v){for(int i=0;i<N;i++){int c=v[i];if(c){if(basis[i][i]){for(int j=i;j<N;j++)v[j]=mod(v[j]-c*basis[i][j]);}else{for(int j=i;j<N;j++)v[j]=mod(v[j]*inv[c]);basis[i]=v;return i;}}}return -1;}
 template<size_t N>array<int,N> reduce(const array<array<int,N>,N>&basis,array<int,N>v){for(int i=0;i<N;i++)if(v[i]&&basis[i][i]){int c=v[i];for(int j=i;j<N;j++)v[j]=mod(v[j]-c*basis[i][j]);}return v;}
vector<X> nullspace(const vector<X>&rows){array<X,20> b{};for(auto&r:rows)insert(b,r);vector<X> out;for(int i=0;i<20;i++)if(!b[i][i]){X x{};x[i]=1;for(int j=19;j>=0;j--)if(b[j][j]){int z=0;for(int k=j+1;k<20;k++)z+=b[j][k]*x[k];x[j]=mod(-z);}out.push_back(x);}return out;}
B contract(const X&t,V a){B b{};for(int i=0;i<10;i++){auto [j,k]=M2[i];for(int l=0;l<4;l++)b[i]+=t[mi[j][k][l]]*a[l];b[i]=mod(b[i]);}return b;}
vector<V> directions(){vector<V>v;for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)for(int d=0;d<5;d++){V x{a,b,c,d};int i=0;while(i<4&&!x[i])i++;if(i<4&&x[i]==1)v.push_back(x);}return v;}
vector<V> dirs;vector<B> Td;
// Test compatibility of the projected-nonrigid a by reducing RHS for each projective direction.
bool nonrigid(const vector<X>&ann,int g,V& witness){B y=contract(T,Y[g]);for(int i=0;i<(int)dirs.size();i++){auto a=dirs[i];array<B,10>b{};for(auto&v:ann)insert(b,contract(v,a));B u=reduce(b,y),v=reduce(b,Td[i]);for(int s=1;s<5;s++){bool rigid=true;for(int j=0;j<3;j++)if(mod(s*a[j]-2*Y[g][j]))rigid=false;if(rigid)continue;bool ok=true;for(int j=0;j<10;j++)if(mod(u[j]-3*s*v[j])){ok=false;break;}if(ok){for(int j=0;j<4;j++)witness[j]=mod(s*a[j]);return true;}}}return false;}
// A class row's coefficients: pure part fixed, mixed terms from each member triple.
struct Member {Tri J; array<B,3> lin;array<B,3> quad;};
struct Row {X base{};vector<Member> members;};
vector<Row> rowsFor(int g){vector<Row>rs;for(auto&cl:classes){bool avoid=true;for(auto j:cl)if(find(j.begin(),j.end(),g)!=j.end())avoid=false;if(!avoid)continue;Row r;for(auto J:cl){Member mem{};mem.J=J;for(int a=0;a<3;a++)for(int b=0;b<3;b++)for(int c=0;c<3;c++)r.base[mi[a][b][c]]+=Y[J[0]][a]*Y[J[1]][b]*Y[J[2]][c];
 for(int h=0;h<3;h++){int j=(h+1)%3,k=(h+2)%3;for(int a=0;a<3;a++)for(int b=0;b<3;b++)mem.lin[h][mx[a][b]]+=Y[J[j]][a]*Y[J[k]][b];for(int a=0;a<3;a++)mem.quad[h][mx[a][3]]=Y[J[h]][a];}
 r.members.push_back(mem);}for(int&x:r.base)x=mod(x);rs.push_back(r);}assert(rs.size()==61);return rs;}
// Map mixed monomial (i,j,3) to bilinear index (i,j).
B mixedRow(const Row&r,const T12&t){B v{};for(auto&m:r.members){int a=t[m.J[0]],b=t[m.J[1]],c=t[m.J[2]];int ts[3]={a,b,c},qs[3]={b*c,a*c,a*b};for(int h=0;h<3;h++)for(int j=0;j<10;j++)v[j]+=ts[h]*m.lin[h][j]+qs[h]*m.quad[h][j];v[mx[3][3]]+=a*b*c;}for(int&x:v)x=mod(x);return v;}
struct Rdata{vector<Row>r;vector<int> basis; vector<array<int,8>> coeff;vector<int> other;};
Rdata prepare(int g){Rdata d;d.r=rowsFor(g); // use linear elimination on pure part, recording combinations of independent original rows.
 array<B,10> basis{};array<array<int,8>,10>comb{};
 for(int i=0;i<61;i++){B v{};for(int j=0;j<10;j++)v[j]=d.r[i].base[pure[j]];array<int,8> c{};int p=-1;for(int j=0;j<10;j++)if(v[j]){int z=v[j];if(basis[j][j]){for(int k=j;k<10;k++)v[k]=mod(v[k]-z*basis[j][k]);for(int k=0;k<8;k++)c[k]=mod(c[k]+z*comb[j][k]);}else{p=j;break;}}
 if(p>=0){int k=d.basis.size();assert(k<8);int z=inv[v[p]];for(int j=p;j<10;j++)basis[p][j]=mod(v[j]*z);for(int j=0;j<k;j++)comb[p][j]=mod(-c[j]*z);comb[p][k]=z;d.basis.push_back(i);}else{d.other.push_back(i);d.coeff.push_back(c);}}
 assert(d.basis.size()==8);
 for(int i=0;i<(int)d.other.size();i++)for(int j:pure){int z=d.r[d.other[i]].base[j];for(int k=0;k<8;k++)z-=d.coeff[i][k]*d.r[d.basis[k]].base[j];assert(!mod(z));}
 for(auto&r:d.r){int z=0;for(int j=0;j<20;j++)z+=r.base[j]*T[j];assert(mod(z)==1);}
 return d;}
// rank of K=U_g^0 intersect r Sym^2(V), stop once full.
int mixedRank(const Rdata&d,const T12&t){array<B,10>basis{};B br[8];for(int i=0;i<8;i++)br[i]=mixedRow(d.r[d.basis[i]],t);int rank=0;for(int i=0;i<(int)d.other.size();i++){B v=mixedRow(d.r[d.other[i]],t);auto c=d.coeff[i];for(int j=0;j<10;j++){int z=v[j];for(int k=0;k<8;k++)z-=c[k]*br[k][j];v[j]=mod(z);}if(insert(basis,v)>=0&&++rank==10)return 10;}return rank;}
vector<X> allRows(const Rdata&d,const T12&t){vector<X>rs;for(auto&r:d.r){X x=r.base;B v=mixedRow(r,t);for(int i=0;i<10;i++){auto [j,k]=M2[i];x[mi[j][k][3]]=v[i];}rs.push_back(x);}return rs;}
int main(int argc,char**argv){init();dirs=directions();for(auto a:dirs)Td.push_back(contract(T,a));assert(dirs.size()==156);vector<int> gs(12);iota(gs.begin(),gs.end(),0);if(argc>1)gs={atoi(argv[1])};for(int g:gs){Rdata d=prepare(g);
 // The two-dimensional projected annihilator is obtained by forcing the ten
 // mixed coordinates of the cubic functional to zero. Check all 156 directions.
 auto pr=allRows(d,T12{});
 for(int j:mixed){X row{};row[j]=1;pr.push_back(row);}
 auto pns=nullspace(pr);assert(pns.size()==2);V pw{};assert(!nonrigid(pns,g,pw));
 // choose three independent labels other than g as shear pivots
 vector<int> free;array<bool,12>fixed{};bool found=false;for(int i=0;i<12&&!found;i++)for(int j=i+1;j<12&&!found;j++)for(int k=j+1;k<12&&!found;k++)if(i!=g&&j!=g&&k!=g&&det(Y[i],Y[j],Y[k])){fixed[i]=fixed[j]=fixed[k]=true;found=true;}assert(found);for(int i=0;i<12;i++)if(i!=g&&!fixed[i])free.push_back(i);assert(free.size()==8);T12 t{};
 long long cnt[11]={};long long total=0,skip=0,bad=0;vector<int> hist(11);
 auto test=[&](){total++;bool eligible=false;for(int j=0;j<6;j++)if(j/2!=g/4&&t[2*j]!=t[2*j+1])eligible=true;if(!eligible){skip++;return;}
 int rank=mixedRank(d,t);cnt[rank]++;if(rank==10)return;auto rows=allRows(d,t);auto ns=nullspace(rows);assert((int)ns.size()==12-rank);for(auto&b:ns)for(auto&r:rows){int z=0;for(int j=0;j<20;j++)z+=b[j]*r[j];assert(!mod(z));}V a{};if(nonrigid(ns,g,a)){bad++;if(bad<=20){cout<<"NONRIGID g="<<g<<" rank="<<rank<<" t=";for(int z:t)cout<<z;cout<<" a=";for(int z:a)cout<<z;cout<<"\n";}}};
 // Scaling: first nonzero free coordinate =1. Zero is ineligible.
 for(int lead=0;lead<8;lead++){t.fill(0);t[free[lead]]=1;auto rec=[&](auto&&self,int i)->void{if(i==8){test();return;}for(int z=0;z<5;z++){t[free[i]]=z;self(self,i+1);}};rec(rec,lead+1);}
 cout<<"g "<<g<<" total "<<total<<" skipped "<<skip<<" rankK counts ";for(auto c:cnt)cout<<c<<" ";cout<<" bad "<<bad<<"\n"<<flush;assert(!bad);assert(total==97656&&skip==156);
 }}
