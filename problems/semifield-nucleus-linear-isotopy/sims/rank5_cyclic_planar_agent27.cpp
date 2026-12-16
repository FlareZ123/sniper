#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
constexpr int Q=81,W=80,q=9,n=5;
uint8_t addt[Q][Q],mult[Q][Q],invt[Q],negt[Q],power[Q][81],ex[W],lg[Q],frob[Q];
vector<int> F;int zeta;
using Vec=array<uint8_t,5>;
int pmod(int x,int m){int r=x%m;return r<0?r+m:r;}
void setup(){
 for(int x=0;x<Q;x++)for(int y=0;y<Q;y++){int z=0,b=1;for(int i=0;i<4;i++,b*=3)z+=((x/b+y/b)%3)*b;addt[x][y]=z;}
 for(int x=0;x<Q;x++)negt[x]=addt[x][x];
 int red=0;for(int a=1;a<Q;a++)if(a%3){int x=1;array<bool,Q> seen{};bool ok=true;for(int i=0;i<W;i++){if(!x||seen[x]){ok=false;break;}seen[x]=true;int top=x/27;x=x*3%81;if(top)x=addt[x][top==1?negt[a]:a];}if(ok&&x==1){red=a;break;}}
 assert(red==5);cout<<"primitive polynomial low encoding "<<red<<endl;int x=1;fill(lg,lg+Q,255);for(int i=0;i<W;i++){assert(x&&lg[x]==255);ex[i]=x;lg[x]=i;int top=x/27;x=x*3%81;if(top)x=addt[x][top==1?negt[red]:red];}assert(x==1);
 for(int x=0;x<Q;x++)for(int y=0;y<Q;y++)mult[x][y]=x&&y?ex[(lg[x]+lg[y])%W]:0;
 for(int x=1;x<Q;x++)invt[x]=ex[(W-lg[x])%W];
 for(int x=0;x<Q;x++){power[x][0]=1;for(int j=1;j<=80;j++)power[x][j]=mult[power[x][j-1]][x];frob[x]=power[x][9];if(frob[x]==x)F.push_back(x);}
 assert(F.size()==9);zeta=ex[16];assert(power[zeta][5]==1&&zeta!=1);
}
int id(int x0,int x1,int x2){return (x0*Q+x1)*Q+x2;}
vector<Vec> vectors(){
 vector<bool> seen(Q*Q*Q);vector<Vec> vs;
 for(int x0:F)for(int x1=0;x1<Q;x1++)for(int x2=0;x2<Q;x2++)if(x0||x1||x2){
   if(seen[id(x0,x1,x2)])continue;
   for(int a:F)if(a)for(int j=0;j<5;j++){
     int y0=mult[a][x0],y1=mult[mult[a][x1]][power[zeta][j]],y2=mult[mult[a][x2]][power[zeta][2*j]];
     seen[id(y0,y1,y2)]=true;
   }
   if((x1&&x2)||(x0&&(x1||x2)))vs.push_back({(uint8_t)x0,(uint8_t)x1,(uint8_t)x2,frob[x2],frob[x1]});
 }
 assert(vs.size()==1472); // 1477 orbits minus unit and four single-pair orbits
 mt19937 rng(20261202);shuffle(vs.begin(),vs.end(),rng);return vs;
}
using Params=array<uint8_t,6>; // a,b,c,d,e,f
void coeff(const Params&p,uint8_t C[5][5]){
 for(int j=0;j<5;j++)C[0][j]=C[j][0]=1;
 C[1][1]=p[0];C[4][4]=frob[p[0]];
 C[1][2]=C[2][1]=p[1];C[4][3]=C[3][4]=frob[p[1]];
 C[1][3]=C[3][1]=p[2];C[4][2]=C[2][4]=frob[p[2]];
 C[1][4]=C[4][1]=p[3];
 C[2][2]=p[4];C[3][3]=frob[p[4]];
 C[2][3]=C[3][2]=p[5];
}
// Exact elimination on the split 5x5 multiplication matrix over F81.
bool invertible(const uint8_t C[5][5],const Vec&x){
 uint8_t A[5][5];for(int i=0;i<5;i++)for(int j=0;j<5;j++){int k=(i-j+5)%5;A[i][j]=mult[C[k][j]][x[k]];}
 for(int j=0;j<5;j++){
   if(!A[j][j]){int i=j+1;while(i<5&&!A[i][j])i++;if(i==5)return false;for(int k=j;k<5;k++)swap(A[i][k],A[j][k]);}
   if(j==4)return true;int inv=invt[A[j][j]];
   for(int i=j+1;i<5;i++)if(A[i][j]){int m=negt[mult[A[i][j]][inv]];for(int k=j+1;k<5;k++)A[i][k]=addt[A[i][k]][mult[m][A[j][k]]];}
 }
 return true;
}
Params normalize(const Params&p){
 int A=lg[p[0]],E=lg[p[4]],r=pmod(E+2*A,5),X=(E+2*A-r)/5,Y=pmod(A+2*X,W);X=pmod(X,W);
 Params t={1,ex[pmod(lg[p[1]]+X-8*Y,W)],ex[pmod(lg[p[2]]-8*X+9*Y,W)],ex[pmod(lg[p[3]]+10*X,W)],ex[r],ex[pmod(lg[p[5]]+10*Y,W)]};
 assert(frob[t[3]]==t[3]&&frob[t[5]]==t[5]);return t;
}
Params reindex(const Params&p,int u){uint8_t C[5][5];coeff(p,C);return {C[u%5][u%5],C[u%5][2*u%5],C[u%5][3*u%5],C[u%5][4*u%5],C[2*u%5][2*u%5],C[2*u%5][3*u%5]};}
Params canonical(const Params&p){Params a=normalize(p);for(int u=2;u<5;u++)a=min(a,normalize(reindex(p,u)));return a;}
void show(const Params&p){for(int x:p)cout<<int(lg[x])<<" ";}
int main(){setup();auto vs=vectors();cout<<"projective cyclic reps "<<vs.size()<<endl;
 vector<Vec> singles;for(int j=0;j<10;j++){int x=ex[j];singles.push_back({0,(uint8_t)x,0,0,frob[x]});singles.push_back({0,0,(uint8_t)x,frob[x],0});}
 uint8_t C[5][5];long long tested=0,cheap=0,detchecks=0;vector<Params> good;set<Params> canon;
 auto start=chrono::steady_clock::now();
 for(int r=0;r<5;r++)for(int B=0;B<W;B++)for(int D=0;D<W;D++){
   bool pass=(B+D)%5!=0&&pmod(D-B-r,5)!=0;
   Params test={1,ex[B],ex[D],1,ex[r],1};coeff(test,C);bool brute=true;for(const Vec&x:singles)if(!invertible(C,x)){brute=false;break;}assert(brute==pass);
   tested+=64;if(!pass)continue;cheap+=64;
   for(int d:F)if(d)for(int f:F)if(f){Params P={1,ex[B],ex[D],(uint8_t)d,ex[r],(uint8_t)f};coeff(P,C);bool ok=true;
     for(const Vec&x:vs){detchecks++;if(!invertible(C,x)){ok=false;break;}}
     if(ok){good.push_back(P);canon.insert(canonical(P));cout<<"division normalized logs ";show(P);cout<<endl;}
   }
 }
 cout<<"tested "<<tested<<" cheap passes "<<cheap<<" determinant checks "<<detchecks<<" division normalized "<<good.size()<<" normalizer classes "<<canon.size()<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 int obstructions=0;for(const auto&P:canon){Params twist=P;for(auto&x:twist)x=power[x][3];bool same=canonical(twist)==P;cout<<"class logs ";show(P);cout<<" cube same="<<same<<endl;if(!same)obstructions++;}
 cout<<"cube-obstructed classes "<<obstructions<<endl;
 assert(tested==2048000&&cheap==1310720&&good.size()==12&&canon.size()==3&&obstructions==0);
 // Field K=F81[z]/(z^5-g), descent rho(z)=delta/z with delta=g^50 in F9.
 // e1=z,e2=z^2,e3=delta^2/z^2,e4=delta/z; T(z)=zeta*z.
 // Normalize the monomial polar by (I+T^j)^(-1) so unit is e0.
 Params fld={1,ex[61],ex[50],ex[50],ex[31],ex[20]};
 set<Params> monomials;
 for(int j=0;j<=2;j++){
   Params P=fld;int pairs[6][2]={{1,1},{1,2},{1,3},{1,4},{2,2},{2,3}};
   for(int h=0;h<6;h++){int i=pairs[h][0],k=pairs[h][1];int num=addt[power[zeta][j*i%5]][power[zeta][j*k%5]],den=addt[1][power[zeta][j*(i+k)%5]];assert(num&&den);P[h]=mult[P[h]][mult[num][invt[den]]];}
   auto cp=canonical(P);assert(canon.count(cp));monomials.insert(cp);cout<<"monomial shift "<<j<<" class logs ";show(cp);cout<<endl;
 }
 assert(monomials==canon);
}
