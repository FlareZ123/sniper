// Exact enumeration of constant-full-rank 3x4 F5 planes with a pure pencil.
// C++17; no randomized steps. All projective third matrices modulo a fixed
// standard shift pencil are exhausted, then quotient by all basis changes.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
constexpr int q=5,N=9765625;
using M=array<int,12>; // row-major 3x4
using V3=array<int,3>;
using V4=array<int,4>;
using B3=array<int,9>;
using B4=array<int,16>;
int mod(int x){ x%=q; return x<0?x+q:x; }
int inv(int x){ static int a[]={0,1,3,2,4}; assert(x>0&&x<5);return a[x]; }
M X={0,1,0,0, 0,0,1,0, 0,0,0,1};
M Y={4,0,0,0, 0,4,0,0, 0,0,4,0};
const int p5[]={1,5,25,125,625,3125,15625,78125,390625,1953125,9765625};
vector<V3> P2;
vector<V4> P3;
M comb(const M&a,const M&b,int s,int t){ M c; for(int i=0;i<12;i++)c[i]=mod(s*a[i]+t*b[i]);return c; }
M triple(const M&a,const M&b,const M&c,V3 s){ return comb(comb(a,b,s[0],s[1]),c,1,s[2]); }
int det3(const B3&a){return mod(a[0]*(a[4]*a[8]-a[5]*a[7])-a[1]*(a[3]*a[8]-a[5]*a[6])+a[2]*(a[3]*a[7]-a[4]*a[6]));}
V4 minors(const M&a){ V4 v; for(int j=0;j<4;j++){B3 b;int k=0;for(int r=0;r<3;r++)for(int c=0;c<4;c++)if(c!=j)b[k++]=a[r*4+c];v[j]=mod((j%2?-1:1)*det3(b));}return v;}
int rank4(B4 a){int r=0;for(int c=0;c<4;c++){int i=r;while(i<4&&!a[i*4+c])i++;if(i==4)continue;for(int j=c;j<4;j++)swap(a[i*4+j],a[r*4+j]);int k=inv(a[r*4+c]);for(int j=c;j<4;j++)a[r*4+j]=mod(a[r*4+j]*k);for(int t=r+1;t<4;t++){int k2=a[t*4+c];for(int j=c;j<4;j++)a[t*4+j]=mod(a[t*4+j]-k2*a[r*4+j]);}r++;}return r;}
B3 inverse3(B3 a){ B3 b={1,0,0,0,1,0,0,0,1};for(int c=0;c<3;c++){int i=c;while(i<3&&!a[i*3+c])i++;assert(i<3);for(int j=0;j<3;j++){swap(a[i*3+j],a[c*3+j]);swap(b[i*3+j],b[c*3+j]);}int k=inv(a[c*3+c]);for(int j=0;j<3;j++){a[c*3+j]=mod(k*a[c*3+j]);b[c*3+j]=mod(k*b[c*3+j]);}for(int t=0;t<3;t++)if(t!=c){int k2=a[t*3+c];for(int j=0;j<3;j++){a[t*3+j]=mod(a[t*3+j]-k2*a[c*3+j]);b[t*3+j]=mod(b[t*3+j]-k2*b[c*3+j]);}}}return b;}
struct Trans{ B3 u; B4 v; };
M transform_matrix(const Trans&t,const M&a){ M b{},c{};for(int i=0;i<3;i++)for(int j=0;j<4;j++){int z=0;for(int k=0;k<4;k++)z+=a[i*4+k]*t.v[k*4+j];b[i*4+j]=z%q;}for(int i=0;i<3;i++)for(int j=0;j<4;j++){int z=0;for(int k=0;k<3;k++)z+=t.u[i*3+k]*b[k*4+j];c[i*4+j]=z%q;}return c;}
// Returns rank of coefficient matrix of homogeneous cubic maximal-minor vector.
// 4 = pure pencil, 2 = irreducible quadratic common factor, 1 = common kernel.
int canonicalize(const M&a,const M&b,Trans&out){
 V4 v0=minors(a),v3=minors(b),k1=minors(comb(a,b,1,1)),k2=minors(comb(a,b,1,2));
 B4 v{}; for(int i=0;i<4;i++){int A=mod(k1[i]-v0[i]-v3[i]),B=mod(k2[i]-v0[i]-8*v3[i]);int v2=mod(3*(B-2*A)),v1=mod(A-v2);v[i*4]=v0[i];v[i*4+1]=v1;v[i*4+2]=v2;v[i*4+3]=v3[i];}
 int rank=rank4(v);if(rank!=4)return rank;
 B3 u{};for(int i=0;i<3;i++)for(int j=0;j<3;j++){int z=0;for(int k=0;k<4;k++)z+=a[i*4+k]*v[k*4+j+1];u[i*3+j]=z%q;}
 assert(det3(u)!=0);out={inverse3(u),v};assert(transform_matrix(out,a)==X);assert(transform_matrix(out,b)==Y);return 4;
}
int encode(M a){ // quotient by X,Y, then projectivize.
 int x=a[1],y=a[0];for(int i=0;i<12;i++)a[i]=mod(a[i]-x*X[i]+y*Y[i]);assert(a[0]==0&&a[1]==0);int i=2;while(i<12&&!a[i])i++;assert(i<12);int k=inv(a[i]),z=0;for(int j=2;j<12;j++)z+=mod(k*a[j])*p5[j-2];return z;
}
M decode(int z){M a{};for(int i=2;i<12;i++){a[i]=z%q;z/=q;}assert(!z);return a;}
int rowcode(const M&a,int r){return a[r*4]+5*a[r*4+1]+25*a[r*4+2]+125*a[r*4+3];}
uint16_t plus4[625][625],scale4[5][625];
bool forbidden[31][625];
int v4code(V4 a){return a[0]+5*a[1]+25*a[2]+125*a[3];}
V4 v4decode(int a){V4 x;for(int i=0;i<4;i++){x[i]=a%q;a/=q;}return x;}
int dot(V3 a,V3 b){return mod(a[0]*b[0]+a[1]*b[1]+a[2]*b[2]);}
int rowcomb(V3 a,const M&b){return plus4[plus4[scale4[a[0]][rowcode(b,0)]][scale4[a[1]][rowcode(b,1)]]][scale4[a[2]][rowcode(b,2)]];}
void prepare(){
 for(int z=1;z<125;z++){int a=z%5,b=z/5%5,c=z/25;int f=a?a:b?b:c;if(f==1)P2.push_back({a,b,c});}assert(P2.size()==31);
 for(int z=1;z<625;z++){V4 v=v4decode(z);int i=0;while(!v[i])i++;if(v[i]==1)P3.push_back(v);}assert(P3.size()==156);
 for(int a=0;a<625;a++){V4 x=v4decode(a);for(int k=0;k<5;k++){V4 y;for(int i=0;i<4;i++)y[i]=mod(k*x[i]);scale4[k][a]=v4code(y);}for(int b=0;b<625;b++){V4 y=v4decode(b);for(int i=0;i<4;i++)y[i]=mod(x[i]+y[i]);plus4[a][b]=v4code(y);}}
 for(int i=0;i<31;i++){int a=rowcomb(P2[i],X),b=rowcomb(P2[i],Y);for(int j=0;j<5;j++)for(int k=0;k<5;k++)forbidden[i][plus4[scale4[j][a]][scale4[k][b]]]=true;assert(count(forbidden[i],forbidden[i]+625,true)==25);}
}
bool valid(const M&p){int a=rowcode(p,0),b=rowcode(p,1),c=rowcode(p,2);for(int i=0;i<31;i++){auto v=P2[i];int z=plus4[plus4[scale4[v[0]][a]][scale4[v[1]][b]]][scale4[v[2]][c]];if(forbidden[i][z])return false;}return true;}
struct DSU{vector<int> p;DSU(int n):p(n){iota(p.begin(),p.end(),0);}int find(int a){return p[a]==a?a:p[a]=find(p[a]);}void join(int a,int b){a=find(a);b=find(b);if(a>b)swap(a,b);p[b]=a;}};
struct Line{V3 a,b,c;};
vector<Line> lines(){vector<Line> l;for(auto u:P2){vector<V3> v;V3 c{};for(auto x:P2)if(!dot(u,x))v.push_back(x);else c=x;assert(v.size()==6);l.push_back({v[0],v[1],c});}return l;}
int main(){prepare();vector<int32_t> ids(N,-3);int candidates=0,good=0;
 for(int first=0;first<10;first++)for(int rest=0;rest<p5[9-first];rest++){int z=p5[first]+p5[first+1]*rest;M p=decode(z);assert(encode(p)==z);candidates++;if(valid(p)){ids[z]=-1;good++;}else ids[z]=-2;}
 cout<<"projective quotient candidates "<<candidates<<" valid "<<good<<endl;assert(candidates==2441406);
 vector<Trans> stab;
 for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)for(int d=0;d<5;d++)if(mod(a*d-b*c)){int f=a?a:b?b:c?c:d;if(f!=1)continue;Trans t;assert(canonicalize(comb(X,Y,a,b),comb(X,Y,c,d),t)==4);stab.push_back(t);}assert(stab.size()==120);
 vector<int> reps,sizes;int covered=0;
 for(int z=1;z<N;z++)if(ids[z]==-1){int id=reps.size();reps.push_back(z);int size=0;M p=decode(z);for(auto&t:stab){int v=encode(transform_matrix(t,p));assert(ids[v]==-1||ids[v]==id);if(ids[v]==-1){ids[v]=id;size++;}}assert(ids[z]==id&&size>0&&120%size==0);sizes.push_back(size);covered+=size;}
 assert(covered==good);cout<<"marked-pure-pencil equivalence classes "<<reps.size()<<endl;
 DSU dsu(reps.size());vector<array<int,3>> profiles(reps.size());vector<set<int>> adjacent(reps.size());auto ls=lines();
 for(int id=0;id<(int)reps.size();id++){M p=decode(reps[id]);array<int,3> pr{};for(auto l:ls){M a=triple(X,Y,p,l.a),b=triple(X,Y,p,l.b),c=triple(X,Y,p,l.c);Trans t;int rank=canonicalize(a,b,t);if(rank==4){pr[0]++;int z=encode(transform_matrix(t,c));assert(ids[z]>=0);dsu.join(id,ids[z]);adjacent[id].insert(ids[z]);}else if(rank==2)pr[1]++;else if(rank==1)pr[2]++;else {cerr<<"unexpected coeff rank "<<rank<<"\n";return 2;}}
 assert(pr[0]+pr[1]+pr[2]==31&&pr[0]>=27&&pr[2]<=1);profiles[id]=pr;}
 map<array<int,3>,int> counts;map<int,int> markedcounts;map<int,int> orbitHist;map<int,int> classmembers;for(int id=0;id<(int)reps.size();id++){int r=dsu.find(id);assert(profiles[id]==profiles[r]);assert(adjacent[id].count(r));classmembers[r]++;orbitHist[sizes[id]]++;if(r==id){counts[profiles[id]]++;}}
 for(int id=0;id<(int)reps.size();id++){int r=dsu.find(id);assert((int)adjacent[id].size()==classmembers[r]);} // direct completeness of re-marking
 cout<<"unmarked plane equivalence classes "<<classmembers.size()<<endl;
 cout<<"profile pure quadratic common-kernel -> classes\n";int common=0;for(auto [k,v]:counts){cout<<k[0]<<" "<<k[1]<<" "<<k[2]<<" -> "<<v<<"\n";if(k[2])common+=v;}cout<<"common-kernel types "<<common<<endl;assert(common==16);
 cout<<"representatives (base-five quotient code; orbit size; pure/quadratic/common)\n";for(auto [id,n]:classmembers){auto p=profiles[id];cout<<reps[id]<<" "<<n<<" "<<p[0]<<" "<<p[1]<<" "<<p[2]<<"\n";}
}
